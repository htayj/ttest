# How kitty in an isolated X11 window did against kitty, the terminal

kitty running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

This run recorded outcomes for 14 behaviours: 12 pass, 2 unobservable.

<sub>ttest scorecard · terminal `kitty` 0.50.0 · standard `kitty-terminal`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❔ unobservable | [When a modifier reports itself](#kitty-keyboard-protocol-keyboard-modifier-as-key) | Tapping a modifier is normally silent. |
| ✅ pass | [Combining Shift and Control in a key report](#kitty-keyboard-protocol-keyboard-modifier-mask) | A key report can identify several held modifier keys together. |
| ✅ pass | [Restoring several saved settings at once](#kitty-keyboard-protocol-keyboard-multi-pop) | A program can discard several temporary keyboard settings in one operation. |
| ✅ pass | [Restoring nested keyboard settings in order](#kitty-keyboard-protocol-keyboard-nested-stack) | Programs can save settings inside other temporary settings, like putting one bookmark inside another. |
| ✅ pass | [Adding keyboard settings without clearing others](#kitty-keyboard-protocol-keyboard-or-flags) | A program can enable additional keyboard features without losing those already enabled. |
| ✅ pass | [Restoring one saved keyboard setting](#kitty-keyboard-protocol-keyboard-pop-default-one) | A program can restore its last saved keyboard settings. |
| ✅ pass | [Saving settings with a temporary empty mask](#kitty-keyboard-protocol-keyboard-push-default-zero) | A program can save the current keyboard settings and temporarily turn all extra features off. |
| ✅ pass | [Reading the current keyboard settings](#kitty-keyboard-protocol-keyboard-query-current-flags) | Programs can ask which keyboard features are enabled without changing them. |
| ✅ pass | [Reporting when Escape is released](#kitty-keyboard-protocol-keyboard-release-event) | A program can ask when a key is released, not just when it is pressed. |
| ✅ pass | [Distinguishing a repeated key from its first press](#kitty-keyboard-protocol-keyboard-repeat-event) | Holding Escape sends a first press, then repeats, then a release. |
| ✅ pass | [Replacing keyboard settings](#kitty-keyboard-protocol-keyboard-replace-flags) | A program can replace its keyboard settings instead of adding to them. |
| ✅ pass | [Resetting settings after popping past saved levels](#kitty-keyboard-protocol-keyboard-stack-underflow) | Restoring more saved keyboard settings than exist should turn all extra features off. |
| ❔ unobservable | [Red, green and blue squares at the labelled positions](#kitty-graphics-protocol-graphics-opaque-rgb-placement) | Programs can draw pictures at the text cursor. |
| ✅ pass | [Trying a tiny picture without keeping it](#kitty-graphics-protocol-graphics-query-rgb-replies) | A program can send one red dot as a trial picture. |

<a id="kitty-keyboard-protocol-keyboard-modifier-as-key"></a>

## ❔ When a modifier reports itself

Tapping a modifier is normally silent. Asking for every key as an escape code can report the modifier itself, and enabling event types can report its release too. The demo shows one gesture: Tap and release left Shift.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![When a modifier reports itself on kitty in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T204638Z-a71a/1/15/captures/kitty-keyboard-protocol-keyboard-modifier-as-key--demo.png)

Rows expected: 16. Stimuli admitted: 53. Stimuli proven delivered: 53. Rows matched: 14.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-as-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-as-key` · status draft · tests `kitty-keyboard-protocol/keyboard/modifier-as-key#both-control-keys` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-left` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-right` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#control-left` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#control-right` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-left` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-right` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#super-left` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#super-right` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-right` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-right` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level3-shift` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level5-shift` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#scroll-lock` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T204638Z-a71a`, whole run, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-modifier-mask"></a>

## ✅ Combining Shift and Control in a key report

A key report can identify several held modifier keys together. The demo taps Control-Shift-I; it should identify lowercase i as 105 and the two held modifiers together as 6.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Combining Shift and Control in a key report on kitty in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T204638Z-a71a/1/17/captures/kitty-keyboard-protocol-keyboard-modifier-mask--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-mask/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-mask` · status verified · tests `kitty-keyboard-protocol/keyboard/modifier-mask#scored` ✅, `kitty-keyboard-protocol/keyboard/modifier-mask#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T204638Z-a71a`, whole run, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-multi-pop"></a>

## ✅ Restoring several saved settings at once

A program can discard several temporary keyboard settings in one operation. The demo saves 1 and then 3, uses 9, and restores two levels at once; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring several saved settings at once on kitty in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T204638Z-a71a/1/19/captures/kitty-keyboard-protocol-keyboard-multi-pop--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/multi-pop/README.md)

<sub>`kitty-keyboard-protocol/keyboard/multi-pop` · status verified · tests `kitty-keyboard-protocol/keyboard/multi-pop#scored` ✅, `kitty-keyboard-protocol/keyboard/multi-pop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T204638Z-a71a`, whole run, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-nested-stack"></a>

## ✅ Restoring nested keyboard settings in order

Programs can save settings inside other temporary settings, like putting one bookmark inside another. The demo saves 1 and then 3, uses 9, and restores 3 followed by 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring nested keyboard settings in order on kitty in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T204638Z-a71a/1/21/captures/kitty-keyboard-protocol-keyboard-nested-stack--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/nested-stack/README.md)

<sub>`kitty-keyboard-protocol/keyboard/nested-stack` · status verified · tests `kitty-keyboard-protocol/keyboard/nested-stack#scored` ✅, `kitty-keyboard-protocol/keyboard/nested-stack#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T204638Z-a71a`, whole run, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-or-flags"></a>

## ✅ Adding keyboard settings without clearing others

A program can enable additional keyboard features without losing those already enabled. The demo starts with feature 1 and adds features 2 and 8; the answer should contain their combined value, 11.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 1 u.

![Adding keyboard settings without clearing others on kitty in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T204638Z-a71a/1/23/captures/kitty-keyboard-protocol-keyboard-or-flags--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/or-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/or-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/or-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/or-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T204638Z-a71a`, whole run, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-pop-default-one"></a>

## ✅ Restoring one saved keyboard setting

A program can restore its last saved keyboard settings. The demo saves setting 1, temporarily uses 8, and restores one saved setting without specifying a count; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring one saved keyboard setting on kitty in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T204638Z-a71a/1/25/captures/kitty-keyboard-protocol-keyboard-pop-default-one--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/pop-default-one/README.md)

<sub>`kitty-keyboard-protocol/keyboard/pop-default-one` · status verified · tests `kitty-keyboard-protocol/keyboard/pop-default-one#scored` ✅, `kitty-keyboard-protocol/keyboard/pop-default-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T204638Z-a71a`, whole run, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-push-default-zero"></a>

## ✅ Saving settings with a temporary empty mask

A program can save the current keyboard settings and temporarily turn all extra features off. The demo saves setting 9, checks that the temporary setting is 0, then restores 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Saving settings with a temporary empty mask on kitty in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T204638Z-a71a/1/27/captures/kitty-keyboard-protocol-keyboard-push-default-zero--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/push-default-zero/README.md)

<sub>`kitty-keyboard-protocol/keyboard/push-default-zero` · status verified · tests `kitty-keyboard-protocol/keyboard/push-default-zero#scored` ✅, `kitty-keyboard-protocol/keyboard/push-default-zero#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T204638Z-a71a`, whole run, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-query-current-flags"></a>

## ✅ Reading the current keyboard settings

Programs can ask which keyboard features are enabled without changing them. The demo selects setting 9 and asks twice; the final answer should still contain 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Reading the current keyboard settings on kitty in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T204638Z-a71a/1/29/captures/kitty-keyboard-protocol-keyboard-query-current-flags--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/query-current-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/query-current-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/query-current-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/query-current-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T204638Z-a71a`, whole run, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-release-event"></a>

## ✅ Reporting when Escape is released

A program can ask when a key is released, not just when it is pressed. The demo taps Escape; the expected bytes contain a press report followed by a release report whose event number is 3.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting when Escape is released on kitty in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T204638Z-a71a/1/31/captures/kitty-keyboard-protocol-keyboard-release-event--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/release-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/release-event` · status verified · tests `kitty-keyboard-protocol/keyboard/release-event#scored` ✅, `kitty-keyboard-protocol/keyboard/release-event#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T204638Z-a71a`, whole run, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-repeat-event"></a>

## ✅ Distinguishing a repeated key from its first press

Holding Escape sends a first press, then repeats, then a release. With event types enabled a program can tell them apart. The library cross-check encodes explicit events; it does not measure a physical hold.

**What you should see:** The Gesture line says to hold Escape once. The observed bytes start with ESC \[ 27 u (or an explicit first press), followed by one or more reports ending in :2u and a final :3u. The number of repeats can vary. On the repeat-off control there are none.

![Distinguishing a repeated key from its first press on kitty in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T204638Z-a71a/1/33/captures/kitty-keyboard-protocol-keyboard-repeat-event--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/repeat-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/repeat-event` · status draft · tests `kitty-keyboard-protocol/keyboard/repeat-event#scored` ✅, `kitty-keyboard-protocol/keyboard/repeat-event#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T204638Z-a71a`, whole run, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-replace-flags"></a>

## ✅ Replacing keyboard settings

A program can replace its keyboard settings instead of adding to them. The demo tries several settings, including turning them all off, and finishes with setting 8; the answer should contain 8.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 8 u.

![Replacing keyboard settings on kitty in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T204638Z-a71a/1/35/captures/kitty-keyboard-protocol-keyboard-replace-flags--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/replace-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/replace-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/replace-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/replace-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T204638Z-a71a`, whole run, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-stack-underflow"></a>

## ✅ Resetting settings after popping past saved levels

Restoring more saved keyboard settings than exist should turn all extra features off. The demo saves one level, restores two, and tries once more; both final answers should contain 0.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 0 u.

![Resetting settings after popping past saved levels on kitty in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T204638Z-a71a/1/37/captures/kitty-keyboard-protocol-keyboard-stack-underflow--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/stack-underflow/README.md)

<sub>`kitty-keyboard-protocol/keyboard/stack-underflow` · status verified · tests `kitty-keyboard-protocol/keyboard/stack-underflow#scored` ✅, `kitty-keyboard-protocol/keyboard/stack-underflow#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T204638Z-a71a`, whole run, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-opaque-rgb-placement"></a>

## ❔ Red, green and blue squares at the labelled positions

Programs can draw pictures at the text cursor. This page puts one solid red, one solid green and one solid blue square below matching labels, using small raw pictures rather than image files.

**What you should see:** In the final rgb-blocks picture, below RED, GREEN and BLUE are opaque red, green and blue squares, each exactly 16 pixels wide and 16 pixels high. Their top-left corners are at row 12, columns 10, 20 and 30 respectively. There should be no picture elsewhere. The bottom line warns that replies alone do not prove these squares appeared. The earlier placement-checkpoint capture is preparation evidence: the squares may not have appeared yet, and the bottom warning is not written until afterward.

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test scored)](run.lisp.evidence/2026-11-28T204638Z-a71a/1/38/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--scored-placement-checkpoint.png)

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test scored)](run.lisp.evidence/2026-11-28T204638Z-a71a/1/38/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--scored-rgb-blocks.png)

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T204638Z-a71a/1/39/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--demo-placement-checkpoint.png)

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T204638Z-a71a/1/39/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--demo-rgb-blocks.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The picture has not been compared with an approved picture for this terminal.
- Test *demo*: The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/opaque-rgb-placement/README.md)

<sub>`kitty-graphics-protocol/graphics/opaque-rgb-placement` · status draft · tests `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored` incomparable, `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo` incomparable</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T204638Z-a71a`, whole run, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot placement-checkpoint: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot rgb-blocks: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot rgb-blocks: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot placement-checkpoint: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot rgb-blocks: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot rgb-blocks: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-query-rgb-replies"></a>

## ✅ Trying a tiny picture without keeping it

A program can send one red dot as a trial picture. The terminal should report that it understood the dot without keeping an image. Here replies are explicitly enabled.

**What you should see:** The picture trial is invisible. Expected reply and Observed reply should both identify the trial image and end in OK. The terminal is also asked to identify itself after the trial so a missing graphics reply cannot leave the program waiting indefinitely.

![Trying a tiny picture without keeping it on kitty in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T204638Z-a71a/1/41/captures/kitty-graphics-protocol-graphics-query-rgb-replies--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/query-rgb-replies/README.md)

<sub>`kitty-graphics-protocol/graphics/query-rgb-replies` · status verified · tests `kitty-graphics-protocol/graphics/query-rgb-replies#scored` ✅, `kitty-graphics-protocol/graphics/query-rgb-replies#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T204638Z-a71a`, whole run, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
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
| kitty-terminal | 100% (11/11) | 100% (11/11) | 11 | 11 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty-terminal (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | 100% (10/10) | 100% (10/10) | 10 | 10 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty-graphics-protocol (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-terminal | 100% (12/12) | 85.7% (12/14) | 14 | 12 | 0 | 0 | 0 | 2 | 0 | 0 |
| kitty-terminal (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | 100% (11/11) | 91.7% (11/12) | 12 | 11 | 0 | 0 | 0 | 1 | 0 | 0 |
| kitty-graphics-protocol (own) | — (1/1, n<10) | 50% (1/2) | 2 | 1 | 0 | 0 | 0 | 1 | 0 | 0 |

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

- Run `2026-11-28T204638Z-a71a`, whole run, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
