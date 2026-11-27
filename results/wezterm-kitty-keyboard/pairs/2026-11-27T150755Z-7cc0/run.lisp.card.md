# How WezTerm with the kitty keyboard protocol turned on did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

The same WezTerm program as the default WezTerm subject, on a private display with a fixed font and a fresh configuration, except that its configuration turns on enable\_kitty\_keyboard. WezTerm leaves that protocol off unless asked, so this subject shows what WezTerm does when it is enabled. Results here are never merged with the default WezTerm subject.

This run recorded outcomes for 1 behaviour: 1 fail.

<sub>ttest scorecard · terminal `wezterm-kitty-keyboard` 0-unstable-2026-11-08 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [The number pad can report its own keys](#kitty-keyboard-protocol-keyboard-keypad-distinct-identity) | The same number-pad key can type a number or act as navigation. |

<a id="kitty-keyboard-protocol-keyboard-keypad-distinct-identity"></a>

## ❌ The number pad can report its own keys

The same number-pad key can type a number or act as navigation. Reporting every key as an escape code keeps the keypad identity distinct at either Num Lock setting. The demo shows one gesture: Tap keypad 1 with Num Lock off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *kp-6*: expected the terminal to send `ESC [ C`; it sent `ESC [ 5 7 4 1 8 ; 1 u`
- Test *kp-7*: expected the terminal to send `ESC [ H` or `ESC [ 7 ~`; it sent `ESC [ 5 7 4 2 3 ; 1 u`
- Test *kp-8*: expected the terminal to send `ESC [ A`; it sent `ESC [ 5 7 4 1 9 ; 1 u`
- Test *kp-9*: expected the terminal to send `ESC [ 5 ~`; it sent `ESC [ 5 7 4 2 1 ; 1 u`
- Test *kp-decimal*: expected the terminal to send `ESC [ 3 ~`; it sent `0x08`
- Test *kp-divide*: expected the terminal to send `ESC [ 5 7 4 1 0 u`; it sent `ESC [ 5 7 4 1 0 ; 1 u`
- Test *kp-multiply*: expected the terminal to send `ESC [ 5 7 4 1 1 u`; it sent `ESC [ 5 7 4 1 1 ; 1 u`
- Test *kp-subtract*: expected the terminal to send `ESC [ 5 7 4 1 2 u`; it sent `ESC [ 5 7 4 1 2 ; 1 u`
- Test *kp-add*: expected the terminal to send `ESC [ 5 7 4 1 3 u`; it sent `ESC [ 5 7 4 1 3 ; 1 u`
- Test *kp-enter*: expected the terminal to send `ESC [ 5 7 4 1 4 u`; it sent `0x0D`
- Test *kp-equal*: expected the terminal to send `ESC [ 5 7 4 1 5 u`; it sent `=`

**Why this could not be scored**

- Test *kp-5*: this could not be checked

Rows expected: 18. Stimuli admitted: 34. Stimuli proven delivered: 34. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/keypad-distinct-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/keypad-distinct-identity` · status draft · tests `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-5` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-6` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-7` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-8` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-9` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-decimal` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-divide` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-multiply` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-subtract` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-add` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-enter` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-equal` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T150755Z-7cc0`, whole run, recorded 2026-11-27T15:07:55Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-5`: No pinned terminfo bytes for this key chord
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-6`: expected `(:INPUT (:BYTES 27 91 67))`; input bytes `ESC [ 5 7 4 1 8 ; 1 u (fail) [hex: 1B 5B 35 37 34 31 38 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-7`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 72) (:BYTES 27 91 55 126)))`; input bytes `ESC [ 5 7 4 2 3 ; 1 u (fail) [hex: 1B 5B 35 37 34 32 33 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-8`: expected `(:INPUT (:BYTES 27 91 65))`; input bytes `ESC [ 5 7 4 1 9 ; 1 u (fail) [hex: 1B 5B 35 37 34 31 39 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-9`: expected `(:INPUT (:BYTES 27 91 53 126))`; input bytes `ESC [ 5 7 4 2 1 ; 1 u (fail) [hex: 1B 5B 35 37 34 32 31 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-decimal`: expected `(:INPUT (:BYTES 27 91 51 126))`; input bytes `0x08 (fail) [hex: 08] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-divide`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 48 117))`; input bytes `ESC [ 5 7 4 1 0 ; 1 u (fail) [hex: 1B 5B 35 37 34 31 30 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-multiply`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 49 117))`; input bytes `ESC [ 5 7 4 1 1 ; 1 u (fail) [hex: 1B 5B 35 37 34 31 31 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-subtract`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 50 117))`; input bytes `ESC [ 5 7 4 1 2 ; 1 u (fail) [hex: 1B 5B 35 37 34 31 32 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-add`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 51 117))`; input bytes `ESC [ 5 7 4 1 3 ; 1 u (fail) [hex: 1B 5B 35 37 34 31 33 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-enter`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 52 117))`; input bytes `0x0D (fail) [hex: 0D] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-equal`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 53 117))`; input bytes `= (fail) [hex: 3D] (gui)`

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
| kitty-keyboard-protocol | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |

### Probe

| | |
|---|---|
| device attributes (DA1) | `?65;4;6;18;22;52c` |
| secondary device attributes (DA2) | `>1;277;0c` |
| version (XTVERSION) | `WezTerm 0-unstable-2026-11-08` |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level claimed on the wire | Level 5 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:answered` |
| cursor and tab-stop report (DECRQPSR) | `:unanswered` |
| xterm policy (OSC 60/61) | `nil` |
| screen checksum (DECRQCRA) | `:unanswered` |

<details><summary>About this capture</summary>

- Run `2026-11-27T150755Z-7cc0`, whole run, recorded 2026-11-27T15:07:55Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
