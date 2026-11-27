# How foot on an isolated Wayland display did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

foot running in a private headless sway display, with an 80-column, 24-row text area and fixed DejaVu Sans Mono fonts. Keys and primary-selection paste are delivered through Wayland; screenshots show the text area without window borders.

This run recorded outcomes for 2 behaviours: 1 fail, 1 unobservable.

<sub>ttest scorecard · terminal `foot` 1.28.0 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Typing with the keypad in legacy mode](#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence) | In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row. |
| ❔ unobservable | [Caps Lock and Num Lock in key reports](#kitty-keyboard-protocol-keyboard-lock-modifier-bits) | An escape-code report can name the active locks. |

<a id="kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence"></a>

## ❌ Typing with the keypad in legacy mode

In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row. With Num Lock off it acts like the left arrow instead.

**What you should see:** The demo names the Num Lock-on gesture, shows 4 on the reference line, then shows what the terminal actually sent on the captured line.

![Typing with the keypad in legacy mode on foot on an isolated Wayland display (test demo)](run.lisp.evidence/2026-11-27T142959Z-59d7/1/11/captures/kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence--demo.png)

**What went wrong**

- Test *kp-2*: expected the terminal to send `0x0A`; it sent `ESC [ B`
- Test *kp-3*: expected the terminal to send `ESC [ 6 ~`; it sent `3`
- Test *kp-4*: expected the terminal to send `0x08`; it sent `ESC [ D`
- Test *kp-6*: expected the terminal to send `ESC [ C`; it sent `6`
- Test *kp-7*: expected the terminal to send `ESC [ H` or `ESC [ 7 ~`; it sent `7`
- Test *kp-8*: expected the terminal to send `ESC [ A`; it sent `8`
- Test *kp-9*: expected the terminal to send `ESC [ 5 ~`; it sent `9`
- Test *kp-multiply*: expected the terminal to send `*`; it sent `8`

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *kp-5*: this could not be checked
- Test *kp-enter*: this could not be checked
- Test *demo*: this could not be checked

Rows expected: 18. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-2` ❌, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-3` ❌, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-4` ❌, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-5` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-6` ❌, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-7` ❌, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-8` ❌, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-9` ❌, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-multiply` ❌, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-enter` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T142959Z-59d7`, whole run, recorded 2026-11-27T14:29:59Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e2f0d80e34eff22e32081f8a7b5af707b4c98615c40c90c3131f82f536b10146.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-5`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-enter`: Foot has no admitted compound lock action
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#demo`: Foot has no admitted compound lock action
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-2`: expected `(:INPUT (:BYTES 10))`; input bytes `ESC [ B (fail) [hex: 1B 5B 42] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-3`: expected `(:INPUT (:BYTES 27 91 54 126))`; input bytes `3 (fail) [hex: 33] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-4`: expected `(:INPUT (:BYTES 8))`; input bytes `ESC [ D (fail) [hex: 1B 5B 44] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-6`: expected `(:INPUT (:BYTES 27 91 67))`; input bytes `6 (fail) [hex: 36] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-7`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 72) (:BYTES 27 91 55 126)))`; input bytes `7 (fail) [hex: 37] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-8`: expected `(:INPUT (:BYTES 27 91 65))`; input bytes `8 (fail) [hex: 38] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-9`: expected `(:INPUT (:BYTES 27 91 53 126))`; input bytes `9 (fail) [hex: 39] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-multiply`: expected `(:INPUT (:BYTES 42))`; input bytes `8 (fail) [hex: 38] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-lock-modifier-bits"></a>

## ❔ Caps Lock and Num Lock in key reports

An escape-code report can name the active locks. A regular text key can still type ordinary text with a lock on. Turning the locks on and off also tests the lock keys themselves. The demo shows one gesture: Tap A with both locks off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

- Test *caps-lock*: this could not be checked

Rows expected: 3. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/lock-modifier-bits/README.md)

<sub>`kitty-keyboard-protocol/keyboard/lock-modifier-bits` · status draft · tests `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T142959Z-59d7`, whole run, recorded 2026-11-27T14:29:59Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e2f0d80e34eff22e32081f8a7b5af707b4c98615c40c90c3131f82f536b10146.
- Note from test `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock`: Foot has no admitted compound lock action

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
| device attributes (DA1) | `?62;4;22;28;52c` |
| secondary device attributes (DA2) | `>1;012800;0c` |
| version (XTVERSION) | `foot(1.28.0)` |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level claimed on the wire | Level 2 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:answered` |
| cursor and tab-stop report (DECRQPSR) | `:unanswered` |
| xterm policy (OSC 60/61) | `nil` |
| screen checksum (DECRQCRA) | `:unanswered` |

<details><summary>About this capture</summary>

- Run `2026-11-27T142959Z-59d7`, whole run, recorded 2026-11-27T14:29:59Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e2f0d80e34eff22e32081f8a7b5af707b4c98615c40c90c3131f82f536b10146.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
