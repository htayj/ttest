# How xterm acting as a VT102 did against ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)

xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT102 (decTerminalID 102), in an 80×24 window.

This run recorded outcomes for 4 behaviours: 4 pass.

<sub>ttest scorecard · terminal `xterm-102` 412 · standard `ecma-35`</sub>

Scope: declared claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Switching the main character set](#ecma-35-designation-scs-into-g0-takes-effect-at-once) | A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. |
| ✅ pass | [Loading the second character set does not switch to it](#ecma-35-designation-scs-into-g1-waits-for-shift-out) | The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. |
| ✅ pass | [Flipping between the two character sets](#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. |
| ✅ pass | [Switching sets does not forget what was loaded](#ecma-35-designation-designation-survives-locking-shifts) | Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. |

<a id="ecma-35-designation-scs-into-g0-takes-effect-at-once"></a>

## ✅ Switching the main character set

A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. A program can put a different set into G0, such as the DEC line-drawing set, and the very next characters it sends are shown from that set; putting ASCII back returns to ordinary letters.

**What you should see:** Row 6 shows a horizontal line of line-drawing segments followed by the word ascii in ordinary letters: the line was written as the letter q after the line-drawing set was put into G0, and ascii after ASCII was put back. When the switch is ignored, row 6 reads qqqqqqqqqqascii; when it is not undone, the word ascii is garbled into line pieces.

![Switching the main character set on xterm acting as a VT102 (test designate-special-graphics)](run.lisp.evidence/2026-11-23T174714Z-2580/1/1/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph-s0.png)

![Switching the main character set on xterm acting as a VT102 (test designate-special-graphics)](run.lisp.evidence/2026-11-23T174714Z-2580/1/1/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph-s1.png)

![Switching the main character set on xterm acting as a VT102 (test designate-special-graphics)](run.lisp.evidence/2026-11-23T174714Z-2580/1/1/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph-s2.png)

![Switching the main character set on xterm acting as a VT102 (test designate-special-graphics)](run.lisp.evidence/2026-11-23T174714Z-2580/1/1/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph.png)

![Switching the main character set on xterm acting as a VT102 (test designate-ascii-again)](run.lisp.evidence/2026-11-23T174714Z-2580/1/2/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph-s0.png)

![Switching the main character set on xterm acting as a VT102 (test designate-ascii-again)](run.lisp.evidence/2026-11-23T174714Z-2580/1/2/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph-s1.png)

![Switching the main character set on xterm acting as a VT102 (test designate-ascii-again)](run.lisp.evidence/2026-11-23T174714Z-2580/1/2/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph-s2.png)

![Switching the main character set on xterm acting as a VT102 (test designate-ascii-again)](run.lisp.evidence/2026-11-23T174714Z-2580/1/2/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph.png)

![Switching the main character set on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-11-23T174714Z-2580/1/3/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--demo.png)

The test drew the same picture as this terminal's expected character, pixel for pixel. The expected picture was checked against the pinned font.

The test drew the same picture as this terminal's expected character, pixel for pixel. The expected picture was checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md)

<sub>`ecma-35/designation/scs-into-g0-takes-effect-at-once` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T174714Z-2580`, whole run, recorded 2026-11-23T17:47:14Z.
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

![Loading the second character set does not switch to it on xterm acting as a VT102 (test no-effect-before-so)](run.lisp.evidence/2026-11-23T174714Z-2580/1/4/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph-s0.png)

![Loading the second character set does not switch to it on xterm acting as a VT102 (test no-effect-before-so)](run.lisp.evidence/2026-11-23T174714Z-2580/1/4/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph-s1.png)

![Loading the second character set does not switch to it on xterm acting as a VT102 (test no-effect-before-so)](run.lisp.evidence/2026-11-23T174714Z-2580/1/4/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph-s2.png)

![Loading the second character set does not switch to it on xterm acting as a VT102 (test no-effect-before-so)](run.lisp.evidence/2026-11-23T174714Z-2580/1/4/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph.png)

![Loading the second character set does not switch to it on xterm acting as a VT102 (test effect-after-so)](run.lisp.evidence/2026-11-23T174714Z-2580/1/5/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph-s0.png)

![Loading the second character set does not switch to it on xterm acting as a VT102 (test effect-after-so)](run.lisp.evidence/2026-11-23T174714Z-2580/1/5/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph-s1.png)

![Loading the second character set does not switch to it on xterm acting as a VT102 (test effect-after-so)](run.lisp.evidence/2026-11-23T174714Z-2580/1/5/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph-s2.png)

![Loading the second character set does not switch to it on xterm acting as a VT102 (test effect-after-so)](run.lisp.evidence/2026-11-23T174714Z-2580/1/5/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph.png)

![Loading the second character set does not switch to it on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-11-23T174714Z-2580/1/6/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--demo.png)

The test drew the same picture as this terminal's expected character, pixel for pixel. The expected picture was checked against the pinned font.

The test drew the same picture as this terminal's expected character, pixel for pixel. The expected picture was checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md)

<sub>`ecma-35/designation/scs-into-g1-waits-for-shift-out` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so` ✅, `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so` ✅, `ecma-35/designation/scs-into-g1-waits-for-shift-out#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T174714Z-2580`, whole run, recorded 2026-11-23T17:47:14Z.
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

![Flipping between the two character sets on xterm acting as a VT102 (test so-then-si)](run.lisp.evidence/2026-11-23T174714Z-2580/1/7/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph-s0.png)

![Flipping between the two character sets on xterm acting as a VT102 (test so-then-si)](run.lisp.evidence/2026-11-23T174714Z-2580/1/7/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph-s1.png)

![Flipping between the two character sets on xterm acting as a VT102 (test so-then-si)](run.lisp.evidence/2026-11-23T174714Z-2580/1/7/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph-s2.png)

![Flipping between the two character sets on xterm acting as a VT102 (test so-then-si)](run.lisp.evidence/2026-11-23T174714Z-2580/1/7/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph.png)

![Flipping between the two character sets on xterm acting as a VT102 (test shift-lasts)](run.lisp.evidence/2026-11-23T174714Z-2580/1/8/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph-s0.png)

![Flipping between the two character sets on xterm acting as a VT102 (test shift-lasts)](run.lisp.evidence/2026-11-23T174714Z-2580/1/8/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph-s1.png)

![Flipping between the two character sets on xterm acting as a VT102 (test shift-lasts)](run.lisp.evidence/2026-11-23T174714Z-2580/1/8/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph-s2.png)

![Flipping between the two character sets on xterm acting as a VT102 (test shift-lasts)](run.lisp.evidence/2026-11-23T174714Z-2580/1/8/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph.png)

![Flipping between the two character sets on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-11-23T174714Z-2580/1/9/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--demo.png)

The test drew the same picture as this terminal's expected character, pixel for pixel. The expected picture was checked against the pinned font.

The test drew the same picture as this terminal's expected character, pixel for pixel. The expected picture was checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md)

<sub>`ecma-35/designation/locking-shifts-invoke-g0-and-g1` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T174714Z-2580`, whole run, recorded 2026-11-23T17:47:14Z.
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

![Switching sets does not forget what was loaded on xterm acting as a VT102 (test after-several-shifts)](run.lisp.evidence/2026-11-23T174714Z-2580/1/10/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph-s0.png)

![Switching sets does not forget what was loaded on xterm acting as a VT102 (test after-several-shifts)](run.lisp.evidence/2026-11-23T174714Z-2580/1/10/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph-s1.png)

![Switching sets does not forget what was loaded on xterm acting as a VT102 (test after-several-shifts)](run.lisp.evidence/2026-11-23T174714Z-2580/1/10/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph-s2.png)

![Switching sets does not forget what was loaded on xterm acting as a VT102 (test after-several-shifts)](run.lisp.evidence/2026-11-23T174714Z-2580/1/10/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph.png)

![Switching sets does not forget what was loaded on xterm acting as a VT102 (test until-redesignated)](run.lisp.evidence/2026-11-23T174714Z-2580/1/11/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph-s0.png)

![Switching sets does not forget what was loaded on xterm acting as a VT102 (test until-redesignated)](run.lisp.evidence/2026-11-23T174714Z-2580/1/11/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph-s1.png)

![Switching sets does not forget what was loaded on xterm acting as a VT102 (test until-redesignated)](run.lisp.evidence/2026-11-23T174714Z-2580/1/11/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph-s2.png)

![Switching sets does not forget what was loaded on xterm acting as a VT102 (test until-redesignated)](run.lisp.evidence/2026-11-23T174714Z-2580/1/11/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph.png)

![Switching sets does not forget what was loaded on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-11-23T174714Z-2580/1/12/captures/ecma-35-designation-designation-survives-locking-shifts--demo.png)

The test drew the same picture as this terminal's expected character, pixel for pixel. The expected picture was checked against the pinned font.

The test drew the same picture as this terminal's expected character, pixel for pixel. The expected picture was checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/designation-survives-locking-shifts/README.md)

<sub>`ecma-35/designation/designation-survives-locking-shifts` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts` ✅, `ecma-35/designation/designation-survives-locking-shifts#until-redesignated` ✅, `ecma-35/designation/designation-survives-locking-shifts#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T174714Z-2580`, whole run, recorded 2026-11-23T17:47:14Z.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9903a6fe422b09367536496bc3ab26b87272c7cf`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b0babbe8219c152813684cffed2ad5096345490d4564a5536f2f3c80573b362d.
- Note from test `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts`: (:route :glyph)
- Note from test `ecma-35/designation/designation-survives-locking-shifts#until-redesignated`: (:route :glyph)
- Note from test `ecma-35/designation/designation-survives-locking-shifts#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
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
| ecma-35 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-35 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| ecma-35 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-35 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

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

- Run `2026-11-23T174714Z-2580`, whole run, recorded 2026-11-23T17:47:14Z.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9903a6fe422b09367536496bc3ab26b87272c7cf`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment b0babbe8219c152813684cffed2ad5096345490d4564a5536f2f3c80573b362d.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
