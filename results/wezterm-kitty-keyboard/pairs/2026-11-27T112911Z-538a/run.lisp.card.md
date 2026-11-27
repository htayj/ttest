# How WezTerm with the kitty keyboard protocol turned on did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

The same WezTerm program as the default WezTerm subject, on a private display with a fixed font and a fresh configuration, except that its configuration turns on enable\_kitty\_keyboard. WezTerm leaves that protocol off unless asked, so this subject shows what WezTerm does when it is enabled. Results here are never merged with the default WezTerm subject.

This run recorded outcomes for 2 behaviours: 2 fail.

<sub>ttest scorecard · terminal `wezterm-kitty-keyboard` 0-unstable-2026-11-08 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Traditional function-key reports](#kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12) | The twelve function keys send short legacy reports. |
| ❌ fail | [Traditional shortcuts on printable keys](#kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix) | A modifier can turn a letter, digit or punctuation key into its shifted character, add an escape prefix, or send a control byte. |

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12"></a>

## ❌ Traditional function-key reports

The twelve function keys send short legacy reports. Depending on the key, the report ends in a letter or a tilde. The demo uses one key tap: Tap F3.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional function-key reports on WezTerm with the kitty keyboard protocol turned on (test demo)](run.lisp.evidence/2026-11-27T112911Z-538a/1/3/captures/kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12--demo.png)

**What went wrong**

- Test *f11*: expected the terminal to send `ESC [ 2 3 ~`; it sent `ESC [ 2 3 ; 1 ~`
- Test *f12*: expected the terminal to send `ESC [ 2 4 ~`; it sent `ESC [ 2 4 ; 1 ~`
- Test *demo*: expected the terminal to send `ESC O R`; it sent `ESC [ 1 3 ; 1 ~`

Rows expected: 12. Stimuli admitted: 2. Stimuli proven delivered: 2. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f11` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f12` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T112911Z-538a`, whole run, recorded 2026-11-27T11:29:11Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f11`: expected `(:INPUT (:BYTES 27 91 50 51 126))`; input bytes `ESC [ 2 3 ; 1 ~ (fail) [hex: 1B 5B 32 33 3B 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f12`: expected `(:INPUT (:BYTES 27 91 50 52 126))`; input bytes `ESC [ 2 4 ; 1 ~ (fail) [hex: 1B 5B 32 34 3B 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#demo`: expected `(:INPUT (:BYTES 27 79 82))`; input bytes `ESC [ 1 3 ; 1 ~ (fail) [hex: 1B 5B 31 33 3B 31 7E] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix"></a>

## ❌ Traditional shortcuts on printable keys

A modifier can turn a letter, digit or punctuation key into its shifted character, add an escape prefix, or send a control byte. Control and Shift together are checked as a contrast. The demo uses one key tap: Tap Shift+4.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *a*: expected the terminal to send `ESC 0x01`; it sent `ESC ESC 0x01`
- Test *b*: expected the terminal to send `ESC 0x02`; it sent `ESC ESC 0x02`
- Test *c*: expected the terminal to send `ESC 0x03`; it sent `ESC ESC 0x03`
- Test *d*: expected the terminal to send `ESC 0x04`; it sent `ESC ESC 0x04`
- Test *e*: expected the terminal to send `ESC 0x05`; it sent `ESC ESC 0x05`
- Test *f*: expected the terminal to send `ESC 0x06`; it sent `ESC ESC 0x06`
- Test *g*: expected the terminal to send `ESC 0x07`; it sent `ESC ESC 0x07`
- Test *h*: expected the terminal to send `ESC 0x08`; it sent `ESC ESC 0x08`
- Test *i*: expected the terminal to send `ESC 0x09`; it sent `ESC ESC 0x09`

Rows expected: 47. Stimuli admitted: 45. Stimuli proven delivered: 45. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#a` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#b` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#c` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#d` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#e` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#f` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#g` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#h` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#i` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T112911Z-538a`, whole run, recorded 2026-11-27T11:29:11Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#a`: expected `(:INPUT (:BYTES 27 1))`; input bytes `ESC ESC 0x01 (fail) [hex: 1B 1B 01] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#b`: expected `(:INPUT (:BYTES 27 2))`; input bytes `ESC ESC 0x02 (fail) [hex: 1B 1B 02] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#c`: expected `(:INPUT (:BYTES 27 3))`; input bytes `ESC ESC 0x03 (fail) [hex: 1B 1B 03] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#d`: expected `(:INPUT (:BYTES 27 4))`; input bytes `ESC ESC 0x04 (fail) [hex: 1B 1B 04] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#e`: expected `(:INPUT (:BYTES 27 5))`; input bytes `ESC ESC 0x05 (fail) [hex: 1B 1B 05] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#f`: expected `(:INPUT (:BYTES 27 6))`; input bytes `ESC ESC 0x06 (fail) [hex: 1B 1B 06] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#g`: expected `(:INPUT (:BYTES 27 7))`; input bytes `ESC ESC 0x07 (fail) [hex: 1B 1B 07] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#h`: expected `(:INPUT (:BYTES 27 8))`; input bytes `ESC ESC 0x08 (fail) [hex: 1B 1B 08] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#i`: expected `(:INPUT (:BYTES 27 9))`; input bytes `ESC ESC 0x09 (fail) [hex: 1B 1B 09] (gui)`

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

- Run `2026-11-27T112911Z-538a`, whole run, recorded 2026-11-27T11:29:11Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
