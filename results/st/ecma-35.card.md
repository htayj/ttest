# How st in an isolated X11 window did against ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)

st running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results counted 4 behaviours: 4 unobservable. 4 more were measured only in part and are not counted. Of the unobservable ones: 4 not checked yet.

<sub>Verification of the rules themselves: 4 awaiting re-verification; 4 draft.</sub>

<sub>ttest scorecard · terminal `st` 0.9.3 · standard `ecma-35`</sub>

Scope: declared claim.

This card covers 4 of the 8 behaviours in [ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)](../../library/README.md#ecma-35). 4 more were measured only in part and are not counted.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Switching the main character set](#ecma-35-designation-scs-into-g0-takes-effect-at-once) | A terminal has a few slots for character sets, and the one in use for ordinary text is called G0.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Loading the second character set does not switch to it](#ecma-35-designation-scs-into-g1-waits-for-shift-out) | The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Flipping between the two character sets](#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Switching sets does not forget what was loaded](#ecma-35-designation-designation-survives-locking-shifts) | Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Using character slot G2 until switching back](#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Using character slot G2 for just one character](#ecma-35-invocation-ss2-invokes-g2-for-one-character) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Using character slot G3 until switching back](#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Using character slot G3 for just one character](#ecma-35-invocation-ss3-invokes-g3-for-one-character) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0.<br>*The test could not read the screen to check this.* |

<a id="ecma-35-designation-scs-into-g0-takes-effect-at-once"></a>

## ❔ Switching the main character set

A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. A program can put a different set into G0, such as the DEC line-drawing set, and the very next characters it sends are shown from that set; putting ASCII back returns to ordinary letters.

**What you should see:** Row 6 shows a horizontal line of line-drawing segments followed by the word ascii in ordinary letters: the line was written as the letter q after the line-drawing set was put into G0, and ascii after ASCII was put back. When the switch is ignored, row 6 reads qqqqqqqqqqascii; when it is not undone, the word ascii is garbled into line pieces.

*No screenshot was captured for this behaviour in this run.*

1 required case still lack a current result. This partial selection cannot establish a pass.

**Why this could not be scored**

- Test *designate-special-graphics*: the test could not read the screen to check this
- Test *designate-ascii-again*: the test could not read the screen to check this

[Compare with the original](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md)

<sub>`ecma-35/designation/scs-into-g0-takes-effect-at-once` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics` ❔, `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T021822Z-f55b`, primary cold run of a paired acquisition, recorded 2026-12-20T02:18:22Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment dc6bb870e0a682fdda1eaa73943cd964903d3e7d5d269bf30c1139c59057f776.
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics`: Readback: screen grid read through the screen print route; screen print refused: this terminal's print drops combining characters without a trace, and this case wrote characters beyond ASCII; Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again`: Readback: screen grid read through the screen print route; screen print refused: this terminal's print drops combining characters without a trace, and this case wrote characters beyond ASCII; Readback: screen grid read through the screen print route; Readback: printed screen contents

</details>

<a id="ecma-35-designation-scs-into-g1-waits-for-shift-out"></a>

## ❔ Loading the second character set does not switch to it

The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. Loading it changes nothing on its own; the terminal switches to it only when the program sends the "shift out" control. Programs load G1 once at start-up and then flip between the two sets cheaply.

**What you should see:** Row 6 reads qqqqqqqqqq in ordinary letters: the line-drawing set was loaded into G1 just before, but no shift was sent. Row 8 shows a horizontal line: the same q's written after the shift-out control. When loading G1 switches sets immediately, row 6 is a line too; when shift-out is ignored, row 8 shows q's.

*No screenshot was captured for this behaviour in this run.*

1 required case still lack a current result. This partial selection cannot establish a pass.

**Why this could not be scored**

- Test *no-effect-before-so*: the test could not read the screen to check this
- Test *effect-after-so*: the test could not read the screen to check this

[Compare with the original](../../library/ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md)

<sub>`ecma-35/designation/scs-into-g1-waits-for-shift-out` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so` ❔, `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T021822Z-f55b`, primary cold run of a paired acquisition, recorded 2026-12-20T02:18:22Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment dc6bb870e0a682fdda1eaa73943cd964903d3e7d5d269bf30c1139c59057f776.
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so`: Readback: screen grid read through the screen print route; screen print refused: this terminal's print drops combining characters without a trace, and this case wrote characters beyond ASCII; Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so`: Readback: screen grid read through the screen print route; screen print refused: this terminal's print drops combining characters without a trace, and this case wrote characters beyond ASCII; Readback: screen grid read through the screen print route; Readback: printed screen contents

</details>

<a id="ecma-35-designation-locking-shifts-invoke-g0-and-g1"></a>

## ❔ Flipping between the two character sets

With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. The switch stays in effect for every following character, so a program can draw a whole frame and then return to text with two single-byte controls.

**What you should see:** Row 6 alternates: a short line, the word text, another short line, the word text. Each line was written as q's after shift-out and each word after shift-in, with line drawing in G1 and ASCII in G0. When the shifts are ignored, the row reads qqqqtextqqqqtext; when shift-in does not switch back, the words are garbled into line pieces.

*No screenshot was captured for this behaviour in this run.*

1 required case still lack a current result. This partial selection cannot establish a pass.

**Why this could not be scored**

- Test *so-then-si*: the test could not read the screen to check this
- Test *shift-lasts*: the test could not read the screen to check this

[Compare with the original](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md)

<sub>`ecma-35/designation/locking-shifts-invoke-g0-and-g1` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si` ❔, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T021822Z-f55b`, primary cold run of a paired acquisition, recorded 2026-12-20T02:18:22Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment dc6bb870e0a682fdda1eaa73943cd964903d3e7d5d269bf30c1139c59057f776.
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si`: Readback: screen grid read through the screen print route; screen print refused: this terminal's print drops combining characters without a trace, and this case wrote characters beyond ASCII; Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts`: Readback: screen grid read through the screen print route; screen print refused: this terminal's print drops combining characters without a trace, and this case wrote characters beyond ASCII; Readback: screen grid read through the screen print route; Readback: printed screen contents

</details>

<a id="ecma-35-designation-designation-survives-locking-shifts"></a>

## ❔ Switching sets does not forget what was loaded

Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. Programs load the set once and rely on it staying loaded.

**What you should see:** Rows 6, 7 and 8 each show a short horizontal line: each was written as q's after a shift-out, with shift-ins and shift-outs in between but the line-drawing set loaded into G1 only once, before row 6. Row 10 reads qqqq in ordinary letters: ASCII was loaded into G1 before it. When a shift forgets the loaded set, rows 7 and 8 show q's.

*No screenshot was captured for this behaviour in this run.*

1 required case still lack a current result. This partial selection cannot establish a pass.

**Why this could not be scored**

- Test *after-several-shifts*: the test could not read the screen to check this
- Test *until-redesignated*: the test could not read the screen to check this

[Compare with the original](../../library/ecma-35/designation/designation-survives-locking-shifts/README.md)

<sub>`ecma-35/designation/designation-survives-locking-shifts` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts` ❔, `ecma-35/designation/designation-survives-locking-shifts#until-redesignated` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T021822Z-f55b`, primary cold run of a paired acquisition, recorded 2026-12-20T02:18:22Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment dc6bb870e0a682fdda1eaa73943cd964903d3e7d5d269bf30c1139c59057f776.
- Note from test `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts`: Readback: screen grid read through the screen print route; screen print refused: this terminal's print drops combining characters without a trace, and this case wrote characters beyond ASCII; Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-35/designation/designation-survives-locking-shifts#until-redesignated`: Readback: screen grid read through the screen print route; screen print refused: this terminal's print drops combining characters without a trace, and this case wrote characters beyond ASCII; Readback: screen grid read through the screen print route; Readback: printed screen contents

</details>

<a id="ecma-35-invocation-ls2-invokes-g2-until-shift-in"></a>

## ❔ Using character slot G2 until switching back

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 until switching back on st in an isolated X11 window (test demo)](../media/fd/fd86c79b0029ad7fb39fe9603857c1ec2cba55213d3225377c640a1832d5de26.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not read the screen to check this
- Test *demo*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls2-invokes-g2-until-shift-in` · status draft · tests `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored` ❔, `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T021822Z-f55b`, primary cold run of a paired acquisition, recorded 2026-12-20T02:18:22Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment dc6bb870e0a682fdda1eaa73943cd964903d3e7d5d269bf30c1139c59057f776.
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored`: Readback: screen grid read through the screen print route; screen print refused: this terminal's print drops combining characters without a trace, and this case wrote characters beyond ASCII; Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo`: Readback: screen grid read through the screen print route; screen print refused: this terminal's print drops combining characters without a trace, and this case wrote characters beyond ASCII; Readback: screen grid read through the screen print route; Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ss2-invokes-g2-for-one-character"></a>

## ❔ Using character slot G2 for just one character

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 for just one character on st in an isolated X11 window (test demo)](../media/d0/d0784b26797a2df1da95581072cbc7bf2a2954dfb4c6b0aba3c6eea4237cc5a7.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not read the screen to check this
- Test *demo*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md)

