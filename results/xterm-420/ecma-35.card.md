# How xterm acting as a VT420 did against ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)

xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT420 (decTerminalID 420), in an 80×24 window. It stands in for a real VT420, and it is also the reference for xterm's own features and for reading the screen back with checksums.

The newest results recorded outcomes for 8 behaviours: 8 unobservable.

<sub>ttest scorecard · terminal `xterm-420` 412 · standard `ecma-35`</sub>

Scope: declared claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❔ unobservable | [Switching the main character set](#ecma-35-designation-scs-into-g0-takes-effect-at-once) | A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. |
| ❔ unobservable | [Loading the second character set does not switch to it](#ecma-35-designation-scs-into-g1-waits-for-shift-out) | The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. |
| ❔ unobservable | [Flipping between the two character sets](#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. |
| ❔ unobservable | [Switching sets does not forget what was loaded](#ecma-35-designation-designation-survives-locking-shifts) | Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. |
| ❔ unobservable | [Using character slot G2 until switching back](#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0. |
| ❔ unobservable | [Using character slot G2 for just one character](#ecma-35-invocation-ss2-invokes-g2-for-one-character) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0. |
| ❔ unobservable | [Using character slot G3 until switching back](#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0. |
| ❔ unobservable | [Using character slot G3 for just one character](#ecma-35-invocation-ss3-invokes-g3-for-one-character) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0. |

<a id="ecma-35-designation-scs-into-g0-takes-effect-at-once"></a>

## ❔ Switching the main character set

A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. A program can put a different set into G0, such as the DEC line-drawing set, and the very next characters it sends are shown from that set; putting ASCII back returns to ordinary letters.

**What you should see:** Row 6 shows a horizontal line of line-drawing segments followed by the word ascii in ordinary letters: the line was written as the letter q after the line-drawing set was put into G0, and ascii after ASCII was put back. When the switch is ignored, row 6 reads qqqqqqqqqqascii; when it is not undone, the word ascii is garbled into line pieces.

![Switching the main character set on xterm acting as a VT420 (test demo)](pairs/2026-11-21T123418Z-070d/run.lisp.evidence/2026-11-21T123418Z-070d/1/3/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--demo.png)

**Why this could not be scored**

- Test *designate-special-graphics*: the test could not read the screen to check this
- Test *designate-ascii-again*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md)

<sub>`ecma-35/designation/scs-into-g0-takes-effect-at-once` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics` ❔, `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again` ❔, `ecma-35/designation/scs-into-g0-takes-effect-at-once#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-21T123418Z-070d`, primary cold run of a paired acquisition, recorded 2026-11-21T12:34:18Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `067eb487f3dc1874a5051c9595c924e69669eb24`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 64edce323683a454d07f231ac81459d2c94e795753f8a1979b34a4d7386a931b.
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics`: no route: needs one of :grid
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again`: no route: needs one of :grid
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-scs-into-g1-waits-for-shift-out"></a>

## ❔ Loading the second character set does not switch to it

The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. Loading it changes nothing on its own; the terminal switches to it only when the program sends the "shift out" control. Programs load G1 once at start-up and then flip between the two sets cheaply.

**What you should see:** Row 6 reads qqqqqqqqqq in ordinary letters: the line-drawing set was loaded into G1 just before, but no shift was sent. Row 8 shows a horizontal line: the same q's written after the shift-out control. When loading G1 switches sets immediately, row 6 is a line too; when shift-out is ignored, row 8 shows q's.

![Loading the second character set does not switch to it on xterm acting as a VT420 (test demo)](pairs/2026-11-21T123418Z-070d/run.lisp.evidence/2026-11-21T123418Z-070d/1/6/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--demo.png)

**Why this could not be scored**

- Test *no-effect-before-so*: the test could not read the screen to check this
- Test *effect-after-so*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md)

<sub>`ecma-35/designation/scs-into-g1-waits-for-shift-out` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so` ❔, `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so` ❔, `ecma-35/designation/scs-into-g1-waits-for-shift-out#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-21T123418Z-070d`, primary cold run of a paired acquisition, recorded 2026-11-21T12:34:18Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `067eb487f3dc1874a5051c9595c924e69669eb24`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 64edce323683a454d07f231ac81459d2c94e795753f8a1979b34a4d7386a931b.
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so`: no route: needs one of :grid
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so`: no route: needs one of :grid
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-locking-shifts-invoke-g0-and-g1"></a>

## ❔ Flipping between the two character sets

With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. The switch stays in effect for every following character, so a program can draw a whole frame and then return to text with two single-byte controls.

**What you should see:** Row 6 alternates: a short line, the word text, another short line, the word text. Each line was written as q's after shift-out and each word after shift-in, with line drawing in G1 and ASCII in G0. When the shifts are ignored, the row reads qqqqtextqqqqtext; when shift-in does not switch back, the words are garbled into line pieces.

![Flipping between the two character sets on xterm acting as a VT420 (test demo)](pairs/2026-11-21T123418Z-070d/run.lisp.evidence/2026-11-21T123418Z-070d/1/9/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--demo.png)

**Why this could not be scored**

- Test *so-then-si*: the test could not read the screen to check this
- Test *shift-lasts*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md)

<sub>`ecma-35/designation/locking-shifts-invoke-g0-and-g1` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si` ❔, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts` ❔, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-21T123418Z-070d`, primary cold run of a paired acquisition, recorded 2026-11-21T12:34:18Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `067eb487f3dc1874a5051c9595c924e69669eb24`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 64edce323683a454d07f231ac81459d2c94e795753f8a1979b34a4d7386a931b.
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si`: no route: needs one of :grid
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts`: no route: needs one of :grid
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-designation-survives-locking-shifts"></a>

## ❔ Switching sets does not forget what was loaded

Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. Programs load the set once and rely on it staying loaded.

**What you should see:** Rows 6, 7 and 8 each show a short horizontal line: each was written as q's after a shift-out, with shift-ins and shift-outs in between but the line-drawing set loaded into G1 only once, before row 6. Row 10 reads qqqq in ordinary letters: ASCII was loaded into G1 before it. When a shift forgets the loaded set, rows 7 and 8 show q's.

![Switching sets does not forget what was loaded on xterm acting as a VT420 (test demo)](pairs/2026-11-21T123418Z-070d/run.lisp.evidence/2026-11-21T123418Z-070d/1/12/captures/ecma-35-designation-designation-survives-locking-shifts--demo.png)

**Why this could not be scored**

- Test *after-several-shifts*: the test could not read the screen to check this
- Test *until-redesignated*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/designation-survives-locking-shifts/README.md)

<sub>`ecma-35/designation/designation-survives-locking-shifts` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts` ❔, `ecma-35/designation/designation-survives-locking-shifts#until-redesignated` ❔, `ecma-35/designation/designation-survives-locking-shifts#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-21T123418Z-070d`, primary cold run of a paired acquisition, recorded 2026-11-21T12:34:18Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `067eb487f3dc1874a5051c9595c924e69669eb24`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 64edce323683a454d07f231ac81459d2c94e795753f8a1979b34a4d7386a931b.
- Note from test `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts`: no route: needs one of :grid
- Note from test `ecma-35/designation/designation-survives-locking-shifts#until-redesignated`: no route: needs one of :grid
- Note from test `ecma-35/designation/designation-survives-locking-shifts#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ls2-invokes-g2-until-shift-in"></a>

## ❔ Using character slot G2 until switching back

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 until switching back on xterm acting as a VT420 (test demo)](pairs/2026-11-21T123418Z-070d/run.lisp.evidence/2026-11-21T123418Z-070d/1/14/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not read the screen to check this
- Test *demo*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls2-invokes-g2-until-shift-in` · status draft · tests `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored` ❔, `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-21T123418Z-070d`, primary cold run of a paired acquisition, recorded 2026-11-21T12:34:18Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `067eb487f3dc1874a5051c9595c924e69669eb24`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 64edce323683a454d07f231ac81459d2c94e795753f8a1979b34a4d7386a931b.
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored`: no route: needs one of :grid
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo`: no route: needs one of :grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ss2-invokes-g2-for-one-character"></a>

## ❔ Using character slot G2 for just one character

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 for just one character on xterm acting as a VT420 (test demo)](pairs/2026-11-21T123418Z-070d/run.lisp.evidence/2026-11-21T123418Z-070d/1/16/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not read the screen to check this
- Test *demo*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md)

<sub>`ecma-35/invocation/ss2-invokes-g2-for-one-character` · status draft · tests `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored` ❔, `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-21T123418Z-070d`, primary cold run of a paired acquisition, recorded 2026-11-21T12:34:18Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `067eb487f3dc1874a5051c9595c924e69669eb24`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 64edce323683a454d07f231ac81459d2c94e795753f8a1979b34a4d7386a931b.
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored`: no route: needs one of :grid
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo`: no route: needs one of :grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ls3-invokes-g3-until-shift-in"></a>

## ❔ Using character slot G3 until switching back

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 until switching back on xterm acting as a VT420 (test demo)](pairs/2026-11-21T123418Z-070d/run.lisp.evidence/2026-11-21T123418Z-070d/1/18/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not read the screen to check this
- Test *demo*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls3-invokes-g3-until-shift-in` · status draft · tests `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored` ❔, `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-21T123418Z-070d`, primary cold run of a paired acquisition, recorded 2026-11-21T12:34:18Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `067eb487f3dc1874a5051c9595c924e69669eb24`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 64edce323683a454d07f231ac81459d2c94e795753f8a1979b34a4d7386a931b.
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored`: no route: needs one of :grid
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo`: no route: needs one of :grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ss3-invokes-g3-for-one-character"></a>

## ❔ Using character slot G3 for just one character

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 for just one character on xterm acting as a VT420 (test demo)](pairs/2026-11-21T123418Z-070d/run.lisp.evidence/2026-11-21T123418Z-070d/1/20/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not read the screen to check this
- Test *demo*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md)

<sub>`ecma-35/invocation/ss3-invokes-g3-for-one-character` · status draft · tests `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored` ❔, `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-21T123418Z-070d`, primary cold run of a paired acquisition, recorded 2026-11-21T12:34:18Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `067eb487f3dc1874a5051c9595c924e69669eb24`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 64edce323683a454d07f231ac81459d2c94e795753f8a1979b34a4d7386a931b.
- Note from test `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored`: no route: needs one of :grid
- Note from test `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo`: no route: needs one of :grid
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
| ecma-35 | — | 0% (0/4) | 4 | 0 | 0 | 0 | 0 | 4 | 0 | 0 |
| ecma-35 (own) | — | 0% (0/4) | 4 | 0 | 0 | 0 | 0 | 4 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-11-21T123418Z-070d`: primary cold run of a paired acquisition · level limit 1 · 8 behaviours
- device attributes (DA1): `?64;1;2;6;9;15;16;17;18;21;22;28;29c`
- secondary device attributes (DA2): `>41;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 4
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- level limit (--max-level): `1`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 1, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 1, which has no such report, so setting checks used other routes or were not scored.
- The terminal answers DECRQPSR, but this run was limited to DEC Level 1, which has no such report, so cursor-state and tab-stop checks used other routes or were not scored.
- The terminal answers DECRQCRA checksums, but this run was limited to DEC Level 1, which has none, so screen contents were not read back through them.
- This run was limited to what a genuine DEC Level 1 terminal can answer (--max-level 1), whatever this terminal answers beyond that.

</details>
