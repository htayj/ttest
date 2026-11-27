# How Contour in an isolated X11 window did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

Contour running on a private display with a fixed font and a fresh configuration, with its tab bar, status line, scrollbar and animations turned off. Screenshots show this application's own output; they are not borrowed from another terminal.

This run recorded outcomes for 2 behaviours: 1 fail, 1 unobservable.

<sub>ttest scorecard · terminal `contour` 0.8.0.9335 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❔ unobservable | [Which bytes Control shortcuts send](#kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map) | Control changes selected letters, punctuation and digits into control bytes. |
| ❌ fail | [Arrow keys in application mode](#kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode) | Application cursor mode changes the bytes of plain arrow, Home and End keys, but not their modified forms. |

<a id="kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map"></a>

## ❔ Which bytes Control shortcuts send

Control changes selected letters, punctuation and digits into control bytes. Some digits retain their printable byte. The demo uses one key tap: Tap Control+I.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Which bytes Control shortcuts send on Contour in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-27T045100Z-5e3a/1/10/captures/kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map--demo.png)

Rows expected: 46. Stimuli admitted: 9. Stimuli proven delivered: 9. Rows matched: 9.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#s` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#t` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#u` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#v` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#w` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#x` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#y` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#z` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#space` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T045100Z-5e3a`, whole run, recorded 2026-11-27T04:51:00Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode"></a>

## ❌ Arrow keys in application mode

Application cursor mode changes the bytes of plain arrow, Home and End keys, but not their modified forms. The demo uses one key tap: Tap Up.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *up*: expected the terminal to send `ESC [ 1 ; 2 A`; it sent nothing
- Test *down*: expected the terminal to send `ESC [ 1 ; 2 B`; it sent nothing
- Test *left*: expected the terminal to send `ESC [ 1 ; 2 D`; it sent nothing
- Test *right*: expected the terminal to send `ESC [ 1 ; 2 C`; it sent nothing
- Test *home*: expected the terminal to send `ESC [ 1 ; 2 H` or `ESC [ 7 ; 2 ~`; it sent nothing

Rows expected: 6. Stimuli admitted: 20. Stimuli proven delivered: 20. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#up` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#down` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#left` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#right` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#home` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T045100Z-5e3a`, whole run, recorded 2026-11-27T04:51:00Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#up`: expected `(:INPUT (:BYTES 27 91 49 59 50 65))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#down`: expected `(:INPUT (:BYTES 27 91 49 59 50 66))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#left`: expected `(:INPUT (:BYTES 27 91 49 59 50 68))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#right`: expected `(:INPUT (:BYTES 27 91 49 59 50 67))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#home`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 49 59 50 72) (:BYTES 27 91 55 59 50 126)))`; input bytes `(empty capture) (fail) [hex: ] (gui)`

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

- Run `2026-11-27T045100Z-5e3a`, whole run, recorded 2026-11-27T04:51:00Z.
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
