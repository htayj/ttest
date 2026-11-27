# How WezTerm with the kitty keyboard protocol turned on did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

The same WezTerm program as the default WezTerm subject, on a private display with a fixed font and a fresh configuration, except that its configuration turns on enable\_kitty\_keyboard. WezTerm leaves that protocol off unless asked, so this subject shows what WezTerm does when it is enabled. Results here are never merged with the default WezTerm subject.

This run recorded outcomes for 2 behaviours: 1 pass, 1 fail.

<sub>ttest scorecard · terminal `wezterm-kitty-keyboard` 0-unstable-2026-11-08 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [A shortcut can report its US key position](#kitty-keyboard-protocol-keyboard-base-layout-alternate-key) | Changing the active layout changes which letter the key produces. |
| ❌ fail | [Codes for keys that do not type text](#kitty-keyboard-protocol-keyboard-functional-key-codes) | With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key. |

<a id="kitty-keyboard-protocol-keyboard-base-layout-alternate-key"></a>

## ✅ A shortcut can report its US key position

Changing the active layout changes which letter the key produces. The demo holds Ctrl and taps the US Y position while German is active. The report gives both letters, even though Shift is not held.

**What you should see:** The first byte line shows Kitty's expected report: 122 names lowercase Z and 121 names lowercase Y. The empty slot between the two colons means there is no shifted letter. The second line shows what the terminal actually sent. ESC names the escape byte.

![A shortcut can report its US key position on WezTerm with the kitty keyboard protocol turned on (test demo)](run.lisp.evidence/2026-11-27T145755Z-8554/1/2/captures/kitty-keyboard-protocol-keyboard-base-layout-alternate-key--demo.png)

Rows expected: 1. Stimuli admitted: 3. Stimuli proven delivered: 3. Rows matched: 1.

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/base-layout-alternate-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/base-layout-alternate-key` · status draft · tests `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#y` ✅, `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T145755Z-8554`, whole run, recorded 2026-11-27T14:57:55Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-functional-key-codes"></a>

## ❌ Codes for keys that do not type text

With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key. The demo uses one key tap: Tap and release F6.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *escape*: expected the terminal to send `ESC [ 2 7 u`; it sent `ESC [ 2 7 ; 1 u`
- Test *insert*: expected the terminal to send `ESC [ 2 ~`; it sent `ESC [ 2 ; 1 ~`
- Test *delete*: expected the terminal to send `ESC [ 3 ~`; it sent `0x08`
- Test *page-up*: expected the terminal to send `ESC [ 5 ~`; it sent `ESC [ 5 ; 1 ~`
- Test *page-down*: expected the terminal to send `ESC [ 6 ~`; it sent `ESC [ 6 ; 1 ~`
- Test *up*: expected the terminal to send `ESC [ A`; it sent `ESC [ 1 ; 1 A`
- Test *down*: expected the terminal to send `ESC [ B`; it sent `ESC [ 1 ; 1 B`

Rows expected: 65. Stimuli admitted: 10. Stimuli proven delivered: 10. Rows matched: 3.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-codes/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-codes` · status draft · tests `kitty-keyboard-protocol/keyboard/functional-key-codes#escape` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#enter` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#tab` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#backspace` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#insert` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#delete` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#page-up` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#page-down` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#up` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#down` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T145755Z-8554`, whole run, recorded 2026-11-27T14:57:55Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#escape`: expected `(:INPUT (:BYTES 27 91 50 55 117))`; input bytes `ESC [ 2 7 ; 1 u (fail) [hex: 1B 5B 32 37 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#insert`: expected `(:INPUT (:BYTES 27 91 50 126))`; input bytes `ESC [ 2 ; 1 ~ (fail) [hex: 1B 5B 32 3B 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#delete`: expected `(:INPUT (:BYTES 27 91 51 126))`; input bytes `0x08 (fail) [hex: 08] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#page-up`: expected `(:INPUT (:BYTES 27 91 53 126))`; input bytes `ESC [ 5 ; 1 ~ (fail) [hex: 1B 5B 35 3B 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#page-down`: expected `(:INPUT (:BYTES 27 91 54 126))`; input bytes `ESC [ 6 ; 1 ~ (fail) [hex: 1B 5B 36 3B 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#up`: expected `(:INPUT (:BYTES 27 91 65))`; input bytes `ESC [ 1 ; 1 A (fail) [hex: 1B 5B 31 3B 31 41] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#down`: expected `(:INPUT (:BYTES 27 91 66))`; input bytes `ESC [ 1 ; 1 B (fail) [hex: 1B 5B 31 3B 31 42] (gui)`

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
| kitty-keyboard-protocol | — (1/2, n<10) | 100% (2/2) | 2 | 1 | 1 | 0 | 0 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | — (1/2, n<10) | 100% (2/2) | 2 | 1 | 1 | 0 | 0 | 0 | 0 | 0 |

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

- Run `2026-11-27T145755Z-8554`, whole run, recorded 2026-11-27T14:57:55Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
