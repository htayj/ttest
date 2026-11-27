# How Contour in an isolated X11 window did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

Contour running on a private display with a fixed font and a fresh configuration, with its tab bar, status line, scrollbar and animations turned off. Screenshots show this application's own output; they are not borrowed from another terminal.

This run recorded outcomes for 8 behaviours: 6 pass, 1 fail, 1 unobservable.

<sub>ttest scorecard · terminal `contour` 0.8.0.9335 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Adding keyboard settings without clearing others](#kitty-keyboard-protocol-keyboard-or-flags) | A program can enable additional keyboard features without losing those already enabled. |
| ✅ pass | [Restoring one saved keyboard setting](#kitty-keyboard-protocol-keyboard-pop-default-one) | A program can restore its last saved keyboard settings. |
| ❌ fail | [Saving settings with a temporary empty mask](#kitty-keyboard-protocol-keyboard-push-default-zero) | A program can save the current keyboard settings and temporarily turn all extra features off. |
| ✅ pass | [Reading the current keyboard settings](#kitty-keyboard-protocol-keyboard-query-current-flags) | Programs can ask which keyboard features are enabled without changing them. |
| ✅ pass | [Reporting when Escape is released](#kitty-keyboard-protocol-keyboard-release-event) | A program can ask when a key is released, not just when it is pressed. |
| ❔ unobservable | [Distinguishing a repeated key from its first press](#kitty-keyboard-protocol-keyboard-repeat-event) | Holding Escape sends a first press, then repeats, then a release. |
| ✅ pass | [Replacing keyboard settings](#kitty-keyboard-protocol-keyboard-replace-flags) | A program can replace its keyboard settings instead of adding to them. |
| ✅ pass | [How Shift changes a shortcut report](#kitty-keyboard-protocol-keyboard-shifted-alternate-key) | Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. |

<a id="kitty-keyboard-protocol-keyboard-or-flags"></a>

## ✅ Adding keyboard settings without clearing others

A program can enable additional keyboard features without losing those already enabled. The demo starts with feature 1 and adds features 2 and 8; the answer should contain their combined value, 11.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 1 u.

![Adding keyboard settings without clearing others on Contour in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-27T053642Z-94d8/1/2/captures/kitty-keyboard-protocol-keyboard-or-flags--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/or-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/or-flags` · status Awaiting re-verification (recorded: verified) · tests `kitty-keyboard-protocol/keyboard/or-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/or-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T053642Z-94d8`, whole run, recorded 2026-11-27T05:36:42Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-pop-default-one"></a>

## ✅ Restoring one saved keyboard setting

A program can restore its last saved keyboard settings. The demo saves setting 1, temporarily uses 8, and restores one saved setting without specifying a count; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring one saved keyboard setting on Contour in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-27T053642Z-94d8/1/4/captures/kitty-keyboard-protocol-keyboard-pop-default-one--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/pop-default-one/README.md)

<sub>`kitty-keyboard-protocol/keyboard/pop-default-one` · status Awaiting re-verification (recorded: verified) · tests `kitty-keyboard-protocol/keyboard/pop-default-one#scored` ✅, `kitty-keyboard-protocol/keyboard/pop-default-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T053642Z-94d8`, whole run, recorded 2026-11-27T05:36:42Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-push-default-zero"></a>

## ❌ Saving settings with a temporary empty mask

A program can save the current keyboard settings and temporarily turn all extra features off. The demo saves setting 9, checks that the temporary setting is 0, then restores 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Saving settings with a temporary empty mask on Contour in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-27T053642Z-94d8/1/6/captures/kitty-keyboard-protocol-keyboard-push-default-zero--demo.png)

**What went wrong**

- Test *scored*: expected an answer like `ESC [ ? 0 u`; it answered `ESC [ ? 1 u`
- Test *demo*: expected an answer like `ESC [ ? 0 u`; it answered `ESC [ ? 1 u`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/push-default-zero/README.md)

<sub>`kitty-keyboard-protocol/keyboard/push-default-zero` · status Awaiting re-verification (recorded: verified) · tests `kitty-keyboard-protocol/keyboard/push-default-zero#scored` ❌, `kitty-keyboard-protocol/keyboard/push-default-zero#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T053642Z-94d8`, whole run, recorded 2026-11-27T05:36:42Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-query-current-flags"></a>

## ✅ Reading the current keyboard settings

Programs can ask which keyboard features are enabled without changing them. The demo selects setting 9 and asks twice; the final answer should still contain 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Reading the current keyboard settings on Contour in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-27T053642Z-94d8/1/8/captures/kitty-keyboard-protocol-keyboard-query-current-flags--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/query-current-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/query-current-flags` · status Awaiting re-verification (recorded: verified) · tests `kitty-keyboard-protocol/keyboard/query-current-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/query-current-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T053642Z-94d8`, whole run, recorded 2026-11-27T05:36:42Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-release-event"></a>

## ✅ Reporting when Escape is released

A program can ask when a key is released, not just when it is pressed. The demo taps Escape; the expected bytes contain a press report followed by a release report whose event number is 3.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting when Escape is released on Contour in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-27T053642Z-94d8/1/10/captures/kitty-keyboard-protocol-keyboard-release-event--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/release-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/release-event` · status Awaiting re-verification (recorded: verified) · tests `kitty-keyboard-protocol/keyboard/release-event#scored` ✅, `kitty-keyboard-protocol/keyboard/release-event#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T053642Z-94d8`, whole run, recorded 2026-11-27T05:36:42Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-repeat-event"></a>

## ❔ Distinguishing a repeated key from its first press

Holding Escape sends a first press, then repeats, then a release. With event types enabled a program can tell them apart. The library cross-check encodes explicit events; it does not measure a physical hold.

**What you should see:** The Gesture line says to hold Escape once. The observed bytes start with ESC \[ 27 u (or an explicit first press), followed by one or more reports ending in :2u and a final :3u. The number of repeats can vary. On the repeat-off control there are none.

![Distinguishing a repeated key from its first press on Contour in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-27T053642Z-94d8/1/12/captures/kitty-keyboard-protocol-keyboard-repeat-event--demo.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not send this terminal the input this check needs
- Test *demo*: the test could not send this terminal the input this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/repeat-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/repeat-event` · status draft · tests `kitty-keyboard-protocol/keyboard/repeat-event#scored` ❔, `kitty-keyboard-protocol/keyboard/repeat-event#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T053642Z-94d8`, whole run, recorded 2026-11-27T05:36:42Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Note from test `kitty-keyboard-protocol/keyboard/repeat-event#scored`: Controller action capability :ESCAPE-HOLD is unavailable
- Note from test `kitty-keyboard-protocol/keyboard/repeat-event#demo`: Controller action capability :ESCAPE-HOLD is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-replace-flags"></a>

## ✅ Replacing keyboard settings

A program can replace its keyboard settings instead of adding to them. The demo tries several settings, including turning them all off, and finishes with setting 8; the answer should contain 8.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 8 u.

![Replacing keyboard settings on Contour in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-27T053642Z-94d8/1/14/captures/kitty-keyboard-protocol-keyboard-replace-flags--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/replace-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/replace-flags` · status Awaiting re-verification (recorded: verified) · tests `kitty-keyboard-protocol/keyboard/replace-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/replace-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T053642Z-94d8`, whole run, recorded 2026-11-27T05:36:42Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-shifted-alternate-key"></a>

## ✅ How Shift changes a shortcut report

Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. Other terminals may omit the uppercase letter. The demo uses one key tap: Tap and release I while holding Ctrl and Shift.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

*No screenshot was captured for this behaviour in this run.*

Rows expected: 1. Stimuli admitted: 2. Stimuli proven delivered: 2. Rows matched: 1.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/shifted-alternate-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/shifted-alternate-key` · status draft · tests `kitty-keyboard-protocol/keyboard/shifted-alternate-key#i` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T053642Z-94d8`, whole run, recorded 2026-11-27T05:36:42Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.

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
| kitty-keyboard-protocol | — (1/1, n<10) | 50% (1/2) | 2 | 1 | 0 | 0 | 0 | 1 | 0 | 0 |
| kitty-keyboard-protocol (own) | — (1/1, n<10) | 50% (1/2) | 2 | 1 | 0 | 0 | 0 | 1 | 0 | 0 |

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

- Run `2026-11-27T053642Z-94d8`, whole run, recorded 2026-11-27T05:36:42Z.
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
