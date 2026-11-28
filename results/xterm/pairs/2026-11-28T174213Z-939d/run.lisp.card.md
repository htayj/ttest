# How Native xterm in an isolated X11 window did against XTerm extensions (xterm-originated control functions, modes and protocols)

Native xterm running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

This run recorded outcomes for 8 behaviours: 6 pass, 2 unobservable.

<sub>ttest scorecard · terminal `xterm` 412 · standard `xterm`</sub>

Scope: declared claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Switching the main character set](#ecma-35-designation-scs-into-g0-takes-effect-at-once) | A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. |
| ✅ pass | [Loading the second character set does not switch to it](#ecma-35-designation-scs-into-g1-waits-for-shift-out) | The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. |
| ✅ pass | [Flipping between the two character sets](#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. |
| ✅ pass | [Switching sets does not forget what was loaded](#ecma-35-designation-designation-survives-locking-shifts) | Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. |
| ❔ unobservable | [Using character slot G2 until switching back](#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0. |
| ❔ unobservable | [Using character slot G2 for just one character](#ecma-35-invocation-ss2-invokes-g2-for-one-character) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0. |
| ✅ pass | [Using character slot G3 until switching back](#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0. |
| ✅ pass | [Using character slot G3 for just one character](#ecma-35-invocation-ss3-invokes-g3-for-one-character) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0. |

<a id="ecma-35-designation-scs-into-g0-takes-effect-at-once"></a>

## ✅ Switching the main character set

A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. A program can put a different set into G0, such as the DEC line-drawing set, and the very next characters it sends are shown from that set; putting ASCII back returns to ordinary letters.

**What you should see:** Row 6 shows a horizontal line of line-drawing segments followed by the word ascii in ordinary letters: the line was written as the letter q after the line-drawing set was put into G0, and ascii after ASCII was put back. When the switch is ignored, row 6 reads qqqqqqqqqqascii; when it is not undone, the word ascii is garbled into line pieces.

![Switching the main character set on Native xterm in an isolated X11 window, enlarged (test designate-special-graphics)](run.lisp.evidence/2026-11-28T174213Z-939d/1/1/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Switching the main character set on Native xterm in an isolated X11 window, enlarged (test designate-ascii-again)](run.lisp.evidence/2026-11-28T174213Z-939d/1/2/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Switching the main character set on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T174213Z-939d/1/3/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--demo.png)

Whole-screen captures for test designate-special-graphics: before the test <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/1/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/1/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/1/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test designate-ascii-again: before the test <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/2/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/2/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/2/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *designate-special-graphics*: The cells the test wrote look exactly like this terminal's own ─│, pixel for pixel, and not like its qx. The ─│ was also checked against the pinned font.
- Test *designate-ascii-again*: The cells the test wrote look exactly like this terminal's own qx, pixel for pixel, and not like its ─│. The qx was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md)

<sub>`ecma-35/designation/scs-into-g0-takes-effect-at-once` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T174213Z-939d`, whole run, recorded 2026-11-28T17:42:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f46bfa3dc83745c552bdc3386078865628dc54eee85df561853895560db3de04.
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics`: (:route :glyph)
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again`: (:route :glyph)
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#demo`: checksum route cannot read U+2500
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-scs-into-g1-waits-for-shift-out"></a>

## ✅ Loading the second character set does not switch to it

The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. Loading it changes nothing on its own; the terminal switches to it only when the program sends the "shift out" control. Programs load G1 once at start-up and then flip between the two sets cheaply.

**What you should see:** Row 6 reads qqqqqqqqqq in ordinary letters: the line-drawing set was loaded into G1 just before, but no shift was sent. Row 8 shows a horizontal line: the same q's written after the shift-out control. When loading G1 switches sets immediately, row 6 is a line too; when shift-out is ignored, row 8 shows q's.

![Loading the second character set does not switch to it on Native xterm in an isolated X11 window, enlarged (test no-effect-before-so)](run.lisp.evidence/2026-11-28T174213Z-939d/1/4/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Loading the second character set does not switch to it on Native xterm in an isolated X11 window, enlarged (test effect-after-so)](run.lisp.evidence/2026-11-28T174213Z-939d/1/5/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Loading the second character set does not switch to it on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T174213Z-939d/1/6/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--demo.png)

Whole-screen captures for test no-effect-before-so: before the test <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/4/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/4/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/4/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test effect-after-so: before the test <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/5/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/5/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/5/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *no-effect-before-so*: The cells the test wrote look exactly like this terminal's own qx, pixel for pixel, and not like its ─│. The qx was also checked against the pinned font.
- Test *effect-after-so*: The cells the test wrote look exactly like this terminal's own ─│, pixel for pixel, and not like its qx. The ─│ was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md)

<sub>`ecma-35/designation/scs-into-g1-waits-for-shift-out` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so` ✅, `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so` ✅, `ecma-35/designation/scs-into-g1-waits-for-shift-out#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T174213Z-939d`, whole run, recorded 2026-11-28T17:42:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f46bfa3dc83745c552bdc3386078865628dc54eee85df561853895560db3de04.
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so`: (:route :glyph)
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so`: (:route :glyph)
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#demo`: checksum route cannot read U+2500
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-locking-shifts-invoke-g0-and-g1"></a>

## ✅ Flipping between the two character sets

With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. The switch stays in effect for every following character, so a program can draw a whole frame and then return to text with two single-byte controls.

**What you should see:** Row 6 alternates: a short line, the word text, another short line, the word text. Each line was written as q's after shift-out and each word after shift-in, with line drawing in G1 and ASCII in G0. When the shifts are ignored, the row reads qqqqtextqqqqtext; when shift-in does not switch back, the words are garbled into line pieces.

![Flipping between the two character sets on Native xterm in an isolated X11 window, enlarged (test so-then-si)](run.lisp.evidence/2026-11-28T174213Z-939d/1/7/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Flipping between the two character sets on Native xterm in an isolated X11 window, enlarged (test shift-lasts)](run.lisp.evidence/2026-11-28T174213Z-939d/1/8/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Flipping between the two character sets on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T174213Z-939d/1/9/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--demo.png)

Whole-screen captures for test so-then-si: before the test <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/7/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/7/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/7/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test shift-lasts: before the test <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/8/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/8/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/8/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *so-then-si*: The cells the test wrote look exactly like this terminal's own ─q, pixel for pixel, and not like its qq or its ──. The ─q was also checked against the pinned font.
- Test *shift-lasts*: The rows the test wrote look exactly like this terminal's own ─── / │, pixel for pixel, and not like its qqq / x. The ─── / │ was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md)

<sub>`ecma-35/designation/locking-shifts-invoke-g0-and-g1` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T174213Z-939d`, whole run, recorded 2026-11-28T17:42:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f46bfa3dc83745c552bdc3386078865628dc54eee85df561853895560db3de04.
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si`: (:route :glyph)
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts`: (:route :glyph)
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#demo`: checksum route cannot read U+2500
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-designation-survives-locking-shifts"></a>

## ✅ Switching sets does not forget what was loaded

Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. Programs load the set once and rely on it staying loaded.

**What you should see:** Rows 6, 7 and 8 each show a short horizontal line: each was written as q's after a shift-out, with shift-ins and shift-outs in between but the line-drawing set loaded into G1 only once, before row 6. Row 10 reads qqqq in ordinary letters: ASCII was loaded into G1 before it. When a shift forgets the loaded set, rows 7 and 8 show q's.

![Switching sets does not forget what was loaded on Native xterm in an isolated X11 window, enlarged (test after-several-shifts)](run.lisp.evidence/2026-11-28T174213Z-939d/1/10/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Switching sets does not forget what was loaded on Native xterm in an isolated X11 window, enlarged (test until-redesignated)](run.lisp.evidence/2026-11-28T174213Z-939d/1/11/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Switching sets does not forget what was loaded on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T174213Z-939d/1/12/captures/ecma-35-designation-designation-survives-locking-shifts--demo.png)

Whole-screen captures for test after-several-shifts: before the test <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/10/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/10/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/10/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test until-redesignated: before the test <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/11/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/11/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/11/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *after-several-shifts*: The cell the test wrote looks exactly like this terminal's own ─, pixel for pixel, and not like its q. The ─ was also checked against the pinned font.
- Test *until-redesignated*: The cell the test wrote looks exactly like this terminal's own q, pixel for pixel, and not like its ─. The q was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/designation-survives-locking-shifts/README.md)

<sub>`ecma-35/designation/designation-survives-locking-shifts` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts` ✅, `ecma-35/designation/designation-survives-locking-shifts#until-redesignated` ✅, `ecma-35/designation/designation-survives-locking-shifts#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T174213Z-939d`, whole run, recorded 2026-11-28T17:42:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f46bfa3dc83745c552bdc3386078865628dc54eee85df561853895560db3de04.
- Note from test `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts`: (:route :glyph)
- Note from test `ecma-35/designation/designation-survives-locking-shifts#until-redesignated`: (:route :glyph)
- Note from test `ecma-35/designation/designation-survives-locking-shifts#demo`: checksum route cannot read U+2500
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ls2-invokes-g2-until-shift-in"></a>

## ❔ Using character slot G2 until switching back

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 until switching back on Native xterm in an isolated X11 window, enlarged (test scored)](run.lisp.evidence/2026-11-28T174213Z-939d/1/13/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

![Using character slot G2 until switching back on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T174213Z-939d/1/14/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph-s1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G2 until switching back on Native xterm in an isolated X11 window, enlarged (test demo)](run.lisp.evidence/2026-11-28T174213Z-939d/1/14/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/13/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/13/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/13/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/14/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/14/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/14/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *scored*: The check could not run: the terminal did not draw the reference ──q the way it did in a clean state (see the enlarged picture).
- Test *demo*: The check could not run: the terminal did not draw the reference ──q the way it did in a clean state (see the enlarged picture).

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls2-invokes-g2-until-shift-in` · status draft · tests `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored` ❔, `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T174213Z-939d`, whole run, recorded 2026-11-28T17:42:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f46bfa3dc83745c552bdc3386078865628dc54eee85df561853895560db3de04.
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored`: (:route :glyph)
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo`: (:route :glyph)

</details>

<a id="ecma-35-invocation-ss2-invokes-g2-for-one-character"></a>

## ❔ Using character slot G2 for just one character

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 for just one character on Native xterm in an isolated X11 window, enlarged (test scored)](run.lisp.evidence/2026-11-28T174213Z-939d/1/15/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

![Using character slot G2 for just one character on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T174213Z-939d/1/16/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph-s1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G2 for just one character on Native xterm in an isolated X11 window, enlarged (test demo)](run.lisp.evidence/2026-11-28T174213Z-939d/1/16/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/15/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/15/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/15/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/16/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/16/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/16/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *scored*: The check could not run: the terminal did not draw the reference ─qq the way it did in a clean state (see the enlarged picture).
- Test *demo*: The check could not run: the terminal did not draw the reference ─qq the way it did in a clean state (see the enlarged picture).

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md)

<sub>`ecma-35/invocation/ss2-invokes-g2-for-one-character` · status draft · tests `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored` ❔, `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T174213Z-939d`, whole run, recorded 2026-11-28T17:42:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f46bfa3dc83745c552bdc3386078865628dc54eee85df561853895560db3de04.
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored`: (:route :glyph)
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo`: (:route :glyph)

</details>

<a id="ecma-35-invocation-ls3-invokes-g3-until-shift-in"></a>

## ✅ Using character slot G3 until switching back

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 until switching back on Native xterm in an isolated X11 window, enlarged (test scored)](run.lisp.evidence/2026-11-28T174213Z-939d/1/17/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Using character slot G3 until switching back on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T174213Z-939d/1/18/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph-s1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G3 until switching back on Native xterm in an isolated X11 window, enlarged (test demo)](run.lisp.evidence/2026-11-28T174213Z-939d/1/18/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test scored: before the test <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/17/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/17/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/17/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/18/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/18/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/18/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *scored*: The cells the test wrote look exactly like this terminal's own ──q, pixel for pixel, and not like its qqq or its ───. The ──q was also checked against the pinned font.
- Test *demo*: The cells the test wrote look exactly like this terminal's own ──q, pixel for pixel, and not like its qqq or its ───. The ──q was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls3-invokes-g3-until-shift-in` · status draft · tests `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored` ✅, `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T174213Z-939d`, whole run, recorded 2026-11-28T17:42:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f46bfa3dc83745c552bdc3386078865628dc54eee85df561853895560db3de04.
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored`: (:route :glyph)
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo`: (:route :glyph)

</details>

<a id="ecma-35-invocation-ss3-invokes-g3-for-one-character"></a>

## ✅ Using character slot G3 for just one character

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 for just one character on Native xterm in an isolated X11 window, enlarged (test scored)](run.lisp.evidence/2026-11-28T174213Z-939d/1/19/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Using character slot G3 for just one character on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T174213Z-939d/1/20/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph-s1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G3 for just one character on Native xterm in an isolated X11 window, enlarged (test demo)](run.lisp.evidence/2026-11-28T174213Z-939d/1/20/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test scored: before the test <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/19/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/19/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/19/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/20/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/20/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T174213Z-939d/1/20/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *scored*: The cells the test wrote look exactly like this terminal's own ─qq, pixel for pixel, and not like its qqq or its ─── or its ──q. The ─qq was also checked against the pinned font.
- Test *demo*: The cells the test wrote look exactly like this terminal's own ─qq, pixel for pixel, and not like its qqq or its ─── or its ──q. The ─qq was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md)

<sub>`ecma-35/invocation/ss3-invokes-g3-for-one-character` · status draft · tests `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored` ✅, `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T174213Z-939d`, whole run, recorded 2026-11-28T17:42:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f46bfa3dc83745c552bdc3386078865628dc54eee85df561853895560db3de04.
- Note from test `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored`: (:route :glyph)
- Note from test `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo`: (:route :glyph)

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
| xterm | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm | — (2/2, n<10) | 50% (2/4) | 4 | 2 | 0 | 0 | 0 | 2 | 0 | 0 |
| xterm (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-35 (own) | — (2/2, n<10) | 50% (2/4) | 4 | 2 | 0 | 0 | 0 | 2 | 0 | 0 |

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

- Run `2026-11-28T174213Z-939d`, whole run, recorded 2026-11-28T17:42:13Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f46bfa3dc83745c552bdc3386078865628dc54eee85df561853895560db3de04.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- For character-set checks, ttest compares the cells the test wrote with this terminal's own reference characters in the same screenshot. Only decisive comparisons that agree with the pinned font are scored.

<sub>Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.</sub>
