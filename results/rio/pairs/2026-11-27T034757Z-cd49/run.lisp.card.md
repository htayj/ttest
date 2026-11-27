# How Rio in an isolated X11 window did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

Rio running on a private display with a fixed font and a fresh configuration, drawn by the software Vulkan driver. Screenshots show this application's own output; they are not borrowed from another terminal.

This run recorded outcomes for 2 behaviours: 1 fail, 1 unobservable.

<sub>ttest scorecard · terminal `rio` 0.5.28 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❔ unobservable | [Typing with the keypad in legacy mode](#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence) | In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row. |
| ❌ fail | [Traditional shortcuts on printable keys](#kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix) | A modifier can turn a letter, digit or punctuation key into its shifted character, add an escape prefix, or send a control byte. |

<a id="kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence"></a>

## ❔ Typing with the keypad in legacy mode

In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row. With Num Lock off it acts like the left arrow instead.

**What you should see:** The demo names the Num Lock-on gesture, shows 4 on the reference line, then shows what the terminal actually sent on the captured line.

![Typing with the keypad in legacy mode on Rio in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-27T034757Z-cd49/1/3/captures/kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence--demo.png)

Rows expected: 18. Stimuli admitted: 8. Stimuli proven delivered: 8. Rows matched: 2.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-enter` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-equal` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T034757Z-cd49`, whole run, recorded 2026-11-27T03:47:57Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 5a7d0ac68f9602c6773338da330da4061d6d59e7371ef37bf8efb03030f58eb8.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix"></a>

## ❌ Traditional shortcuts on printable keys

A modifier can turn a letter, digit or punctuation key into its shifted character, add an escape prefix, or send a control byte. Control and Shift together are checked as a contrast. The demo uses one key tap: Tap Shift+4.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *a*: expected the terminal to send `ESC [ 9 7 ; 6 u`; it sent `0x01`
- Test *b*: expected the terminal to send `ESC [ 9 8 ; 6 u`; it sent nothing
- Test *c*: expected the terminal to send `ESC [ 9 9 ; 6 u`; it sent nothing
- Test *e*: expected the terminal to send `ESC [ 1 0 1 ; 6 u`; it sent `0x05`
- Test *f*: expected the terminal to send `ESC [ 1 0 2 ; 6 u`; it sent nothing
- Test *g*: expected the terminal to send `ESC [ 1 0 3 ; 6 u`; it sent `0x07`
- Test *h*: expected the terminal to send `ESC [ 1 0 4 ; 6 u`; it sent `0x08`
- Test *i*: expected the terminal to send `ESC [ 1 0 5 ; 6 u`; it sent `0x09`
- Test *j*: expected the terminal to send `ESC [ 1 0 6 ; 6 u`; it sent `0x0A`
- Test *k*: expected the terminal to send `ESC [ 1 0 7 ; 6 u`; it sent `0x0B`
- Test *l*: expected the terminal to send `ESC [ 1 0 8 ; 6 u`; it sent `0x0C`

Rows expected: 47. Stimuli admitted: 66. Stimuli proven delivered: 66. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#a` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#b` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#c` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#e` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#f` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#g` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#h` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#i` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#j` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#k` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#l` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T034757Z-cd49`, whole run, recorded 2026-11-27T03:47:57Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 5a7d0ac68f9602c6773338da330da4061d6d59e7371ef37bf8efb03030f58eb8.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#a`: expected `(:INPUT (:BYTES 27 91 57 55 59 54 117))`; input bytes `0x01 (fail) [hex: 01] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#b`: expected `(:INPUT (:BYTES 27 91 57 56 59 54 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#c`: expected `(:INPUT (:BYTES 27 91 57 57 59 54 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#e`: expected `(:INPUT (:BYTES 27 91 49 48 49 59 54 117))`; input bytes `0x05 (fail) [hex: 05] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#f`: expected `(:INPUT (:BYTES 27 91 49 48 50 59 54 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#g`: expected `(:INPUT (:BYTES 27 91 49 48 51 59 54 117))`; input bytes `0x07 (fail) [hex: 07] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#h`: expected `(:INPUT (:BYTES 27 91 49 48 52 59 54 117))`; input bytes `0x08 (fail) [hex: 08] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#i`: expected `(:INPUT (:BYTES 27 91 49 48 53 59 54 117))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#j`: expected `(:INPUT (:BYTES 27 91 49 48 54 59 54 117))`; input bytes `0x0A (fail) [hex: 0A] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#k`: expected `(:INPUT (:BYTES 27 91 49 48 55 59 54 117))`; input bytes `0x0B (fail) [hex: 0B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#l`: expected `(:INPUT (:BYTES 27 91 49 48 56 59 54 117))`; input bytes `0x0C (fail) [hex: 0C] (gui)`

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
| kitty-keyboard-protocol | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-keyboard-protocol | — (0/1, n<10) | 50% (1/2) | 2 | 0 | 1 | 0 | 0 | 1 | 0 | 0 |
| kitty-keyboard-protocol (own) | — (0/1, n<10) | 50% (1/2) | 2 | 0 | 1 | 0 | 0 | 1 | 0 | 0 |

### Probe

| | |
|---|---|
| device attributes (DA1) | `?62;4;6;22;52c` |
| secondary device attributes (DA2) | `>0;528;1c` |
| version (XTVERSION) | `Rio 0.5.28` |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level claimed on the wire | Level 2 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:unanswered` |
| cursor and tab-stop report (DECRQPSR) | `:unanswered` |
| xterm policy (OSC 60/61) | `nil` |
| screen checksum (DECRQCRA) | `:unanswered` |

<details><summary>About this capture</summary>

- Run `2026-11-27T034757Z-cd49`, whole run, recorded 2026-11-27T03:47:57Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 5a7d0ac68f9602c6773338da330da4061d6d59e7371ef37bf8efb03030f58eb8.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
