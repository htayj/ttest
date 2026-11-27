# How foot on an isolated Wayland display did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

foot running in a private headless sway display, with an 80-column, 24-row text area and fixed DejaVu Sans Mono fonts. Keys and primary-selection paste are delivered through Wayland; screenshots show the text area without window borders.

This run recorded outcomes for 2 behaviours: 1 fail, 1 unobservable.

<sub>ttest scorecard · terminal `foot` 1.28.0 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Traditional editing-key reports](#kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys) | Insert, Delete, Page Up, Page Down and Menu identify themselves with a number and a tilde. |
| ❔ unobservable | [Traditional function-key reports](#kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12) | The twelve function keys send short legacy reports. |

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys"></a>

## ❌ Traditional editing-key reports

Insert, Delete, Page Up, Page Down and Menu identify themselves with a number and a tilde. A modifier adds a second number. The demo uses one key tap: Tap Insert.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional editing-key reports on foot on an isolated Wayland display (test demo)](run.lisp.evidence/2026-11-27T104652Z-f7e4/1/5/captures/kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys--demo.png)

**What went wrong**

- Test *insert*: expected the terminal to send `ESC [ 2 ; 2 ~`; it sent nothing
- Test *page-up*: expected the terminal to send `ESC [ 5 ; 2 ~`; it sent nothing
- Test *page-down*: expected the terminal to send `ESC [ 6 ; 2 ~`; it sent nothing

Rows expected: 5. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#insert` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#delete` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-up` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-down` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T104652Z-f7e4`, whole run, recorded 2026-11-27T10:46:52Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e2f0d80e34eff22e32081f8a7b5af707b4c98615c40c90c3131f82f536b10146.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#insert`: expected `(:INPUT (:BYTES 27 91 50 59 50 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-up`: expected `(:INPUT (:BYTES 27 91 53 59 50 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-down`: expected `(:INPUT (:BYTES 27 91 54 59 50 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12"></a>

## ❔ Traditional function-key reports

The twelve function keys send short legacy reports. Depending on the key, the report ends in a letter or a tilde. The demo uses one key tap: Tap F3.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

- Test *f1*: this could not be checked
- Test *f2*: this could not be checked
- Test *f3*: this could not be checked
- Test *f4*: this could not be checked
- Test *f5*: this could not be checked
- Test *f6*: this could not be checked
- Test *f7*: this could not be checked

Rows expected: 12. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f1` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f2` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f3` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f4` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f5` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f6` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f7` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T104652Z-f7e4`, whole run, recorded 2026-11-27T10:46:52Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e2f0d80e34eff22e32081f8a7b5af707b4c98615c40c90c3131f82f536b10146.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f1`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f2`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f3`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f4`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f5`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f6`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f7`: No pinned terminfo bytes for this key chord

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
| kitty-keyboard-protocol | — (0/1, n<10) | 50% (1/2) | 2 | 0 | 1 | 0 | 0 | 1 | 0 | 0 |
| kitty-keyboard-protocol (own) | — (0/1, n<10) | 50% (1/2) | 2 | 0 | 1 | 0 | 0 | 1 | 0 | 0 |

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

- Run `2026-11-27T104652Z-f7e4`, whole run, recorded 2026-11-27T10:46:52Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e2f0d80e34eff22e32081f8a7b5af707b4c98615c40c90c3131f82f536b10146.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