<sub>`ecma-35/invocation/ss2-invokes-g2-for-one-character` · status draft · tests `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored` ❔, `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T021822Z-f55b`, primary cold run of a paired acquisition, recorded 2026-12-20T02:18:22Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment dc6bb870e0a682fdda1eaa73943cd964903d3e7d5d269bf30c1139c59057f776.
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored`: Readback: screen grid read through the screen print route; screen print refused: this terminal's print drops combining characters without a trace, and this case wrote characters beyond ASCII; Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo`: Readback: screen grid read through the screen print route; screen print refused: this terminal's print drops combining characters without a trace, and this case wrote characters beyond ASCII; Readback: screen grid read through the screen print route; Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ls3-invokes-g3-until-shift-in"></a>

## ❔ Using character slot G3 until switching back

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 until switching back on st in an isolated X11 window (test demo)](../media/94/94a5c2b09c8c7de171c3912475fca86af93451fb87f97bf5ecfd74dfd35081af.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not read the screen to check this
- Test *demo*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls3-invokes-g3-until-shift-in` · status draft · tests `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored` ❔, `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T021822Z-f55b`, primary cold run of a paired acquisition, recorded 2026-12-20T02:18:22Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment dc6bb870e0a682fdda1eaa73943cd964903d3e7d5d269bf30c1139c59057f776.
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored`: Readback: screen grid read through the screen print route; screen print refused: this terminal's print drops combining characters without a trace, and this case wrote characters beyond ASCII; Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo`: Readback: screen grid read through the screen print route; screen print refused: this terminal's print drops combining characters without a trace, and this case wrote characters beyond ASCII; Readback: screen grid read through the screen print route; Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ss3-invokes-g3-for-one-character"></a>

## ❔ Using character slot G3 for just one character

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 for just one character on st in an isolated X11 window (test demo)](../media/cb/cba16b4668c5f35fd6acc283b68b944bc574cb95ef8a82dd08a4495f6eb3243e.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not read the screen to check this
- Test *demo*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md)

