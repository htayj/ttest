# How xterm with a VT220 programmable keyboard did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

xterm identifying as a VT220 with its VT220 keyboard compatibility selected. Programs can load text into a shifted function key, then read that text when the key is pressed. This is a modern stand-in, not DEC firmware.

The newest results recorded outcomes for 20 behaviours: 1 pass, 8 fail, 10 unsupported, 1 unobservable. Of the unobservable ones: 1 not checked yet.

<sub>Verification of the rules themselves: 19 verified; 1 draft.</sub>

<sub>ttest scorecard · terminal `xterm-220-udk` 412 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 20 of the 39 behaviours in [kitty comprehensive keyboard protocol (CSI u progressive enhancement)](../../library/README.md#kitty-keyboard-protocol). The other 19 have not been run on xterm with a VT220 programmable keyboard for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Reporting a letter as a key rather than text](#kitty-keyboard-protocol-keyboard-all-keys-as-escape) | Instead of receiving a typed letter, a program can ask to receive the identity of the key. |
| ❌ fail | [Including a shifted shortcut identity](#kitty-keyboard-protocol-keyboard-alternate-key-identity) | A shortcut can have both an ordinary and a shifted identity. |
| ❌ fail | [Including the typed letter inside a key report](#kitty-keyboard-protocol-keyboard-associated-text) | A program can ask for both the key identity and the letter it would type in one report. |
| 🚫 unsupported | [Turning off selected keyboard settings](#kitty-keyboard-protocol-keyboard-clear-selected-flags) | A program can turn off selected keyboard features without disturbing the others. |
| ❌ fail | [Telling Control-I apart from Tab](#kitty-keyboard-protocol-keyboard-disambiguated-control-i) | Control-I and Tab usually send the same character. |
| ❌ fail | [Telling Escape apart from the start of a command](#kitty-keyboard-protocol-keyboard-disambiguated-escape) | An Escape key can otherwise look like the beginning of a terminal command. |
| ❌ fail | [Keeping function-key endings distinct](#kitty-keyboard-protocol-keyboard-functional-key-table) | Not every key report ends in the letter u. |
| 🚫 unsupported | [Keeping main and alternate screen settings separate](#kitty-keyboard-protocol-keyboard-independent-screen-stacks) | A full-screen program has its own saved keyboard settings, separate from the normal screen. |
| ✅ pass | [Keeping Enter usable with disambiguation](#kitty-keyboard-protocol-keyboard-legacy-enter-exception) | Making ambiguous shortcuts distinct should still let Enter submit a command. |
| ❌ fail | [Combining Shift and Control in a key report](#kitty-keyboard-protocol-keyboard-modifier-mask) | A key report can identify several held modifier keys together. |
| 🚫 unsupported | [Restoring several saved settings at once](#kitty-keyboard-protocol-keyboard-multi-pop) | A program can discard several temporary keyboard settings in one operation. |
| 🚫 unsupported | [Restoring nested keyboard settings in order](#kitty-keyboard-protocol-keyboard-nested-stack) | Programs can save settings inside other temporary settings, like putting one bookmark inside another. |
| 🚫 unsupported | [Adding keyboard settings without clearing others](#kitty-keyboard-protocol-keyboard-or-flags) | A program can enable additional keyboard features without losing those already enabled. |
| 🚫 unsupported | [Restoring one saved keyboard setting](#kitty-keyboard-protocol-keyboard-pop-default-one) | A program can restore its last saved keyboard settings. |
| 🚫 unsupported | [Saving settings with a temporary empty mask](#kitty-keyboard-protocol-keyboard-push-default-zero) | A program can save the current keyboard settings and temporarily turn all extra features off. |
| 🚫 unsupported | [Reading the current keyboard settings](#kitty-keyboard-protocol-keyboard-query-current-flags) | Programs can ask which keyboard features are enabled without changing them. |
| ❌ fail | [Reporting when Escape is released](#kitty-keyboard-protocol-keyboard-release-event) | A program can ask when a key is released, not just when it is pressed. |
| ❔ not checked yet | [Distinguishing a repeated key from its first press](#kitty-keyboard-protocol-keyboard-repeat-event) | Holding Escape sends a first press, then repeats, then a release.<br>*The test could not confirm delivery of the input this check needs.* |
| 🚫 unsupported | [Replacing keyboard settings](#kitty-keyboard-protocol-keyboard-replace-flags) | A program can replace its keyboard settings instead of adding to them. |
| 🚫 unsupported | [Resetting settings after popping past saved levels](#kitty-keyboard-protocol-keyboard-stack-underflow) | Restoring more saved keyboard settings than exist should turn all extra features off. |

<a id="kitty-keyboard-protocol-keyboard-all-keys-as-escape"></a>

## ❌ Reporting a letter as a key rather than text

Instead of receiving a typed letter, a program can ask to receive the identity of the key. The demo taps the A key without Shift; the expected report contains 97, the number for lowercase a.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting a letter as a key rather than text on xterm with a VT220 programmable keyboard (test demo)](pairs/2026-11-18T131951Z-838e/run.lisp.evidence/2026-11-18T131951Z-838e/1/1/captures/kitty-keyboard-protocol-keyboard-all-keys-as-escape--demo.png)

**What went wrong**

- Test *demo*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/all-keys-as-escape/README.md)

<sub>`kitty-keyboard-protocol/keyboard/all-keys-as-escape` · status verified · tests `kitty-keyboard-protocol/keyboard/all-keys-as-escape#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T131951Z-838e`, primary cold run of a paired acquisition, recorded 2026-11-18T13:19:51Z, level limit 2.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment a4c62a4823451fc1cd2045c52ccea837865a6c99fb9adafc2fe28e9f3346fc5e.
- Exact check for test `kitty-keyboard-protocol/keyboard/all-keys-as-escape#demo`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-alternate-key-identity"></a>

## ❌ Including a shifted shortcut identity

A shortcut can have both an ordinary and a shifted identity. The demo taps Control-Shift-I using the US keyboard layout; the report keeps lowercase i as 105 and may also include uppercase I as 73.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The shifted identity may be absent; a redundant US base identity is also accepted.

![Including a shifted shortcut identity on xterm with a VT220 programmable keyboard (test demo)](pairs/2026-11-18T132144Z-8d3c/run.lisp.evidence/2026-11-18T132144Z-8d3c/1/1/captures/kitty-keyboard-protocol-keyboard-alternate-key-identity--demo.png)

**What went wrong**

- Test *demo*: expected the terminal to send `ESC [ 1 0 5 ; 6 u` or `ESC [ 1 0 5 : 7 3 ; 6 u` or `ESC [ 1 0 5 : 7 3 : 1 0 5 ; 6 u` or `ESC [ 1 0 5 : : 1 0 5 ; 6 u`; it sent `0x09`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/alternate-key-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/alternate-key-identity` · status verified · tests `kitty-keyboard-protocol/keyboard/alternate-key-identity#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T132144Z-8d3c`, primary cold run of a paired acquisition, recorded 2026-11-18T13:21:44Z, level limit 2.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment a4c62a4823451fc1cd2045c52ccea837865a6c99fb9adafc2fe28e9f3346fc5e.
- Exact check for test `kitty-keyboard-protocol/keyboard/alternate-key-identity#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 49 48 53 59 54 117)   (:BYTES 27 91 49 48 53 58 55 51 59 54 117)   (:BYTES 27 91 49 48 53 58 55 51 58 49 48 53 59 54 117)   (:BYTES 27 91 49 48 53 58 58 49 48 53 59 54 117)))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-associated-text"></a>

## ❌ Including the typed letter inside a key report

A program can ask for both the key identity and the letter it would type in one report. The demo taps A without Shift; the expected report contains 97 twice, for the key and for lowercase a.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The observed report may spell out the default modifier as 1 between the two semicolons. ESC means the escape byte, and 0x0D means carriage return.

![Including the typed letter inside a key report on xterm with a VT220 programmable keyboard (test demo)](pairs/2026-11-18T132234Z-23b4/run.lisp.evidence/2026-11-18T132234Z-23b4/1/1/captures/kitty-keyboard-protocol-keyboard-associated-text--demo.png)

**What went wrong**

- Test *demo*: expected the terminal to send `ESC [ 9 7 ; ; 9 7 u` or `ESC [ 9 7 ; 1 ; 9 7 u`; it sent `a`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/associated-text/README.md)

<sub>`kitty-keyboard-protocol/keyboard/associated-text` · status verified · tests `kitty-keyboard-protocol/keyboard/associated-text#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T132234Z-23b4`, primary cold run of a paired acquisition, recorded 2026-11-18T13:22:34Z, level limit 2.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment a4c62a4823451fc1cd2045c52ccea837865a6c99fb9adafc2fe28e9f3346fc5e.
- Exact check for test `kitty-keyboard-protocol/keyboard/associated-text#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 57 55 59 59 57 55 117)   (:BYTES 27 91 57 55 59 49 59 57 55 117)))`; input bytes `a (fail) [hex: 61] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-clear-selected-flags"></a>

## 🚫 Turning off selected keyboard settings

A program can turn off selected keyboard features without disturbing the others. The demo enables all five features, then removes features 1 and 2; the remaining settings add up to 28.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 2 8 u.

![Turning off selected keyboard settings on xterm with a VT220 programmable keyboard (test demo)](pairs/2026-11-18T132323Z-1b38/run.lisp.evidence/2026-11-18T132323Z-1b38/1/1/captures/kitty-keyboard-protocol-keyboard-clear-selected-flags--demo.png)

**What went wrong**

- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/clear-selected-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/clear-selected-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/clear-selected-flags#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T132323Z-1b38`, primary cold run of a paired acquisition, recorded 2026-11-18T13:23:23Z, level limit 2.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment a4c62a4823451fc1cd2045c52ccea837865a6c99fb9adafc2fe28e9f3346fc5e.
- Note from test `kitty-keyboard-protocol/keyboard/clear-selected-flags#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-control-i"></a>

## ❌ Telling Control-I apart from Tab

Control-I and Tab usually send the same character. The demo asks to tell them apart, then taps Control-I; the report should identify lowercase i as 105 and Control as 5.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Control-I apart from Tab on xterm with a VT220 programmable keyboard (test demo)](pairs/2026-11-18T132412Z-ef9e/run.lisp.evidence/2026-11-18T132412Z-ef9e/1/1/captures/kitty-keyboard-protocol-keyboard-disambiguated-control-i--demo.png)

**What went wrong**

- Test *demo*: expected the terminal to send `ESC [ 1 0 5 ; 5 u`; it sent `0x09`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-control-i/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-control-i` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-control-i#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T132412Z-ef9e`, primary cold run of a paired acquisition, recorded 2026-11-18T13:24:12Z, level limit 2.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment a4c62a4823451fc1cd2045c52ccea837865a6c99fb9adafc2fe28e9f3346fc5e.
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-control-i#demo`: expected `(:INPUT (:BYTES 27 91 49 48 53 59 53 117))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-escape"></a>

## ❌ Telling Escape apart from the start of a command

An Escape key can otherwise look like the beginning of a terminal command. The demo requests an unmistakable key report and taps Escape; the report should contain 27 instead of sending a lone escape byte.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Escape apart from the start of a command on xterm with a VT220 programmable keyboard (test demo)](pairs/2026-11-18T132502Z-545a/run.lisp.evidence/2026-11-18T132502Z-545a/1/1/captures/kitty-keyboard-protocol-keyboard-disambiguated-escape--demo.png)

**What went wrong**

- Test *demo*: expected the terminal to send `ESC [ 2 7 u`; it sent `ESC`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-escape/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-escape` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-escape#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T132502Z-545a`, primary cold run of a paired acquisition, recorded 2026-11-18T13:25:02Z, level limit 2.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment a4c62a4823451fc1cd2045c52ccea837865a6c99fb9adafc2fe28e9f3346fc5e.
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-escape#demo`: expected `(:INPUT (:BYTES 27 91 50 55 117))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-functional-key-table"></a>

## ❌ Keeping function-key endings distinct

Not every key report ends in the letter u. The demo taps F3 with unambiguous reporting enabled; its report should contain 13 and end with a tilde.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Keeping function-key endings distinct on xterm with a VT220 programmable keyboard (test demo)](pairs/2026-11-18T132554Z-5e96/run.lisp.evidence/2026-11-18T132554Z-5e96/1/1/captures/kitty-keyboard-protocol-keyboard-functional-key-table--demo.png)

**What went wrong**

- Test *demo*: expected the terminal to send `ESC [ 1 3 ~`; it sent `ESC O R`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-table/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-table` · status verified · tests `kitty-keyboard-protocol/keyboard/functional-key-table#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T132554Z-5e96`, primary cold run of a paired acquisition, recorded 2026-11-18T13:25:54Z, level limit 2.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment a4c62a4823451fc1cd2045c52ccea837865a6c99fb9adafc2fe28e9f3346fc5e.
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-table#demo`: expected `(:INPUT (:BYTES 27 91 49 51 126))`; input bytes `ESC O R (fail) [hex: 1B 4F 52] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-independent-screen-stacks"></a>

## 🚫 Keeping main and alternate screen settings separate

A full-screen program has its own saved keyboard settings, separate from the normal screen. The demo temporarily switches screens and changes both settings, then returns and restores the normal screen setting to 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Keeping main and alternate screen settings separate on xterm with a VT220 programmable keyboard (test demo)](pairs/2026-11-18T132645Z-89d9/run.lisp.evidence/2026-11-18T132645Z-89d9/1/1/captures/kitty-keyboard-protocol-keyboard-independent-screen-stacks--demo.png)

**What went wrong**

- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/independent-screen-stacks/README.md)

<sub>`kitty-keyboard-protocol/keyboard/independent-screen-stacks` · status verified · tests `kitty-keyboard-protocol/keyboard/independent-screen-stacks#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T132645Z-89d9`, primary cold run of a paired acquisition, recorded 2026-11-18T13:26:45Z, level limit 2.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment a4c62a4823451fc1cd2045c52ccea837865a6c99fb9adafc2fe28e9f3346fc5e.
- Note from test `kitty-keyboard-protocol/keyboard/independent-screen-stacks#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-enter-exception"></a>

## ✅ Keeping Enter usable with disambiguation

Making ambiguous shortcuts distinct should still let Enter submit a command. The demo taps Enter with that feature enabled; it should send the ordinary carriage-return byte, displayed as 0x0D.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Keeping Enter usable with disambiguation on xterm with a VT220 programmable keyboard (test demo)](pairs/2026-11-18T132738Z-56fb/run.lisp.evidence/2026-11-18T132738Z-56fb/1/1/captures/kitty-keyboard-protocol-keyboard-legacy-enter-exception--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-enter-exception/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-enter-exception` · status verified · tests `kitty-keyboard-protocol/keyboard/legacy-enter-exception#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T132738Z-56fb`, primary cold run of a paired acquisition, recorded 2026-11-18T13:27:38Z, level limit 2.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment a4c62a4823451fc1cd2045c52ccea837865a6c99fb9adafc2fe28e9f3346fc5e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-modifier-mask"></a>

## ❌ Combining Shift and Control in a key report

A key report can identify several held modifier keys together. The demo taps Control-Shift-I; it should identify lowercase i as 105 and the two held modifiers together as 6.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Combining Shift and Control in a key report on xterm with a VT220 programmable keyboard (test demo)](pairs/2026-11-18T132934Z-d2bc/run.lisp.evidence/2026-11-18T132934Z-d2bc/1/1/captures/kitty-keyboard-protocol-keyboard-modifier-mask--demo.png)

**What went wrong**

- Test *demo*: expected the terminal to send `ESC [ 1 0 5 ; 6 u`; it sent `0x09`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-mask/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-mask` · status verified · tests `kitty-keyboard-protocol/keyboard/modifier-mask#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T132934Z-d2bc`, primary cold run of a paired acquisition, recorded 2026-11-18T13:29:34Z, level limit 2.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment a4c62a4823451fc1cd2045c52ccea837865a6c99fb9adafc2fe28e9f3346fc5e.
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-mask#demo`: expected `(:INPUT (:BYTES 27 91 49 48 53 59 54 117))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-multi-pop"></a>

## 🚫 Restoring several saved settings at once

A program can discard several temporary keyboard settings in one operation. The demo saves 1 and then 3, uses 9, and restores two levels at once; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring several saved settings at once on xterm with a VT220 programmable keyboard (test demo)](pairs/2026-11-18T133028Z-e235/run.lisp.evidence/2026-11-18T133028Z-e235/1/1/captures/kitty-keyboard-protocol-keyboard-multi-pop--demo.png)

**What went wrong**

- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/multi-pop/README.md)

<sub>`kitty-keyboard-protocol/keyboard/multi-pop` · status verified · tests `kitty-keyboard-protocol/keyboard/multi-pop#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T133028Z-e235`, primary cold run of a paired acquisition, recorded 2026-11-18T13:30:28Z, level limit 2.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment a4c62a4823451fc1cd2045c52ccea837865a6c99fb9adafc2fe28e9f3346fc5e.
- Note from test `kitty-keyboard-protocol/keyboard/multi-pop#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-nested-stack"></a>

## 🚫 Restoring nested keyboard settings in order

Programs can save settings inside other temporary settings, like putting one bookmark inside another. The demo saves 1 and then 3, uses 9, and restores 3 followed by 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring nested keyboard settings in order on xterm with a VT220 programmable keyboard (test demo)](pairs/2026-11-18T133121Z-0509/run.lisp.evidence/2026-11-18T133121Z-0509/1/1/captures/kitty-keyboard-protocol-keyboard-nested-stack--demo.png)

**What went wrong**

- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/nested-stack/README.md)

<sub>`kitty-keyboard-protocol/keyboard/nested-stack` · status verified · tests `kitty-keyboard-protocol/keyboard/nested-stack#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T133121Z-0509`, primary cold run of a paired acquisition, recorded 2026-11-18T13:31:21Z, level limit 2.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment a4c62a4823451fc1cd2045c52ccea837865a6c99fb9adafc2fe28e9f3346fc5e.
- Note from test `kitty-keyboard-protocol/keyboard/nested-stack#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-or-flags"></a>

## 🚫 Adding keyboard settings without clearing others

A program can enable additional keyboard features without losing those already enabled. The demo starts with feature 1 and adds features 2 and 8; the answer should contain their combined value, 11.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 1 u.

![Adding keyboard settings without clearing others on xterm with a VT220 programmable keyboard (test demo)](pairs/2026-11-18T133213Z-51e9/run.lisp.evidence/2026-11-18T133213Z-51e9/1/1/captures/kitty-keyboard-protocol-keyboard-or-flags--demo.png)

**What went wrong**

- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/or-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/or-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/or-flags#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T133213Z-51e9`, primary cold run of a paired acquisition, recorded 2026-11-18T13:32:13Z, level limit 2.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment a4c62a4823451fc1cd2045c52ccea837865a6c99fb9adafc2fe28e9f3346fc5e.
- Note from test `kitty-keyboard-protocol/keyboard/or-flags#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-pop-default-one"></a>

## 🚫 Restoring one saved keyboard setting

A program can restore its last saved keyboard settings. The demo saves setting 1, temporarily uses 8, and restores one saved setting without specifying a count; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring one saved keyboard setting on xterm with a VT220 programmable keyboard (test demo)](pairs/2026-11-18T133302Z-5527/run.lisp.evidence/2026-11-18T133302Z-5527/1/1/captures/kitty-keyboard-protocol-keyboard-pop-default-one--demo.png)

**What went wrong**

- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/pop-default-one/README.md)

<sub>`kitty-keyboard-protocol/keyboard/pop-default-one` · status verified · tests `kitty-keyboard-protocol/keyboard/pop-default-one#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T133302Z-5527`, primary cold run of a paired acquisition, recorded 2026-11-18T13:33:02Z, level limit 2.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment a4c62a4823451fc1cd2045c52ccea837865a6c99fb9adafc2fe28e9f3346fc5e.
- Note from test `kitty-keyboard-protocol/keyboard/pop-default-one#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-push-default-zero"></a>

## 🚫 Saving settings with a temporary empty mask

A program can save the current keyboard settings and temporarily turn all extra features off. The demo saves setting 9, checks that the temporary setting is 0, then restores 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Saving settings with a temporary empty mask on xterm with a VT220 programmable keyboard (test demo)](pairs/2026-11-18T133351Z-2980/run.lisp.evidence/2026-11-18T133351Z-2980/1/1/captures/kitty-keyboard-protocol-keyboard-push-default-zero--demo.png)

**What went wrong**

- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/push-default-zero/README.md)

<sub>`kitty-keyboard-protocol/keyboard/push-default-zero` · status verified · tests `kitty-keyboard-protocol/keyboard/push-default-zero#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T133351Z-2980`, primary cold run of a paired acquisition, recorded 2026-11-18T13:33:51Z, level limit 2.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment a4c62a4823451fc1cd2045c52ccea837865a6c99fb9adafc2fe28e9f3346fc5e.
- Note from test `kitty-keyboard-protocol/keyboard/push-default-zero#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-query-current-flags"></a>

## 🚫 Reading the current keyboard settings

Programs can ask which keyboard features are enabled without changing them. The demo selects setting 9 and asks twice; the final answer should still contain 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Reading the current keyboard settings on xterm with a VT220 programmable keyboard (test demo)](pairs/2026-11-18T133439Z-c238/run.lisp.evidence/2026-11-18T133439Z-c238/1/1/captures/kitty-keyboard-protocol-keyboard-query-current-flags--demo.png)

**What went wrong**

- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/query-current-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/query-current-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/query-current-flags#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T133439Z-c238`, primary cold run of a paired acquisition, recorded 2026-11-18T13:34:39Z, level limit 2.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment a4c62a4823451fc1cd2045c52ccea837865a6c99fb9adafc2fe28e9f3346fc5e.
- Note from test `kitty-keyboard-protocol/keyboard/query-current-flags#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-release-event"></a>

## ❌ Reporting when Escape is released

A program can ask when a key is released, not just when it is pressed. The demo taps Escape; the expected bytes contain a press report followed by a release report whose event number is 3.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting when Escape is released on xterm with a VT220 programmable keyboard (test demo)](pairs/2026-11-18T133529Z-3e34/run.lisp.evidence/2026-11-18T133529Z-3e34/1/1/captures/kitty-keyboard-protocol-keyboard-release-event--demo.png)

**What went wrong**

- Test *demo*: expected the terminal to send `ESC [ 2 7 u + ESC [ 2 7 ; 1 : 3 u` or `ESC [ 2 7 ; 1 : 1 u + ESC [ 2 7 ; 1 : 3 u`; it sent `ESC`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/release-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/release-event` · status verified · tests `kitty-keyboard-protocol/keyboard/release-event#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T133529Z-3e34`, primary cold run of a paired acquisition, recorded 2026-11-18T13:35:29Z, level limit 2.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment a4c62a4823451fc1cd2045c52ccea837865a6c99fb9adafc2fe28e9f3346fc5e.
- Exact check for test `kitty-keyboard-protocol/keyboard/release-event#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 50 55 117 27 91 50 55 59 49 58 51 117)   (:BYTES 27 91 50 55 59 49 58 49 117 27 91 50 55 59 49 58 51 117)))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-repeat-event"></a>

## ❔ Distinguishing a repeated key from its first press

Holding Escape sends a first press, then repeats, then a release. With event types enabled a program can tell them apart. The library cross-check encodes explicit events; it does not measure a physical hold.

**What you should see:** The Gesture line says to hold Escape once. The observed bytes start with ESC \[ 27 u (or an explicit first press), followed by one or more reports ending in :2u and a final :3u. The number of repeats can vary. On the repeat-off control there are none.

![Distinguishing a repeated key from its first press on xterm with a VT220 programmable keyboard (test demo)](pairs/2026-11-18T133619Z-c004/run.lisp.evidence/2026-11-18T133619Z-c004/1/1/captures/kitty-keyboard-protocol-keyboard-repeat-event--demo.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: the test could not confirm delivery of the input this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/repeat-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/repeat-event` · status draft · tests `kitty-keyboard-protocol/keyboard/repeat-event#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T133619Z-c004`, primary cold run of a paired acquisition, recorded 2026-11-18T13:36:19Z, level limit 2.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment a4c62a4823451fc1cd2045c52ccea837865a6c99fb9adafc2fe28e9f3346fc5e.
- Note from test `kitty-keyboard-protocol/keyboard/repeat-event#demo`: Controller action capability :KEY-REPEAT is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-replace-flags"></a>

## 🚫 Replacing keyboard settings

A program can replace its keyboard settings instead of adding to them. The demo tries several settings, including turning them all off, and finishes with setting 8; the answer should contain 8.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 8 u.

![Replacing keyboard settings on xterm with a VT220 programmable keyboard (test demo)](pairs/2026-11-18T133708Z-c784/run.lisp.evidence/2026-11-18T133708Z-c784/1/1/captures/kitty-keyboard-protocol-keyboard-replace-flags--demo.png)

**What went wrong**

- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/replace-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/replace-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/replace-flags#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T133708Z-c784`, primary cold run of a paired acquisition, recorded 2026-11-18T13:37:08Z, level limit 2.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment a4c62a4823451fc1cd2045c52ccea837865a6c99fb9adafc2fe28e9f3346fc5e.
- Note from test `kitty-keyboard-protocol/keyboard/replace-flags#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-stack-underflow"></a>

## 🚫 Resetting settings after popping past saved levels

Restoring more saved keyboard settings than exist should turn all extra features off. The demo saves one level, restores two, and tries once more; both final answers should contain 0.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 0 u.

![Resetting settings after popping past saved levels on xterm with a VT220 programmable keyboard (test demo)](pairs/2026-11-18T133758Z-1079/run.lisp.evidence/2026-11-18T133758Z-1079/1/1/captures/kitty-keyboard-protocol-keyboard-stack-underflow--demo.png)

**What went wrong**

- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/stack-underflow/README.md)

<sub>`kitty-keyboard-protocol/keyboard/stack-underflow` · status verified · tests `kitty-keyboard-protocol/keyboard/stack-underflow#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T133758Z-1079`, primary cold run of a paired acquisition, recorded 2026-11-18T13:37:58Z, level limit 2.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment a4c62a4823451fc1cd2045c52ccea837865a6c99fb9adafc2fe28e9f3346fc5e.
- Note from test `kitty-keyboard-protocol/keyboard/stack-underflow#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **measured set** counts every behaviour whose rule can be scored: verified rules, rules still being verified, rules awaiting re-verification and drafts. A measurement records what the terminal did, not how recently the rule was checked. Results for a rule that is disputed or unsettled are shown but never scored. The **verified-only set** counts only the behaviours whose rule is verified today.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-keyboard-protocol | 5.3% (1/19) | 95% (19/20) | 20 | 1 | 8 | 0 | 10 | 1 | 0 | 0 |
| kitty-keyboard-protocol (own) | 5.3% (1/19) | 95% (19/20) | 20 | 1 | 8 | 0 | 10 | 1 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-keyboard-protocol | 5.3% (1/19) | 100% (19/19) | 19 | 1 | 8 | 0 | 10 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | 5.3% (1/19) | 100% (19/19) | 19 | 1 | 8 | 0 | 10 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-11-18T133758Z-1079`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;8;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-18T133708Z-c784`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;8;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-18T133619Z-c004`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;8;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-18T133529Z-3e34`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;8;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-18T133439Z-c238`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;8;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-18T133351Z-2980`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;8;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-18T133302Z-5527`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;8;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-18T133213Z-51e9`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;8;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-18T133121Z-0509`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;8;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-18T133028Z-e235`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;8;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-18T132934Z-d2bc`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;8;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-18T132738Z-56fb`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;8;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-18T132645Z-89d9`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;8;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-18T132554Z-5e96`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;8;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-18T132502Z-545a`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;8;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-18T132412Z-ef9e`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;8;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-18T132323Z-1b38`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;8;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-18T132234Z-23b4`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;8;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-18T132144Z-8d3c`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;8;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-18T131951Z-838e`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;8;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.

</details>
