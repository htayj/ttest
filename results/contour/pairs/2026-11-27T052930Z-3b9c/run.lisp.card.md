# How Contour in an isolated X11 window did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

Contour running on a private display with a fixed font and a fresh configuration, with its tab bar, status line, scrollbar and animations turned off. Screenshots show this application's own output; they are not borrowed from another terminal.

This run recorded outcomes for 4 behaviours: 3 pass, 1 fail.

<sub>ttest scorecard · terminal `contour` 0.8.0.9335 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [When a modifier reports itself](#kitty-keyboard-protocol-keyboard-modifier-as-key) | Tapping a modifier is normally silent. |
| ✅ pass | [Combining Shift and Control in a key report](#kitty-keyboard-protocol-keyboard-modifier-mask) | A key report can identify several held modifier keys together. |
| ✅ pass | [Restoring several saved settings at once](#kitty-keyboard-protocol-keyboard-multi-pop) | A program can discard several temporary keyboard settings in one operation. |
| ✅ pass | [Restoring nested keyboard settings in order](#kitty-keyboard-protocol-keyboard-nested-stack) | Programs can save settings inside other temporary settings, like putting one bookmark inside another. |

<a id="kitty-keyboard-protocol-keyboard-modifier-as-key"></a>

## ❌ When a modifier reports itself

Tapping a modifier is normally silent. Asking for every key as an escape code can report the modifier itself, and enabling event types can report its release too. The demo shows one gesture: Tap and release left Shift.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![When a modifier reports itself on Contour in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-27T052930Z-3b9c/1/9/captures/kitty-keyboard-protocol-keyboard-modifier-as-key--demo.png)

**What went wrong**

- Test *alt-right*: expected the terminal to send `ESC [ 5 7 4 4 9 ; 3 u`; it sent `ESC [ 5 7 4 4 3 ; 3 u`
- Test *super-left*: expected the terminal to send `ESC [ 5 7 4 4 4 ; 9 u`; it sent `ESC [ 5 7 4 4 6 ; 9 u`
- Test *super-right*: expected the terminal to send `ESC [ 5 7 4 5 0 ; 9 u`; it sent `ESC [ 5 7 4 4 6 ; 9 u`
- Test *hyper-right*: expected the terminal to send `ESC [ 5 7 4 5 1 ; 1 7 u`; it sent `ESC [ 5 7 4 5 1 u`
- Test *meta-right*: expected the terminal to send `ESC [ 5 7 4 5 2 ; 3 3 u`; it sent `ESC [ 5 7 4 4 6 ; 9 u`
- Test *iso-level3-shift*: expected the terminal to send `ESC [ 5 7 4 5 3 u`; it sent nothing
- Test *iso-level5-shift*: expected the terminal to send `ESC [ 5 7 4 5 4 u`; it sent nothing

Rows expected: 15. Stimuli admitted: 27. Stimuli proven delivered: 27. Rows matched: 1.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-as-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-as-key` · status draft · tests `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-left` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#super-left` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#super-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level3-shift` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level5-shift` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T052930Z-3b9c`, whole run, recorded 2026-11-27T05:29:30Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 57 59 51 117))`; input bytes `ESC [ 5 7 4 4 3 ; 3 u (fail) [hex: 1B 5B 35 37 34 34 33 3B 33 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#super-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 52 59 57 117))`; input bytes `ESC [ 5 7 4 4 6 ; 9 u (fail) [hex: 1B 5B 35 37 34 34 36 3B 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#super-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 48 59 57 117))`; input bytes `ESC [ 5 7 4 4 6 ; 9 u (fail) [hex: 1B 5B 35 37 34 34 36 3B 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 49 59 49 55 117))`; input bytes `ESC [ 5 7 4 5 1 u (fail) [hex: 1B 5B 35 37 34 35 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 50 59 51 51 117))`; input bytes `ESC [ 5 7 4 4 6 ; 9 u (fail) [hex: 1B 5B 35 37 34 34 36 3B 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level3-shift`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 51 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level5-shift`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 52 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-modifier-mask"></a>

## ✅ Combining Shift and Control in a key report

A key report can identify several held modifier keys together. The demo taps Control-Shift-I; it should identify lowercase i as 105 and the two held modifiers together as 6.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Combining Shift and Control in a key report on Contour in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-27T052930Z-3b9c/1/11/captures/kitty-keyboard-protocol-keyboard-modifier-mask--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-mask/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-mask` · status Awaiting re-verification (recorded: verified) · tests `kitty-keyboard-protocol/keyboard/modifier-mask#scored` ✅, `kitty-keyboard-protocol/keyboard/modifier-mask#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T052930Z-3b9c`, whole run, recorded 2026-11-27T05:29:30Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-multi-pop"></a>

## ✅ Restoring several saved settings at once

A program can discard several temporary keyboard settings in one operation. The demo saves 1 and then 3, uses 9, and restores two levels at once; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring several saved settings at once on Contour in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-27T052930Z-3b9c/1/13/captures/kitty-keyboard-protocol-keyboard-multi-pop--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/multi-pop/README.md)

<sub>`kitty-keyboard-protocol/keyboard/multi-pop` · status Awaiting re-verification (recorded: verified) · tests `kitty-keyboard-protocol/keyboard/multi-pop#scored` ✅, `kitty-keyboard-protocol/keyboard/multi-pop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T052930Z-3b9c`, whole run, recorded 2026-11-27T05:29:30Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-nested-stack"></a>

## ✅ Restoring nested keyboard settings in order

Programs can save settings inside other temporary settings, like putting one bookmark inside another. The demo saves 1 and then 3, uses 9, and restores 3 followed by 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring nested keyboard settings in order on Contour in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-27T052930Z-3b9c/1/15/captures/kitty-keyboard-protocol-keyboard-nested-stack--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/nested-stack/README.md)

<sub>`kitty-keyboard-protocol/keyboard/nested-stack` · status Awaiting re-verification (recorded: verified) · tests `kitty-keyboard-protocol/keyboard/nested-stack#scored` ✅, `kitty-keyboard-protocol/keyboard/nested-stack#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T052930Z-3b9c`, whole run, recorded 2026-11-27T05:29:30Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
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

- Run `2026-11-27T052930Z-3b9c`, whole run, recorded 2026-11-27T05:29:30Z.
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
