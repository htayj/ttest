# How WezTerm with the kitty keyboard protocol turned on did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

The same WezTerm program as the default WezTerm subject, on a private display with a fixed font and a fresh configuration, except that its configuration turns on enable\_kitty\_keyboard. WezTerm leaves that protocol off unless asked, so this subject shows what WezTerm does when it is enabled. Results here are never merged with the default WezTerm subject.

This run recorded outcomes for 1 behaviour: 1 fail.

<sub>ttest scorecard · terminal `wezterm-kitty-keyboard` 0-unstable-2026-11-08 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [When a modifier reports itself](#kitty-keyboard-protocol-keyboard-modifier-as-key) | Tapping a modifier is normally silent. |

<a id="kitty-keyboard-protocol-keyboard-modifier-as-key"></a>

## ❌ When a modifier reports itself

Tapping a modifier is normally silent. Asking for every key as an escape code can report the modifier itself, and enabling event types can report its release too. The demo shows one gesture: Tap and release left Shift.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *shift-left*: expected the terminal to send `ESC [ 5 7 4 4 1 ; 2 u`; it sent `ESC [ 5 7 4 4 1 ; 1 u`
- Test *shift-right*: expected the terminal to send `ESC [ 5 7 4 4 7 ; 2 u`; it sent `ESC [ 5 7 4 4 7 ; 1 u`
- Test *control-left*: expected the terminal to send `ESC [ 5 7 4 4 2 ; 5 u`; it sent `ESC [ 5 7 4 4 2 ; 1 u`
- Test *control-right*: expected the terminal to send `ESC [ 5 7 4 4 8 ; 5 u`; it sent `ESC [ 5 7 4 4 8 ; 1 u`
- Test *alt-left*: expected the terminal to send `ESC [ 5 7 4 4 3 ; 3 u`; it sent `ESC [ 5 7 4 4 3 ; 1 u`
- Test *alt-right*: expected the terminal to send `ESC [ 5 7 4 4 9 ; 3 u`; it sent `ESC [ 5 7 4 4 9 ; 1 u`
- Test *super-left*: expected the terminal to send `ESC [ 5 7 4 4 4 ; 9 u`; it sent `ESC [ 5 7 4 4 4 ; 1 u`
- Test *super-right*: expected the terminal to send `ESC [ 5 7 4 5 0 ; 9 u`; it sent `ESC [ 5 7 4 5 0 ; 1 u`
- Test *hyper-right*: expected the terminal to send `ESC [ 5 7 4 5 1 ; 1 7 u`; it sent `ESC [ 5 7 4 5 0 ; 1 u`
- Test *meta-right*: expected the terminal to send `ESC [ 5 7 4 5 2 ; 3 3 u`; it sent nothing
- Test *iso-level3-shift*: expected the terminal to send `ESC [ 5 7 4 5 3 u`; it sent nothing
- Test *iso-level5-shift*: expected the terminal to send `ESC [ 5 7 4 5 4 u`; it sent nothing

Rows expected: 16. Stimuli admitted: 38. Stimuli proven delivered: 38. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-as-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-as-key` · status draft · tests `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-left` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#control-left` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#control-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-left` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#super-left` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#super-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level3-shift` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level5-shift` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T151612Z-79b1`, whole run, recorded 2026-11-27T15:16:12Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 49 59 50 117))`; input bytes `ESC [ 5 7 4 4 1 ; 1 u (fail) [hex: 1B 5B 35 37 34 34 31 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 55 59 50 117))`; input bytes `ESC [ 5 7 4 4 7 ; 1 u (fail) [hex: 1B 5B 35 37 34 34 37 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#control-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 50 59 53 117))`; input bytes `ESC [ 5 7 4 4 2 ; 1 u (fail) [hex: 1B 5B 35 37 34 34 32 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#control-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 56 59 53 117))`; input bytes `ESC [ 5 7 4 4 8 ; 1 u (fail) [hex: 1B 5B 35 37 34 34 38 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 51 59 51 117))`; input bytes `ESC [ 5 7 4 4 3 ; 1 u (fail) [hex: 1B 5B 35 37 34 34 33 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 57 59 51 117))`; input bytes `ESC [ 5 7 4 4 9 ; 1 u (fail) [hex: 1B 5B 35 37 34 34 39 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#super-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 52 59 57 117))`; input bytes `ESC [ 5 7 4 4 4 ; 1 u (fail) [hex: 1B 5B 35 37 34 34 34 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#super-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 48 59 57 117))`; input bytes `ESC [ 5 7 4 5 0 ; 1 u (fail) [hex: 1B 5B 35 37 34 35 30 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 49 59 49 55 117))`; input bytes `ESC [ 5 7 4 5 0 ; 1 u (fail) [hex: 1B 5B 35 37 34 35 30 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 50 59 51 51 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level3-shift`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 51 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level5-shift`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 52 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`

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

- Run `2026-11-27T151612Z-79b1`, whole run, recorded 2026-11-27T15:16:12Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
