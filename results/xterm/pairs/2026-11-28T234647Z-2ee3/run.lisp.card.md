# How Native xterm in an isolated X11 window did against xterm, the terminal (default VT420 personality plus its own extensions)

Native xterm running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

This run recorded outcomes for 20 behaviours: 12 pass, 2 fail, 6 unobservable.

<sub>ttest scorecard · terminal `xterm` 412 · standard `xterm-terminal`</sub>

Scope: cross-check only; this terminal does not declare this claim.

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
| ❔ unobservable | [Using character slot G3 until switching back](#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0. |
| ❔ unobservable | [Using character slot G3 for just one character](#ecma-35-invocation-ss3-invokes-g3-for-one-character) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0. |
| ✅ pass | [Drawing boxes with the line-drawing characters](#dec-vt100-charset-special-graphics-draws-lines) | DEC terminals have a line-drawing character set. |
| ❌ fail | [The British character set shows a pound sign for #](#dec-vt100-charset-scs-uk-set-shows-pound) | The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. |
| ✅ pass | [Jumping past the edge of the screen stops at the edge](#dec-vt100-cursor-cup-clamps-to-screen) | If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. |
| ✅ pass | [Saving and restoring the character set](#dec-vt100-cursor-decsc-saves-character-set) | The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. |
| ❌ fail | [Double-width lines hold half as many characters](#dec-vt100-lines-decdwl-halves-line-width) | A DEC terminal can show a whole line in characters twice as wide, for headings. |
| ❔ unobservable | [Clearing the screen makes wide lines normal again](#dec-vt100-lines-erase-restores-single-width) | When the screen, or the part holding a double-width line, is erased, the line goes back to ordinary width. |
| ✅ pass · *scaled glyph class* | [A line of wider letters](#dec-vt100-rendering-decdwl-doubles-glyph-width) | The same ABCDEFGH text is drawn on two rows. |
| ✅ pass · *scaled glyph class* | [Two rows make one tall line](#dec-vt100-rendering-decdhl-draws-two-halves) | A top half and bottom half of the same letters are written on adjacent rows. |
| ✅ pass · *scaled glyph class* | [A wide line drawn at normal width again](#dec-vt100-rendering-decswl-draws-single-width-again) | Row 5 is first made double width and BIG is written on it. |
| ✅ pass · *scaled glyph class* | [An erased wide line drawn at normal width again](#dec-vt100-rendering-erase-draws-single-width-again) | Row 5 is first made double width and WIDE is written on it. |
| ❔ unobservable | [A soft reset brings back ordinary letters](#dec-vt220-reset-decstr-resets-character-sets) | Terminals can switch to a line-drawing alphabet, in which letters such as q and x show up as pieces of boxes. |

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/4/captures/ecma-48-reports-cpr-reply--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T234647Z-2ee3`, whole run, recorded 2026-11-28T23:46:47Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 991e95eea589788dd460a2cb97ee50b5da96fa7945c7a883bdab66c666dcacff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-scs-into-g0-takes-effect-at-once"></a>

## ✅ Switching the main character set

A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. A program can put a different set into G0, such as the DEC line-drawing set, and the very next characters it sends are shown from that set; putting ASCII back returns to ordinary letters.

**What you should see:** Row 6 shows a horizontal line of line-drawing segments followed by the word ascii in ordinary letters: the line was written as the letter q after the line-drawing set was put into G0, and ascii after ASCII was put back. When the switch is ignored, row 6 reads qqqqqqqqqqascii; when it is not undone, the word ascii is garbled into line pieces.

![Switching the main character set on Native xterm in an isolated X11 window, enlarged (test designate-special-graphics)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/35/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Switching the main character set on Native xterm in an isolated X11 window, enlarged (test designate-ascii-again)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/36/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Switching the main character set on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/37/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--demo.png)

Whole-screen captures for test designate-special-graphics: before the test <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/35/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/35/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/35/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test designate-ascii-again: before the test <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/36/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/36/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/36/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *designate-special-graphics*: The cells the test wrote look exactly like this terminal's own ─│, pixel for pixel, and not like its qx. The ─│ was also checked against the pinned font.
- Test *designate-ascii-again*: The cells the test wrote look exactly like this terminal's own qx, pixel for pixel, and not like its ─│. The qx was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md)

<sub>`ecma-35/designation/scs-into-g0-takes-effect-at-once` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T234647Z-2ee3`, whole run, recorded 2026-11-28T23:46:47Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 991e95eea589788dd460a2cb97ee50b5da96fa7945c7a883bdab66c666dcacff.
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics`: (:route :glyph)
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again`: (:route :glyph)
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#demo`: checksum route cannot read U+2500
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-scs-into-g1-waits-for-shift-out"></a>

## ✅ Loading the second character set does not switch to it

The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. Loading it changes nothing on its own; the terminal switches to it only when the program sends the "shift out" control. Programs load G1 once at start-up and then flip between the two sets cheaply.

**What you should see:** Row 6 reads qqqqqqqqqq in ordinary letters: the line-drawing set was loaded into G1 just before, but no shift was sent. Row 8 shows a horizontal line: the same q's written after the shift-out control. When loading G1 switches sets immediately, row 6 is a line too; when shift-out is ignored, row 8 shows q's.

![Loading the second character set does not switch to it on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/48/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--demo.png)

![Loading the second character set does not switch to it on Native xterm in an isolated X11 window, enlarged (test effect-after-so)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/49/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Loading the second character set does not switch to it on Native xterm in an isolated X11 window, enlarged (test no-effect-before-so)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/50/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test effect-after-so: before the test <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/49/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/49/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/49/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test no-effect-before-so: before the test <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/50/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/50/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/50/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *effect-after-so*: The cells the test wrote look exactly like this terminal's own ─│, pixel for pixel, and not like its qx. The ─│ was also checked against the pinned font.
- Test *no-effect-before-so*: The cells the test wrote look exactly like this terminal's own qx, pixel for pixel, and not like its ─│. The qx was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md)

<sub>`ecma-35/designation/scs-into-g1-waits-for-shift-out` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g1-waits-for-shift-out#demo` ✅, `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so` ✅, `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T234647Z-2ee3`, whole run, recorded 2026-11-28T23:46:47Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 991e95eea589788dd460a2cb97ee50b5da96fa7945c7a883bdab66c666dcacff.
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#demo`: checksum route cannot read U+2500
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so`: (:route :glyph)
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so`: (:route :glyph)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-locking-shifts-invoke-g0-and-g1"></a>

## ✅ Flipping between the two character sets

With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. The switch stays in effect for every following character, so a program can draw a whole frame and then return to text with two single-byte controls.

**What you should see:** Row 6 alternates: a short line, the word text, another short line, the word text. Each line was written as q's after shift-out and each word after shift-in, with line drawing in G1 and ASCII in G0. When the shifts are ignored, the row reads qqqqtextqqqqtext; when shift-in does not switch back, the words are garbled into line pieces.

![Flipping between the two character sets on Native xterm in an isolated X11 window, enlarged (test so-then-si)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/38/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Flipping between the two character sets on Native xterm in an isolated X11 window, enlarged (test shift-lasts)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/39/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Flipping between the two character sets on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/40/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--demo.png)

Whole-screen captures for test so-then-si: before the test <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/38/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/38/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/38/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test shift-lasts: before the test <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/39/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/39/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/39/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *so-then-si*: The cells the test wrote look exactly like this terminal's own ─q, pixel for pixel, and not like its qq or its ──. The ─q was also checked against the pinned font.
- Test *shift-lasts*: The rows the test wrote look exactly like this terminal's own ─── / │, pixel for pixel, and not like its qqq / x. The ─── / │ was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md)

<sub>`ecma-35/designation/locking-shifts-invoke-g0-and-g1` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T234647Z-2ee3`, whole run, recorded 2026-11-28T23:46:47Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 991e95eea589788dd460a2cb97ee50b5da96fa7945c7a883bdab66c666dcacff.
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si`: (:route :glyph)
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts`: (:route :glyph)
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#demo`: checksum route cannot read U+2500
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-designation-survives-locking-shifts"></a>

## ✅ Switching sets does not forget what was loaded

Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. Programs load the set once and rely on it staying loaded.

**What you should see:** Rows 6, 7 and 8 each show a short horizontal line: each was written as q's after a shift-out, with shift-ins and shift-outs in between but the line-drawing set loaded into G1 only once, before row 6. Row 10 reads qqqq in ordinary letters: ASCII was loaded into G1 before it. When a shift forgets the loaded set, rows 7 and 8 show q's.

![Switching sets does not forget what was loaded on Native xterm in an isolated X11 window, enlarged (test after-several-shifts)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/45/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Switching sets does not forget what was loaded on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/46/captures/ecma-35-designation-designation-survives-locking-shifts--demo.png)

![Switching sets does not forget what was loaded on Native xterm in an isolated X11 window, enlarged (test until-redesignated)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/47/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test after-several-shifts: before the test <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/45/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/45/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/45/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test until-redesignated: before the test <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/47/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/47/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/47/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *after-several-shifts*: The cell the test wrote looks exactly like this terminal's own ─, pixel for pixel, and not like its q. The ─ was also checked against the pinned font.
- Test *until-redesignated*: The cell the test wrote looks exactly like this terminal's own q, pixel for pixel, and not like its ─. The q was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/designation-survives-locking-shifts/README.md)

<sub>`ecma-35/designation/designation-survives-locking-shifts` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts` ✅, `ecma-35/designation/designation-survives-locking-shifts#demo` ✅, `ecma-35/designation/designation-survives-locking-shifts#until-redesignated` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T234647Z-2ee3`, whole run, recorded 2026-11-28T23:46:47Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 991e95eea589788dd460a2cb97ee50b5da96fa7945c7a883bdab66c666dcacff.
- Note from test `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts`: (:route :glyph)
- Note from test `ecma-35/designation/designation-survives-locking-shifts#demo`: checksum route cannot read U+2500
- Note from test `ecma-35/designation/designation-survives-locking-shifts#until-redesignated`: (:route :glyph)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ls2-invokes-g2-until-shift-in"></a>

## ❔ Using character slot G2 until switching back

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 until switching back on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/51/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo.png)

![Using character slot G2 until switching back on Native xterm in an isolated X11 window, enlarged (test scored)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/52/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/52/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/52/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/52/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: the test could not read the screen to check this
- Test *scored*: The check could not run: the terminal did not draw the reference ──q the way it did in a clean state (see the enlarged picture).

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls2-invokes-g2-until-shift-in` · status draft · tests `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo` ❔, `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T234647Z-2ee3`, whole run, recorded 2026-11-28T23:46:47Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 991e95eea589788dd460a2cb97ee50b5da96fa7945c7a883bdab66c666dcacff.
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo`: no route: needs one of :grid
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored`: (:route :glyph)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ss2-invokes-g2-for-one-character"></a>

## ❔ Using character slot G2 for just one character

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 for just one character on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/55/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo.png)

![Using character slot G2 for just one character on Native xterm in an isolated X11 window, enlarged (test scored)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/56/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/56/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/56/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/56/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: the test could not read the screen to check this
- Test *scored*: The check could not run: the terminal did not draw the reference ─qq the way it did in a clean state (see the enlarged picture).

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md)

<sub>`ecma-35/invocation/ss2-invokes-g2-for-one-character` · status draft · tests `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo` ❔, `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T234647Z-2ee3`, whole run, recorded 2026-11-28T23:46:47Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 991e95eea589788dd460a2cb97ee50b5da96fa7945c7a883bdab66c666dcacff.
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo`: no route: needs one of :grid
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored`: (:route :glyph)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ls3-invokes-g3-until-shift-in"></a>

## ❔ Using character slot G3 until switching back

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 until switching back on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/53/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo.png)

![Using character slot G3 until switching back on Native xterm in an isolated X11 window, enlarged (test scored)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/54/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test scored: before the test <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/54/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/54/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/54/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: the test could not read the screen to check this

- Test *scored*: The cells the test wrote look exactly like this terminal's own ──q, pixel for pixel, and not like its qqq or its ───. The ──q was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls3-invokes-g3-until-shift-in` · status draft · tests `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo` ❔, `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T234647Z-2ee3`, whole run, recorded 2026-11-28T23:46:47Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 991e95eea589788dd460a2cb97ee50b5da96fa7945c7a883bdab66c666dcacff.
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo`: no route: needs one of :grid
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored`: (:route :glyph)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ss3-invokes-g3-for-one-character"></a>

## ❔ Using character slot G3 for just one character

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 for just one character on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/57/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo.png)

![Using character slot G3 for just one character on Native xterm in an isolated X11 window, enlarged (test scored)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/58/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test scored: before the test <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/58/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/58/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/58/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: the test could not read the screen to check this

- Test *scored*: The cells the test wrote look exactly like this terminal's own ─qq, pixel for pixel, and not like its qqq or its ─── or its ──q. The ─qq was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md)

<sub>`ecma-35/invocation/ss3-invokes-g3-for-one-character` · status draft · tests `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo` ❔, `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T234647Z-2ee3`, whole run, recorded 2026-11-28T23:46:47Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 991e95eea589788dd460a2cb97ee50b5da96fa7945c7a883bdab66c666dcacff.
- Note from test `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo`: no route: needs one of :grid
- Note from test `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored`: (:route :glyph)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-charset-special-graphics-draws-lines"></a>

## ✅ Drawing boxes with the line-drawing characters

DEC terminals have a line-drawing character set. After switching to it, some lowercase letters appear as pieces of lines and corners, which programs use to draw boxes, menus and tables. A terminal that gets the mapping wrong draws broken frames or plain letters.

**What you should see:** A closed rectangular frame with a vertical divider down its middle and a crossing where a horizontal divider meets it, drawn with continuous lines and corners. Below it, the eleven letters j k l m n q t u v w x are each followed by the piece they stand for. When the set is not supported, the frame shows as plain letters such as lqqqk and x.

![Drawing boxes with the line-drawing characters on Native xterm in an isolated X11 window, enlarged (test ascii-unaffected)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/7/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Drawing boxes with the line-drawing characters on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/8/captures/dec-vt100-charset-special-graphics-draws-lines--demo.png)

![Drawing boxes with the line-drawing characters on Native xterm in an isolated X11 window, enlarged (test line-pieces)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/9/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test ascii-unaffected: before the test <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/7/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/7/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/7/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test line-pieces: before the test <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/9/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/9/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/9/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *ascii-unaffected*: The cells the test wrote look exactly like this terminal's own ABC, pixel for pixel. The ABC was also checked against the pinned font.
- Test *line-pieces*: The cells the test wrote look exactly like this terminal's own ┘┐┌└┼─├┤┴┬│, pixel for pixel, and not like its jklmnqtuvwx. The ┘┐┌└┼─├┤┴┬│ was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/charset/special-graphics-draws-lines/README.md)

<sub>`dec-vt100/charset/special-graphics-draws-lines` · status verified-provisional · tests `dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected` ✅, `dec-vt100/charset/special-graphics-draws-lines#demo` ✅, `dec-vt100/charset/special-graphics-draws-lines#line-pieces` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T234647Z-2ee3`, whole run, recorded 2026-11-28T23:46:47Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 991e95eea589788dd460a2cb97ee50b5da96fa7945c7a883bdab66c666dcacff.
- Note from test `dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected`: (:route :glyph)
- Note from test `dec-vt100/charset/special-graphics-draws-lines#demo`: checksum route cannot read U+250C
- Note from test `dec-vt100/charset/special-graphics-draws-lines#line-pieces`: (:route :glyph)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-charset-scs-uk-set-shows-pound"></a>

## ❌ The British character set shows a pound sign for #

The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. British users and programs written for them select it so that prices come out right.

**What you should see:** Row 6 reads "Price: £5" followed by "(ABC unchanged)": the line was written with the British set selected, using # for the pound sign. When the set is not supported, it reads "Price: #5".

![The British character set shows a pound sign for # on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/5/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo.png)

![The British character set shows a pound sign for # on Native xterm in an isolated X11 window, enlarged (test pound)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/6/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test pound: before the test <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/6/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/6/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/6/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

**What went wrong**

- Test *pound*: The cells show the same picture this terminal draws for #1#, where £1£ was expected. The pinned font agrees.

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: the test could not read the screen to check this

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/charset/scs-uk-set-shows-pound/README.md)

<sub>`dec-vt100/charset/scs-uk-set-shows-pound` · status verified-provisional · tests `dec-vt100/charset/scs-uk-set-shows-pound#demo` ❔, `dec-vt100/charset/scs-uk-set-shows-pound#pound` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T234647Z-2ee3`, whole run, recorded 2026-11-28T23:46:47Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 991e95eea589788dd460a2cb97ee50b5da96fa7945c7a883bdab66c666dcacff.
- Note from test `dec-vt100/charset/scs-uk-set-shows-pound#demo`: no route: needs one of :grid
- Note from test `dec-vt100/charset/scs-uk-set-shows-pound#pound`: (:route :glyph)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-clamps-to-screen"></a>

## ✅ Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**What you should see:** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Jumping past the edge of the screen stops at the edge on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/16/captures/dec-vt100-cursor-cup-clamps-to-screen--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-clamps-to-screen#row-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#col-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#both-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T234647Z-2ee3`, whole run, recorded 2026-11-28T23:46:47Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 991e95eea589788dd460a2cb97ee50b5da96fa7945c7a883bdab66c666dcacff.
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#row-overflow`: (:route :checksum)
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#both-overflow`: (:route :checksum)
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#demo`: (:route :checksum)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-character-set"></a>

## ✅ Saving and restoring the character set

The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. A program can switch to plain letters to write a label and return to drawing lines just by restoring.

**What you should see:** Row 6 ends in a horizontal line of four line-drawing segments (────) and row 8 ends in the four letters qqqq. The line was written after restoring a cursor saved while the line-drawing set was selected (plain letters were selected in between); the letters after restoring a cursor saved with plain letters selected. When the set is not restored, row 6 shows qqqq, or row 8 shows a line.

![Saving and restoring the character set on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/10/captures/dec-vt100-cursor-decsc-saves-character-set--demo.png)

![Saving and restoring the character set on Native xterm in an isolated X11 window, enlarged (test restores-ascii)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/11/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Saving and restoring the character set on Native xterm in an isolated X11 window, enlarged (test restores-line-drawing)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/12/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test restores-ascii: before the test <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/11/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/11/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/11/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test restores-line-drawing: before the test <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/12/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/12/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/12/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *restores-ascii*: The cell the test wrote looks exactly like this terminal's own q, pixel for pixel, and not like its ─. The q was also checked against the pinned font.
- Test *restores-line-drawing*: The cell the test wrote looks exactly like this terminal's own ─, pixel for pixel, and not like its q. The ─ was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-character-set/README.md)

<sub>`dec-vt100/cursor/decsc-saves-character-set` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/cursor/decsc-saves-character-set#demo` ✅, `dec-vt100/cursor/decsc-saves-character-set#restores-ascii` ✅, `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T234647Z-2ee3`, whole run, recorded 2026-11-28T23:46:47Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 991e95eea589788dd460a2cb97ee50b5da96fa7945c7a883bdab66c666dcacff.
- Note from test `dec-vt100/cursor/decsc-saves-character-set#demo`: checksum route cannot read U+2500
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-ascii`: (:route :glyph)
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing`: (:route :glyph)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-decdwl-halves-line-width"></a>

## ❌ Double-width lines hold half as many characters

A DEC terminal can show a whole line in characters twice as wide, for headings. Such a line holds only half as many characters, so the cursor cannot go past its middle; making the line single-width again restores the full width.

**What you should see:** Row 5 shows "WIDE LETTERS" in double-width characters, ending in a Z that sits in the line's last position, at the right edge of the screen. Row 7 is an ordinary line whose Z, written in its last column, is also at the right edge. When double width is not supported, row 5 has ordinary letters and its Z sits in the middle of the screen, in column 40.

![Double-width lines hold half as many characters on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/20/captures/dec-vt100-lines-decdwl-halves-line-width--demo.png)

**What went wrong**

- Test *usable-width*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80
- Test *cursor-pulled-in*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 41
- Test *demo*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/lines/decdwl-halves-line-width/README.md)

<sub>`dec-vt100/lines/decdwl-halves-line-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/decdwl-halves-line-width#usable-width` ❌, `dec-vt100/lines/decdwl-halves-line-width#cursor-pulled-in` ❌, `dec-vt100/lines/decdwl-halves-line-width#decswl-restores` ✅, `dec-vt100/lines/decdwl-halves-line-width#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T234647Z-2ee3`, whole run, recorded 2026-11-28T23:46:47Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 991e95eea589788dd460a2cb97ee50b5da96fa7945c7a883bdab66c666dcacff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-erase-restores-single-width"></a>

## ❔ Clearing the screen makes wide lines normal again

When the screen, or the part holding a double-width line, is erased, the line goes back to ordinary width. A program that clears the screen therefore starts with ordinary lines everywhere and does not inherit a heading's double width.

**What you should see:** Row 5 was a double-width line before the screen was cleared. After the clear, "ordinary again" on row 5 is in normal-width letters and a Z, written after a jump to column 999 on that row, is at the far right of the screen. When the line stays double-width, the text is wide and Z sits where column 40 ends.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Double-width lines hold half as many characters”](#dec-vt100-lines-decdwl-halves-line-width), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt100/lines/erase-restores-single-width/README.md)

<sub>`dec-vt100/lines/erase-restores-single-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/erase-restores-single-width#demo` ❔, `dec-vt100/lines/erase-restores-single-width#ed-two` ❔, `dec-vt100/lines/erase-restores-single-width#ed-zero-from-above` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T234647Z-2ee3`, whole run, recorded 2026-11-28T23:46:47Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 991e95eea589788dd460a2cb97ee50b5da96fa7945c7a883bdab66c666dcacff.

</details>

<a id="dec-vt100-rendering-decdwl-doubles-glyph-width"></a>

## ✅ A line of wider letters

The same ABCDEFGH text is drawn on two rows. The lower row uses double-width letters; its height stays unchanged.

**What you should see:** ABCDEFGH on row 6 is normal width. ABCDEFGH on row 8 is twice as wide and the same height, beginning at the same left edge.

![A line of wider letters on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/27/captures/dec-vt100-rendering-decdwl-doubles-glyph-width--demo-appearance.png)

![A line of wider letters on Native xterm in an isolated X11 window (test glyph)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/28/captures/dec-vt100-rendering-decdwl-doubles-glyph-width--glyph-glyph-s0.png)

![A line of wider letters on Native xterm in an isolated X11 window (test glyph)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/28/captures/dec-vt100-rendering-decdwl-doubles-glyph-width--glyph-glyph-s1.png)

![A line of wider letters on Native xterm in an isolated X11 window (test glyph)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/28/captures/dec-vt100-rendering-decdwl-doubles-glyph-width--glyph-glyph-s2.png)

![A line of wider letters on Native xterm in an isolated X11 window (test glyph)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/28/captures/dec-vt100-rendering-decdwl-doubles-glyph-width--glyph-glyph.png)

![A line of wider letters on Native xterm in an isolated X11 window (test scored)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/29/captures/dec-vt100-rendering-decdwl-doubles-glyph-width--scored-appearance.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: The picture has not been compared with an approved picture for this terminal.
- Test *scored*: The picture has not been compared with an approved picture for this terminal.

- Test *glyph*: Counted in the scaled glyph class. The wide letters match the pinned DejaVu Sans Mono drawn twice as wide at unchanged height, pixel for pixel. This compares visible letters, not DEC hardware or how many columns the row accepts.

[Compare with the original](../../library/dec-vt100/rendering/decdwl-doubles-glyph-width/README.md)

<sub>`dec-vt100/rendering/decdwl-doubles-glyph-width` · status draft · tests `dec-vt100/rendering/decdwl-doubles-glyph-width#demo` incomparable, `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph` ✅, `dec-vt100/rendering/decdwl-doubles-glyph-width#scored` incomparable</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T234647Z-2ee3`, whole run, recorded 2026-11-28T23:46:47Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 991e95eea589788dd460a2cb97ee50b5da96fa7945c7a883bdab66c666dcacff.
- Note from test `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph`: glyph route decided pass (counted in the scaled glyph class); (:route :glyph-scaled)
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decdhl-draws-two-halves"></a>

## ✅ Two rows make one tall line

A top half and bottom half of the same letters are written on adjacent rows. Together they form letters twice the normal height and width.

**What you should see:** Normal ABCDEFGH sits on row 6. Rows 8 and 9 join into one tall, wide ABCDEFGH without a mismatched or repeated half.

![Two rows make one tall line on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/24/captures/dec-vt100-rendering-decdhl-draws-two-halves--demo-appearance.png)

![Two rows make one tall line on Native xterm in an isolated X11 window (test glyph)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/25/captures/dec-vt100-rendering-decdhl-draws-two-halves--glyph-glyph-s0.png)

![Two rows make one tall line on Native xterm in an isolated X11 window (test glyph)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/25/captures/dec-vt100-rendering-decdhl-draws-two-halves--glyph-glyph-s1.png)

![Two rows make one tall line on Native xterm in an isolated X11 window (test glyph)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/25/captures/dec-vt100-rendering-decdhl-draws-two-halves--glyph-glyph-s2.png)

![Two rows make one tall line on Native xterm in an isolated X11 window (test glyph)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/25/captures/dec-vt100-rendering-decdhl-draws-two-halves--glyph-glyph.png)

![Two rows make one tall line on Native xterm in an isolated X11 window (test scored)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/26/captures/dec-vt100-rendering-decdhl-draws-two-halves--scored-appearance.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: The picture has not been compared with an approved picture for this terminal.
- Test *scored*: The picture has not been compared with an approved picture for this terminal.

- Test *glyph*: Counted in the scaled glyph class. The rows together look exactly like xterm's own font (the pinned DejaVu Sans Mono) drawn at twice the size, pixel for pixel, and not like the same text at normal width or spaced out. This shows the picture matches xterm's font enlarged; it does not show how a DEC terminal draws double-size letters, which row drew which half, or how many columns the rows accept.

[Compare with the original](../../library/dec-vt100/rendering/decdhl-draws-two-halves/README.md)

<sub>`dec-vt100/rendering/decdhl-draws-two-halves` · status draft · tests `dec-vt100/rendering/decdhl-draws-two-halves#demo` incomparable, `dec-vt100/rendering/decdhl-draws-two-halves#glyph` ✅, `dec-vt100/rendering/decdhl-draws-two-halves#scored` incomparable</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T234647Z-2ee3`, whole run, recorded 2026-11-28T23:46:47Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 991e95eea589788dd460a2cb97ee50b5da96fa7945c7a883bdab66c666dcacff.
- Note from test `dec-vt100/rendering/decdhl-draws-two-halves#glyph`: glyph route decided pass (counted in the scaled glyph class); (:route :glyph-scaled)
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decswl-draws-single-width-again"></a>

## ✅ A wide line drawn at normal width again

Row 5 is first made double width and BIG is written on it. The row is then switched back to single width and a Z is written at column 30. The letters already on the row and the new Z should now be drawn at normal width.

**What you should see:** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. A Z twice as wide, about halfway across the screen, means the row stayed wide.

![A wide line drawn at normal width again on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/30/captures/dec-vt100-rendering-decswl-draws-single-width-again--demo-appearance.png)

![A wide line drawn at normal width again on Native xterm in an isolated X11 window (test glyph)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/31/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph-s0.png)

![A wide line drawn at normal width again on Native xterm in an isolated X11 window (test glyph)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/31/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph-k1.png)

![A wide line drawn at normal width again on Native xterm in an isolated X11 window (test glyph)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/31/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph-s1.png)

![A wide line drawn at normal width again on Native xterm in an isolated X11 window (test glyph)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/31/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph-s2.png)

![A wide line drawn at normal width again on Native xterm in an isolated X11 window (test glyph)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/31/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: The picture has not been compared with an approved picture for this terminal.

- Test *glyph*: Counted in the scaled glyph class. The row was seen double width in this terminal, and now looks exactly like xterm's own font (the pinned DejaVu Sans Mono) at normal width, pixel for pixel, and not like the row left double width. This does not show how a DEC terminal draws the row.

[Compare with the original](../../library/dec-vt100/rendering/decswl-draws-single-width-again/README.md)

<sub>`dec-vt100/rendering/decswl-draws-single-width-again` · status draft · tests `dec-vt100/rendering/decswl-draws-single-width-again#demo` incomparable, `dec-vt100/rendering/decswl-draws-single-width-again#glyph` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T234647Z-2ee3`, whole run, recorded 2026-11-28T23:46:47Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 991e95eea589788dd460a2cb97ee50b5da96fa7945c7a883bdab66c666dcacff.
- Note from test `dec-vt100/rendering/decswl-draws-single-width-again#glyph`: glyph route decided pass (counted in the scaled glyph class); (:route :glyph-scaled)
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-erase-draws-single-width-again"></a>

## ✅ An erased wide line drawn at normal width again

Row 5 is first made double width and WIDE is written on it. The screen, or the part from row 4 down, is then erased, which returns every completely erased line to single width. BIG and a Z at column 30 written afterwards should be drawn at normal width.

**What you should see:** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. Wide letters on row 5 mean the erase did not return the line to single width.

![An erased wide line drawn at normal width again on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/32/captures/dec-vt100-rendering-erase-draws-single-width-again--demo-appearance.png)

![An erased wide line drawn at normal width again on Native xterm in an isolated X11 window (test ed-two)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/33/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-two-glyph-s0.png)

![An erased wide line drawn at normal width again on Native xterm in an isolated X11 window (test ed-two)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/33/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-two-glyph-k1.png)

![An erased wide line drawn at normal width again on Native xterm in an isolated X11 window (test ed-two)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/33/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-two-glyph-s1.png)

![An erased wide line drawn at normal width again on Native xterm in an isolated X11 window (test ed-two)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/33/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-two-glyph-s2.png)

![An erased wide line drawn at normal width again on Native xterm in an isolated X11 window (test ed-two)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/33/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-two-glyph.png)

![An erased wide line drawn at normal width again on Native xterm in an isolated X11 window (test ed-zero-from-above)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/34/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-zero-from-above-glyph-s0.png)

![An erased wide line drawn at normal width again on Native xterm in an isolated X11 window (test ed-zero-from-above)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/34/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-zero-from-above-glyph-k1.png)

![An erased wide line drawn at normal width again on Native xterm in an isolated X11 window (test ed-zero-from-above)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/34/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-zero-from-above-glyph-s1.png)

![An erased wide line drawn at normal width again on Native xterm in an isolated X11 window (test ed-zero-from-above)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/34/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-zero-from-above-glyph-s2.png)

![An erased wide line drawn at normal width again on Native xterm in an isolated X11 window (test ed-zero-from-above)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/34/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-zero-from-above-glyph.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: The picture has not been compared with an approved picture for this terminal.

- Test *ed-two*: Counted in the scaled glyph class. The row was seen double width in this terminal, and now looks exactly like xterm's own font (the pinned DejaVu Sans Mono) at normal width, pixel for pixel, and not like the row left double width. This does not show how a DEC terminal draws the row.
- Test *ed-zero-from-above*: Counted in the scaled glyph class. The row was seen double width in this terminal, and now looks exactly like xterm's own font (the pinned DejaVu Sans Mono) at normal width, pixel for pixel, and not like the row left double width. This does not show how a DEC terminal draws the row.

[Compare with the original](../../library/dec-vt100/rendering/erase-draws-single-width-again/README.md)

<sub>`dec-vt100/rendering/erase-draws-single-width-again` · status draft · tests `dec-vt100/rendering/erase-draws-single-width-again#demo` incomparable, `dec-vt100/rendering/erase-draws-single-width-again#ed-two` ✅, `dec-vt100/rendering/erase-draws-single-width-again#ed-zero-from-above` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T234647Z-2ee3`, whole run, recorded 2026-11-28T23:46:47Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 991e95eea589788dd460a2cb97ee50b5da96fa7945c7a883bdab66c666dcacff.
- Note from test `dec-vt100/rendering/erase-draws-single-width-again#ed-two`: glyph route decided pass (counted in the scaled glyph class); (:route :glyph-scaled)
- Note from test `dec-vt100/rendering/erase-draws-single-width-again#ed-zero-from-above`: glyph route decided pass (counted in the scaled glyph class); (:route :glyph-scaled)
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-resets-character-sets"></a>

## ❔ A soft reset brings back ordinary letters

Terminals can switch to a line-drawing alphabet, in which letters such as q and x show up as pieces of boxes. A soft reset must switch back to the ordinary alphabet, or a program that crashed while drawing boxes would leave every later letter turned into lines.

**What you should see:** The before-reset picture shows the letters lqqk as the top of a small box on row 6; rows 8 and 9 are still blank. In after-reset, row 6 still shows the box top, while rows 8 and 9 must show the plain letters lqqk. Row 8 tries a soft reset after redefining the normal alphabet; row 9 tries another reset after switching to a second alphabet. A terminal that keeps the line-drawing alphabet draws box pieces on row 8 or row 9 instead.

![A soft reset brings back ordinary letters on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/41/captures/dec-vt220-reset-decstr-resets-character-sets--demo-before-reset.png)

![A soft reset brings back ordinary letters on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/41/captures/dec-vt220-reset-decstr-resets-character-sets--demo-after-reset.png)

![A soft reset brings back ordinary letters on Native xterm in an isolated X11 window, enlarged (test designation-and-shift)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/42/captures/dec-vt220-reset-decstr-resets-character-sets--designation-and-shift-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![A soft reset brings back ordinary letters on Native xterm in an isolated X11 window, enlarged (test g0-designation)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/43/captures/dec-vt220-reset-decstr-resets-character-sets--g0-designation-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![A soft reset brings back ordinary letters on Native xterm in an isolated X11 window, enlarged (test locking-shift)](run.lisp.evidence/2026-11-28T234647Z-2ee3/1/44/captures/dec-vt220-reset-decstr-resets-character-sets--locking-shift-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test designation-and-shift: before the test <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/42/captures/dec-vt220-reset-decstr-resets-character-sets--designation-and-shift-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/42/captures/dec-vt220-reset-decstr-resets-character-sets--designation-and-shift-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/42/captures/dec-vt220-reset-decstr-resets-character-sets--designation-and-shift-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test g0-designation: before the test <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/43/captures/dec-vt220-reset-decstr-resets-character-sets--g0-designation-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/43/captures/dec-vt220-reset-decstr-resets-character-sets--g0-designation-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/43/captures/dec-vt220-reset-decstr-resets-character-sets--g0-designation-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test locking-shift: before the test <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/44/captures/dec-vt220-reset-decstr-resets-character-sets--locking-shift-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/44/captures/dec-vt220-reset-decstr-resets-character-sets--locking-shift-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T234647Z-2ee3/1/44/captures/dec-vt220-reset-decstr-resets-character-sets--locking-shift-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: the test could not read the screen to check this

- Test *designation-and-shift*: The rows the test wrote look exactly like this terminal's own lqqk / lqqk, pixel for pixel, and not like its ┌──┐ / lqqk or its lqqk / ┌──┐ or its ┌──┐ / ┌──┐. The lqqk / lqqk was also checked against the pinned font.
- Test *g0-designation*: The cells the test wrote look exactly like this terminal's own qx, pixel for pixel, and not like its ─│. The qx was also checked against the pinned font.
- Test *locking-shift*: The cells the test wrote look exactly like this terminal's own qx, pixel for pixel, and not like its ─│. The qx was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-character-sets/README.md)

<sub>`dec-vt220/reset/decstr-resets-character-sets` · status draft · tests `dec-vt220/reset/decstr-resets-character-sets#demo` ❔, `dec-vt220/reset/decstr-resets-character-sets#designation-and-shift` ✅, `dec-vt220/reset/decstr-resets-character-sets#g0-designation` ✅, `dec-vt220/reset/decstr-resets-character-sets#locking-shift` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T234647Z-2ee3`, whole run, recorded 2026-11-28T23:46:47Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 991e95eea589788dd460a2cb97ee50b5da96fa7945c7a883bdab66c666dcacff.
- Note from test `dec-vt220/reset/decstr-resets-character-sets#demo`: no route: needs one of :grid
- Note from test `dec-vt220/reset/decstr-resets-character-sets#designation-and-shift`: (:route :glyph)
- Note from test `dec-vt220/reset/decstr-resets-character-sets#g0-designation`: (:route :glyph)
- Note from test `dec-vt220/reset/decstr-resets-character-sets#locking-shift`: (:route :glyph)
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

The **scaled glyph class** row counts only the appearance checks on the eight UTF-8 xterm terminals, once per behaviour. Enlargement checks compare the letters with the pinned DejaVu Sans Mono drawn twice as wide, or twice as wide and tall. Restore checks first witness a double-width row and then compare its final letters with the normal-width font and an in-frame control. A match is pixel for pixel in this profile, not a claim about DEC hardware. It never counts as a prerequisite for another behaviour and never supports a behaviour's verified status.

### Headline set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-terminal | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-terminal (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-terminal | — (5/6, n<10) | 54.5% (6/11) | 11 | 5 | 1 | 0 | 0 | 5 | 0 | 0 |
| xterm-terminal (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt220 (own) | — | 0% (0/1) | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| dec-vt100 (own) | — (5/6, n<10) | 100% (6/6) | 6 | 5 | 1 | 0 | 0 | 0 | 0 | 0 |
| ecma-35 (own) | — | 0% (0/4) | 4 | 0 | 0 | 0 | 0 | 4 | 0 | 0 |
| scaled glyph class | — (4/4, n<10) | 100% (4/4) | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 |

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

- Run `2026-11-28T234647Z-2ee3`, whole run, recorded 2026-11-28T23:46:47Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 991e95eea589788dd460a2cb97ee50b5da96fa7945c7a883bdab66c666dcacff.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- For character-set checks, ttest compares the cells the test wrote with this terminal's own reference characters in the same screenshot. Only decisive comparisons that agree with the pinned font are scored.

<sub>Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.</sub>
