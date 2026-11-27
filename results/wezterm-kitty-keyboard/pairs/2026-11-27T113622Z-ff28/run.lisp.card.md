# How WezTerm with the kitty keyboard protocol turned on did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

The same WezTerm program as the default WezTerm subject, on a private display with a fixed font and a fresh configuration, except that its configuration turns on enable\_kitty\_keyboard. WezTerm leaves that protocol off unless asked, so this subject shows what WezTerm does when it is enabled. Results here are never merged with the default WezTerm subject.

This run recorded outcomes for 1 behaviour: 1 fail.

<sub>ttest scorecard · terminal `wezterm-kitty-keyboard` 0-unstable-2026-11-08 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Traditional shortcuts on printable keys](#kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix) | A modifier can turn a letter, digit or punctuation key into its shifted character, add an escape prefix, or send a control byte. |

<a id="kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix"></a>

## ❌ Traditional shortcuts on printable keys

A modifier can turn a letter, digit or punctuation key into its shifted character, add an escape prefix, or send a control byte. Control and Shift together are checked as a contrast. The demo uses one key tap: Tap Shift+4.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *v*: expected the terminal to send `ESC 0x16`; it sent `ESC ESC 0x16`
- Test *w*: expected the terminal to send `ESC 0x17`; it sent `ESC ESC 0x17`
- Test *x*: expected the terminal to send `ESC 0x18`; it sent `ESC ESC 0x18`
- Test *y*: expected the terminal to send `ESC 0x19`; it sent `ESC ESC 0x19`
- Test *z*: expected the terminal to send `ESC 0x1A`; it sent `ESC ESC 0x1A`
- Test *digit-0*: expected the terminal to send `0`; it sent nothing
- Test *digit-1*: expected the terminal to send `ESC 1`; it sent `ESC ESC 1`
- Test *digit-2*: expected the terminal to send `ESC 0x00`; it sent `ESC ESC 0x00`
- Test *digit-3*: expected the terminal to send `ESC ESC`; it sent `ESC ESC ESC`
- Test *digit-4*: expected the terminal to send `ESC 0x1C`; it sent `ESC ESC 0x1C`
- Test *digit-5*: expected the terminal to send `ESC 0x1D`; it sent `ESC ESC 0x1D`
- Test *digit-6*: expected the terminal to send `ESC 0x1E`; it sent `ESC ESC 0x1E`

Rows expected: 47. Stimuli admitted: 58. Stimuli proven delivered: 58. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#v` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#w` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#x` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#y` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#z` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-0` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-1` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-2` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-3` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-4` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-5` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-6` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T113622Z-ff28`, whole run, recorded 2026-11-27T11:36:22Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#v`: expected `(:INPUT (:BYTES 27 22))`; input bytes `ESC ESC 0x16 (fail) [hex: 1B 1B 16] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#w`: expected `(:INPUT (:BYTES 27 23))`; input bytes `ESC ESC 0x17 (fail) [hex: 1B 1B 17] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#x`: expected `(:INPUT (:BYTES 27 24))`; input bytes `ESC ESC 0x18 (fail) [hex: 1B 1B 18] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#y`: expected `(:INPUT (:BYTES 27 25))`; input bytes `ESC ESC 0x19 (fail) [hex: 1B 1B 19] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#z`: expected `(:INPUT (:BYTES 27 26))`; input bytes `ESC ESC 0x1A (fail) [hex: 1B 1B 1A] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-0`: expected `(:INPUT (:BYTES 48))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-1`: expected `(:INPUT (:BYTES 27 49))`; input bytes `ESC ESC 1 (fail) [hex: 1B 1B 31] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-2`: expected `(:INPUT (:BYTES 27 0))`; input bytes `ESC ESC 0x00 (fail) [hex: 1B 1B 00] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-3`: expected `(:INPUT (:BYTES 27 27))`; input bytes `ESC ESC ESC (fail) [hex: 1B 1B 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-4`: expected `(:INPUT (:BYTES 27 28))`; input bytes `ESC ESC 0x1C (fail) [hex: 1B 1B 1C] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-5`: expected `(:INPUT (:BYTES 27 29))`; input bytes `ESC ESC 0x1D (fail) [hex: 1B 1B 1D] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-6`: expected `(:INPUT (:BYTES 27 30))`; input bytes `ESC ESC 0x1E (fail) [hex: 1B 1B 1E] (gui)`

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

- Run `2026-11-27T113622Z-ff28`, whole run, recorded 2026-11-27T11:36:22Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
