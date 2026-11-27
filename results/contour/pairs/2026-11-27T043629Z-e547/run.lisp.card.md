# How Contour in an isolated X11 window did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

Contour running on a private display with a fixed font and a fresh configuration, with its tab bar, status line, scrollbar and animations turned off. Screenshots show this application's own output; they are not borrowed from another terminal.

This run recorded outcomes for 1 behaviour: 1 fail.

<sub>ttest scorecard · terminal `contour` 0.8.0.9335 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [The number pad can report its own keys](#kitty-keyboard-protocol-keyboard-keypad-distinct-identity) | The same number-pad key can type a number or act as navigation. |

<a id="kitty-keyboard-protocol-keyboard-keypad-distinct-identity"></a>

## ❌ The number pad can report its own keys

The same number-pad key can type a number or act as navigation. Reporting every key as an escape code keeps the keypad identity distinct at either Num Lock setting. The demo shows one gesture: Tap keypad 1 with Num Lock off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *kp-2*: expected the terminal to send `0x0A`; it sent `ESC [ B`
- Test *kp-3*: expected the terminal to send `ESC [ 5 7 4 2 2 u`; it sent `ESC [ 6 ~`
- Test *kp-4*: expected the terminal to send `0x08`; it sent `ESC [ D`
- Test *kp-6*: expected the terminal to send `ESC [ 5 7 4 1 8 u`; it sent `ESC [ C`
- Test *kp-7*: expected the terminal to send `ESC [ 5 7 4 2 3 u`; it sent `ESC [ H`
- Test *kp-8*: expected the terminal to send `ESC [ 5 7 4 1 9 u`; it sent `ESC [ A`
- Test *kp-9*: expected the terminal to send `ESC [ 5 7 4 2 1 u`; it sent `ESC [ 5 ~`
- Test *kp-decimal*: expected the terminal to send `ESC [ 5 7 4 2 6 u`; it sent `ESC [ 3 ~`
- Test *kp-divide*: expected the terminal to send `/`; it sent `ESC [ 5 7 4 1 0 ; 1 2 9 u`
- Test *kp-multiply*: expected the terminal to send `*`; it sent `ESC [ 5 7 4 1 1 ; 1 2 9 u`
- Test *kp-subtract*: expected the terminal to send `-`; it sent `ESC [ 5 7 4 1 2 ; 1 2 9 u`
- Test *kp-add*: expected the terminal to send `+`; it sent `ESC [ 5 7 4 1 3 ; 1 2 9 u`
- Test *kp-enter*: expected the terminal to send `ESC [ 5 7 4 1 4 u`; it sent `ESC [ 5 7 4 1 4 ; 1 2 9 u`

**Why this could not be scored**

- Test *kp-1*: this could not be checked
- Test *kp-5*: this could not be checked

Rows expected: 18. Stimuli admitted: 37. Stimuli proven delivered: 37. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/keypad-distinct-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/keypad-distinct-identity` · status draft · tests `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-1` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-2` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-3` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-4` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-5` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-6` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-7` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-8` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-9` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-decimal` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-divide` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-multiply` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-subtract` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-add` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-enter` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T043629Z-e547`, whole run, recorded 2026-11-27T04:36:29Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-1`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-5`: No pinned terminfo bytes for this key chord
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-2`: expected `(:INPUT (:BYTES 10))`; input bytes `ESC [ B (fail) [hex: 1B 5B 42] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-3`: expected `(:INPUT (:BYTES 27 91 53 55 52 50 50 117))`; input bytes `ESC [ 6 ~ (fail) [hex: 1B 5B 36 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-4`: expected `(:INPUT (:BYTES 8))`; input bytes `ESC [ D (fail) [hex: 1B 5B 44] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-6`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 56 117))`; input bytes `ESC [ C (fail) [hex: 1B 5B 43] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-7`: expected `(:INPUT (:BYTES 27 91 53 55 52 50 51 117))`; input bytes `ESC [ H (fail) [hex: 1B 5B 48] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-8`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 57 117))`; input bytes `ESC [ A (fail) [hex: 1B 5B 41] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-9`: expected `(:INPUT (:BYTES 27 91 53 55 52 50 49 117))`; input bytes `ESC [ 5 ~ (fail) [hex: 1B 5B 35 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-decimal`: expected `(:INPUT (:BYTES 27 91 53 55 52 50 54 117))`; input bytes `ESC [ 3 ~ (fail) [hex: 1B 5B 33 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-divide`: expected `(:INPUT (:BYTES 47))`; input bytes `ESC [ 5 7 4 1 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 34 31 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-multiply`: expected `(:INPUT (:BYTES 42))`; input bytes `ESC [ 5 7 4 1 1 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 34 31 31 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-subtract`: expected `(:INPUT (:BYTES 45))`; input bytes `ESC [ 5 7 4 1 2 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 34 31 32 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-add`: expected `(:INPUT (:BYTES 43))`; input bytes `ESC [ 5 7 4 1 3 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 34 31 33 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-enter`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 52 117))`; input bytes `ESC [ 5 7 4 1 4 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 34 31 34 3B 31 32 39 75] (gui)`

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
| device attributes (DA1) | `?65;1;3;4;7;9;18;21;22;29;52;314c` |
| secondary device attributes (DA2) | `>65;800;0c` |
| version (XTVERSION) | `contour 0.8.0` |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level claimed on the wire | Level 5 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:answered` |
| cursor and tab-stop report (DECRQPSR) | `:answered` |
| xterm policy (OSC 60/61) | `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))` |
| screen checksum (DECRQCRA) | `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)` |

<details><summary>About this capture</summary>

- Run `2026-11-27T043629Z-e547`, whole run, recorded 2026-11-27T04:36:29Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.

<sub>Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.</sub>
