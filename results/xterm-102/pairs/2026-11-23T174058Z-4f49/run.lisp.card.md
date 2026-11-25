# How xterm acting as a VT102 did against DEC VT100 (strict; AVO optional)

xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT102 (decTerminalID 102), in an 80×24 window.

This run recorded outcomes for 8 behaviours: 7 pass, 1 unobservable.

<sub>ttest scorecard · terminal `xterm-102` 412 · standard `dec-vt100`</sub>

Scope: declared claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass | [Switching the main character set](#ecma-35-designation-scs-into-g0-takes-effect-at-once) | A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. |
| ✅ pass | [Loading the second character set does not switch to it](#ecma-35-designation-scs-into-g1-waits-for-shift-out) | The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. |
| ✅ pass | [Flipping between the two character sets](#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. |
| ✅ pass | [Switching sets does not forget what was loaded](#ecma-35-designation-designation-survives-locking-shifts) | Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. |
| ✅ pass | [Drawing boxes with the line-drawing characters](#dec-vt100-charset-special-graphics-draws-lines) | DEC terminals have a line-drawing character set. |
| ❔ unobservable | [The British character set shows a pound sign for #](#dec-vt100-charset-scs-uk-set-shows-pound) | The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. |
| ✅ pass | [Saving and restoring the character set](#dec-vt100-cursor-decsc-saves-character-set) | The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. |

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/4/captures/ecma-48-reports-cpr-reply--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T174058Z-4f49`, whole run, recorded 2026-11-23T17:40:58Z.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9903a6fe422b09367536496bc3ab26b87272c7cf`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b0babbe8219c152813684cffed2ad5096345490d4564a5536f2f3c80573b362d.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-scs-into-g0-takes-effect-at-once"></a>

## ✅ Switching the main character set

A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. A program can put a different set into G0, such as the DEC line-drawing set, and the very next characters it sends are shown from that set; putting ASCII back returns to ordinary letters.

**What you should see:** Row 6 shows a horizontal line of line-drawing segments followed by the word ascii in ordinary letters: the line was written as the letter q after the line-drawing set was put into G0, and ascii after ASCII was put back. When the switch is ignored, row 6 reads qqqqqqqqqqascii; when it is not undone, the word ascii is garbled into line pieces.

![Switching the main character set on xterm acting as a VT102 (test designate-special-graphics)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/13/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph-s0.png)

![Switching the main character set on xterm acting as a VT102 (test designate-special-graphics)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/13/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph-s1.png)

![Switching the main character set on xterm acting as a VT102 (test designate-special-graphics)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/13/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph-s2.png)

![Switching the main character set on xterm acting as a VT102 (test designate-special-graphics)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/13/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph.png)

![Switching the main character set on xterm acting as a VT102 (test designate-ascii-again)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/14/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph-s0.png)

![Switching the main character set on xterm acting as a VT102 (test designate-ascii-again)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/14/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph-s1.png)

![Switching the main character set on xterm acting as a VT102 (test designate-ascii-again)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/14/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph-s2.png)

![Switching the main character set on xterm acting as a VT102 (test designate-ascii-again)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/14/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph.png)

![Switching the main character set on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/15/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--demo.png)

The test drew the same picture as this terminal's expected character, pixel for pixel. The expected picture was checked against the pinned font.

The test drew the same picture as this terminal's expected character, pixel for pixel. The expected picture was checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md)

<sub>`ecma-35/designation/scs-into-g0-takes-effect-at-once` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T174058Z-4f49`, whole run, recorded 2026-11-23T17:40:58Z.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9903a6fe422b09367536496bc3ab26b87272c7cf`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b0babbe8219c152813684cffed2ad5096345490d4564a5536f2f3c80573b362d.
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics`: (:route :glyph)
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again`: (:route :glyph)
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-scs-into-g1-waits-for-shift-out"></a>

## ✅ Loading the second character set does not switch to it

The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. Loading it changes nothing on its own; the terminal switches to it only when the program sends the "shift out" control. Programs load G1 once at start-up and then flip between the two sets cheaply.

**What you should see:** Row 6 reads qqqqqqqqqq in ordinary letters: the line-drawing set was loaded into G1 just before, but no shift was sent. Row 8 shows a horizontal line: the same q's written after the shift-out control. When loading G1 switches sets immediately, row 6 is a line too; when shift-out is ignored, row 8 shows q's.

![Loading the second character set does not switch to it on xterm acting as a VT102 (test no-effect-before-so)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/16/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph-s0.png)

![Loading the second character set does not switch to it on xterm acting as a VT102 (test no-effect-before-so)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/16/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph-s1.png)

![Loading the second character set does not switch to it on xterm acting as a VT102 (test no-effect-before-so)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/16/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph-s2.png)

![Loading the second character set does not switch to it on xterm acting as a VT102 (test no-effect-before-so)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/16/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph.png)

![Loading the second character set does not switch to it on xterm acting as a VT102 (test effect-after-so)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/17/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph-s0.png)

![Loading the second character set does not switch to it on xterm acting as a VT102 (test effect-after-so)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/17/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph-s1.png)

![Loading the second character set does not switch to it on xterm acting as a VT102 (test effect-after-so)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/17/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph-s2.png)

![Loading the second character set does not switch to it on xterm acting as a VT102 (test effect-after-so)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/17/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph.png)

![Loading the second character set does not switch to it on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/18/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--demo.png)

The test drew the same picture as this terminal's expected character, pixel for pixel. The expected picture was checked against the pinned font.

The test drew the same picture as this terminal's expected character, pixel for pixel. The expected picture was checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md)

<sub>`ecma-35/designation/scs-into-g1-waits-for-shift-out` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so` ✅, `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so` ✅, `ecma-35/designation/scs-into-g1-waits-for-shift-out#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T174058Z-4f49`, whole run, recorded 2026-11-23T17:40:58Z.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9903a6fe422b09367536496bc3ab26b87272c7cf`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b0babbe8219c152813684cffed2ad5096345490d4564a5536f2f3c80573b362d.
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so`: (:route :glyph)
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so`: (:route :glyph)
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-locking-shifts-invoke-g0-and-g1"></a>

## ✅ Flipping between the two character sets

With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. The switch stays in effect for every following character, so a program can draw a whole frame and then return to text with two single-byte controls.

**What you should see:** Row 6 alternates: a short line, the word text, another short line, the word text. Each line was written as q's after shift-out and each word after shift-in, with line drawing in G1 and ASCII in G0. When the shifts are ignored, the row reads qqqqtextqqqqtext; when shift-in does not switch back, the words are garbled into line pieces.

![Flipping between the two character sets on xterm acting as a VT102 (test so-then-si)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/19/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph-s0.png)

![Flipping between the two character sets on xterm acting as a VT102 (test so-then-si)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/19/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph-s1.png)

![Flipping between the two character sets on xterm acting as a VT102 (test so-then-si)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/19/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph-s2.png)

![Flipping between the two character sets on xterm acting as a VT102 (test so-then-si)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/19/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph.png)

![Flipping between the two character sets on xterm acting as a VT102 (test shift-lasts)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/20/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph-s0.png)

![Flipping between the two character sets on xterm acting as a VT102 (test shift-lasts)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/20/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph-s1.png)

![Flipping between the two character sets on xterm acting as a VT102 (test shift-lasts)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/20/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph-s2.png)

![Flipping between the two character sets on xterm acting as a VT102 (test shift-lasts)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/20/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph.png)

![Flipping between the two character sets on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/21/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--demo.png)

The test drew the same picture as this terminal's expected character, pixel for pixel. The expected picture was checked against the pinned font.

The test drew the same picture as this terminal's expected character, pixel for pixel. The expected picture was checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md)

<sub>`ecma-35/designation/locking-shifts-invoke-g0-and-g1` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T174058Z-4f49`, whole run, recorded 2026-11-23T17:40:58Z.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9903a6fe422b09367536496bc3ab26b87272c7cf`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b0babbe8219c152813684cffed2ad5096345490d4564a5536f2f3c80573b362d.
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si`: (:route :glyph)
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts`: (:route :glyph)
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-designation-survives-locking-shifts"></a>

## ✅ Switching sets does not forget what was loaded

Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. Programs load the set once and rely on it staying loaded.

**What you should see:** Rows 6, 7 and 8 each show a short horizontal line: each was written as q's after a shift-out, with shift-ins and shift-outs in between but the line-drawing set loaded into G1 only once, before row 6. Row 10 reads qqqq in ordinary letters: ASCII was loaded into G1 before it. When a shift forgets the loaded set, rows 7 and 8 show q's.

![Switching sets does not forget what was loaded on xterm acting as a VT102 (test after-several-shifts)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/22/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph-s0.png)

![Switching sets does not forget what was loaded on xterm acting as a VT102 (test after-several-shifts)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/22/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph-s1.png)

![Switching sets does not forget what was loaded on xterm acting as a VT102 (test after-several-shifts)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/22/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph-s2.png)

![Switching sets does not forget what was loaded on xterm acting as a VT102 (test after-several-shifts)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/22/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph.png)

![Switching sets does not forget what was loaded on xterm acting as a VT102 (test until-redesignated)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/23/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph-s0.png)

![Switching sets does not forget what was loaded on xterm acting as a VT102 (test until-redesignated)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/23/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph-s1.png)

![Switching sets does not forget what was loaded on xterm acting as a VT102 (test until-redesignated)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/23/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph-s2.png)

![Switching sets does not forget what was loaded on xterm acting as a VT102 (test until-redesignated)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/23/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph.png)

![Switching sets does not forget what was loaded on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/24/captures/ecma-35-designation-designation-survives-locking-shifts--demo.png)

The test drew the same picture as this terminal's expected character, pixel for pixel. The expected picture was checked against the pinned font.

The test drew the same picture as this terminal's expected character, pixel for pixel. The expected picture was checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/designation-survives-locking-shifts/README.md)

<sub>`ecma-35/designation/designation-survives-locking-shifts` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts` ✅, `ecma-35/designation/designation-survives-locking-shifts#until-redesignated` ✅, `ecma-35/designation/designation-survives-locking-shifts#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T174058Z-4f49`, whole run, recorded 2026-11-23T17:40:58Z.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9903a6fe422b09367536496bc3ab26b87272c7cf`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b0babbe8219c152813684cffed2ad5096345490d4564a5536f2f3c80573b362d.
- Note from test `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts`: (:route :glyph)
- Note from test `ecma-35/designation/designation-survives-locking-shifts#until-redesignated`: (:route :glyph)
- Note from test `ecma-35/designation/designation-survives-locking-shifts#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-charset-special-graphics-draws-lines"></a>

## ✅ Drawing boxes with the line-drawing characters

DEC terminals have a line-drawing character set. After switching to it, some lowercase letters appear as pieces of lines and corners, which programs use to draw boxes, menus and tables. A terminal that gets the mapping wrong draws broken frames or plain letters.

**What you should see:** A closed rectangular frame with a vertical divider down its middle and a crossing where a horizontal divider meets it, drawn with continuous lines and corners. Below it, the eleven letters j k l m n q t u v w x are each followed by the piece they stand for. When the set is not supported, the frame shows as plain letters such as lqqqk and x.

![Drawing boxes with the line-drawing characters on xterm acting as a VT102 (test line-pieces)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s0.png)

![Drawing boxes with the line-drawing characters on xterm acting as a VT102 (test line-pieces)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s1.png)

![Drawing boxes with the line-drawing characters on xterm acting as a VT102 (test line-pieces)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s2.png)

![Drawing boxes with the line-drawing characters on xterm acting as a VT102 (test line-pieces)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph.png)

![Drawing boxes with the line-drawing characters on xterm acting as a VT102 (test ascii-unaffected)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s0.png)

![Drawing boxes with the line-drawing characters on xterm acting as a VT102 (test ascii-unaffected)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s1.png)

![Drawing boxes with the line-drawing characters on xterm acting as a VT102 (test ascii-unaffected)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s2.png)

![Drawing boxes with the line-drawing characters on xterm acting as a VT102 (test ascii-unaffected)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph.png)

![Drawing boxes with the line-drawing characters on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/7/captures/dec-vt100-charset-special-graphics-draws-lines--demo.png)

The test drew the same picture as this terminal's expected character, pixel for pixel. The expected picture was checked against the pinned font.

The test drew the same picture as this terminal's expected character, pixel for pixel. The expected picture was checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/charset/special-graphics-draws-lines/README.md)

<sub>`dec-vt100/charset/special-graphics-draws-lines` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/charset/special-graphics-draws-lines#line-pieces` ✅, `dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected` ✅, `dec-vt100/charset/special-graphics-draws-lines#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T174058Z-4f49`, whole run, recorded 2026-11-23T17:40:58Z.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9903a6fe422b09367536496bc3ab26b87272c7cf`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b0babbe8219c152813684cffed2ad5096345490d4564a5536f2f3c80573b362d.
- Note from test `dec-vt100/charset/special-graphics-draws-lines#line-pieces`: (:route :glyph)
- Note from test `dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected`: (:route :glyph)
- Note from test `dec-vt100/charset/special-graphics-draws-lines#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-charset-scs-uk-set-shows-pound"></a>

## ❔ The British character set shows a pound sign for #

The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. British users and programs written for them select it so that prices come out right.

**What you should see:** Row 6 reads "Price: £5" followed by "(ABC unchanged)": the line was written with the British set selected, using # for the pound sign. When the set is not supported, it reads "Price: #5".

![The British character set shows a pound sign for # on xterm acting as a VT102 (test pound)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/8/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s0.png)

![The British character set shows a pound sign for # on xterm acting as a VT102 (test pound)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/8/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s1.png)

![The British character set shows a pound sign for # on xterm acting as a VT102 (test pound)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/8/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s2.png)

![The British character set shows a pound sign for # on xterm acting as a VT102 (test pound)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/8/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph.png)

![The British character set shows a pound sign for # on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/9/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *pound*: the terminal could not report the setting this test checks
- Test *demo*: the test could not read the screen to check this

The test's picture matches none of this terminal's candidate pictures; it needs a look.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/charset/scs-uk-set-shows-pound/README.md)

<sub>`dec-vt100/charset/scs-uk-set-shows-pound` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/charset/scs-uk-set-shows-pound#pound` ❔, `dec-vt100/charset/scs-uk-set-shows-pound#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T174058Z-4f49`, whole run, recorded 2026-11-23T17:40:58Z.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9903a6fe422b09367536496bc3ab26b87272c7cf`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b0babbe8219c152813684cffed2ad5096345490d4564a5536f2f3c80573b362d.
- Note from test `dec-vt100/charset/scs-uk-set-shows-pound#pound`: (:route :glyph)
- Note from test `dec-vt100/charset/scs-uk-set-shows-pound#demo`: no route: needs one of :grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-character-set"></a>

## ✅ Saving and restoring the character set

The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. A program can switch to plain letters to write a label and return to drawing lines just by restoring.

**What you should see:** Row 6 ends in a horizontal line of four line-drawing segments (────) and row 8 ends in the four letters qqqq. The line was written after restoring a cursor saved while the line-drawing set was selected (plain letters were selected in between); the letters after restoring a cursor saved with plain letters selected. When the set is not restored, row 6 shows qqqq, or row 8 shows a line.

![Saving and restoring the character set on xterm acting as a VT102 (test restores-line-drawing)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/10/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s0.png)

![Saving and restoring the character set on xterm acting as a VT102 (test restores-line-drawing)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/10/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s1.png)

![Saving and restoring the character set on xterm acting as a VT102 (test restores-line-drawing)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/10/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s2.png)

![Saving and restoring the character set on xterm acting as a VT102 (test restores-line-drawing)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/10/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph.png)

![Saving and restoring the character set on xterm acting as a VT102 (test restores-ascii)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/11/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s0.png)

![Saving and restoring the character set on xterm acting as a VT102 (test restores-ascii)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/11/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s1.png)

![Saving and restoring the character set on xterm acting as a VT102 (test restores-ascii)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/11/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s2.png)

![Saving and restoring the character set on xterm acting as a VT102 (test restores-ascii)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/11/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph.png)

![Saving and restoring the character set on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-11-23T174058Z-4f49/1/12/captures/dec-vt100-cursor-decsc-saves-character-set--demo.png)

The test drew the same picture as this terminal's expected character, pixel for pixel. The expected picture was checked against the pinned font.

The test drew the same picture as this terminal's expected character, pixel for pixel. The expected picture was checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-character-set/README.md)

<sub>`dec-vt100/cursor/decsc-saves-character-set` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing` ✅, `dec-vt100/cursor/decsc-saves-character-set#restores-ascii` ✅, `dec-vt100/cursor/decsc-saves-character-set#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T174058Z-4f49`, whole run, recorded 2026-11-23T17:40:58Z.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9903a6fe422b09367536496bc3ab26b87272c7cf`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b0babbe8219c152813684cffed2ad5096345490d4564a5536f2f3c80573b362d.
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing`: (:route :glyph)
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-ascii`: (:route :glyph)
- Note from test `dec-vt100/cursor/decsc-saves-character-set#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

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
| dec-vt100 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Probe

| | |
|---|---|
| device attributes (DA1) | `?6c` |
| secondary device attributes (DA2) | `>0;412;0c` |
| version (XTVERSION) | `XTerm(412)` |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level claimed on the wire | Level 1 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:answered` |
| cursor and tab-stop report (DECRQPSR) | `:unanswered` |
| xterm policy (OSC 60/61) | `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))` |
| screen checksum (DECRQCRA) | `:unanswered` |

<details><summary>About this capture</summary>

- Run `2026-11-23T174058Z-4f49`, whole run, recorded 2026-11-23T17:40:58Z.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9903a6fe422b09367536496bc3ab26b87272c7cf`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b0babbe8219c152813684cffed2ad5096345490d4564a5536f2f3c80573b362d.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
