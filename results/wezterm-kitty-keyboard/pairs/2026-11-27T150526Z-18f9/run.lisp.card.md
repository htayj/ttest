# How WezTerm with the kitty keyboard protocol turned on did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

The same WezTerm program as the default WezTerm subject, on a private display with a fixed font and a fresh configuration, except that its configuration turns on enable\_kitty\_keyboard. WezTerm leaves that protocol off unless asked, so this subject shows what WezTerm does when it is enabled. Results here are never merged with the default WezTerm subject.

This run recorded outcomes for 2 behaviours: 2 fail.

<sub>ttest scorecard · terminal `wezterm-kitty-keyboard` 0-unstable-2026-11-08 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Codes for keys that do not type text](#kitty-keyboard-protocol-keyboard-functional-key-codes) | With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key. |
| ❌ fail | [The number pad can report its own keys](#kitty-keyboard-protocol-keyboard-keypad-distinct-identity) | The same number-pad key can type a number or act as navigation. |

<a id="kitty-keyboard-protocol-keyboard-functional-key-codes"></a>

## ❌ Codes for keys that do not type text

With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key. The demo uses one key tap: Tap and release F6.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

![Codes for keys that do not type text on WezTerm with the kitty keyboard protocol turned on (test demo)](run.lisp.evidence/2026-11-27T150526Z-18f9/1/7/captures/kitty-keyboard-protocol-keyboard-functional-key-codes--demo.png)

**What went wrong**

- Test *media-track-next*: expected the terminal to send `ESC [ 5 7 4 3 5 u`; it sent nothing
- Test *media-track-previous*: expected the terminal to send `ESC [ 5 7 4 3 6 u`; it sent nothing
- Test *media-record*: expected the terminal to send `ESC [ 5 7 4 3 7 u`; it sent nothing
- Test *lower-volume*: expected the terminal to send `ESC [ 5 7 4 3 8 u`; it sent nothing
- Test *raise-volume*: expected the terminal to send `ESC [ 5 7 4 3 9 u`; it sent nothing
- Test *mute-volume*: expected the terminal to send `ESC [ 5 7 4 4 0 u`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ 1 7 ~`; it sent `ESC [ 1 7 ; 1 ~`

Rows expected: 65. Stimuli admitted: 6. Stimuli proven delivered: 6. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-codes/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-codes` · status draft · tests `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-next` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-previous` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-record` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#lower-volume` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#raise-volume` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#mute-volume` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T150526Z-18f9`, whole run, recorded 2026-11-27T15:05:26Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-next`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 53 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-previous`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 54 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-record`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 55 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#lower-volume`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 56 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#raise-volume`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 57 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#mute-volume`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 48 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#demo`: expected `(:INPUT (:BYTES 27 91 49 55 126))`; input bytes `ESC [ 1 7 ; 1 ~ (fail) [hex: 1B 5B 31 37 3B 31 7E] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-keypad-distinct-identity"></a>

## ❌ The number pad can report its own keys

The same number-pad key can type a number or act as navigation. Reporting every key as an escape code keeps the keypad identity distinct at either Num Lock setting. The demo shows one gesture: Tap keypad 1 with Num Lock off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *kp-0*: expected the terminal to send `ESC [ 2 ~`; it sent `ESC [ 5 7 4 2 5 ; 1 u`
- Test *kp-2*: expected the terminal to send `0x0A`; it sent `ESC [ 5 7 4 2 0 ; 1 u`
- Test *kp-3*: expected the terminal to send `ESC [ 6 ~`; it sent `ESC [ 5 7 4 2 2 ; 1 u`
- Test *kp-4*: expected the terminal to send `0x08`; it sent `ESC [ 5 7 4 1 7 ; 1 u`

**Why this could not be scored**

- Test *kp-1*: this could not be checked

Rows expected: 18. Stimuli admitted: 5. Stimuli proven delivered: 5. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/keypad-distinct-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/keypad-distinct-identity` · status draft · tests `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-0` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-1` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-2` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-3` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-4` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T150526Z-18f9`, whole run, recorded 2026-11-27T15:05:26Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-1`: No pinned terminfo bytes for this key chord
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-0`: expected `(:INPUT (:BYTES 27 91 50 126))`; input bytes `ESC [ 5 7 4 2 5 ; 1 u (fail) [hex: 1B 5B 35 37 34 32 35 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-2`: expected `(:INPUT (:BYTES 10))`; input bytes `ESC [ 5 7 4 2 0 ; 1 u (fail) [hex: 1B 5B 35 37 34 32 30 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-3`: expected `(:INPUT (:BYTES 27 91 54 126))`; input bytes `ESC [ 5 7 4 2 2 ; 1 u (fail) [hex: 1B 5B 35 37 34 32 32 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-4`: expected `(:INPUT (:BYTES 8))`; input bytes `ESC [ 5 7 4 1 7 ; 1 u (fail) [hex: 1B 5B 35 37 34 31 37 3B 31 75] (gui)`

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

- Run `2026-11-27T150526Z-18f9`, whole run, recorded 2026-11-27T15:05:26Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
