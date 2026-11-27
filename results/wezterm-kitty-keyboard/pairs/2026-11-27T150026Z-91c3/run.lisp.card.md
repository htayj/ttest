# How WezTerm with the kitty keyboard protocol turned on did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

The same WezTerm program as the default WezTerm subject, on a private display with a fixed font and a fresh configuration, except that its configuration turns on enable\_kitty\_keyboard. WezTerm leaves that protocol off unless asked, so this subject shows what WezTerm does when it is enabled. Results here are never merged with the default WezTerm subject.

This run recorded outcomes for 1 behaviour: 1 fail.

<sub>ttest scorecard · terminal `wezterm-kitty-keyboard` 0-unstable-2026-11-08 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Codes for keys that do not type text](#kitty-keyboard-protocol-keyboard-functional-key-codes) | With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key. |

<a id="kitty-keyboard-protocol-keyboard-functional-key-codes"></a>

## ❌ Codes for keys that do not type text

With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key. The demo uses one key tap: Tap and release F6.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *right*: expected the terminal to send `ESC [ C`; it sent `ESC [ 1 ; 1 C`
- Test *left*: expected the terminal to send `ESC [ D`; it sent `ESC [ 1 ; 1 D`
- Test *home*: expected the terminal to send `ESC [ H` or `ESC [ 7 ~`; it sent `ESC [ 1 ; 1 H`
- Test *end*: expected the terminal to send `ESC [ F` or `ESC [ 8 ~`; it sent `ESC [ 1 ; 1 F`
- Test *print-screen*: expected the terminal to send `ESC [ 5 7 3 6 1 u`; it sent nothing
- Test *pause*: expected the terminal to send `ESC [ 5 7 3 6 2 u`; it sent nothing
- Test *menu*: expected the terminal to send `ESC [ 5 7 3 6 3 u`; it sent nothing
- Test *f1*: expected the terminal to send `ESC [ P` or `ESC [ 1 1 ~`; it sent `ESC [ 1 1 ; 1 ~`
- Test *f2*: expected the terminal to send `ESC [ Q` or `ESC [ 1 2 ~`; it sent `ESC [ 1 2 ; 1 ~`
- Test *f3*: expected the terminal to send `ESC [ 1 3 ~`; it sent `ESC [ 1 3 ; 1 ~`
- Test *f4*: expected the terminal to send `ESC [ S` or `ESC [ 1 4 ~`; it sent `ESC [ 1 4 ; 1 ~`
- Test *f5*: expected the terminal to send `ESC [ 1 5 ~`; it sent `ESC [ 1 5 ; 1 ~`

Rows expected: 65. Stimuli admitted: 12. Stimuli proven delivered: 12. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-codes/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-codes` · status draft · tests `kitty-keyboard-protocol/keyboard/functional-key-codes#right` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#left` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#home` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#end` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#print-screen` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#pause` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#menu` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f1` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f2` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f3` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f4` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f5` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T150026Z-91c3`, whole run, recorded 2026-11-27T15:00:26Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#right`: expected `(:INPUT (:BYTES 27 91 67))`; input bytes `ESC [ 1 ; 1 C (fail) [hex: 1B 5B 31 3B 31 43] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#left`: expected `(:INPUT (:BYTES 27 91 68))`; input bytes `ESC [ 1 ; 1 D (fail) [hex: 1B 5B 31 3B 31 44] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#home`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 72) (:BYTES 27 91 55 126)))`; input bytes `ESC [ 1 ; 1 H (fail) [hex: 1B 5B 31 3B 31 48] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#end`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 70) (:BYTES 27 91 56 126)))`; input bytes `ESC [ 1 ; 1 F (fail) [hex: 1B 5B 31 3B 31 46] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#print-screen`: expected `(:INPUT (:BYTES 27 91 53 55 51 54 49 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#pause`: expected `(:INPUT (:BYTES 27 91 53 55 51 54 50 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#menu`: expected `(:INPUT (:BYTES 27 91 53 55 51 54 51 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f1`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 80) (:BYTES 27 91 49 49 126)))`; input bytes `ESC [ 1 1 ; 1 ~ (fail) [hex: 1B 5B 31 31 3B 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f2`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 81) (:BYTES 27 91 49 50 126)))`; input bytes `ESC [ 1 2 ; 1 ~ (fail) [hex: 1B 5B 31 32 3B 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f3`: expected `(:INPUT (:BYTES 27 91 49 51 126))`; input bytes `ESC [ 1 3 ; 1 ~ (fail) [hex: 1B 5B 31 33 3B 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f4`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 83) (:BYTES 27 91 49 52 126)))`; input bytes `ESC [ 1 4 ; 1 ~ (fail) [hex: 1B 5B 31 34 3B 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f5`: expected `(:INPUT (:BYTES 27 91 49 53 126))`; input bytes `ESC [ 1 5 ; 1 ~ (fail) [hex: 1B 5B 31 35 3B 31 7E] (gui)`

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

- Run `2026-11-27T150026Z-91c3`, whole run, recorded 2026-11-27T15:00:26Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
