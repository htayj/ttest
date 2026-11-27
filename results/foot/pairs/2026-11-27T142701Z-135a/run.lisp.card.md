# How foot on an isolated Wayland display did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

foot running in a private headless sway display, with an 80-column, 24-row text area and fixed DejaVu Sans Mono fonts. Keys and primary-selection paste are delivered through Wayland; screenshots show the text area without window borders.

This run recorded outcomes for 2 behaviours: 2 fail.

<sub>ttest scorecard · terminal `foot` 1.28.0 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [The number pad can report its own keys](#kitty-keyboard-protocol-keyboard-keypad-distinct-identity) | The same number-pad key can type a number or act as navigation. |
| ❌ fail | [Typing with the keypad in legacy mode](#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence) | In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row. |

<a id="kitty-keyboard-protocol-keyboard-keypad-distinct-identity"></a>

## ❌ The number pad can report its own keys

The same number-pad key can type a number or act as navigation. Reporting every key as an escape code keeps the keypad identity distinct at either Num Lock setting. The demo shows one gesture: Tap keypad 1 with Num Lock off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![The number pad can report its own keys on foot on an isolated Wayland display (test demo)](run.lisp.evidence/2026-11-27T142701Z-135a/1/10/captures/kitty-keyboard-protocol-keyboard-keypad-distinct-identity--demo.png)

**What went wrong**

- Test *kp-7*: expected the terminal to send `ESC [ H` or `ESC [ 7 ~`; it sent `7`
- Test *kp-8*: expected the terminal to send `ESC [ A`; it sent `8`
- Test *kp-9*: expected the terminal to send `ESC [ 5 ~`; it sent `9`
- Test *kp-decimal*: expected the terminal to send `ESC [ 3 ~`; it sent `.`
- Test *demo*: expected the terminal to send `ESC [ 5 7 4 2 4 u`; it sent `ESC [ 4 9 u`

**Why this could not be scored**

- Test *kp-divide*: this could not be checked
- Test *kp-multiply*: this could not be checked
- Test *kp-subtract*: this could not be checked
- Test *kp-add*: this could not be checked
- Test *kp-enter*: this could not be checked

Rows expected: 18. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/keypad-distinct-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/keypad-distinct-identity` · status draft · tests `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-7` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-8` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-9` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-decimal` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-divide` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-multiply` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-subtract` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-add` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-enter` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T142701Z-135a`, whole run, recorded 2026-11-27T14:27:01Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e2f0d80e34eff22e32081f8a7b5af707b4c98615c40c90c3131f82f536b10146.
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-divide`: Foot has no admitted compound lock action
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-multiply`: Foot has no admitted compound lock action
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-subtract`: Foot has no admitted compound lock action
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-add`: Foot has no admitted compound lock action
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-enter`: Foot has no admitted compound lock action
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-7`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 72) (:BYTES 27 91 55 126)))`; input bytes `7 (fail) [hex: 37] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-8`: expected `(:INPUT (:BYTES 27 91 65))`; input bytes `8 (fail) [hex: 38] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-9`: expected `(:INPUT (:BYTES 27 91 53 126))`; input bytes `9 (fail) [hex: 39] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-decimal`: expected `(:INPUT (:BYTES 27 91 51 126))`; input bytes `. (fail) [hex: 2E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#demo`: expected `(:INPUT (:BYTES 27 91 53 55 52 50 52 117))`; input bytes `ESC [ 4 9 u (fail) [hex: 1B 5B 34 39 75] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence"></a>

## ❌ Typing with the keypad in legacy mode

In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row. With Num Lock off it acts like the left arrow instead.

**What you should see:** The demo names the Num Lock-on gesture, shows 4 on the reference line, then shows what the terminal actually sent on the captured line.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *kp-0*: expected the terminal to send `ESC [ 2 ~`; it sent `0`

**Why this could not be scored**

- Test *kp-1*: this could not be checked

Rows expected: 18. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-0` ❌, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-1` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T142701Z-135a`, whole run, recorded 2026-11-27T14:27:01Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e2f0d80e34eff22e32081f8a7b5af707b4c98615c40c90c3131f82f536b10146.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-1`: No pinned terminfo bytes for this key chord
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-0`: expected `(:INPUT (:BYTES 27 91 50 126))`; input bytes `0 (fail) [hex: 30] (gui)`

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
| kitty-keyboard-protocol | — (0/2, n<10) | 100% (2/2) | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | — (0/2, n<10) | 100% (2/2) | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |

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

- Run `2026-11-27T142701Z-135a`, whole run, recorded 2026-11-27T14:27:01Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e2f0d80e34eff22e32081f8a7b5af707b4c98615c40c90c3131f82f536b10146.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
