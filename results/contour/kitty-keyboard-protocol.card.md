# How Contour in an isolated X11 window did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

Contour running on a private display with a fixed font and a fresh configuration, with its tab bar, status line, scrollbar and animations turned off. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results counted 38 behaviours: 19 pass, 17 fail, 1 unobservable, 1 not-applicable. 1 more was measured only in part and is not counted. Of the unobservable ones: 1 not checked yet.

<sub>Verification of the rules themselves: 24 verified; 15 draft.</sub>

<sub>ttest scorecard · terminal `contour` 0.8.0.9335 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 38 of the 39 behaviours in [kitty comprehensive keyboard protocol (CSI u progressive enhancement)](../../library/README.md#kitty-keyboard-protocol). 1 more was measured only in part and is not counted.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Reporting a letter as a key rather than text](#kitty-keyboard-protocol-keyboard-all-keys-as-escape) | Instead of receiving a typed letter, a program can ask to receive the identity of the key. |
| ✅ pass | [Including a shifted shortcut identity](#kitty-keyboard-protocol-keyboard-alternate-key-identity) | A shortcut can have both an ordinary and a shifted identity. |
| ❌ fail | [Including the typed letter inside a key report](#kitty-keyboard-protocol-keyboard-associated-text) | A program can ask for both the key identity and the letter it would type in one report. |
| ✅ pass | [A shortcut can report its US key position](#kitty-keyboard-protocol-keyboard-base-layout-alternate-key) | Changing the active layout changes which letter the key produces. |
| ✅ pass | [Turning off selected keyboard settings](#kitty-keyboard-protocol-keyboard-clear-selected-flags) | A program can turn off selected keyboard features without disturbing the others. |
| ✅ pass | [Does the terminal answer the keyboard question first?](#kitty-keyboard-protocol-keyboard-detect-before-da1) | Two questions go out together. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Distinguishing shortcuts from typed text](#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords) | Disambiguation gives shortcuts and Escape explicit reports, so programs can distinguish them from characters with the same legacy bytes.<br>*The two runs did not measure every required step for this rule.* |
| ✅ pass | [Telling Control-I apart from Tab](#kitty-keyboard-protocol-keyboard-disambiguated-control-i) | Control-I and Tab usually send the same character. |
| ✅ pass | [Telling Escape apart from the start of a command](#kitty-keyboard-protocol-keyboard-disambiguated-escape) | An Escape key can otherwise look like the beginning of a terminal command. |
| ✅ pass | [When Enter, Tab and Backspace report releases](#kitty-keyboard-protocol-keyboard-editing-key-release-gated) | Turning on event reporting alone does not make the editing keys report releases. |
| ❌ fail | [Codes for keys that do not type text](#kitty-keyboard-protocol-keyboard-functional-key-codes) | With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key. |
| ✅ pass | [Keeping function-key endings distinct](#kitty-keyboard-protocol-keyboard-functional-key-table) | Not every key report ends in the letter u. |
| ❌ fail | [Keeping main and alternate screen settings separate](#kitty-keyboard-protocol-keyboard-independent-screen-stacks) | A full-screen program has its own saved keyboard settings, separate from the normal screen. |
| ❌ fail | [The number pad can report its own keys](#kitty-keyboard-protocol-keyboard-keypad-distinct-identity) | The same number-pad key can type a number or act as navigation. |
| ❌ fail | [Traditional Enter, Escape and Tab bytes](#kitty-keyboard-protocol-keyboard-legacy-c0-keys) | Enter, Escape, Backspace, Tab and Space can send a single byte rather than a named key report. |
| ❌ fail | [Which bytes Control shortcuts send](#kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map) | Control changes selected letters, punctuation and digits into control bytes. |
| ❌ fail | [Arrow keys in application mode](#kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode) | Application cursor mode changes the bytes of plain arrow, Home and End keys, but not their modified forms. |
| ✅ pass | [Keeping Enter usable with disambiguation](#kitty-keyboard-protocol-keyboard-legacy-enter-exception) | Making ambiguous shortcuts distinct should still let Enter submit a command. |
| ❌ fail | [Arrow keys in normal mode](#kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys) | Without enhanced key reporting, the arrow, Home and End keys send cursor commands. |
| ❌ fail | [Traditional editing-key reports](#kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys) | Insert, Delete, Page Up, Page Down and Menu identify themselves with a number and a tilde. |
| ❌ fail | [Traditional function-key reports](#kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12) | The twelve function keys send short legacy reports. |
| ❌ fail | [Typing with the keypad in legacy mode](#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence) | In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row. |
| ❌ fail | [Traditional shortcuts on printable keys](#kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix) | A modifier can turn a letter, digit or punctuation key into its shifted character, add an escape prefix, or send a control byte. |
| ❌ fail | [Caps Lock and Num Lock in key reports](#kitty-keyboard-protocol-keyboard-lock-modifier-bits) | An escape-code report can name the active locks. |
| ❌ fail | [When a modifier reports itself](#kitty-keyboard-protocol-keyboard-modifier-as-key) | Tapping a modifier is normally silent. |
| ✅ pass | [Combining Shift and Control in a key report](#kitty-keyboard-protocol-keyboard-modifier-mask) | A key report can identify several held modifier keys together. |
| ✅ pass | [Restoring several saved settings at once](#kitty-keyboard-protocol-keyboard-multi-pop) | A program can discard several temporary keyboard settings in one operation. |
| ✅ pass | [Restoring nested keyboard settings in order](#kitty-keyboard-protocol-keyboard-nested-stack) | Programs can save settings inside other temporary settings, like putting one bookmark inside another. |
| ✅ pass | [Adding keyboard settings without clearing others](#kitty-keyboard-protocol-keyboard-or-flags) | A program can enable additional keyboard features without losing those already enabled. |
| ✅ pass | [Restoring one saved keyboard setting](#kitty-keyboard-protocol-keyboard-pop-default-one) | A program can restore its last saved keyboard settings. |
| ❌ fail | [Saving settings with a temporary empty mask](#kitty-keyboard-protocol-keyboard-push-default-zero) | A program can save the current keyboard settings and temporarily turn all extra features off. |
| ✅ pass | [Reading the current keyboard settings](#kitty-keyboard-protocol-keyboard-query-current-flags) | Programs can ask which keyboard features are enabled without changing them. |
| ✅ pass | [Reporting when Escape is released](#kitty-keyboard-protocol-keyboard-release-event) | A program can ask when a key is released, not just when it is pressed. |
| ❔ not checked yet | [Distinguishing a repeated key from its first press](#kitty-keyboard-protocol-keyboard-repeat-event) | Holding Escape sends a first press, then repeats, then a release.<br>*The test could not confirm delivery of the input this check needs.* |
| ✅ pass | [Replacing keyboard settings](#kitty-keyboard-protocol-keyboard-replace-flags) | A program can replace its keyboard settings instead of adding to them. |
| ✅ pass | [How Shift changes a shortcut report](#kitty-keyboard-protocol-keyboard-shifted-alternate-key) | Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. |
| ➖ not-applicable | [Which keyboard settings survive when the history fills up?](#kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest) | Think of eight spaces for saved settings. |
| ❌ fail | [Resetting settings after popping past saved levels](#kitty-keyboard-protocol-keyboard-stack-underflow) | Restoring more saved keyboard settings than exist should turn all extra features off. |
| ❌ fail | [Separate bits for Super, Hyper and Meta](#kitty-keyboard-protocol-keyboard-super-hyper-meta-mask) | Super, Hyper and Meta each have their own modifier bit. |

<a id="kitty-keyboard-protocol-keyboard-all-keys-as-escape"></a>

## ✅ Reporting a letter as a key rather than text

Instead of receiving a typed letter, a program can ask to receive the identity of the key. The demo taps the A key without Shift; the expected report contains 97, the number for lowercase a.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting a letter as a key rather than text on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T041703Z-c1c8/run.lisp.evidence/2026-11-27T041703Z-c1c8/1/2/captures/kitty-keyboard-protocol-keyboard-all-keys-as-escape--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/all-keys-as-escape/README.md)

<sub>`kitty-keyboard-protocol/keyboard/all-keys-as-escape` · status verified · tests `kitty-keyboard-protocol/keyboard/all-keys-as-escape#scored` ✅, `kitty-keyboard-protocol/keyboard/all-keys-as-escape#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T041703Z-c1c8`, primary cold run of a paired acquisition, recorded 2026-11-27T04:17:03Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-alternate-key-identity"></a>

## ✅ Including a shifted shortcut identity

A shortcut can have both an ordinary and a shifted identity. The demo taps Control-Shift-I using the US keyboard layout; the report keeps lowercase i as 105 and may also include uppercase I as 73.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The shifted identity may be absent; a redundant US base identity is also accepted.

![Including a shifted shortcut identity on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T041703Z-c1c8/run.lisp.evidence/2026-11-27T041703Z-c1c8/1/4/captures/kitty-keyboard-protocol-keyboard-alternate-key-identity--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/alternate-key-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/alternate-key-identity` · status verified · tests `kitty-keyboard-protocol/keyboard/alternate-key-identity#scored` ✅, `kitty-keyboard-protocol/keyboard/alternate-key-identity#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T041703Z-c1c8`, primary cold run of a paired acquisition, recorded 2026-11-27T04:17:03Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-associated-text"></a>

## ❌ Including the typed letter inside a key report

A program can ask for both the key identity and the letter it would type in one report. The demo taps A without Shift; the expected report contains 97 twice, for the key and for lowercase a.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The observed report may spell out the default modifier as 1 between the two semicolons. ESC means the escape byte, and 0x0D means carriage return.

![Including the typed letter inside a key report on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T041703Z-c1c8/run.lisp.evidence/2026-11-27T041703Z-c1c8/1/6/captures/kitty-keyboard-protocol-keyboard-associated-text--demo.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 9 7 ; ; 9 7 u` or `ESC [ 9 7 ; 1 ; 9 7 u`; it sent `ESC [ 9 7 u`
- Test *demo*: expected the terminal to send `ESC [ 9 7 ; ; 9 7 u` or `ESC [ 9 7 ; 1 ; 9 7 u`; it sent `ESC [ 9 7 u`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/associated-text/README.md)

<sub>`kitty-keyboard-protocol/keyboard/associated-text` · status verified · tests `kitty-keyboard-protocol/keyboard/associated-text#scored` ❌, `kitty-keyboard-protocol/keyboard/associated-text#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T041703Z-c1c8`, primary cold run of a paired acquisition, recorded 2026-11-27T04:17:03Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Exact check for test `kitty-keyboard-protocol/keyboard/associated-text#scored`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 57 55 59 59 57 55 117)   (:BYTES 27 91 57 55 59 49 59 57 55 117)))`; input bytes `ESC [ 9 7 u (fail) [hex: 1B 5B 39 37 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/associated-text#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 57 55 59 59 57 55 117)   (:BYTES 27 91 57 55 59 49 59 57 55 117)))`; input bytes `ESC [ 9 7 u (fail) [hex: 1B 5B 39 37 75] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-base-layout-alternate-key"></a>

## ✅ A shortcut can report its US key position

Changing the active layout changes which letter the key produces. The demo holds Ctrl and taps the US Y position while German is active. The report gives both letters, even though Shift is not held.

**What you should see:** The first byte line shows Kitty's expected report: 122 names lowercase Z and 121 names lowercase Y. The empty slot between the two colons means there is no shifted letter. The second line shows what the terminal actually sent. ESC names the escape byte.

![A shortcut can report its US key position on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T041703Z-c1c8/run.lisp.evidence/2026-11-27T041703Z-c1c8/1/8/captures/kitty-keyboard-protocol-keyboard-base-layout-alternate-key--demo.png)

Rows expected: 1. Stimuli admitted: 3. Stimuli proven delivered: 3. Rows matched: 1.

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/base-layout-alternate-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/base-layout-alternate-key` · status verified · tests `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#y` ✅, `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T041703Z-c1c8`, primary cold run of a paired acquisition, recorded 2026-11-27T04:17:03Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-clear-selected-flags"></a>

## ✅ Turning off selected keyboard settings

A program can turn off selected keyboard features without disturbing the others. The demo enables all five features, then removes features 1 and 2; the remaining settings add up to 28.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 2 8 u.

![Turning off selected keyboard settings on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T041703Z-c1c8/run.lisp.evidence/2026-11-27T041703Z-c1c8/1/10/captures/kitty-keyboard-protocol-keyboard-clear-selected-flags--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/clear-selected-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/clear-selected-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/clear-selected-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/clear-selected-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T041703Z-c1c8`, primary cold run of a paired acquisition, recorded 2026-11-27T04:17:03Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-detect-before-da1"></a>

## ✅ Does the terminal answer the keyboard question first?

Two questions go out together. A terminal that understands the keyboard question should answer it before giving its identity. An identity alone means no keyboard answer was seen within the window.

**What you should see:** The demo shows the two questions in words and the actual reply bytes. Look for a number followed by u before the identity ending in c. Zero is a valid answer.

![Does the terminal answer the keyboard question first? on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T041703Z-c1c8/run.lisp.evidence/2026-11-27T041703Z-c1c8/1/12/captures/kitty-keyboard-protocol-keyboard-detect-before-da1--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/detect-before-da1/README.md)

<sub>`kitty-keyboard-protocol/keyboard/detect-before-da1` · status draft · tests `kitty-keyboard-protocol/keyboard/detect-before-da1#scored` ✅, `kitty-keyboard-protocol/keyboard/detect-before-da1#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T041703Z-c1c8`, primary cold run of a paired acquisition, recorded 2026-11-27T04:17:03Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords"></a>

## ❔ Distinguishing shortcuts from typed text

Disambiguation gives shortcuts and Escape explicit reports, so programs can distinguish them from characters with the same legacy bytes. Plain text and the default Enter, Tab and Backspace bytes stay unchanged. The demo uses one key tap: Tap Control+Space with disambiguation.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Distinguishing shortcuts from typed text on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T042120Z-6ff4/run.lisp.evidence/2026-11-27T042120Z-6ff4/1/6/captures/kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords--demo.png)

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 8. Stimuli admitted: 12. Stimuli proven delivered: 12. Rows matched: 5.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#digit-3` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#space` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#enter` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#tab` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#backspace` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T042120Z-6ff4`, primary cold run of a paired acquisition, recorded 2026-11-27T04:21:20Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-control-i"></a>

## ✅ Telling Control-I apart from Tab

Control-I and Tab usually send the same character. The demo asks to tell them apart, then taps Control-I; the report should identify lowercase i as 105 and Control as 5.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Control-I apart from Tab on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T042120Z-6ff4/run.lisp.evidence/2026-11-27T042120Z-6ff4/1/8/captures/kitty-keyboard-protocol-keyboard-disambiguated-control-i--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-control-i/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-control-i` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-control-i#scored` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-control-i#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T042120Z-6ff4`, primary cold run of a paired acquisition, recorded 2026-11-27T04:21:20Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-escape"></a>

## ✅ Telling Escape apart from the start of a command

An Escape key can otherwise look like the beginning of a terminal command. The demo requests an unmistakable key report and taps Escape; the report should contain 27 instead of sending a lone escape byte.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Escape apart from the start of a command on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T042120Z-6ff4/run.lisp.evidence/2026-11-27T042120Z-6ff4/1/10/captures/kitty-keyboard-protocol-keyboard-disambiguated-escape--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-escape/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-escape` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-escape#scored` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-escape#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T042120Z-6ff4`, primary cold run of a paired acquisition, recorded 2026-11-27T04:21:20Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-editing-key-release-gated"></a>

## ✅ When Enter, Tab and Backspace report releases

Turning on event reporting alone does not make the editing keys report releases. They need both escape-code reporting for all keys and event reporting to send the extra release bytes. The demo uses one key tap: Tap and release Enter with both options on.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![When Enter, Tab and Backspace report releases on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T042120Z-6ff4/run.lisp.evidence/2026-11-27T042120Z-6ff4/1/14/captures/kitty-keyboard-protocol-keyboard-editing-key-release-gated--demo.png)

Rows expected: 3. Stimuli admitted: 9. Stimuli proven delivered: 9. Rows matched: 3.

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/editing-key-release-gated/README.md)

<sub>`kitty-keyboard-protocol/keyboard/editing-key-release-gated` · status verified · tests `kitty-keyboard-protocol/keyboard/editing-key-release-gated#enter` ✅, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#tab` ✅, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#backspace` ✅, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T042120Z-6ff4`, primary cold run of a paired acquisition, recorded 2026-11-27T04:21:20Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-functional-key-codes"></a>

## ❌ Codes for keys that do not type text

With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key. The demo uses one key tap: Tap and release F6.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

![Codes for keys that do not type text on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T043325Z-ebef/run.lisp.evidence/2026-11-27T043325Z-ebef/1/10/captures/kitty-keyboard-protocol-keyboard-functional-key-codes--demo.png)

- Test *media-fast-forward*: Neither cold run matched the expected response.
- Test *media-rewind*: Neither cold run matched the expected response.
- Test *media-record*: Neither cold run matched the expected response.

**What went wrong**

- Test *media-fast-forward*: expected the terminal to send `ESC [ 5 7 4 3 3 u`; it sent nothing
- Test *media-rewind*: expected the terminal to send `ESC [ 5 7 4 3 4 u`; it sent nothing
- Test *media-record*: expected the terminal to send `ESC [ 5 7 4 3 7 u`; it sent nothing

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 65. Stimuli admitted: 9. Stimuli proven delivered: 9. Rows matched: 6.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-codes/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-codes` · status draft · tests `kitty-keyboard-protocol/keyboard/functional-key-codes#media-stop` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-fast-forward` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-rewind` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-next` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-previous` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-record` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#lower-volume` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#raise-volume` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#mute-volume` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T043325Z-ebef`, primary cold run of a paired acquisition, recorded 2026-11-27T04:33:25Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-fast-forward`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 51 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-rewind`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 52 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-record`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 55 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-functional-key-table"></a>

## ✅ Keeping function-key endings distinct

Not every key report ends in the letter u. The demo taps F3 with unambiguous reporting enabled; its report should contain 13 and end with a tilde.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Keeping function-key endings distinct on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T043325Z-ebef/run.lisp.evidence/2026-11-27T043325Z-ebef/1/12/captures/kitty-keyboard-protocol-keyboard-functional-key-table--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-table/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-table` · status verified · tests `kitty-keyboard-protocol/keyboard/functional-key-table#scored` ✅, `kitty-keyboard-protocol/keyboard/functional-key-table#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T043325Z-ebef`, primary cold run of a paired acquisition, recorded 2026-11-27T04:33:25Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-independent-screen-stacks"></a>

## ❌ Keeping main and alternate screen settings separate

A full-screen program has its own saved keyboard settings, separate from the normal screen. The demo temporarily switches screens and changes both settings, then returns and restores the normal screen setting to 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Keeping main and alternate screen settings separate on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T043325Z-ebef/run.lisp.evidence/2026-11-27T043325Z-ebef/1/14/captures/kitty-keyboard-protocol-keyboard-independent-screen-stacks--demo.png)

**What went wrong**

- Test *scored*: expected an answer like `ESC [ ? 9 u`; it answered `ESC [ ? 2 u`
- Test *demo*: expected an answer like `ESC [ ? 9 u`; it answered `ESC [ ? 2 u`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/independent-screen-stacks/README.md)

<sub>`kitty-keyboard-protocol/keyboard/independent-screen-stacks` · status verified · tests `kitty-keyboard-protocol/keyboard/independent-screen-stacks#scored` ❌, `kitty-keyboard-protocol/keyboard/independent-screen-stacks#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T043325Z-ebef`, primary cold run of a paired acquisition, recorded 2026-11-27T04:33:25Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-keypad-distinct-identity"></a>

## ❌ The number pad can report its own keys

The same number-pad key can type a number or act as navigation. Reporting every key as an escape code keeps the keypad identity distinct at either Num Lock setting. The demo shows one gesture: Tap keypad 1 with Num Lock off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![The number pad can report its own keys on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T044039Z-d6e6/run.lisp.evidence/2026-11-27T044039Z-d6e6/1/2/captures/kitty-keyboard-protocol-keyboard-keypad-distinct-identity--demo.png)

- Test *kp-equal*: Neither cold run matched the expected response.
- Test *demo*: Neither cold run matched the expected response.

**What went wrong**

- Test *kp-equal*: expected the terminal to send `ESC [ 5 7 4 1 5 u`; it sent `ESC [ 6 5 4 6 9 u`
- Test *demo*: expected the terminal to send `ESC [ 5 7 4 2 4 u`; it sent `ESC [ F`

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 18. Stimuli admitted: 5. Stimuli proven delivered: 5. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/keypad-distinct-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/keypad-distinct-identity` · status draft · tests `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-equal` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T044039Z-d6e6`, primary cold run of a paired acquisition, recorded 2026-11-27T04:40:39Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-equal`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 53 117))`; input bytes `ESC [ 6 5 4 6 9 u (fail) [hex: 1B 5B 36 35 34 36 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#demo`: expected `(:INPUT (:BYTES 27 91 53 55 52 50 52 117))`; input bytes `ESC [ F (fail) [hex: 1B 5B 46] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-c0-keys"></a>

## ❌ Traditional Enter, Escape and Tab bytes

Enter, Escape, Backspace, Tab and Space can send a single byte rather than a named key report. The modifier combinations have their own legacy meanings. The demo uses one key tap: Tap Shift+Tab.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional Enter, Escape and Tab bytes on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T044039Z-d6e6/run.lisp.evidence/2026-11-27T044039Z-d6e6/1/7/captures/kitty-keyboard-protocol-keyboard-legacy-c0-keys--demo.png)

- Test *enter*: The terminal used Alt+enter (ToggleFullscreen) instead of sending the expected bytes to the program.
- Test *tab*: The terminal used Ctrl+tab (SwitchToTabRight) instead of sending the expected bytes to the program.

**What went wrong**

- Test *enter*: expected the terminal to send `ESC 0x0D`; it sent nothing
- Test *tab*: expected the terminal to send `0x09`; it sent nothing

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 5. Stimuli admitted: 19. Stimuli proven delivered: 19. Rows matched: 2.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-c0-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-c0-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-c0-keys#enter` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#escape` ✅, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#backspace` ✅, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#tab` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T044039Z-d6e6`, primary cold run of a paired acquisition, recorded 2026-11-27T04:40:39Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#enter`: expected `(:INPUT (:BYTES 27 13))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#tab`: expected `(:INPUT (:BYTES 9))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map"></a>

## ❌ Which bytes Control shortcuts send

Control changes selected letters, punctuation and digits into control bytes. Some digits retain their printable byte. The demo uses one key tap: Tap Control+I.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

*No screenshot was captured for this behaviour in this run.*

- Test *question-mark*: Neither cold run matched the expected response.
- Test *at-sign*: Neither cold run matched the expected response.
- Test *caret*: Neither cold run matched the expected response.
- Test *tilde*: Neither cold run matched the expected response.

**What went wrong**

- Test *question-mark*: expected the terminal to send `ESC [ 4 7 ; 6 u`; it sent `0x1F`
- Test *at-sign*: expected the terminal to send `ESC [ 5 0 ; 6 u`; it sent `0x00`
- Test *caret*: expected the terminal to send `ESC [ 5 4 ; 6 u`; it sent `0x1E`
- Test *tilde*: expected the terminal to send `ESC [ 9 6 ; 6 u`; it sent `0x1E`

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 46. Stimuli admitted: 14. Stimuli proven delivered: 14. Rows matched: 10.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-6` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-7` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-8` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-9` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#bracket-left` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#backslash` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#bracket-right` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#question-mark` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#at-sign` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#caret` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#tilde` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#a` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#b` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#c` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T044457Z-c074`, primary cold run of a paired acquisition, recorded 2026-11-27T04:44:57Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#question-mark`: expected `(:INPUT (:BYTES 27 91 52 55 59 54 117))`; input bytes `0x1F (fail) [hex: 1F] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#at-sign`: expected `(:INPUT (:BYTES 27 91 53 48 59 54 117))`; input bytes `0x00 (fail) [hex: 00] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#caret`: expected `(:INPUT (:BYTES 27 91 53 52 59 54 117))`; input bytes `0x1E (fail) [hex: 1E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#tilde`: expected `(:INPUT (:BYTES 27 91 57 54 59 54 117))`; input bytes `0x1E (fail) [hex: 1E] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode"></a>

## ❌ Arrow keys in application mode

Application cursor mode changes the bytes of plain arrow, Home and End keys, but not their modified forms. The demo uses one key tap: Tap Up.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Arrow keys in application mode on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T045446Z-aa66/run.lisp.evidence/2026-11-27T045446Z-aa66/1/2/captures/kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode--demo.png)

- Test *end*: Neither cold run matched the expected response.

**What went wrong**

- Test *end*: expected the terminal to send `ESC [ 1 ; 2 F` or `ESC [ 8 ; 2 ~`; it sent nothing

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 6. Stimuli admitted: 4. Stimuli proven delivered: 4. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#end` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T045446Z-aa66`, primary cold run of a paired acquisition, recorded 2026-11-27T04:54:46Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#end`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 49 59 50 70) (:BYTES 27 91 56 59 50 126)))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-enter-exception"></a>

## ✅ Keeping Enter usable with disambiguation

Making ambiguous shortcuts distinct should still let Enter submit a command. The demo taps Enter with that feature enabled; it should send the ordinary carriage-return byte, displayed as 0x0D.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Keeping Enter usable with disambiguation on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T045446Z-aa66/run.lisp.evidence/2026-11-27T045446Z-aa66/1/4/captures/kitty-keyboard-protocol-keyboard-legacy-enter-exception--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-enter-exception/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-enter-exception` · status verified · tests `kitty-keyboard-protocol/keyboard/legacy-enter-exception#scored` ✅, `kitty-keyboard-protocol/keyboard/legacy-enter-exception#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T045446Z-aa66`, primary cold run of a paired acquisition, recorded 2026-11-27T04:54:46Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys"></a>

## ❌ Arrow keys in normal mode

Without enhanced key reporting, the arrow, Home and End keys send cursor commands. A modifier adds a number to that command. The demo uses one key tap: Tap Up.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Arrow keys in normal mode on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T045446Z-aa66/run.lisp.evidence/2026-11-27T045446Z-aa66/1/11/captures/kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys--demo.png)

- Test *up*: The terminal used Shift+up (ScrollOneUp) instead of sending the expected bytes to the program.
- Test *down*: Neither cold run matched the expected response.
- Test *left*: Neither cold run matched the expected response.
- Test *right*: The terminal used Shift+right (SwitchToTabRight) instead of sending the expected bytes to the program.
- Test *home*: The terminal used Shift+home (ScrollToTop) instead of sending the expected bytes to the program.
- Test *end*: This terminal's own key description (terminfo) has no entry for this chord, so there were no expected bytes to compare.

**What went wrong**

- Test *up*: expected the terminal to send `ESC [ 1 ; 2 A`; it sent nothing
- Test *down*: expected the terminal to send `0x0A`; it sent `ESC [ B`
- Test *left*: expected the terminal to send `0x08`; it sent `ESC [ D`
- Test *right*: expected the terminal to send `ESC [ 1 ; 2 C`; it sent nothing
- Test *home*: expected the terminal to send `ESC [ 1 ; 2 H` or `ESC [ 7 ; 2 ~`; it sent nothing

**Why this could not be scored**

- Test *end*: the test could not confirm delivery of the input this check needs

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 6. Stimuli admitted: 15. Stimuli proven delivered: 15. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#up` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#down` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#left` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#right` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#home` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#end` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T045446Z-aa66`, primary cold run of a paired acquisition, recorded 2026-11-27T04:54:46Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#end`: No pinned terminfo bytes for this key chord
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#up`: expected `(:INPUT (:BYTES 27 91 49 59 50 65))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#down`: expected `(:INPUT (:BYTES 10))`; input bytes `ESC [ B (fail) [hex: 1B 5B 42] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#left`: expected `(:INPUT (:BYTES 8))`; input bytes `ESC [ D (fail) [hex: 1B 5B 44] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#right`: expected `(:INPUT (:BYTES 27 91 49 59 50 67))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#home`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 49 59 50 72) (:BYTES 27 91 55 59 50 126)))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys"></a>

## ❌ Traditional editing-key reports

Insert, Delete, Page Up, Page Down and Menu identify themselves with a number and a tilde. A modifier adds a second number. The demo uses one key tap: Tap Insert.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional editing-key reports on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T045809Z-cc27/run.lisp.evidence/2026-11-27T045809Z-cc27/1/2/captures/kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys--demo.png)

- Test *menu*: Neither cold run matched the expected response.

**What went wrong**

- Test *menu*: expected the terminal to send `ESC [ 1 ; 2 S`; it sent nothing

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 5. Stimuli admitted: 1. Stimuli proven delivered: 1. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#menu` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T045809Z-cc27`, primary cold run of a paired acquisition, recorded 2026-11-27T04:58:09Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#menu`: expected `(:INPUT (:BYTES 27 91 49 59 50 83))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12"></a>

## ❌ Traditional function-key reports

The twelve function keys send short legacy reports. Depending on the key, the report ends in a letter or a tilde. The demo uses one key tap: Tap F3.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional function-key reports on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T045809Z-cc27/run.lisp.evidence/2026-11-27T045809Z-cc27/1/15/captures/kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12--demo.png)

- Test *f1*: No passive observer saw the key reach the terminal window, so the bytes cannot decide the test.
- Test *f2*: No passive observer saw the key reach the terminal window, so the bytes cannot decide the test.
- Test *f3*: Neither cold run matched the expected response.
- Test *f4*: This terminal's own key description (terminfo) has no entry for this chord, so there were no expected bytes to compare.
- Test *f5*: This terminal's own key description (terminfo) has no entry for this chord, so there were no expected bytes to compare.
- Test *f6*: This terminal's own key description (terminfo) has no entry for this chord, so there were no expected bytes to compare.
- Test *f7*: This terminal's own key description (terminfo) has no entry for this chord, so there were no expected bytes to compare.
- Test *f8*: This terminal's own key description (terminfo) has no entry for this chord, so there were no expected bytes to compare.
- Test *f9*: This terminal's own key description (terminfo) has no entry for this chord, so there were no expected bytes to compare.
- Test *f10*: This terminal's own key description (terminfo) has no entry for this chord, so there were no expected bytes to compare.
- Test *f11*: This terminal's own key description (terminfo) has no entry for this chord, so there were no expected bytes to compare.
- Test *f12*: This terminal's own key description (terminfo) has no entry for this chord, so there were no expected bytes to compare.

**What went wrong**

- Test *f3*: expected the terminal to send `ESC [ 1 ; 5 R`; it sent `ESC [ 1 3 ; 5 ~`

**Why this could not be scored**

- Test *f1*: the test could not confirm delivery of the input this check needs
- Test *f2*: the test could not confirm delivery of the input this check needs
- Test *f4*: the test could not confirm delivery of the input this check needs
- Test *f5*: the test could not confirm delivery of the input this check needs
- Test *f6*: the test could not confirm delivery of the input this check needs
- Test *f7*: the test could not confirm delivery of the input this check needs
- Test *f8*: the test could not confirm delivery of the input this check needs
- Test *f9*: the test could not confirm delivery of the input this check needs
- Test *f10*: the test could not confirm delivery of the input this check needs
- Test *f11*: the test could not confirm delivery of the input this check needs
- Test *f12*: the test could not confirm delivery of the input this check needs

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 12. Stimuli admitted: 70. Stimuli proven delivered: 68. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f1` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f2` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f3` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f4` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f5` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f6` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f7` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f8` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f9` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f10` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f11` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f12` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T045809Z-cc27`, primary cold run of a paired acquisition, recorded 2026-11-27T04:58:09Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f1`: No passive delivery proof for the focused terminal
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f2`: No passive delivery proof for the focused terminal
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f4`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f5`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f6`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f7`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f8`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f9`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f10`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f11`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f12`: No pinned terminfo bytes for this key chord
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f3`: expected `(:INPUT (:BYTES 27 91 49 59 53 82))`; input bytes `ESC [ 1 3 ; 5 ~ (fail) [hex: 1B 5B 31 33 3B 35 7E] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence"></a>

## ❌ Typing with the keypad in legacy mode

In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row. With Num Lock off it acts like the left arrow instead.

**What you should see:** The demo names the Num Lock-on gesture, shows 4 on the reference line, then shows what the terminal actually sent on the captured line.

*No screenshot was captured for this behaviour in this run.*

- Test *kp-1*: This terminal's own key description (terminfo) has no entry for this chord, so there were no expected bytes to compare.
- Test *kp-2*: Neither cold run matched the expected response.
- Test *kp-4*: Neither cold run matched the expected response.
- Test *kp-5*: This terminal's own key description (terminfo) has no entry for this chord, so there were no expected bytes to compare.

**What went wrong**

- Test *kp-2*: expected the terminal to send `0x0A`; it sent `ESC [ B`
- Test *kp-4*: expected the terminal to send `0x08`; it sent `ESC [ D`

**Why this could not be scored**

- Test *kp-1*: the test could not confirm delivery of the input this check needs
- Test *kp-5*: the test could not confirm delivery of the input this check needs

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 18. Stimuli admitted: 48. Stimuli proven delivered: 48. Rows matched: 11.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-0` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-1` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-2` ❌, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-3` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-4` ❌, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-5` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-6` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-7` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-8` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-9` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-decimal` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-divide` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-multiply` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-subtract` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-add` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T050157Z-5cd7`, primary cold run of a paired acquisition, recorded 2026-11-27T05:01:57Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-1`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-5`: No pinned terminfo bytes for this key chord
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-2`: expected `(:INPUT (:BYTES 10))`; input bytes `ESC [ B (fail) [hex: 1B 5B 42] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-4`: expected `(:INPUT (:BYTES 8))`; input bytes `ESC [ D (fail) [hex: 1B 5B 44] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix"></a>

## ❌ Traditional shortcuts on printable keys

A modifier can turn a letter, digit or punctuation key into its shifted character, add an escape prefix, or send a control byte. Control and Shift together are checked as a contrast. The demo uses one key tap: Tap Shift+4.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional shortcuts on printable keys on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T052617Z-94fe/run.lisp.evidence/2026-11-27T052617Z-94fe/1/5/captures/kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix--demo.png)

- Test *semicolon*: Neither cold run matched the expected response.
- Test *apostrophe*: Neither cold run matched the expected response.
- Test *comma*: The terminal used Ctrl+Alt+comma (ToggleInputMethodHandling) instead of sending the expected bytes to the program.
- Test *slash*: Neither cold run matched the expected response.

**What went wrong**

- Test *semicolon*: expected the terminal to send `ESC ;`; it sent `;`
- Test *apostrophe*: expected the terminal to send `ESC '`; it sent `'`
- Test *comma*: expected the terminal to send `ESC ,`; it sent nothing
- Test *slash*: expected the terminal to send `ESC [ 4 7 ; 6 u`; it sent `0x1F`

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 47. Stimuli admitted: 21. Stimuli proven delivered: 21. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#semicolon` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#apostrophe` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#comma` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#slash` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T052617Z-94fe`, primary cold run of a paired acquisition, recorded 2026-11-27T05:26:17Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#semicolon`: expected `(:INPUT (:BYTES 27 59))`; input bytes `; (fail) [hex: 3B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#apostrophe`: expected `(:INPUT (:BYTES 27 39))`; input bytes `' (fail) [hex: 27] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#comma`: expected `(:INPUT (:BYTES 27 44))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#slash`: expected `(:INPUT (:BYTES 27 91 52 55 59 54 117))`; input bytes `0x1F (fail) [hex: 1F] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-lock-modifier-bits"></a>

## ❌ Caps Lock and Num Lock in key reports

An escape-code report can name the active locks. A regular text key can still type ordinary text with a lock on. Turning the locks on and off also tests the lock keys themselves. The demo shows one gesture: Tap A with both locks off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![Caps Lock and Num Lock in key reports on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T052617Z-94fe/run.lisp.evidence/2026-11-27T052617Z-94fe/1/9/captures/kitty-keyboard-protocol-keyboard-lock-modifier-bits--demo.png)

- Test *caps-lock*: Neither cold run matched the expected response.
- Test *num-lock*: Neither cold run matched the expected response.
- Test *caps-lock-and-num-lock*: Neither cold run matched the expected response.

**What went wrong**

- Test *caps-lock*: expected the terminal to send `ESC [ 5 7 3 5 8 ; 6 5 u + ESC [ 9 7 ; 6 5 u + ESC [ 5 7 3 5 8 u`; it sent `ESC [ 5 7 3 5 8 u + ESC [ 9 7 ; 6 5 u + ESC [ 5 7 3 5 8 ; 6 5 u`
- Test *num-lock*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 9 7 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 9 7 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *caps-lock-and-num-lock*: expected the terminal to send `ESC [ 5 7 3 5 8 ; 6 5 u + ESC [ 5 7 3 6 0 ; 1 9 3 u + ESC [ 9 7 ; 1 9 3 u + ESC [ 5 7 3 6 0 ; 6 5 u + ESC [ 5 7 3 5 8 u`; it sent `ESC [ 5 7 3 5 8 u + ESC [ 5 7 3 6 0 ; 6 5 u + ESC [ 9 7 ; 1 9 3 u + ESC [ 5 7 3 6 0 ; 1 9 3 u + ESC [ 5 7 3 5 8 ; 6 5 u`

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 3. Stimuli admitted: 12. Stimuli proven delivered: 12. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/lock-modifier-bits/README.md)

<sub>`kitty-keyboard-protocol/keyboard/lock-modifier-bits` · status draft · tests `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock` ❌, `kitty-keyboard-protocol/keyboard/lock-modifier-bits#num-lock` ❌, `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock-and-num-lock` ❌, `kitty-keyboard-protocol/keyboard/lock-modifier-bits#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T052617Z-94fe`, primary cold run of a paired acquisition, recorded 2026-11-27T05:26:17Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Exact check for test `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock`: expected `(:INPUT  (:BYTES 27 91 53 55 51 53 56 59 54 53 117 27 91 57 55 59 54 53 117 27 91 53 55   51 53 56 117))`; input bytes `ESC [ 5 7 3 5 8 u + ESC [ 9 7 ; 6 5 u + ESC [ 5 7 3 5 8 ; 6 5 u (fail) [hex: 1B 5B 35 37 33 35 38 75 1B 5B 39 37 3B 36 35 75 1B 5B 35 37 33 35 38 3B 36 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/lock-modifier-bits#num-lock`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 57 55 59 49 50 57 117 27 91   53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 9 7 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 39 37 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock-and-num-lock`: expected `(:INPUT  (:BYTES 27 91 53 55 51 53 56 59 54 53 117 27 91 53 55 51 54 48 59 49 57 51 117   27 91 57 55 59 49 57 51 117 27 91 53 55 51 54 48 59 54 53 117 27 91 53 55 51   53 56 117))`; input bytes `ESC [ 5 7 3 5 8 u + ESC [ 5 7 3 6 0 ; 6 5 u + ESC [ 9 7 ; 1 9 3 u + ESC [ 5 7 3 6 0 ; 1 9 3 u + ESC [ 5 7 3 5 8 ; 6 5 u (fail) [hex: 1B 5B 35 37 33 35 38 75 1B 5B 35 37 33 36 30 3B 36 35 75 1B 5B 39 37 3B 31 39 33 75 1B 5B 35 37 33 36 30 3B 31 39 33 75 1B 5B 35 37 33 35 38 3B 36 35 75] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-modifier-as-key"></a>

## ❌ When a modifier reports itself

Tapping a modifier is normally silent. Asking for every key as an escape code can report the modifier itself, and enabling event types can report its release too. The demo shows one gesture: Tap and release left Shift.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![When a modifier reports itself on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T052930Z-3b9c/run.lisp.evidence/2026-11-27T052930Z-3b9c/1/9/captures/kitty-keyboard-protocol-keyboard-modifier-as-key--demo.png)

- Test *alt-right*: Neither cold run matched the expected response.
- Test *super-left*: Neither cold run matched the expected response.
- Test *super-right*: Neither cold run matched the expected response.
- Test *hyper-right*: Neither cold run matched the expected response.
- Test *meta-right*: Neither cold run matched the expected response.
- Test *iso-level3-shift*: Neither cold run matched the expected response.
- Test *iso-level5-shift*: Neither cold run matched the expected response.

**What went wrong**

- Test *alt-right*: expected the terminal to send `ESC [ 5 7 4 4 9 ; 3 u`; it sent `ESC [ 5 7 4 4 3 ; 3 u`
- Test *super-left*: expected the terminal to send `ESC [ 5 7 4 4 4 ; 9 u`; it sent `ESC [ 5 7 4 4 6 ; 9 u`
- Test *super-right*: expected the terminal to send `ESC [ 5 7 4 5 0 ; 9 u`; it sent `ESC [ 5 7 4 4 6 ; 9 u`
- Test *hyper-right*: expected the terminal to send `ESC [ 5 7 4 5 1 ; 1 7 u`; it sent `ESC [ 5 7 4 5 1 u`
- Test *meta-right*: expected the terminal to send `ESC [ 5 7 4 5 2 ; 3 3 u`; it sent `ESC [ 5 7 4 4 6 ; 9 u`
- Test *iso-level3-shift*: expected the terminal to send `ESC [ 5 7 4 5 3 u`; it sent nothing
- Test *iso-level5-shift*: expected the terminal to send `ESC [ 5 7 4 5 4 u`; it sent nothing

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 16. Stimuli admitted: 27. Stimuli proven delivered: 27. Rows matched: 1.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-as-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-as-key` · status draft · tests `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-left` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#super-left` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#super-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level3-shift` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level5-shift` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T052930Z-3b9c`, primary cold run of a paired acquisition, recorded 2026-11-27T05:29:30Z.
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

![Combining Shift and Control in a key report on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T052930Z-3b9c/run.lisp.evidence/2026-11-27T052930Z-3b9c/1/11/captures/kitty-keyboard-protocol-keyboard-modifier-mask--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-mask/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-mask` · status verified · tests `kitty-keyboard-protocol/keyboard/modifier-mask#scored` ✅, `kitty-keyboard-protocol/keyboard/modifier-mask#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T052930Z-3b9c`, primary cold run of a paired acquisition, recorded 2026-11-27T05:29:30Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-multi-pop"></a>

## ✅ Restoring several saved settings at once

A program can discard several temporary keyboard settings in one operation. The demo saves 1 and then 3, uses 9, and restores two levels at once; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring several saved settings at once on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T052930Z-3b9c/run.lisp.evidence/2026-11-27T052930Z-3b9c/1/13/captures/kitty-keyboard-protocol-keyboard-multi-pop--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/multi-pop/README.md)

<sub>`kitty-keyboard-protocol/keyboard/multi-pop` · status verified · tests `kitty-keyboard-protocol/keyboard/multi-pop#scored` ✅, `kitty-keyboard-protocol/keyboard/multi-pop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T052930Z-3b9c`, primary cold run of a paired acquisition, recorded 2026-11-27T05:29:30Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-nested-stack"></a>

## ✅ Restoring nested keyboard settings in order

Programs can save settings inside other temporary settings, like putting one bookmark inside another. The demo saves 1 and then 3, uses 9, and restores 3 followed by 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring nested keyboard settings in order on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T052930Z-3b9c/run.lisp.evidence/2026-11-27T052930Z-3b9c/1/15/captures/kitty-keyboard-protocol-keyboard-nested-stack--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/nested-stack/README.md)

<sub>`kitty-keyboard-protocol/keyboard/nested-stack` · status verified · tests `kitty-keyboard-protocol/keyboard/nested-stack#scored` ✅, `kitty-keyboard-protocol/keyboard/nested-stack#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T052930Z-3b9c`, primary cold run of a paired acquisition, recorded 2026-11-27T05:29:30Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-or-flags"></a>

## ✅ Adding keyboard settings without clearing others

A program can enable additional keyboard features without losing those already enabled. The demo starts with feature 1 and adds features 2 and 8; the answer should contain their combined value, 11.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 1 u.

![Adding keyboard settings without clearing others on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T053642Z-94d8/run.lisp.evidence/2026-11-27T053642Z-94d8/1/2/captures/kitty-keyboard-protocol-keyboard-or-flags--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/or-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/or-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/or-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/or-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T053642Z-94d8`, primary cold run of a paired acquisition, recorded 2026-11-27T05:36:42Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-pop-default-one"></a>

## ✅ Restoring one saved keyboard setting

A program can restore its last saved keyboard settings. The demo saves setting 1, temporarily uses 8, and restores one saved setting without specifying a count; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring one saved keyboard setting on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T053642Z-94d8/run.lisp.evidence/2026-11-27T053642Z-94d8/1/4/captures/kitty-keyboard-protocol-keyboard-pop-default-one--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/pop-default-one/README.md)

<sub>`kitty-keyboard-protocol/keyboard/pop-default-one` · status verified · tests `kitty-keyboard-protocol/keyboard/pop-default-one#scored` ✅, `kitty-keyboard-protocol/keyboard/pop-default-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T053642Z-94d8`, primary cold run of a paired acquisition, recorded 2026-11-27T05:36:42Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-push-default-zero"></a>

## ❌ Saving settings with a temporary empty mask

A program can save the current keyboard settings and temporarily turn all extra features off. The demo saves setting 9, checks that the temporary setting is 0, then restores 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Saving settings with a temporary empty mask on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T053642Z-94d8/run.lisp.evidence/2026-11-27T053642Z-94d8/1/6/captures/kitty-keyboard-protocol-keyboard-push-default-zero--demo.png)

**What went wrong**

- Test *scored*: expected an answer like `ESC [ ? 0 u`; it answered `ESC [ ? 1 u`
- Test *demo*: expected an answer like `ESC [ ? 0 u`; it answered `ESC [ ? 1 u`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/push-default-zero/README.md)

<sub>`kitty-keyboard-protocol/keyboard/push-default-zero` · status verified · tests `kitty-keyboard-protocol/keyboard/push-default-zero#scored` ❌, `kitty-keyboard-protocol/keyboard/push-default-zero#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T053642Z-94d8`, primary cold run of a paired acquisition, recorded 2026-11-27T05:36:42Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-query-current-flags"></a>

## ✅ Reading the current keyboard settings

Programs can ask which keyboard features are enabled without changing them. The demo selects setting 9 and asks twice; the final answer should still contain 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Reading the current keyboard settings on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T053642Z-94d8/run.lisp.evidence/2026-11-27T053642Z-94d8/1/8/captures/kitty-keyboard-protocol-keyboard-query-current-flags--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/query-current-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/query-current-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/query-current-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/query-current-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T053642Z-94d8`, primary cold run of a paired acquisition, recorded 2026-11-27T05:36:42Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-release-event"></a>

## ✅ Reporting when Escape is released

A program can ask when a key is released, not just when it is pressed. The demo taps Escape; the expected bytes contain a press report followed by a release report whose event number is 3.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting when Escape is released on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T053642Z-94d8/run.lisp.evidence/2026-11-27T053642Z-94d8/1/10/captures/kitty-keyboard-protocol-keyboard-release-event--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/release-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/release-event` · status verified · tests `kitty-keyboard-protocol/keyboard/release-event#scored` ✅, `kitty-keyboard-protocol/keyboard/release-event#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T053642Z-94d8`, primary cold run of a paired acquisition, recorded 2026-11-27T05:36:42Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-repeat-event"></a>

## ❔ Distinguishing a repeated key from its first press

Holding Escape sends a first press, then repeats, then a release. With event types enabled a program can tell them apart. The library cross-check encodes explicit events; it does not measure a physical hold.

**What you should see:** The Gesture line says to hold Escape once. The observed bytes start with ESC \[ 27 u (or an explicit first press), followed by one or more reports ending in :2u and a final :3u. The number of repeats can vary. On the repeat-off control there are none.

![Distinguishing a repeated key from its first press on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T053642Z-94d8/run.lisp.evidence/2026-11-27T053642Z-94d8/1/12/captures/kitty-keyboard-protocol-keyboard-repeat-event--demo.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not confirm delivery of the input this check needs
- Test *demo*: the test could not confirm delivery of the input this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/repeat-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/repeat-event` · status draft · tests `kitty-keyboard-protocol/keyboard/repeat-event#scored` ❔, `kitty-keyboard-protocol/keyboard/repeat-event#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T053642Z-94d8`, primary cold run of a paired acquisition, recorded 2026-11-27T05:36:42Z.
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

![Replacing keyboard settings on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T053642Z-94d8/run.lisp.evidence/2026-11-27T053642Z-94d8/1/14/captures/kitty-keyboard-protocol-keyboard-replace-flags--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/replace-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/replace-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/replace-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/replace-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T053642Z-94d8`, primary cold run of a paired acquisition, recorded 2026-11-27T05:36:42Z.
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

<sub>`kitty-keyboard-protocol/keyboard/shifted-alternate-key` · status verified · tests `kitty-keyboard-protocol/keyboard/shifted-alternate-key#i` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T053642Z-94d8`, primary cold run of a paired acquisition, recorded 2026-11-27T05:36:42Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.

</details>

<a id="kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest"></a>

## ➖ Which keyboard settings survive when the history fills up?

Think of eight spaces for saved settings. Adding a ninth should keep the newest eight in order and forget the oldest. The test also checks ordinary restoration while there is still room.

**What you should see:** The demo labels the expected countdown. Each reply is checked on the way down from 9 to 2. The final line should show a zero instead of 1.

*No screenshot was captured for this behaviour in this run.*

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest/README.md)

<sub>`kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest` · status draft · tests `kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest#scored` ➖, `kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest#demo` ➖</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T053942Z-21df`, primary cold run of a paired acquisition, recorded 2026-11-27T05:39:42Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Note from test `kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest#scored`: fixture requires an independently audited matching keyboard stack capacity
- Note from test `kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest#demo`: fixture requires an independently audited matching keyboard stack capacity

</details>

<a id="kitty-keyboard-protocol-keyboard-stack-underflow"></a>

## ❌ Resetting settings after popping past saved levels

Restoring more saved keyboard settings than exist should turn all extra features off. The demo saves one level, restores two, and tries once more; both final answers should contain 0.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 0 u.

![Resetting settings after popping past saved levels on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T053942Z-21df/run.lisp.evidence/2026-11-27T053942Z-21df/1/5/captures/kitty-keyboard-protocol-keyboard-stack-underflow--demo.png)

**What went wrong**

- Test *scored*: expected an answer like `ESC [ ? 0 u`; it answered `ESC [ ? 1 u`
- Test *demo*: expected an answer like `ESC [ ? 0 u`; it answered `ESC [ ? 1 u`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/stack-underflow/README.md)

<sub>`kitty-keyboard-protocol/keyboard/stack-underflow` · status verified · tests `kitty-keyboard-protocol/keyboard/stack-underflow#scored` ❌, `kitty-keyboard-protocol/keyboard/stack-underflow#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T053942Z-21df`, primary cold run of a paired acquisition, recorded 2026-11-27T05:39:42Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e89594fcf810a5281d22535258fc678d9fc7c0dae3b7ca2695a912d2d39b92f1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-super-hyper-meta-mask"></a>

## ❌ Separate bits for Super, Hyper and Meta

Super, Hyper and Meta each have their own modifier bit. Pressing them together combines those bits, and reporting all keys also identifies the modifier keys themselves. The demo shows one gesture: Tap A while holding Super.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![Separate bits for Super, Hyper and Meta on Contour in an isolated X11 window (test demo)](pairs/2026-11-27T053942Z-21df/run.lisp.evidence/2026-11-27T053942Z-21df/1/10/captures/kitty-keyboard-protocol-keyboard-super-hyper-meta-mask--demo.png)

- Test *super*: Neither cold run matched the expected response.
- Test *hyper*: Neither cold run matched the expected response.
- Test *meta*: Neither cold run matched the expected response.
- Test *super-and-hyper-and-meta*: Neither cold run matched the expected response.
- Test *demo*: Neither cold run matched the expected response.

**What went wrong**

- Test *super*: expected the terminal to send `ESC [ 5 7 4 4 4 ; 9 u + ESC [ 9 7 ; 9 u`; it sent `ESC [ 5 7 4 4 6 ; 9 u + ESC [ 9 7 ; 9 u`
- Test *hyper*: expected the terminal to send `ESC [ 5 7 4 5 1 ; 1 7 u + ESC [ 9 7 ; 1 7 u`; it sent `ESC [ 5 7 4 5 1 u + ESC [ 9 7 u`
- Test *meta*: expected the terminal to send `ESC [ 5 7 4 5 2 ; 3 3 u + ESC [ 9 7 ; 3 3 u`; it sent `ESC [ 5 7 4 4 6 ; 9 u + ESC [ 9 7 ; 9 u`
- Test *super-and-hyper-and-meta*: expected the terminal to send `ESC [ 5 7 4 4 4 ; 9 u + ESC [ 5 7 4 5 1 ; 2 5 u + ESC [ 5 7 4 5 2 ; 5 7 u + ESC [ 9 7 ; 5 7 u`; it sent `ESC [ 5 7 4 4 6 ; 9 u + ESC [ 5 7 4 5 1 u + ESC [ 5 7 4 4 6 ; 9 u + ESC [ 9 7 ; 9 u`
- Test *demo*: expected the terminal to send `ESC [ 5 7 4 4 4 ; 9 u + ESC [ 9 7 ; 9 u`; it sent `ESC [ 5 7 4 4 6 ; 9 u + ESC [ 9 7 ; 9 u`

Rows expected: 4. Stimuli admitted: 11. Stimuli proven delivered: 11. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/super-hyper-meta-mask/README.md)

<sub>`kitty-keyboard-protocol/keyboard/super-hyper-meta-mask` · status verified · tests `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#hyper` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#meta` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super-and-hyper-and-meta` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T053942Z-21df`, primary cold run of a paired acquisition, recorded 2026-11-27T05:39:42Z.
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

The **measured set** counts every behaviour whose rule can be scored: verified rules, rules still being verified, rules awaiting re-verification and drafts. A measurement records what the terminal did, not how recently the rule was checked. Results for a rule that is disputed or unsettled are shown but never scored. The **verified-only set** counts only the behaviours whose rule is verified today.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-keyboard-protocol | 52.8% (19/36) | 97.3% (36/37) | 38 | 19 | 17 | 0 | 0 | 1 | 1 | 0 |
| kitty-keyboard-protocol (own) | 52.8% (19/36) | 97.3% (36/37) | 38 | 19 | 17 | 0 | 0 | 1 | 1 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-keyboard-protocol | 78.3% (18/23) | 100% (23/23) | 23 | 18 | 5 | 0 | 0 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | 78.3% (18/23) | 100% (23/23) | 23 | 18 | 5 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-11-27T053942Z-21df`: primary cold run of a paired acquisition · no level limit · 3 behaviours
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-11-27T053642Z-94d8`: primary cold run of a paired acquisition · no level limit · 8 behaviours
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-11-27T052930Z-3b9c`: primary cold run of a paired acquisition · no level limit · 4 behaviours
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-11-27T052617Z-94fe`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-11-27T050157Z-5cd7`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-11-27T045809Z-cc27`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-11-27T045446Z-aa66`: primary cold run of a paired acquisition · no level limit · 3 behaviours
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-11-27T044457Z-c074`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-11-27T044039Z-d6e6`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-11-27T043325Z-ebef`: primary cold run of a paired acquisition · no level limit · 3 behaviours
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-11-27T042120Z-6ff4`: primary cold run of a paired acquisition · no level limit · 4 behaviours
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-11-27T041703Z-c1c8`: primary cold run of a paired acquisition · no level limit · 6 behaviours
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.

</details>

### Known-gap ratchet

The ratchet compares recorded outcomes, not just terminal defects. An unobservable case can differ from its expected outcome because a prerequisite failed; a missing case was not in this selection. Neither is a measured change in terminal behaviour.

| test | expected | got |
|---|---|---|
| `kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest#scored` | pass | not-applicable |
| `kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest#demo` | pass | not-applicable |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#both-control-keys` | fail | missing |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#control-right` | fail | missing |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-right` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#a` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#b` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#backslash` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-left` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-right` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#c` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#d` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-0` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-1` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-2` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-3` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-4` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-5` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-6` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-7` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-8` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-9` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#equal` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#f` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#g` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#grave` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#h` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#i` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#j` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#k` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#l` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#m` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#minus` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#n` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#o` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#p` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#r` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#s` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#t` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#v` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#w` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#y` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#z` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-down` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-up` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#down` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#home` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#left` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#right` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#up` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-0` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-0` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-1` | unobservable | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-2` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-3` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-4` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-5` | unobservable | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-6` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-7` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-8` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-9` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-add` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-decimal` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-divide` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-enter` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-multiply` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-subtract` | fail | missing |

Prerequisite-blocked: 0. These cases did not execute; they are neither passes nor measured terminal failures.
