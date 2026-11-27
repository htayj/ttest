# How WezTerm with the kitty keyboard protocol turned on did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

The same WezTerm program as the default WezTerm subject, on a private display with a fixed font and a fresh configuration, except that its configuration turns on enable\_kitty\_keyboard. WezTerm leaves that protocol off unless asked, so this subject shows what WezTerm does when it is enabled. Results here are never merged with the default WezTerm subject.

This run recorded outcomes for 3 behaviours: 1 pass, 2 fail.

<sub>ttest scorecard · terminal `wezterm-kitty-keyboard` 0-unstable-2026-11-08 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [When a modifier reports itself](#kitty-keyboard-protocol-keyboard-modifier-as-key) | Tapping a modifier is normally silent. |
| ✅ pass | [How Shift changes a shortcut report](#kitty-keyboard-protocol-keyboard-shifted-alternate-key) | Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. |
| ❌ fail | [Separate bits for Super, Hyper and Meta](#kitty-keyboard-protocol-keyboard-super-hyper-meta-mask) | Super, Hyper and Meta each have their own modifier bit. |

<a id="kitty-keyboard-protocol-keyboard-modifier-as-key"></a>

## ❌ When a modifier reports itself

Tapping a modifier is normally silent. Asking for every key as an escape code can report the modifier itself, and enabling event types can report its release too. The demo shows one gesture: Tap and release left Shift.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![When a modifier reports itself on WezTerm with the kitty keyboard protocol turned on (test demo)](run.lisp.evidence/2026-11-27T151856Z-92d9/1/1/captures/kitty-keyboard-protocol-keyboard-modifier-as-key--demo.png)

**What went wrong**

- Test *demo*: expected the terminal to send `ESC [ 5 7 4 4 1 ; 2 u + ESC [ 5 7 4 4 1 ; 1 : 3 u` or `ESC [ 5 7 4 4 1 ; 2 : 1 u + ESC [ 5 7 4 4 1 ; 1 : 3 u`; it sent `ESC [ 5 7 4 4 1 ; 1 u + ESC [ 5 7 4 4 1 ; 2 : 3 u`

Rows expected: 16. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-as-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-as-key` · status draft · tests `kitty-keyboard-protocol/keyboard/modifier-as-key#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T151856Z-92d9`, whole run, recorded 2026-11-27T15:18:56Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#demo`: expected `(:INPUT  (:ONE-OF   (:BYTES 27 91 53 55 52 52 49 59 50 117 27 91 53 55 52 52 49 59 49 58 51 117)   (:BYTES 27 91 53 55 52 52 49 59 50 58 49 117 27 91 53 55 52 52 49 59 49 58 51    117)))`; input bytes `ESC [ 5 7 4 4 1 ; 1 u + ESC [ 5 7 4 4 1 ; 2 : 3 u (fail) [hex: 1B 5B 35 37 34 34 31 3B 31 75 1B 5B 35 37 34 34 31 3B 32 3A 33 75] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-shifted-alternate-key"></a>

## ✅ How Shift changes a shortcut report

Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. Other terminals may omit the uppercase letter. The demo uses one key tap: Tap and release I while holding Ctrl and Shift.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

![How Shift changes a shortcut report on WezTerm with the kitty keyboard protocol turned on (test demo)](run.lisp.evidence/2026-11-27T151856Z-92d9/1/3/captures/kitty-keyboard-protocol-keyboard-shifted-alternate-key--demo.png)

Rows expected: 1. Stimuli admitted: 2. Stimuli proven delivered: 2. Rows matched: 1.

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/shifted-alternate-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/shifted-alternate-key` · status draft · tests `kitty-keyboard-protocol/keyboard/shifted-alternate-key#i` ✅, `kitty-keyboard-protocol/keyboard/shifted-alternate-key#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T151856Z-92d9`, whole run, recorded 2026-11-27T15:18:56Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-super-hyper-meta-mask"></a>

## ❌ Separate bits for Super, Hyper and Meta

Super, Hyper and Meta each have their own modifier bit. Pressing them together combines those bits, and reporting all keys also identifies the modifier keys themselves. The demo shows one gesture: Tap A while holding Super.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![Separate bits for Super, Hyper and Meta on WezTerm with the kitty keyboard protocol turned on (test demo)](run.lisp.evidence/2026-11-27T151856Z-92d9/1/8/captures/kitty-keyboard-protocol-keyboard-super-hyper-meta-mask--demo.png)

**What went wrong**

- Test *super*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *hyper*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *meta*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *super-and-hyper-and-meta*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *demo*: expected the terminal to send `ESC [ 5 7 4 4 4 ; 9 u + ESC [ 9 7 ; 9 u`; it sent `ESC [ 5 7 4 4 4 ; 1 u + ESC [ 9 7 ; 9 u`

Rows expected: 4. Stimuli admitted: 4. Stimuli proven delivered: 4. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/super-hyper-meta-mask/README.md)

<sub>`kitty-keyboard-protocol/keyboard/super-hyper-meta-mask` · status draft · tests `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#hyper` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#meta` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super-and-hyper-and-meta` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T151856Z-92d9`, whole run, recorded 2026-11-27T15:18:56Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#hyper`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#meta`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super-and-hyper-and-meta`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#demo`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 52 59 57 117 27 91 57 55 59 57 117))`; input bytes `ESC [ 5 7 4 4 4 ; 1 u + ESC [ 9 7 ; 9 u (fail) [hex: 1B 5B 35 37 34 34 34 3B 31 75 1B 5B 39 37 3B 39 75] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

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
| kitty-keyboard-protocol | — (1/3, n<10) | 100% (3/3) | 3 | 1 | 2 | 0 | 0 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | — (1/3, n<10) | 100% (3/3) | 3 | 1 | 2 | 0 | 0 | 0 | 0 | 0 |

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

- Run `2026-11-27T151856Z-92d9`, whole run, recorded 2026-11-27T15:18:56Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