<sub>`ecma-35/invocation/ss3-invokes-g3-for-one-character` · status draft · tests `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored` ❔, `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T021822Z-f55b`, primary cold run of a paired acquisition, recorded 2026-12-20T02:18:22Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment dc6bb870e0a682fdda1eaa73943cd964903d3e7d5d269bf30c1139c59057f776.
- Note from test `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored`: Readback: screen grid read through the screen print route; screen print refused: this terminal's print drops combining characters without a trace, and this case wrote characters beyond ASCII; Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo`: Readback: screen grid read through the screen print route; screen print refused: this terminal's print drops combining characters without a trace, and this case wrote characters beyond ASCII; Readback: screen grid read through the screen print route; Readback: printed screen contents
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
| ecma-35 | — | 0% (0/4) | 4 | 0 | 0 | 0 | 0 | 4 | 0 | 0 |
| ecma-35 (own) | — | 0% (0/4) | 4 | 0 | 0 | 0 | 0 | 4 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| ecma-35 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-35 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-20T021822Z-f55b`: primary cold run of a paired acquisition · no level limit · 8 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :text :attributes nil :rows 24 :dumps ("c573d73f0c30b96dba7a825b403265d7ffb2aeff68b365e47bd53aba10c8a8f7" "d6b1220615917165143db37782fc203ba60bc2c376d685b5f0be615f2bed0e02"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.

</details>
