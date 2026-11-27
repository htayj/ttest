# How Rio in an isolated X11 window did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

Rio running on a private display with a fixed font and a fresh configuration, drawn by the software Vulkan driver. Screenshots show this application's own output; they are not borrowed from another terminal.

This run recorded outcomes for 1 behaviour: 1 fail.

<sub>ttest scorecard · terminal `rio` 0.5.28 · standard `kitty-keyboard-protocol`</sub>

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

- Test *digit-1*: expected the terminal to send `ESC [ 4 9 ; 6 u`; it sent `!`
- Test *digit-2*: expected the terminal to send `ESC [ 5 0 ; 6 u`; it sent `0x00`
- Test *digit-3*: expected the terminal to send `ESC [ 5 1 ; 6 u`; it sent `#`
- Test *digit-4*: expected the terminal to send `ESC [ 5 2 ; 6 u`; it sent `$`
- Test *digit-5*: expected the terminal to send `ESC [ 5 3 ; 6 u`; it sent `%`
- Test *digit-6*: expected the terminal to send `ESC [ 5 4 ; 6 u`; it sent `0x1E`
- Test *digit-7*: expected the terminal to send `ESC [ 5 5 ; 6 u`; it sent `&`
- Test *digit-8*: expected the terminal to send `ESC [ 5 6 ; 6 u`; it sent `*`
- Test *digit-9*: expected the terminal to send `ESC [ 5 7 ; 6 u`; it sent `(`
- Test *grave*: expected the terminal to send `````; it sent `0x00`
- Test *bracket-left*: expected the terminal to send `ESC [ 9 1 ; 6 u`; it sent nothing
- Test *bracket-right*: expected the terminal to send `ESC [ 9 3 ; 6 u`; it sent nothing
- Test *backslash*: expected the terminal to send `ESC [ 9 2 ; 6 u`; it sent `0x1C`

Rows expected: 47. Stimuli admitted: 75. Stimuli proven delivered: 75. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-1` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-2` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-3` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-4` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-5` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-6` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-7` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-8` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-9` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#grave` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-left` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-right` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#backslash` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T040028Z-6649`, whole run, recorded 2026-11-27T04:00:28Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 5a7d0ac68f9602c6773338da330da4061d6d59e7371ef37bf8efb03030f58eb8.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-1`: expected `(:INPUT (:BYTES 27 91 52 57 59 54 117))`; input bytes `! (fail) [hex: 21] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-2`: expected `(:INPUT (:BYTES 27 91 53 48 59 54 117))`; input bytes `0x00 (fail) [hex: 00] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-3`: expected `(:INPUT (:BYTES 27 91 53 49 59 54 117))`; input bytes `# (fail) [hex: 23] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-4`: expected `(:INPUT (:BYTES 27 91 53 50 59 54 117))`; input bytes `$ (fail) [hex: 24] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-5`: expected `(:INPUT (:BYTES 27 91 53 51 59 54 117))`; input bytes `% (fail) [hex: 25] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-6`: expected `(:INPUT (:BYTES 27 91 53 52 59 54 117))`; input bytes `0x1E (fail) [hex: 1E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-7`: expected `(:INPUT (:BYTES 27 91 53 53 59 54 117))`; input bytes `& (fail) [hex: 26] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-8`: expected `(:INPUT (:BYTES 27 91 53 54 59 54 117))`; input bytes `* (fail) [hex: 2A] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-9`: expected `(:INPUT (:BYTES 27 91 53 55 59 54 117))`; input bytes `( (fail) [hex: 28] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#grave`: expected `(:INPUT (:BYTES 96))`; input bytes `0x00 (fail) [hex: 00] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-left`: expected `(:INPUT (:BYTES 27 91 57 49 59 54 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-right`: expected `(:INPUT (:BYTES 27 91 57 51 59 54 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#backslash`: expected `(:INPUT (:BYTES 27 91 57 50 59 54 117))`; input bytes `0x1C (fail) [hex: 1C] (gui)`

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
| device attributes (DA1) | `?62;4;6;22;52c` |
| secondary device attributes (DA2) | `>0;528;1c` |
| version (XTVERSION) | `Rio 0.5.28` |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level claimed on the wire | Level 2 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:unanswered` |
| cursor and tab-stop report (DECRQPSR) | `:unanswered` |
| xterm policy (OSC 60/61) | `nil` |
| screen checksum (DECRQCRA) | `:unanswered` |

<details><summary>About this capture</summary>

- Run `2026-11-27T040028Z-6649`, whole run, recorded 2026-11-27T04:00:28Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 5a7d0ac68f9602c6773338da330da4061d6d59e7371ef37bf8efb03030f58eb8.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
