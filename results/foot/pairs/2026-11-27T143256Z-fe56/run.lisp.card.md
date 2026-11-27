# How foot on an isolated Wayland display did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

foot running in a private headless sway display, with an 80-column, 24-row text area and fixed DejaVu Sans Mono fonts. Keys and primary-selection paste are delivered through Wayland; screenshots show the text area without window borders.

This run recorded outcomes for 4 behaviours: 2 fail, 2 unobservable.

<sub>ttest scorecard · terminal `foot` 1.28.0 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❔ unobservable | [Caps Lock and Num Lock in key reports](#kitty-keyboard-protocol-keyboard-lock-modifier-bits) | An escape-code report can name the active locks. |
| ❌ fail | [When a modifier reports itself](#kitty-keyboard-protocol-keyboard-modifier-as-key) | Tapping a modifier is normally silent. |
| ❔ unobservable | [How Shift changes a shortcut report](#kitty-keyboard-protocol-keyboard-shifted-alternate-key) | Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. |
| ❌ fail | [Separate bits for Super, Hyper and Meta](#kitty-keyboard-protocol-keyboard-super-hyper-meta-mask) | Super, Hyper and Meta each have their own modifier bit. |

<a id="kitty-keyboard-protocol-keyboard-lock-modifier-bits"></a>

## ❔ Caps Lock and Num Lock in key reports

An escape-code report can name the active locks. A regular text key can still type ordinary text with a lock on. Turning the locks on and off also tests the lock keys themselves. The demo shows one gesture: Tap A with both locks off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![Caps Lock and Num Lock in key reports on foot on an isolated Wayland display (test demo)](run.lisp.evidence/2026-11-27T143256Z-fe56/1/3/captures/kitty-keyboard-protocol-keyboard-lock-modifier-bits--demo.png)

**Why this could not be scored**

- Test *num-lock*: this could not be checked
- Test *caps-lock-and-num-lock*: this could not be checked

Rows expected: 3. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/lock-modifier-bits/README.md)

<sub>`kitty-keyboard-protocol/keyboard/lock-modifier-bits` · status draft · tests `kitty-keyboard-protocol/keyboard/lock-modifier-bits#num-lock` ❔, `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock-and-num-lock` ❔, `kitty-keyboard-protocol/keyboard/lock-modifier-bits#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T143256Z-fe56`, whole run, recorded 2026-11-27T14:32:56Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e2f0d80e34eff22e32081f8a7b5af707b4c98615c40c90c3131f82f536b10146.
- Note from test `kitty-keyboard-protocol/keyboard/lock-modifier-bits#num-lock`: Foot has no admitted compound lock action
- Note from test `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock-and-num-lock`: Foot has no admitted compound lock action
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-modifier-as-key"></a>

## ❌ When a modifier reports itself

Tapping a modifier is normally silent. Asking for every key as an escape code can report the modifier itself, and enabling event types can report its release too. The demo shows one gesture: Tap and release left Shift.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![When a modifier reports itself on foot on an isolated Wayland display (test demo)](run.lisp.evidence/2026-11-27T143256Z-fe56/1/8/captures/kitty-keyboard-protocol-keyboard-modifier-as-key--demo.png)

**What went wrong**

- Test *control-left*: expected the terminal to send `ESC [ 5 7 4 4 2 ; 5 u`; it sent `ESC [ 5 7 4 4 2 u`
- Test *alt-left*: expected the terminal to send `ESC [ 5 7 4 4 3 ; 3 u`; it sent `ESC [ 5 7 4 4 3 u`
- Test *super-left*: expected the terminal to send `ESC [ 5 7 4 4 4 ; 9 u`; it sent `ESC [ 5 7 4 4 4 u`

Rows expected: 16. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-as-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-as-key` · status draft · tests `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-left` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#control-left` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-left` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#super-left` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T143256Z-fe56`, whole run, recorded 2026-11-27T14:32:56Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e2f0d80e34eff22e32081f8a7b5af707b4c98615c40c90c3131f82f536b10146.
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#control-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 50 59 53 117))`; input bytes `ESC [ 5 7 4 4 2 u (fail) [hex: 1B 5B 35 37 34 34 32 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 51 59 51 117))`; input bytes `ESC [ 5 7 4 4 3 u (fail) [hex: 1B 5B 35 37 34 34 33 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#super-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 52 59 57 117))`; input bytes `ESC [ 5 7 4 4 4 u (fail) [hex: 1B 5B 35 37 34 34 34 75] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-shifted-alternate-key"></a>

## ❔ How Shift changes a shortcut report

Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. Other terminals may omit the uppercase letter. The demo uses one key tap: Tap and release I while holding Ctrl and Shift.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

![How Shift changes a shortcut report on foot on an isolated Wayland display (test demo)](run.lisp.evidence/2026-11-27T143256Z-fe56/1/10/captures/kitty-keyboard-protocol-keyboard-shifted-alternate-key--demo.png)

Rows expected: 1. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/shifted-alternate-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/shifted-alternate-key` · status draft · tests `kitty-keyboard-protocol/keyboard/shifted-alternate-key#i` ✅, `kitty-keyboard-protocol/keyboard/shifted-alternate-key#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T143256Z-fe56`, whole run, recorded 2026-11-27T14:32:56Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e2f0d80e34eff22e32081f8a7b5af707b4c98615c40c90c3131f82f536b10146.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-super-hyper-meta-mask"></a>

## ❌ Separate bits for Super, Hyper and Meta

Super, Hyper and Meta each have their own modifier bit. Pressing them together combines those bits, and reporting all keys also identifies the modifier keys themselves. The demo shows one gesture: Tap A while holding Super.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![Separate bits for Super, Hyper and Meta on foot on an isolated Wayland display (test demo)](run.lisp.evidence/2026-11-27T143256Z-fe56/1/12/captures/kitty-keyboard-protocol-keyboard-super-hyper-meta-mask--demo.png)

**What went wrong**

- Test *super*: expected the terminal to send `ESC [ 5 7 4 4 4 ; 9 u + ESC [ 9 7 ; 9 u`; it sent `ESC [ 9 7 ; 9 u`
- Test *demo*: expected the terminal to send `ESC [ 5 7 4 4 4 ; 9 u + ESC [ 9 7 ; 9 u`; it sent `ESC [ 9 7 ; 9 u`

Rows expected: 4. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/super-hyper-meta-mask/README.md)

<sub>`kitty-keyboard-protocol/keyboard/super-hyper-meta-mask` · status draft · tests `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T143256Z-fe56`, whole run, recorded 2026-11-27T14:32:56Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e2f0d80e34eff22e32081f8a7b5af707b4c98615c40c90c3131f82f536b10146.
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 52 59 57 117 27 91 57 55 59 57 117))`; input bytes `ESC [ 9 7 ; 9 u (fail) [hex: 1B 5B 39 37 3B 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#demo`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 52 59 57 117 27 91 57 55 59 57 117))`; input bytes `ESC [ 9 7 ; 9 u (fail) [hex: 1B 5B 39 37 3B 39 75] (gui)`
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
| kitty-keyboard-protocol | — (0/2, n<10) | 50% (2/4) | 4 | 0 | 2 | 0 | 0 | 2 | 0 | 0 |
| kitty-keyboard-protocol (own) | — (0/2, n<10) | 50% (2/4) | 4 | 0 | 2 | 0 | 0 | 2 | 0 | 0 |

### Probe

| | |
|---|---|
| device attributes (DA1) | `?62;4;22;28;52c` |
| secondary device attributes (DA2) | `>1;012800;0c` |
| version (XTVERSION) | `foot(1.28.0)` |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level claimed on the wire | Level 2 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:answered` |
| cursor and tab-stop report (DECRQPSR) | `:unanswered` |
| xterm policy (OSC 60/61) | `nil` |
| screen checksum (DECRQCRA) | `:unanswered` |

<details><summary>About this capture</summary>

- Run `2026-11-27T143256Z-fe56`, whole run, recorded 2026-11-27T14:32:56Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e2f0d80e34eff22e32081f8a7b5af707b4c98615c40c90c3131f82f536b10146.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
