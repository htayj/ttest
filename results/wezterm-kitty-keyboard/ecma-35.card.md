# How WezTerm with the kitty keyboard protocol turned on did against ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)

The same WezTerm program as the default WezTerm subject, on a private display with a fixed font and a fresh configuration, except that its configuration turns on enable\_kitty\_keyboard. WezTerm leaves that protocol off unless asked, so this subject shows what WezTerm does when it is enabled. Results here are never merged with the default WezTerm subject.

The newest results recorded outcomes for 8 behaviours: 4 pass, 4 fail.

<sub>Verification of the rules themselves: 4 awaiting re-verification; 4 draft.</sub>

<sub>ttest scorecard · terminal `wezterm-kitty-keyboard` 0-unstable-2026-11-08 · standard `ecma-35`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 8 behaviours in [ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)](../../library/README.md#ecma-35).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Switching the main character set](#ecma-35-designation-scs-into-g0-takes-effect-at-once) | A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. |
| ✅ pass | [Loading the second character set does not switch to it](#ecma-35-designation-scs-into-g1-waits-for-shift-out) | The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. |
| ✅ pass | [Flipping between the two character sets](#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. |
| ✅ pass | [Switching sets does not forget what was loaded](#ecma-35-designation-designation-survives-locking-shifts) | Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. |
| ❌ fail | [Using character slot G2 until switching back](#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0. |
| ❌ fail | [Using character slot G2 for just one character](#ecma-35-invocation-ss2-invokes-g2-for-one-character) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0. |
| ❌ fail | [Using character slot G3 until switching back](#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0. |
| ❌ fail | [Using character slot G3 for just one character](#ecma-35-invocation-ss3-invokes-g3-for-one-character) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0. |

<a id="ecma-35-designation-scs-into-g0-takes-effect-at-once"></a>

## ✅ Switching the main character set

A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. A program can put a different set into G0, such as the DEC line-drawing set, and the very next characters it sends are shown from that set; putting ASCII back returns to ordinary letters.

**What you should see:** Row 6 shows a horizontal line of line-drawing segments followed by the word ascii in ordinary letters: the line was written as the letter q after the line-drawing set was put into G0, and ascii after ASCII was put back. When the switch is ignored, row 6 reads qqqqqqqqqqascii; when it is not undone, the word ascii is garbled into line pieces.

*No screenshot was captured for this behaviour in this run.*

![Switching the main character set on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/2d/2da5b985932c88740e1df5999471934dca3c1070b957c3136bf5151f9205426e.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md)

<sub>`ecma-35/designation/scs-into-g0-takes-effect-at-once` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T023529Z-aff6`, primary cold run of a paired acquisition, recorded 2026-12-20T02:35:29Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 471a787900530721f60a9c92dd5fe9c0819a6f4a35845fd72815a794a0dbc8c1.
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics`: Readback: screen grid
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-scs-into-g1-waits-for-shift-out"></a>

## ✅ Loading the second character set does not switch to it

The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. Loading it changes nothing on its own; the terminal switches to it only when the program sends the "shift out" control. Programs load G1 once at start-up and then flip between the two sets cheaply.

**What you should see:** Row 6 reads qqqqqqqqqq in ordinary letters: the line-drawing set was loaded into G1 just before, but no shift was sent. Row 8 shows a horizontal line: the same q's written after the shift-out control. When loading G1 switches sets immediately, row 6 is a line too; when shift-out is ignored, row 8 shows q's.

![Loading the second character set does not switch to it on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/5b/5bb145bc4ecad84e04962598d4cba2d9a2c6572ef7f06028a8a9dcad4e0fb4c0.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md)

<sub>`ecma-35/designation/scs-into-g1-waits-for-shift-out` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g1-waits-for-shift-out#demo` ✅, `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so` ✅, `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T042026Z-ab7a`, primary cold run of a paired acquisition, recorded 2026-12-21T04:20:26Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 59eeaa4afe0569b261c60b5b9908ee9cf8ffd9e5d2e3bccbcc0994342fb85108.
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so`: Readback: screen grid
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-locking-shifts-invoke-g0-and-g1"></a>

## ✅ Flipping between the two character sets

With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. The switch stays in effect for every following character, so a program can draw a whole frame and then return to text with two single-byte controls.

**What you should see:** Row 6 alternates: a short line, the word text, another short line, the word text. Each line was written as q's after shift-out and each word after shift-in, with line drawing in G1 and ASCII in G0. When the shifts are ignored, the row reads qqqqtextqqqqtext; when shift-in does not switch back, the words are garbled into line pieces.

![Flipping between the two character sets on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/96/96be10c1a575f0b9aae4f5184684f8edce40366d226ffb97f94795e05552e084.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md)

<sub>`ecma-35/designation/locking-shifts-invoke-g0-and-g1` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/locking-shifts-invoke-g0-and-g1#demo` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T042026Z-ab7a`, primary cold run of a paired acquisition, recorded 2026-12-21T04:20:26Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 59eeaa4afe0569b261c60b5b9908ee9cf8ffd9e5d2e3bccbcc0994342fb85108.
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si`: Readback: screen grid
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-designation-survives-locking-shifts"></a>

## ✅ Switching sets does not forget what was loaded

Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. Programs load the set once and rely on it staying loaded.

**What you should see:** Rows 6, 7 and 8 each show a short horizontal line: each was written as q's after a shift-out, with shift-ins and shift-outs in between but the line-drawing set loaded into G1 only once, before row 6. Row 10 reads qqqq in ordinary letters: ASCII was loaded into G1 before it. When a shift forgets the loaded set, rows 7 and 8 show q's.

![Switching sets does not forget what was loaded on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/e3/e387ab4b3817f4d46dec5844e749edb58d6e18866caef1cc7c1c4043395bbdb3.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/designation-survives-locking-shifts/README.md)

<sub>`ecma-35/designation/designation-survives-locking-shifts` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/designation-survives-locking-shifts#demo` ✅, `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts` ✅, `ecma-35/designation/designation-survives-locking-shifts#until-redesignated` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T042026Z-ab7a`, primary cold run of a paired acquisition, recorded 2026-12-21T04:20:26Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 59eeaa4afe0569b261c60b5b9908ee9cf8ffd9e5d2e3bccbcc0994342fb85108.
- Note from test `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts`: Readback: screen grid
- Note from test `ecma-35/designation/designation-survives-locking-shifts#until-redesignated`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ls2-invokes-g2-until-shift-in"></a>

## ❌ Using character slot G2 until switching back

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 until switching back on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/13/137554be01f58ff7e59184bf8eb6f719d08a9245627302515c341cb9cc6b04fd.png)

**What went wrong**

- Test *scored*: expected row 6 to read “──q”; row 6 read “qqq”
- Test *demo*: expected row 6 to read “──q”; row 6 read “qqq”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls2-invokes-g2-until-shift-in` · status draft · tests `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored` ❌, `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T023529Z-aff6`, primary cold run of a paired acquisition, recorded 2026-12-20T02:35:29Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 471a787900530721f60a9c92dd5fe9c0819a6f4a35845fd72815a794a0dbc8c1.
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored`: Readback: screen grid
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ss2-invokes-g2-for-one-character"></a>

## ❌ Using character slot G2 for just one character

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 for just one character on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/44/442141fbaf1c6af9f4aee1820a49a93c0d02187a22935f800fa680f199ead3d6.png)

**What went wrong**

- Test *scored*: expected row 6 to read “─qq”; row 6 read “qqq”
- Test *demo*: expected row 6 to read “─qq”; row 6 read “qqq”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md)

<sub>`ecma-35/invocation/ss2-invokes-g2-for-one-character` · status draft · tests `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored` ❌, `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T023529Z-aff6`, primary cold run of a paired acquisition, recorded 2026-12-20T02:35:29Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 471a787900530721f60a9c92dd5fe9c0819a6f4a35845fd72815a794a0dbc8c1.
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored`: Readback: screen grid
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ls3-invokes-g3-until-shift-in"></a>

## ❌ Using character slot G3 until switching back

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 until switching back on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/ff/ff754922a5e45d7bbb4a241c370dfee075a8db943e55fe530f105b0c2542a56d.png)

**What went wrong**

- Test *scored*: expected row 6 to read “──q”; row 6 read “qqq”
- Test *demo*: expected row 6 to read “──q”; row 6 read “qqq”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls3-invokes-g3-until-shift-in` · status draft · tests `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored` ❌, `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T023529Z-aff6`, primary cold run of a paired acquisition, recorded 2026-12-20T02:35:29Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 471a787900530721f60a9c92dd5fe9c0819a6f4a35845fd72815a794a0dbc8c1.
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored`: Readback: screen grid
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ss3-invokes-g3-for-one-character"></a>

## ❌ Using character slot G3 for just one character

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 for just one character on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/d0/d07b969aa2deea24e4aee0e0c44c9b6daeb586cf24f2ea3feb453190e9bc4a4c.png)

**What went wrong**

- Test *scored*: expected row 6 to read “─qq”; row 6 read “qqq”
- Test *demo*: expected row 6 to read “─qq”; row 6 read “qqq”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md)

<sub>`ecma-35/invocation/ss3-invokes-g3-for-one-character` · status draft · tests `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored` ❌, `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T023529Z-aff6`, primary cold run of a paired acquisition, recorded 2026-12-20T02:35:29Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 471a787900530721f60a9c92dd5fe9c0819a6f4a35845fd72815a794a0dbc8c1.
- Note from test `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored`: Readback: screen grid
- Note from test `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo`: Readback: screen grid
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
| ecma-35 | — (4/8, n<10) | 100% (8/8) | 8 | 4 | 4 | 0 | 0 | 0 | 0 | 0 |
| ecma-35 (own) | — (4/8, n<10) | 100% (8/8) | 8 | 4 | 4 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| ecma-35 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-35 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-21T042026Z-ab7a`: primary cold run of a paired acquisition · no level limit · 3 behaviours
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- terminal's own plain text copy: `:wezterm`
- line-drawing characters: `"┘┐┌└┼─├┤┴┬│£"`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For text checks, ttest uses the terminal’s own get-text command on a private socket. It checks a fresh marker and the cleared screen before each test. The reader covers 24 rows and cannot verify cell attributes.
- The reader accepts printable ASCII. For character set tests that allow a grid check, it can also read eleven line-drawing characters and the pound sign after verifying their values and widths with literal UTF-8.
- Run `2026-12-20T023529Z-aff6`: primary cold run of a paired acquisition · no level limit · 8 behaviours
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- terminal's own plain text copy: `:wezterm`
- line-drawing characters: `"┘┐┌└┼─├┤┴┬│£"`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For text checks, ttest uses the terminal’s own get-text command on a private socket. It checks a fresh marker and the cleared screen before each test. The reader covers 24 rows and cannot verify cell attributes.
- The reader accepts printable ASCII. For character set tests that allow a grid check, it can also read eleven line-drawing characters and the pound sign after verifying their values and widths with literal UTF-8.
- Run `2026-12-19T214231Z-96b0`: single cold capture · no level limit · 1 behaviour
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- terminal's own plain text copy: `:wezterm`
- line-drawing characters: `"┘┐┌└┼─├┤┴┬│£"`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For text checks, ttest uses the terminal’s own get-text command on a private socket. It checks a fresh marker and the cleared screen before each test. The reader covers 24 rows and cannot verify cell attributes.
- The reader accepts printable ASCII. For character set tests that allow a grid check, it can also read eleven line-drawing characters and the pound sign after verifying their values and widths with literal UTF-8.

</details>
