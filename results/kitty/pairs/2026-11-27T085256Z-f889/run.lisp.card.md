# How kitty in an isolated X11 window did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

kitty running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

This run recorded outcomes for 3 behaviours: 1 fail, 2 unobservable.

<sub>ttest scorecard · terminal `kitty` 0.50.0 · standard `kitty-keyboard-protocol`</sub>

Scope: declared claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❔ unobservable | [When Enter, Tab and Backspace report releases](#kitty-keyboard-protocol-keyboard-editing-key-release-gated) | Turning on event reporting alone does not make the editing keys report releases. |
| ❌ fail | [Traditional Enter, Escape and Tab bytes](#kitty-keyboard-protocol-keyboard-legacy-c0-keys) | Enter, Escape, Backspace, Tab and Space can send a single byte rather than a named key report. |
| ❔ unobservable | [Which bytes Control shortcuts send](#kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map) | Control changes selected letters, punctuation and digits into control bytes. |

<a id="kitty-keyboard-protocol-keyboard-editing-key-release-gated"></a>

## ❔ When Enter, Tab and Backspace report releases

Turning on event reporting alone does not make the editing keys report releases. They need both escape-code reporting for all keys and event reporting to send the extra release bytes. The demo uses one key tap: Tap and release Enter with both options on.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![When Enter, Tab and Backspace report releases on kitty in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-27T085256Z-f889/1/1/captures/kitty-keyboard-protocol-keyboard-editing-key-release-gated--demo.png)

Rows expected: 3. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/editing-key-release-gated/README.md)

<sub>`kitty-keyboard-protocol/keyboard/editing-key-release-gated` · status draft · tests `kitty-keyboard-protocol/keyboard/editing-key-release-gated#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T085256Z-f889`, whole run, recorded 2026-11-27T08:52:56Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-c0-keys"></a>

## ❌ Traditional Enter, Escape and Tab bytes

Enter, Escape, Backspace, Tab and Space can send a single byte rather than a named key report. The modifier combinations have their own legacy meanings. The demo uses one key tap: Tap Shift+Tab.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional Enter, Escape and Tab bytes on kitty in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-27T085256Z-f889/1/5/captures/kitty-keyboard-protocol-keyboard-legacy-c0-keys--demo.png)

**What went wrong**

- Test *backspace*: expected the terminal to send `0x08`; it sent nothing
- Test *tab*: expected the terminal to send `0x09`; it sent nothing

Rows expected: 5. Stimuli admitted: 14. Stimuli proven delivered: 14. Rows matched: 1.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-c0-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-c0-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-c0-keys#backspace` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#tab` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#space` ✅, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T085256Z-f889`, whole run, recorded 2026-11-27T08:52:56Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#backspace`: expected `(:INPUT (:BYTES 8))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#tab`: expected `(:INPUT (:BYTES 9))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map"></a>

## ❔ Which bytes Control shortcuts send

Control changes selected letters, punctuation and digits into control bytes. Some digits retain their printable byte. The demo uses one key tap: Tap Control+I.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

*No screenshot was captured for this behaviour in this run.*

Rows expected: 46. Stimuli admitted: 5. Stimuli proven delivered: 5. Rows matched: 5.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#slash` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-0` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-1` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-2` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-3` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T085256Z-f889`, whole run, recorded 2026-11-27T08:52:56Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.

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
| kitty-keyboard-protocol | — (0/1, n<10) | 33.3% (1/3) | 3 | 0 | 1 | 0 | 0 | 2 | 0 | 0 |
| kitty-keyboard-protocol (own) | — (0/1, n<10) | 33.3% (1/3) | 3 | 0 | 1 | 0 | 0 | 2 | 0 | 0 |

### Probe

| | |
|---|---|
| device attributes (DA1) | `?62;52;c` |
| secondary device attributes (DA2) | `>1;4000;50c` |
| version (XTVERSION) | `kitty(0.50.0)` |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level claimed on the wire | Level 2 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:answered` |
| cursor and tab-stop report (DECRQPSR) | `:unanswered` |
| xterm policy (OSC 60/61) | `nil` |
| screen checksum (DECRQCRA) | `:unanswered` |

<details><summary>About this capture</summary>

- Run `2026-11-27T085256Z-f889`, whole run, recorded 2026-11-27T08:52:56Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
