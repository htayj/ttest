# How Contour in an isolated X11 window did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

Contour running on a private display with a fixed font and a fresh configuration, with its tab bar, status line, scrollbar and animations turned off. Screenshots show this application's own output; they are not borrowed from another terminal.

This run recorded outcomes for 4 behaviours: 2 fail, 1 unobservable, 1 not-applicable.

<sub>ttest scorecard · terminal `contour` 0.8.0.9335 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❔ unobservable | [How Shift changes a shortcut report](#kitty-keyboard-protocol-keyboard-shifted-alternate-key) | Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. |
| ➖ not-applicable | [Which keyboard settings survive when the history fills up?](#kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest) | Think of eight spaces for saved settings. |
| ❌ fail | [Resetting settings after popping past saved levels](#kitty-keyboard-protocol-keyboard-stack-underflow) | Restoring more saved keyboard settings than exist should turn all extra features off. |
| ❌ fail | [Separate bits for Super, Hyper and Meta](#kitty-keyboard-protocol-keyboard-super-hyper-meta-mask) | Super, Hyper and Meta each have their own modifier bit. |

<a id="kitty-keyboard-protocol-keyboard-shifted-alternate-key"></a>

## ❔ How Shift changes a shortcut report

Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. Other terminals may omit the uppercase letter. The demo uses one key tap: Tap and release I while holding Ctrl and Shift.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

![How Shift changes a shortcut report on Contour in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-27T053942Z-21df/1/1/captures/kitty-keyboard-protocol-keyboard-shifted-alternate-key--demo.png)

Rows expected: 1. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/shifted-alternate-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/shifted-alternate-key` · status draft · tests `kitty-keyboard-protocol/keyboard/shifted-alternate-key#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T053942Z-21df`, whole run, recorded 2026-11-27T05:39:42Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest"></a>

## ➖ Which keyboard settings survive when the history fills up?

Think of eight spaces for saved settings. Adding a ninth should keep the newest eight in order and forget the oldest. The test also checks ordinary restoration while there is still room.

**What you should see:** The demo labels the expected countdown. Each reply is checked on the way down from 9 to 2. The final line should show a zero instead of 1.

*No screenshot was captured for this behaviour in this run.*

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest/README.md)

<sub>`kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest` · status draft · tests `kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest#scored` ➖, `kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest#demo` ➖</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T053942Z-21df`, whole run, recorded 2026-11-27T05:39:42Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Note from test `kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest#scored`: fixture requires an independently audited matching keyboard stack capacity
- Note from test `kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest#demo`: fixture requires an independently audited matching keyboard stack capacity

</details>

<a id="kitty-keyboard-protocol-keyboard-stack-underflow"></a>

## ❌ Resetting settings after popping past saved levels

Restoring more saved keyboard settings than exist should turn all extra features off. The demo saves one level, restores two, and tries once more; both final answers should contain 0.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 0 u.

![Resetting settings after popping past saved levels on Contour in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-27T053942Z-21df/1/5/captures/kitty-keyboard-protocol-keyboard-stack-underflow--demo.png)

**What went wrong**

- Test *scored*: expected an answer like `ESC [ ? 0 u`; it answered `ESC [ ? 1 u`
- Test *demo*: expected an answer like `ESC [ ? 0 u`; it answered `ESC [ ? 1 u`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/stack-underflow/README.md)

<sub>`kitty-keyboard-protocol/keyboard/stack-underflow` · status Awaiting re-verification (recorded: verified) · tests `kitty-keyboard-protocol/keyboard/stack-underflow#scored` ❌, `kitty-keyboard-protocol/keyboard/stack-underflow#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T053942Z-21df`, whole run, recorded 2026-11-27T05:39:42Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-super-hyper-meta-mask"></a>

## ❌ Separate bits for Super, Hyper and Meta

Super, Hyper and Meta each have their own modifier bit. Pressing them together combines those bits, and reporting all keys also identifies the modifier keys themselves. The demo shows one gesture: Tap A while holding Super.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![Separate bits for Super, Hyper and Meta on Contour in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-27T053942Z-21df/1/10/captures/kitty-keyboard-protocol-keyboard-super-hyper-meta-mask--demo.png)

**What went wrong**

- Test *super*: expected the terminal to send `ESC [ 5 7 4 4 4 ; 9 u + ESC [ 9 7 ; 9 u`; it sent `ESC [ 5 7 4 4 6 ; 9 u + ESC [ 9 7 ; 9 u`
- Test *hyper*: expected the terminal to send `ESC [ 5 7 4 5 1 ; 1 7 u + ESC [ 9 7 ; 1 7 u`; it sent `ESC [ 5 7 4 5 1 u + ESC [ 9 7 u`
- Test *meta*: expected the terminal to send `ESC [ 5 7 4 5 2 ; 3 3 u + ESC [ 9 7 ; 3 3 u`; it sent `ESC [ 5 7 4 4 6 ; 9 u + ESC [ 9 7 ; 9 u`
- Test *super-and-hyper-and-meta*: expected the terminal to send `ESC [ 5 7 4 4 4 ; 9 u + ESC [ 5 7 4 5 1 ; 2 5 u + ESC [ 5 7 4 5 2 ; 5 7 u + ESC [ 9 7 ; 5 7 u`; it sent `ESC [ 5 7 4 4 6 ; 9 u + ESC [ 5 7 4 5 1 u + ESC [ 5 7 4 4 6 ; 9 u + ESC [ 9 7 ; 9 u`
- Test *demo*: expected the terminal to send `ESC [ 5 7 4 4 4 ; 9 u + ESC [ 9 7 ; 9 u`; it sent `ESC [ 5 7 4 4 6 ; 9 u + ESC [ 9 7 ; 9 u`

Rows expected: 4. Stimuli admitted: 11. Stimuli proven delivered: 11. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/super-hyper-meta-mask/README.md)

<sub>`kitty-keyboard-protocol/keyboard/super-hyper-meta-mask` · status draft · tests `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#hyper` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#meta` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super-and-hyper-and-meta` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T053942Z-21df`, whole run, recorded 2026-11-27T05:39:42Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 52 59 57 117 27 91 57 55 59 57 117))`; input bytes `ESC [ 5 7 4 4 6 ; 9 u + ESC [ 9 7 ; 9 u (fail) [hex: 1B 5B 35 37 34 34 36 3B 39 75 1B 5B 39 37 3B 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#hyper`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 49 59 49 55 117 27 91 57 55 59 49 55 117))`; input bytes `ESC [ 5 7 4 5 1 u + ESC [ 9 7 u (fail) [hex: 1B 5B 35 37 34 35 31 75 1B 5B 39 37 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#meta`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 50 59 51 51 117 27 91 57 55 59 51 51 117))`; input bytes `ESC [ 5 7 4 4 6 ; 9 u + ESC [ 9 7 ; 9 u (fail) [hex: 1B 5B 35 37 34 34 36 3B 39 75 1B 5B 39 37 3B 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super-and-hyper-and-meta`: expected `(:INPUT  (:BYTES 27 91 53 55 52 52 52 59 57 117 27 91 53 55 52 53 49 59 50 53 117 27 91   53 55 52 53 50 59 53 55 117 27 91 57 55 59 53 55 117))`; input bytes `ESC [ 5 7 4 4 6 ; 9 u + ESC [ 5 7 4 5 1 u + ESC [ 5 7 4 4 6 ; 9 u + ESC [ 9 7 ; 9 u (fail) [hex: 1B 5B 35 37 34 34 36 3B 39 75 1B 5B 35 37 34 35 31 75 1B 5B 35 37 34 34 36 3B 39 75 1B 5B 39 37 3B 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#demo`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 52 59 57 117 27 91 57 55 59 57 117))`; input bytes `ESC [ 5 7 4 4 6 ; 9 u + ESC [ 9 7 ; 9 u (fail) [hex: 1B 5B 35 37 34 34 36 3B 39 75 1B 5B 39 37 3B 39 75] (gui)`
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
| kitty-keyboard-protocol | — (0/1, n<10) | 50% (1/2) | 3 | 0 | 1 | 0 | 0 | 1 | 1 | 0 |
| kitty-keyboard-protocol (own) | — (0/1, n<10) | 50% (1/2) | 3 | 0 | 1 | 0 | 0 | 1 | 1 | 0 |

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

- Run `2026-11-27T053942Z-21df`, whole run, recorded 2026-11-27T05:39:42Z.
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
