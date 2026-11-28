# How xterm acting as a VT102 did against ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)

xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT102 (decTerminalID 102), in an 80×24 window.

This run recorded outcomes for 4 behaviours: 2 fail, 2 unobservable.

<sub>ttest scorecard · terminal `xterm-102` 412 · standard `ecma-35`</sub>

Scope: declared claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❔ unobservable | [Using character slot G2 until switching back](#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0. |
| ❔ unobservable | [Using character slot G2 for just one character](#ecma-35-invocation-ss2-invokes-g2-for-one-character) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0. |
| ❌ fail | [Using character slot G3 until switching back](#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0. |
| ❌ fail | [Using character slot G3 for just one character](#ecma-35-invocation-ss3-invokes-g3-for-one-character) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0. |

<a id="ecma-35-invocation-ls2-invokes-g2-until-shift-in"></a>

## ❔ Using character slot G2 until switching back

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 until switching back on xterm acting as a VT102, enlarged (test scored)](run.lisp.evidence/2026-11-28T175003Z-6764/1/1/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

![Using character slot G2 until switching back on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-11-28T175003Z-6764/1/2/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph-s1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G2 until switching back on xterm acting as a VT102, enlarged (test demo)](run.lisp.evidence/2026-11-28T175003Z-6764/1/2/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="run.lisp.evidence/2026-11-28T175003Z-6764/1/1/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T175003Z-6764/1/1/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T175003Z-6764/1/1/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="run.lisp.evidence/2026-11-28T175003Z-6764/1/2/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T175003Z-6764/1/2/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T175003Z-6764/1/2/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *scored*: The check could not run: the terminal did not draw the reference ──q the way it did in a clean state (see the enlarged picture).
- Test *demo*: The check could not run: the terminal did not draw the reference ──q the way it did in a clean state (see the enlarged picture).

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls2-invokes-g2-until-shift-in` · status draft · tests `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored` ❔, `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T175003Z-6764`, whole run, recorded 2026-11-28T17:50:03Z.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 9cdac41c9db50ff03b345bc71a872c8c49f8d12524b6978699e19dbabd622a55.
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored`: (:route :glyph)
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo`: (:route :glyph)

</details>

<a id="ecma-35-invocation-ss2-invokes-g2-for-one-character"></a>

## ❔ Using character slot G2 for just one character

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 for just one character on xterm acting as a VT102, enlarged (test scored)](run.lisp.evidence/2026-11-28T175003Z-6764/1/3/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

![Using character slot G2 for just one character on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-11-28T175003Z-6764/1/4/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph-s1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G2 for just one character on xterm acting as a VT102, enlarged (test demo)](run.lisp.evidence/2026-11-28T175003Z-6764/1/4/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="run.lisp.evidence/2026-11-28T175003Z-6764/1/3/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T175003Z-6764/1/3/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T175003Z-6764/1/3/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="run.lisp.evidence/2026-11-28T175003Z-6764/1/4/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T175003Z-6764/1/4/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T175003Z-6764/1/4/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *scored*: The check could not run: the terminal did not draw the reference ─qq the way it did in a clean state (see the enlarged picture).
- Test *demo*: The check could not run: the terminal did not draw the reference ─qq the way it did in a clean state (see the enlarged picture).

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md)

<sub>`ecma-35/invocation/ss2-invokes-g2-for-one-character` · status draft · tests `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored` ❔, `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T175003Z-6764`, whole run, recorded 2026-11-28T17:50:03Z.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 9cdac41c9db50ff03b345bc71a872c8c49f8d12524b6978699e19dbabd622a55.
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored`: (:route :glyph)
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo`: (:route :glyph)

</details>

<a id="ecma-35-invocation-ls3-invokes-g3-until-shift-in"></a>

## ❌ Using character slot G3 until switching back

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 until switching back on xterm acting as a VT102, enlarged (test scored)](run.lisp.evidence/2026-11-28T175003Z-6764/1/5/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

![Using character slot G3 until switching back on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-11-28T175003Z-6764/1/6/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph-s1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G3 until switching back on xterm acting as a VT102, enlarged (test demo)](run.lisp.evidence/2026-11-28T175003Z-6764/1/6/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="run.lisp.evidence/2026-11-28T175003Z-6764/1/5/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T175003Z-6764/1/5/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T175003Z-6764/1/5/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="run.lisp.evidence/2026-11-28T175003Z-6764/1/6/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T175003Z-6764/1/6/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T175003Z-6764/1/6/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

**What went wrong**

- Test *scored*: The cells show the same picture this terminal draws for qqq, where ──q was expected. The pinned font agrees.
- Test *demo*: The cells show the same picture this terminal draws for qqq, where ──q was expected. The pinned font agrees.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls3-invokes-g3-until-shift-in` · status draft · tests `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored` ❌, `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T175003Z-6764`, whole run, recorded 2026-11-28T17:50:03Z.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 9cdac41c9db50ff03b345bc71a872c8c49f8d12524b6978699e19dbabd622a55.
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored`: (:route :glyph)
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo`: (:route :glyph)

</details>

<a id="ecma-35-invocation-ss3-invokes-g3-for-one-character"></a>

## ❌ Using character slot G3 for just one character

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 for just one character on xterm acting as a VT102, enlarged (test scored)](run.lisp.evidence/2026-11-28T175003Z-6764/1/7/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

![Using character slot G3 for just one character on xterm acting as a VT102 (test demo)](run.lisp.evidence/2026-11-28T175003Z-6764/1/8/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph-s1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G3 for just one character on xterm acting as a VT102, enlarged (test demo)](run.lisp.evidence/2026-11-28T175003Z-6764/1/8/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="run.lisp.evidence/2026-11-28T175003Z-6764/1/7/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T175003Z-6764/1/7/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T175003Z-6764/1/7/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="run.lisp.evidence/2026-11-28T175003Z-6764/1/8/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T175003Z-6764/1/8/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T175003Z-6764/1/8/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

**What went wrong**

- Test *scored*: The cells show the same picture this terminal draws for qqq, where ─qq was expected. The pinned font agrees.
- Test *demo*: The cells show the same picture this terminal draws for qqq, where ─qq was expected. The pinned font agrees.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md)

<sub>`ecma-35/invocation/ss3-invokes-g3-for-one-character` · status draft · tests `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored` ❌, `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T175003Z-6764`, whole run, recorded 2026-11-28T17:50:03Z.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 9cdac41c9db50ff03b345bc71a872c8c49f8d12524b6978699e19dbabd622a55.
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
| ecma-35 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-35 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| ecma-35 | — (0/2, n<10) | 50% (2/4) | 4 | 0 | 2 | 0 | 0 | 2 | 0 | 0 |
| ecma-35 (own) | — (0/2, n<10) | 50% (2/4) | 4 | 0 | 2 | 0 | 0 | 2 | 0 | 0 |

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

- Run `2026-11-28T175003Z-6764`, whole run, recorded 2026-11-28T17:50:03Z.
- Terminal `xterm-102 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 9cdac41c9db50ff03b345bc71a872c8c49f8d12524b6978699e19dbabd622a55.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- For character-set checks, ttest compares the cells the test wrote with this terminal's own reference characters in the same screenshot. Only decisive comparisons that agree with the pinned font are scored.
