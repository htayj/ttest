# How Alacritty in an isolated X11 window did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

Alacritty running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

This run recorded outcomes for 1 behaviour: 1 fail.

<sub>ttest scorecard · terminal `alacritty` 0.17.0 · standard `kitty-keyboard-protocol`</sub>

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

- Test *j*: expected the terminal to send `ESC [ 1 0 6 ; 6 u`; it sent `0x0A`
- Test *k*: expected the terminal to send `ESC [ 1 0 7 ; 6 u`; it sent `0x0B`
- Test *l*: expected the terminal to send `ESC [ 1 0 8 ; 6 u`; it sent `0x0C`
- Test *m*: expected the terminal to send `ESC [ 1 0 9 ; 6 u`; it sent `0x0D`
- Test *n*: expected the terminal to send `ESC [ 1 1 0 ; 6 u`; it sent `0x0E`
- Test *o*: expected the terminal to send `ESC [ 1 1 1 ; 6 u`; it sent nothing
- Test *p*: expected the terminal to send `ESC [ 1 1 2 ; 6 u`; it sent `0x10`
- Test *q*: expected the terminal to send `ESC [ 1 1 3 ; 6 u`; it sent `0x11`
- Test *r*: expected the terminal to send `ESC [ 1 1 4 ; 6 u`; it sent `0x12`
- Test *s*: expected the terminal to send `ESC [ 1 1 5 ; 6 u`; it sent `0x13`
- Test *t*: expected the terminal to send `ESC [ 1 1 6 ; 6 u`; it sent `0x14`
- Test *u*: expected the terminal to send `ESC [ 1 1 7 ; 6 u`; it sent `0x15`

Rows expected: 47. Stimuli admitted: 72. Stimuli proven delivered: 72. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#j` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#k` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#l` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#m` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#n` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#o` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#p` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#q` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#r` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#s` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#t` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#u` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T101610Z-02cc`, whole run, recorded 2026-11-27T10:16:10Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment efe65e7154dc41ccf57111e6b677790044f7a51987b18927cd64ad86c9397423.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#j`: expected `(:INPUT (:BYTES 27 91 49 48 54 59 54 117))`; input bytes `0x0A (fail) [hex: 0A] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#k`: expected `(:INPUT (:BYTES 27 91 49 48 55 59 54 117))`; input bytes `0x0B (fail) [hex: 0B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#l`: expected `(:INPUT (:BYTES 27 91 49 48 56 59 54 117))`; input bytes `0x0C (fail) [hex: 0C] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#m`: expected `(:INPUT (:BYTES 27 91 49 48 57 59 54 117))`; input bytes `0x0D (fail) [hex: 0D] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#n`: expected `(:INPUT (:BYTES 27 91 49 49 48 59 54 117))`; input bytes `0x0E (fail) [hex: 0E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#o`: expected `(:INPUT (:BYTES 27 91 49 49 49 59 54 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#p`: expected `(:INPUT (:BYTES 27 91 49 49 50 59 54 117))`; input bytes `0x10 (fail) [hex: 10] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#q`: expected `(:INPUT (:BYTES 27 91 49 49 51 59 54 117))`; input bytes `0x11 (fail) [hex: 11] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#r`: expected `(:INPUT (:BYTES 27 91 49 49 52 59 54 117))`; input bytes `0x12 (fail) [hex: 12] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#s`: expected `(:INPUT (:BYTES 27 91 49 49 53 59 54 117))`; input bytes `0x13 (fail) [hex: 13] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#t`: expected `(:INPUT (:BYTES 27 91 49 49 54 59 54 117))`; input bytes `0x14 (fail) [hex: 14] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#u`: expected `(:INPUT (:BYTES 27 91 49 49 55 59 54 117))`; input bytes `0x15 (fail) [hex: 15] (gui)`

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
| device attributes (DA1) | `?6c` |
| secondary device attributes (DA2) | `>0;2600;1c` |
| version (XTVERSION) | — |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level claimed on the wire | Level 1 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:unanswered` |
| cursor and tab-stop report (DECRQPSR) | `:unanswered` |
| xterm policy (OSC 60/61) | `nil` |
| screen checksum (DECRQCRA) | `:unanswered` |

<details><summary>About this capture</summary>

- Run `2026-11-27T101610Z-02cc`, whole run, recorded 2026-11-27T10:16:10Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment efe65e7154dc41ccf57111e6b677790044f7a51987b18927cd64ad86c9397423.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
