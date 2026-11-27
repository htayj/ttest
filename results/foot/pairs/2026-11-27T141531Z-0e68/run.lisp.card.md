# How foot on an isolated Wayland display did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

foot running in a private headless sway display, with an 80-column, 24-row text area and fixed DejaVu Sans Mono fonts. Keys and primary-selection paste are delivered through Wayland; screenshots show the text area without window borders.

This run recorded outcomes for 2 behaviours: 2 unobservable.

<sub>ttest scorecard · terminal `foot` 1.28.0 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❔ unobservable | [A shortcut can report its US key position](#kitty-keyboard-protocol-keyboard-base-layout-alternate-key) | Changing the active layout changes which letter the key produces. |
| ❔ unobservable | [Codes for keys that do not type text](#kitty-keyboard-protocol-keyboard-functional-key-codes) | With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key. |

<a id="kitty-keyboard-protocol-keyboard-base-layout-alternate-key"></a>

## ❔ A shortcut can report its US key position

Changing the active layout changes which letter the key produces. The demo holds Ctrl and taps the US Y position while German is active. The report gives both letters, even though Shift is not held.

**What you should see:** The first byte line shows Kitty's expected report: 122 names lowercase Z and 121 names lowercase Y. The empty slot between the two colons means there is no shifted letter. The second line shows what the terminal actually sent. ESC names the escape byte.

![A shortcut can report its US key position on foot on an isolated Wayland display (test demo)](run.lisp.evidence/2026-11-27T141531Z-0e68/1/2/captures/kitty-keyboard-protocol-keyboard-base-layout-alternate-key--demo.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *y*: this could not be checked
- Test *demo*: this could not be checked

Rows expected: 1. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/base-layout-alternate-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/base-layout-alternate-key` · status draft · tests `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#y` ❔, `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T141531Z-0e68`, whole run, recorded 2026-11-27T14:15:31Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e2f0d80e34eff22e32081f8a7b5af707b4c98615c40c90c3131f82f536b10146.
- Note from test `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#y`: Keyboard fixtures have no admitted Foot route
- Note from test `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#demo`: Keyboard fixtures have no admitted Foot route
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-functional-key-codes"></a>

## ❔ Codes for keys that do not type text

With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key. The demo uses one key tap: Tap and release F6.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

*No screenshot was captured for this behaviour in this run.*

Rows expected: 65. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-codes/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-codes` · status draft · tests `kitty-keyboard-protocol/keyboard/functional-key-codes#escape` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#enter` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#tab` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#backspace` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#insert` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#delete` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#page-up` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#page-down` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#up` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#down` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T141531Z-0e68`, whole run, recorded 2026-11-27T14:15:31Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e2f0d80e34eff22e32081f8a7b5af707b4c98615c40c90c3131f82f536b10146.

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
| kitty-keyboard-protocol | — | 0% (0/2) | 2 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| kitty-keyboard-protocol (own) | — | 0% (0/2) | 2 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |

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

- Run `2026-11-27T141531Z-0e68`, whole run, recorded 2026-11-27T14:15:31Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e2f0d80e34eff22e32081f8a7b5af707b4c98615c40c90c3131f82f536b10146.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
