# How WezTerm with the kitty keyboard protocol turned on did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

The same WezTerm program as the default WezTerm subject, on a private display with a fixed font and a fresh configuration, except that its configuration turns on enable\_kitty\_keyboard. WezTerm leaves that protocol off unless asked, so this subject shows what WezTerm does when it is enabled. Results here are never merged with the default WezTerm subject.

This run recorded outcomes for 2 behaviours: 2 fail.

<sub>ttest scorecard · terminal `wezterm-kitty-keyboard` 0-unstable-2026-11-08 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Traditional editing-key reports](#kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys) | Insert, Delete, Page Up, Page Down and Menu identify themselves with a number and a tilde. |
| ❌ fail | [Traditional function-key reports](#kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12) | The twelve function keys send short legacy reports. |

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys"></a>

## ❌ Traditional editing-key reports

Insert, Delete, Page Up, Page Down and Menu identify themselves with a number and a tilde. A modifier adds a second number. The demo uses one key tap: Tap Insert.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional editing-key reports on WezTerm with the kitty keyboard protocol turned on (test demo)](run.lisp.evidence/2026-11-27T112619Z-9944/1/2/captures/kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys--demo.png)

**What went wrong**

- Test *menu*: expected the terminal to send `ESC [ 1 ; 2 S`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ 2 ~`; it sent `ESC [ 2 ; 1 ~`

Rows expected: 5. Stimuli admitted: 1. Stimuli proven delivered: 1. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#menu` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T112619Z-9944`, whole run, recorded 2026-11-27T11:26:19Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#menu`: expected `(:INPUT (:BYTES 27 91 49 59 50 83))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#demo`: expected `(:INPUT (:BYTES 27 91 50 126))`; input bytes `ESC [ 2 ; 1 ~ (fail) [hex: 1B 5B 32 3B 31 7E] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12"></a>

## ❌ Traditional function-key reports

The twelve function keys send short legacy reports. Depending on the key, the report ends in a letter or a tilde. The demo uses one key tap: Tap F3.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *f1*: expected the terminal to send `ESC O P` or `ESC [ 1 1 ~`; it sent `ESC [ 1 1 ; 1 ~`
- Test *f2*: expected the terminal to send `ESC O Q` or `ESC [ 1 2 ~`; it sent `ESC [ 1 2 ; 1 ~`
- Test *f3*: expected the terminal to send `ESC O R`; it sent `ESC [ 1 3 ; 1 ~`
- Test *f4*: expected the terminal to send `ESC O S` or `ESC [ 1 4 ~`; it sent `ESC [ 1 4 ; 1 ~`
- Test *f5*: expected the terminal to send `ESC [ 1 5 ~`; it sent `ESC [ 1 5 ; 1 ~`
- Test *f6*: expected the terminal to send `ESC [ 1 7 ~`; it sent `ESC [ 1 7 ; 1 ~`
- Test *f7*: expected the terminal to send `ESC [ 1 8 ~`; it sent `ESC [ 1 8 ; 1 ~`
- Test *f8*: expected the terminal to send `ESC [ 1 9 ~`; it sent `ESC [ 1 9 ; 1 ~`
- Test *f9*: expected the terminal to send `ESC [ 2 0 ~`; it sent `ESC [ 2 0 ; 1 ~`
- Test *f10*: expected the terminal to send `ESC [ 2 1 ~`; it sent `ESC [ 2 1 ; 1 ~`

Rows expected: 12. Stimuli admitted: 10. Stimuli proven delivered: 10. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f1` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f2` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f3` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f4` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f5` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f6` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f7` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f8` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f9` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f10` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T112619Z-9944`, whole run, recorded 2026-11-27T11:26:19Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f1`: expected `(:INPUT (:ONE-OF (:BYTES 27 79 80) (:BYTES 27 91 49 49 126)))`; input bytes `ESC [ 1 1 ; 1 ~ (fail) [hex: 1B 5B 31 31 3B 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f2`: expected `(:INPUT (:ONE-OF (:BYTES 27 79 81) (:BYTES 27 91 49 50 126)))`; input bytes `ESC [ 1 2 ; 1 ~ (fail) [hex: 1B 5B 31 32 3B 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f3`: expected `(:INPUT (:BYTES 27 79 82))`; input bytes `ESC [ 1 3 ; 1 ~ (fail) [hex: 1B 5B 31 33 3B 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f4`: expected `(:INPUT (:ONE-OF (:BYTES 27 79 83) (:BYTES 27 91 49 52 126)))`; input bytes `ESC [ 1 4 ; 1 ~ (fail) [hex: 1B 5B 31 34 3B 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f5`: expected `(:INPUT (:BYTES 27 91 49 53 126))`; input bytes `ESC [ 1 5 ; 1 ~ (fail) [hex: 1B 5B 31 35 3B 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f6`: expected `(:INPUT (:BYTES 27 91 49 55 126))`; input bytes `ESC [ 1 7 ; 1 ~ (fail) [hex: 1B 5B 31 37 3B 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f7`: expected `(:INPUT (:BYTES 27 91 49 56 126))`; input bytes `ESC [ 1 8 ; 1 ~ (fail) [hex: 1B 5B 31 38 3B 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f8`: expected `(:INPUT (:BYTES 27 91 49 57 126))`; input bytes `ESC [ 1 9 ; 1 ~ (fail) [hex: 1B 5B 31 39 3B 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f9`: expected `(:INPUT (:BYTES 27 91 50 48 126))`; input bytes `ESC [ 2 0 ; 1 ~ (fail) [hex: 1B 5B 32 30 3B 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f10`: expected `(:INPUT (:BYTES 27 91 50 49 126))`; input bytes `ESC [ 2 1 ; 1 ~ (fail) [hex: 1B 5B 32 31 3B 31 7E] (gui)`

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

- Run `2026-11-27T112619Z-9944`, whole run, recorded 2026-11-27T11:26:19Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
