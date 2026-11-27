# How WezTerm with the kitty keyboard protocol turned on did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

The same WezTerm program as the default WezTerm subject, on a private display with a fixed font and a fresh configuration, except that its configuration turns on enable\_kitty\_keyboard. WezTerm leaves that protocol off unless asked, so this subject shows what WezTerm does when it is enabled. Results here are never merged with the default WezTerm subject.

This run recorded outcomes for 3 behaviours: 3 fail.

<sub>ttest scorecard · terminal `wezterm-kitty-keyboard` 0-unstable-2026-11-08 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Arrow keys in application mode](#kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode) | Application cursor mode changes the bytes of plain arrow, Home and End keys, but not their modified forms. |
| ❌ fail | [Arrow keys in normal mode](#kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys) | Without enhanced key reporting, the arrow, Home and End keys send cursor commands. |
| ❌ fail | [Traditional editing-key reports](#kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys) | Insert, Delete, Page Up, Page Down and Menu identify themselves with a number and a tilde. |

<a id="kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode"></a>

## ❌ Arrow keys in application mode

Application cursor mode changes the bytes of plain arrow, Home and End keys, but not their modified forms. The demo uses one key tap: Tap Up.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Arrow keys in application mode on WezTerm with the kitty keyboard protocol turned on (test demo)](run.lisp.evidence/2026-11-27T112326Z-ebbf/1/1/captures/kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode--demo.png)

**What went wrong**

- Test *demo*: expected the terminal to send `ESC O A`; it sent `ESC [ 1 ; 1 A`

Rows expected: 6. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T112326Z-ebbf`, whole run, recorded 2026-11-27T11:23:26Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#demo`: expected `(:INPUT (:BYTES 27 79 65))`; input bytes `ESC [ 1 ; 1 A (fail) [hex: 1B 5B 31 3B 31 41] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys"></a>

## ❌ Arrow keys in normal mode

Without enhanced key reporting, the arrow, Home and End keys send cursor commands. A modifier adds a number to that command. The demo uses one key tap: Tap Up.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Arrow keys in normal mode on WezTerm with the kitty keyboard protocol turned on (test demo)](run.lisp.evidence/2026-11-27T112326Z-ebbf/1/8/captures/kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys--demo.png)

**What went wrong**

- Test *up*: expected the terminal to send `ESC [ A`; it sent `ESC [ 1 ; 1 A`
- Test *down*: expected the terminal to send `0x0A`; it sent `ESC [ 1 ; 1 B`
- Test *left*: expected the terminal to send `0x08`; it sent `ESC [ 1 ; 1 D`
- Test *right*: expected the terminal to send `ESC [ C`; it sent `ESC [ 1 ; 1 C`
- Test *home*: expected the terminal to send `ESC [ H` or `ESC [ 7 ~`; it sent `ESC [ 1 ; 1 H`
- Test *demo*: expected the terminal to send `ESC [ A`; it sent `ESC [ 1 ; 1 A`

**Why this could not be scored**

- Test *end*: this could not be checked

Rows expected: 6. Stimuli admitted: 6. Stimuli proven delivered: 6. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#up` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#down` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#left` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#right` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#home` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#end` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T112326Z-ebbf`, whole run, recorded 2026-11-27T11:23:26Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#end`: No pinned terminfo bytes for this key chord
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#up`: expected `(:INPUT (:BYTES 27 91 65))`; input bytes `ESC [ 1 ; 1 A (fail) [hex: 1B 5B 31 3B 31 41] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#down`: expected `(:INPUT (:BYTES 10))`; input bytes `ESC [ 1 ; 1 B (fail) [hex: 1B 5B 31 3B 31 42] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#left`: expected `(:INPUT (:BYTES 8))`; input bytes `ESC [ 1 ; 1 D (fail) [hex: 1B 5B 31 3B 31 44] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#right`: expected `(:INPUT (:BYTES 27 91 67))`; input bytes `ESC [ 1 ; 1 C (fail) [hex: 1B 5B 31 3B 31 43] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#home`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 72) (:BYTES 27 91 55 126)))`; input bytes `ESC [ 1 ; 1 H (fail) [hex: 1B 5B 31 3B 31 48] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#demo`: expected `(:INPUT (:BYTES 27 91 65))`; input bytes `ESC [ 1 ; 1 A (fail) [hex: 1B 5B 31 3B 31 41] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys"></a>

## ❌ Traditional editing-key reports

Insert, Delete, Page Up, Page Down and Menu identify themselves with a number and a tilde. A modifier adds a second number. The demo uses one key tap: Tap Insert.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *insert*: expected the terminal to send `ESC [ 2 ~`; it sent `ESC [ 2 ; 1 ~`
- Test *delete*: expected the terminal to send `ESC [ 3 ~`; it sent `0x08`
- Test *page-up*: expected the terminal to send `ESC [ 5 ~`; it sent `ESC [ 5 ; 1 ~`
- Test *page-down*: expected the terminal to send `ESC [ 6 ~`; it sent `ESC [ 6 ; 1 ~`

Rows expected: 5. Stimuli admitted: 4. Stimuli proven delivered: 4. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#insert` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#delete` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-up` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-down` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T112326Z-ebbf`, whole run, recorded 2026-11-27T11:23:26Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#insert`: expected `(:INPUT (:BYTES 27 91 50 126))`; input bytes `ESC [ 2 ; 1 ~ (fail) [hex: 1B 5B 32 3B 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#delete`: expected `(:INPUT (:BYTES 27 91 51 126))`; input bytes `0x08 (fail) [hex: 08] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-up`: expected `(:INPUT (:BYTES 27 91 53 126))`; input bytes `ESC [ 5 ; 1 ~ (fail) [hex: 1B 5B 35 3B 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-down`: expected `(:INPUT (:BYTES 27 91 54 126))`; input bytes `ESC [ 6 ; 1 ~ (fail) [hex: 1B 5B 36 3B 31 7E] (gui)`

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
| kitty-keyboard-protocol | — (0/3, n<10) | 100% (3/3) | 3 | 0 | 3 | 0 | 0 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | — (0/3, n<10) | 100% (3/3) | 3 | 0 | 3 | 0 | 0 | 0 | 0 | 0 |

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

- Run `2026-11-27T112326Z-ebbf`, whole run, recorded 2026-11-27T11:23:26Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
