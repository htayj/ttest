# How kitty in an isolated X11 window did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

kitty running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results counted 36 behaviours: 26 pass, 9 fail, 1 unobservable. 3 more were measured only in part and are not counted. Of the unobservable ones: 1 not checked yet.

<sub>Verification of the rules themselves: 24 verified; 15 draft.</sub>

<sub>ttest scorecard · terminal `kitty` 0.50.0 · standard `kitty-keyboard-protocol`</sub>

Scope: declared claim.

This card covers 36 of the 39 behaviours in [kitty comprehensive keyboard protocol (CSI u progressive enhancement)](../../library/README.md#kitty-keyboard-protocol). 3 more were measured only in part and are not counted.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Reporting a letter as a key rather than text](#kitty-keyboard-protocol-keyboard-all-keys-as-escape) | Instead of receiving a typed letter, a program can ask to receive the identity of the key. |
| ✅ pass | [Including a shifted shortcut identity](#kitty-keyboard-protocol-keyboard-alternate-key-identity) | A shortcut can have both an ordinary and a shifted identity. |
| ✅ pass | [Including the typed letter inside a key report](#kitty-keyboard-protocol-keyboard-associated-text) | A program can ask for both the key identity and the letter it would type in one report. |
| ✅ pass | [A shortcut can report its US key position](#kitty-keyboard-protocol-keyboard-base-layout-alternate-key) | Changing the active layout changes which letter the key produces. |
| ✅ pass | [Turning off selected keyboard settings](#kitty-keyboard-protocol-keyboard-clear-selected-flags) | A program can turn off selected keyboard features without disturbing the others. |
| ✅ pass | [Does the terminal answer the keyboard question first?](#kitty-keyboard-protocol-keyboard-detect-before-da1) | Two questions go out together. |
| ✅ pass | [Distinguishing shortcuts from typed text](#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords) | Disambiguation gives shortcuts and Escape explicit reports, so programs can distinguish them from characters with the same legacy bytes. |
| ✅ pass | [Telling Control-I apart from Tab](#kitty-keyboard-protocol-keyboard-disambiguated-control-i) | Control-I and Tab usually send the same character. |
| ✅ pass | [Telling Escape apart from the start of a command](#kitty-keyboard-protocol-keyboard-disambiguated-escape) | An Escape key can otherwise look like the beginning of a terminal command. |
| ✅ pass | [When Enter, Tab and Backspace report releases](#kitty-keyboard-protocol-keyboard-editing-key-release-gated) | Turning on event reporting alone does not make the editing keys report releases. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Codes for keys that do not type text](#kitty-keyboard-protocol-keyboard-functional-key-codes) | With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key.<br>*The two runs did not measure every required step for this rule.* |
| ✅ pass | [Keeping function-key endings distinct](#kitty-keyboard-protocol-keyboard-functional-key-table) | Not every key report ends in the letter u. |
| ✅ pass | [Keeping main and alternate screen settings separate](#kitty-keyboard-protocol-keyboard-independent-screen-stacks) | A full-screen program has its own saved keyboard settings, separate from the normal screen. |
| ❌ fail | [The number pad can report its own keys](#kitty-keyboard-protocol-keyboard-keypad-distinct-identity) | The same number-pad key can type a number or act as navigation. |
| ❌ fail | [Traditional Enter, Escape and Tab bytes](#kitty-keyboard-protocol-keyboard-legacy-c0-keys) | Enter, Escape, Backspace, Tab and Space can send a single byte rather than a named key report. |
| ❌ fail | [Which bytes Control shortcuts send](#kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map) | Control changes selected letters, punctuation and digits into control bytes. |
| ❌ fail | [Arrow keys in application mode](#kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode) | Application cursor mode changes the bytes of plain arrow, Home and End keys, but not their modified forms. |
| ✅ pass | [Keeping Enter usable with disambiguation](#kitty-keyboard-protocol-keyboard-legacy-enter-exception) | Making ambiguous shortcuts distinct should still let Enter submit a command. |
| ❌ fail | [Arrow keys in normal mode](#kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys) | Without enhanced key reporting, the arrow, Home and End keys send cursor commands. |
| ❌ fail | [Traditional editing-key reports](#kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys) | Insert, Delete, Page Up, Page Down and Menu identify themselves with a number and a tilde. |
| ❌ fail | [Traditional function-key reports](#kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12) | The twelve function keys send short legacy reports. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Typing with the keypad in legacy mode](#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence) | In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row.<br>*The two runs did not measure every required step for this rule.* |
| ❌ fail | [Traditional shortcuts on printable keys](#kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix) | A modifier can turn a letter, digit or punctuation key into its shifted character, add an escape prefix, or send a control byte. |
| ❌ fail | [Caps Lock and Num Lock in key reports](#kitty-keyboard-protocol-keyboard-lock-modifier-bits) | An escape-code report can name the active locks. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [When a modifier reports itself](#kitty-keyboard-protocol-keyboard-modifier-as-key) | Tapping a modifier is normally silent.<br>*The two runs did not measure every required step for this rule.* |
| ✅ pass | [Combining Shift and Control in a key report](#kitty-keyboard-protocol-keyboard-modifier-mask) | A key report can identify several held modifier keys together. |
| ✅ pass | [Restoring several saved settings at once](#kitty-keyboard-protocol-keyboard-multi-pop) | A program can discard several temporary keyboard settings in one operation. |
| ✅ pass | [Restoring nested keyboard settings in order](#kitty-keyboard-protocol-keyboard-nested-stack) | Programs can save settings inside other temporary settings, like putting one bookmark inside another. |
| ✅ pass | [Adding keyboard settings without clearing others](#kitty-keyboard-protocol-keyboard-or-flags) | A program can enable additional keyboard features without losing those already enabled. |
| ✅ pass | [Restoring one saved keyboard setting](#kitty-keyboard-protocol-keyboard-pop-default-one) | A program can restore its last saved keyboard settings. |
| ✅ pass | [Saving settings with a temporary empty mask](#kitty-keyboard-protocol-keyboard-push-default-zero) | A program can save the current keyboard settings and temporarily turn all extra features off. |
| ✅ pass | [Reading the current keyboard settings](#kitty-keyboard-protocol-keyboard-query-current-flags) | Programs can ask which keyboard features are enabled without changing them. |
| ✅ pass | [Reporting when Escape is released](#kitty-keyboard-protocol-keyboard-release-event) | A program can ask when a key is released, not just when it is pressed. |
| ❔ not checked yet | [Distinguishing a repeated key from its first press](#kitty-keyboard-protocol-keyboard-repeat-event) | Holding Escape sends a first press, then repeats, then a release.<br>*The test could not confirm delivery of the input this check needs.* |
| ✅ pass | [Replacing keyboard settings](#kitty-keyboard-protocol-keyboard-replace-flags) | A program can replace its keyboard settings instead of adding to them. |
| ✅ pass | [How Shift changes a shortcut report](#kitty-keyboard-protocol-keyboard-shifted-alternate-key) | Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. |
| ✅ pass | [Which keyboard settings survive when the history fills up?](#kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest) | Think of eight spaces for saved settings. |
| ✅ pass | [Resetting settings after popping past saved levels](#kitty-keyboard-protocol-keyboard-stack-underflow) | Restoring more saved keyboard settings than exist should turn all extra features off. |
| ✅ pass | [Separate bits for Super, Hyper and Meta](#kitty-keyboard-protocol-keyboard-super-hyper-meta-mask) | Super, Hyper and Meta each have their own modifier bit. |

<a id="kitty-keyboard-protocol-keyboard-all-keys-as-escape"></a>

## ✅ Reporting a letter as a key rather than text

Instead of receiving a typed letter, a program can ask to receive the identity of the key. The demo taps the A key without Shift; the expected report contains 97, the number for lowercase a.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting a letter as a key rather than text on kitty in an isolated X11 window (test demo)](pairs/2026-11-20T215255Z-34ef/run.lisp.evidence/2026-11-20T215255Z-34ef/1/2/captures/kitty-keyboard-protocol-keyboard-all-keys-as-escape--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/all-keys-as-escape/README.md)

<sub>`kitty-keyboard-protocol/keyboard/all-keys-as-escape` · status verified · tests `kitty-keyboard-protocol/keyboard/all-keys-as-escape#scored` ✅, `kitty-keyboard-protocol/keyboard/all-keys-as-escape#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T215255Z-34ef`, primary cold run of a paired acquisition, recorded 2026-11-20T21:52:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-alternate-key-identity"></a>

## ✅ Including a shifted shortcut identity

A shortcut can have both an ordinary and a shifted identity. The demo taps Control-Shift-I using the US keyboard layout; the report keeps lowercase i as 105 and may also include uppercase I as 73.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The shifted identity may be absent; a redundant US base identity is also accepted.

![Including a shifted shortcut identity on kitty in an isolated X11 window (test demo)](pairs/2026-11-20T215255Z-34ef/run.lisp.evidence/2026-11-20T215255Z-34ef/1/4/captures/kitty-keyboard-protocol-keyboard-alternate-key-identity--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/alternate-key-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/alternate-key-identity` · status verified · tests `kitty-keyboard-protocol/keyboard/alternate-key-identity#scored` ✅, `kitty-keyboard-protocol/keyboard/alternate-key-identity#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T215255Z-34ef`, primary cold run of a paired acquisition, recorded 2026-11-20T21:52:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-associated-text"></a>

## ✅ Including the typed letter inside a key report

A program can ask for both the key identity and the letter it would type in one report. The demo taps A without Shift; the expected report contains 97 twice, for the key and for lowercase a.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The observed report may spell out the default modifier as 1 between the two semicolons. ESC means the escape byte, and 0x0D means carriage return.

![Including the typed letter inside a key report on kitty in an isolated X11 window (test demo)](pairs/2026-11-20T215255Z-34ef/run.lisp.evidence/2026-11-20T215255Z-34ef/1/6/captures/kitty-keyboard-protocol-keyboard-associated-text--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/associated-text/README.md)

<sub>`kitty-keyboard-protocol/keyboard/associated-text` · status verified · tests `kitty-keyboard-protocol/keyboard/associated-text#scored` ✅, `kitty-keyboard-protocol/keyboard/associated-text#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T215255Z-34ef`, primary cold run of a paired acquisition, recorded 2026-11-20T21:52:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-base-layout-alternate-key"></a>

## ✅ A shortcut can report its US key position

Changing the active layout changes which letter the key produces. The demo holds Ctrl and taps the US Y position while German is active. The report gives both letters, even though Shift is not held.

**What you should see:** The first byte line shows Kitty's expected report: 122 names lowercase Z and 121 names lowercase Y. The empty slot between the two colons means there is no shifted letter. The second line shows what the terminal actually sent. ESC names the escape byte.

![A shortcut can report its US key position on kitty in an isolated X11 window (test demo)](pairs/2026-11-27T193718Z-e0bf/run.lisp.evidence/2026-11-27T193718Z-e0bf/1/2/captures/kitty-keyboard-protocol-keyboard-base-layout-alternate-key--demo.png)

Rows expected: 1. Stimuli admitted: 3. Stimuli proven delivered: 3. Rows matched: 1.

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/base-layout-alternate-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/base-layout-alternate-key` · status verified · tests `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#y` ✅, `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T193718Z-e0bf`, primary cold run of a paired acquisition, recorded 2026-11-27T19:37:18Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-clear-selected-flags"></a>

## ✅ Turning off selected keyboard settings

A program can turn off selected keyboard features without disturbing the others. The demo enables all five features, then removes features 1 and 2; the remaining settings add up to 28.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 2 8 u.

![Turning off selected keyboard settings on kitty in an isolated X11 window (test demo)](pairs/2026-11-20T215255Z-34ef/run.lisp.evidence/2026-11-20T215255Z-34ef/1/8/captures/kitty-keyboard-protocol-keyboard-clear-selected-flags--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/clear-selected-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/clear-selected-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/clear-selected-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/clear-selected-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T215255Z-34ef`, primary cold run of a paired acquisition, recorded 2026-11-20T21:52:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-detect-before-da1"></a>

## ✅ Does the terminal answer the keyboard question first?

Two questions go out together. A terminal that understands the keyboard question should answer it before giving its identity. An identity alone means no keyboard answer was seen within the window.

**What you should see:** The demo shows the two questions in words and the actual reply bytes. Look for a number followed by u before the identity ending in c. Zero is a valid answer.

![Does the terminal answer the keyboard question first? on kitty in an isolated X11 window (test demo)](pairs/2026-11-27T192637Z-eef0/run.lisp.evidence/2026-11-27T192637Z-eef0/1/4/captures/kitty-keyboard-protocol-keyboard-detect-before-da1--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/detect-before-da1/README.md)

<sub>`kitty-keyboard-protocol/keyboard/detect-before-da1` · status draft · tests `kitty-keyboard-protocol/keyboard/detect-before-da1#scored` ✅, `kitty-keyboard-protocol/keyboard/detect-before-da1#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T192637Z-eef0`, primary cold run of a paired acquisition, recorded 2026-11-27T19:26:37Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords"></a>

## ✅ Distinguishing shortcuts from typed text

Disambiguation gives shortcuts and Escape explicit reports, so programs can distinguish them from characters with the same legacy bytes. Plain text and the default Enter, Tab and Backspace bytes stay unchanged. The demo uses one key tap: Tap Control+Space with disambiguation.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Distinguishing shortcuts from typed text on kitty in an isolated X11 window (test demo)](pairs/2026-11-27T193718Z-e0bf/run.lisp.evidence/2026-11-27T193718Z-e0bf/1/11/captures/kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords--demo.png)

Rows expected: 8. Stimuli admitted: 30. Stimuli proven delivered: 30. Rows matched: 8.

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#escape` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#i` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#semicolon` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#digit-3` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#space` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#enter` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#tab` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#backspace` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T193718Z-e0bf`, primary cold run of a paired acquisition, recorded 2026-11-27T19:37:18Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-control-i"></a>

## ✅ Telling Control-I apart from Tab

Control-I and Tab usually send the same character. The demo asks to tell them apart, then taps Control-I; the report should identify lowercase i as 105 and Control as 5.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Control-I apart from Tab on kitty in an isolated X11 window (test demo)](pairs/2026-11-20T215255Z-34ef/run.lisp.evidence/2026-11-20T215255Z-34ef/1/10/captures/kitty-keyboard-protocol-keyboard-disambiguated-control-i--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-control-i/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-control-i` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-control-i#scored` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-control-i#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T215255Z-34ef`, primary cold run of a paired acquisition, recorded 2026-11-20T21:52:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-escape"></a>

## ✅ Telling Escape apart from the start of a command

An Escape key can otherwise look like the beginning of a terminal command. The demo requests an unmistakable key report and taps Escape; the report should contain 27 instead of sending a lone escape byte.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Escape apart from the start of a command on kitty in an isolated X11 window (test demo)](pairs/2026-11-20T215255Z-34ef/run.lisp.evidence/2026-11-20T215255Z-34ef/1/12/captures/kitty-keyboard-protocol-keyboard-disambiguated-escape--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-escape/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-escape` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-escape#scored` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-escape#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T215255Z-34ef`, primary cold run of a paired acquisition, recorded 2026-11-20T21:52:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-editing-key-release-gated"></a>

## ✅ When Enter, Tab and Backspace report releases

Turning on event reporting alone does not make the editing keys report releases. They need both escape-code reporting for all keys and event reporting to send the extra release bytes. The demo uses one key tap: Tap and release Enter with both options on.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![When Enter, Tab and Backspace report releases on kitty in an isolated X11 window (test demo)](pairs/2026-11-27T193718Z-e0bf/run.lisp.evidence/2026-11-27T193718Z-e0bf/1/15/captures/kitty-keyboard-protocol-keyboard-editing-key-release-gated--demo.png)

Rows expected: 3. Stimuli admitted: 9. Stimuli proven delivered: 9. Rows matched: 3.

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/editing-key-release-gated/README.md)

<sub>`kitty-keyboard-protocol/keyboard/editing-key-release-gated` · status verified · tests `kitty-keyboard-protocol/keyboard/editing-key-release-gated#enter` ✅, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#tab` ✅, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#backspace` ✅, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T193718Z-e0bf`, primary cold run of a paired acquisition, recorded 2026-11-27T19:37:18Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-functional-key-codes"></a>

## ❔ Codes for keys that do not type text

With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key. The demo uses one key tap: Tap and release F6.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

*No screenshot was captured for this behaviour in this run.*

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 65. Stimuli admitted: 10. Stimuli proven delivered: 10. Rows matched: 10.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-codes/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-codes` · status draft · tests `kitty-keyboard-protocol/keyboard/functional-key-codes#escape` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#enter` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#tab` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#backspace` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#insert` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#delete` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#page-up` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#page-down` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#up` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#down` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T140229Z-7e54`, primary cold run of a paired acquisition, recorded 2026-11-27T14:02:29Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.

</details>

<a id="kitty-keyboard-protocol-keyboard-functional-key-table"></a>

## ✅ Keeping function-key endings distinct

Not every key report ends in the letter u. The demo taps F3 with unambiguous reporting enabled; its report should contain 13 and end with a tilde.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Keeping function-key endings distinct on kitty in an isolated X11 window (test demo)](pairs/2026-11-20T215255Z-34ef/run.lisp.evidence/2026-11-20T215255Z-34ef/1/14/captures/kitty-keyboard-protocol-keyboard-functional-key-table--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-table/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-table` · status verified · tests `kitty-keyboard-protocol/keyboard/functional-key-table#scored` ✅, `kitty-keyboard-protocol/keyboard/functional-key-table#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T215255Z-34ef`, primary cold run of a paired acquisition, recorded 2026-11-20T21:52:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-independent-screen-stacks"></a>

## ✅ Keeping main and alternate screen settings separate

A full-screen program has its own saved keyboard settings, separate from the normal screen. The demo temporarily switches screens and changes both settings, then returns and restores the normal screen setting to 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Keeping main and alternate screen settings separate on kitty in an isolated X11 window (test demo)](pairs/2026-11-20T215255Z-34ef/run.lisp.evidence/2026-11-20T215255Z-34ef/1/16/captures/kitty-keyboard-protocol-keyboard-independent-screen-stacks--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/independent-screen-stacks/README.md)

<sub>`kitty-keyboard-protocol/keyboard/independent-screen-stacks` · status verified · tests `kitty-keyboard-protocol/keyboard/independent-screen-stacks#scored` ✅, `kitty-keyboard-protocol/keyboard/independent-screen-stacks#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T215255Z-34ef`, primary cold run of a paired acquisition, recorded 2026-11-20T21:52:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-keypad-distinct-identity"></a>

## ❌ The number pad can report its own keys

The same number-pad key can type a number or act as navigation. Reporting every key as an escape code keeps the keypad identity distinct at either Num Lock setting. The demo shows one gesture: Tap keypad 1 with Num Lock off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

*No screenshot was captured for this behaviour in this run.*

- Test *kp-5*: Neither cold run matched the expected response.
- Test *kp-6*: Neither cold run matched the expected response.
- Test *kp-7*: Neither cold run matched the expected response.
- Test *kp-8*: Neither cold run matched the expected response.
- Test *kp-9*: Neither cold run matched the expected response.
- Test *kp-decimal*: Neither cold run matched the expected response.
- Test *kp-divide*: Neither cold run matched the expected response.
- Test *kp-multiply*: Neither cold run matched the expected response.
- Test *kp-subtract*: Neither cold run matched the expected response.
- Test *kp-add*: Neither cold run matched the expected response.
- Test *kp-enter*: Neither cold run matched the expected response.
- Test *kp-equal*: Neither cold run matched the expected response.

**What went wrong**

- Test *kp-5*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 0 4 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 4 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-6*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 0 5 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 5 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-7*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 0 6 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 6 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-8*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 0 7 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 7 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-9*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 0 8 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 8 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-decimal*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 0 9 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 9 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-divide*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 1 0 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 1 0 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-multiply*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 1 1 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 1 1 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-subtract*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 1 2 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 1 2 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-add*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 1 3 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 1 3 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-enter*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 1 4 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 1 4 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-equal*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 1 5 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 1 5 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 18. Stimuli admitted: 72. Stimuli proven delivered: 72. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/keypad-distinct-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/keypad-distinct-identity` · status draft · tests `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-5` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-6` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-7` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-8` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-9` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-decimal` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-divide` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-multiply` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-subtract` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-add` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-enter` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-equal` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T135804Z-8e3a`, primary cold run of a paired acquisition, recorded 2026-11-27T13:58:04Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-5`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 48 52 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 4 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 30 34 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-6`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 48 53 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 5 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 30 35 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-7`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 48 54 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 6 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 30 36 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-8`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 48 55 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 7 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 30 37 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-9`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 48 56 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 8 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 30 38 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-decimal`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 48 57 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 9 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 30 39 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-divide`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 49 48 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 1 0 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 31 30 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-multiply`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 49 49 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 1 1 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 31 31 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-subtract`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 49 50 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 1 2 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 31 32 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-add`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 49 51 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 1 3 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 31 33 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-enter`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 49 52 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 1 4 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 31 34 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-equal`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 49 53 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 1 5 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 31 35 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-c0-keys"></a>

## ❌ Traditional Enter, Escape and Tab bytes

Enter, Escape, Backspace, Tab and Space can send a single byte rather than a named key report. The modifier combinations have their own legacy meanings. The demo uses one key tap: Tap Shift+Tab.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional Enter, Escape and Tab bytes on kitty in an isolated X11 window (test demo)](pairs/2026-11-27T085256Z-f889/run.lisp.evidence/2026-11-27T085256Z-f889/1/5/captures/kitty-keyboard-protocol-keyboard-legacy-c0-keys--demo.png)

- Test *backspace*: The terminal used Ctrl+Shift+backspace (reset\_font\_size) instead of sending the expected bytes to the program.
- Test *tab*: The terminal used ctrl+tab (next\_tab) instead of sending the expected bytes to the program.

**What went wrong**

- Test *backspace*: expected the terminal to send `0x08`; it sent nothing
- Test *tab*: expected the terminal to send `0x09`; it sent nothing

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 5. Stimuli admitted: 14. Stimuli proven delivered: 14. Rows matched: 1.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-c0-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-c0-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-c0-keys#backspace` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#tab` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#space` ✅, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T085256Z-f889`, primary cold run of a paired acquisition, recorded 2026-11-27T08:52:56Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#backspace`: expected `(:INPUT (:BYTES 8))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#tab`: expected `(:INPUT (:BYTES 9))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map"></a>

## ❌ Which bytes Control shortcuts send

Control changes selected letters, punctuation and digits into control bytes. Some digits retain their printable byte. The demo uses one key tap: Tap Control+I.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

*No screenshot was captured for this behaviour in this run.*

- Test *tilde*: The terminal used Ctrl+Shift+\` (move\_window\_to\_top) instead of sending the expected bytes to the program.

**What went wrong**

- Test *tilde*: expected the terminal to send `0x1E`; it sent nothing

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 46. Stimuli admitted: 11. Stimuli proven delivered: 11. Rows matched: 10.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#tilde` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#a` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#b` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#c` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#d` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#e` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#f` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#g` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#h` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#i` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#j` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T085753Z-8142`, primary cold run of a paired acquisition, recorded 2026-11-27T08:57:53Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#tilde`: expected `(:INPUT (:BYTES 30))`; input bytes `(empty capture) (fail) [hex: ] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode"></a>

## ❌ Arrow keys in application mode

Application cursor mode changes the bytes of plain arrow, Home and End keys, but not their modified forms. The demo uses one key tap: Tap Up.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

*No screenshot was captured for this behaviour in this run.*

- Test *up*: The terminal used Ctrl+Shift+up (scroll\_line\_up) instead of sending the expected bytes to the program.
- Test *down*: The terminal used Ctrl+Shift+down (scroll\_line\_down) instead of sending the expected bytes to the program.
- Test *left*: The terminal used Ctrl+Shift+left (previous\_tab) instead of sending the expected bytes to the program.
- Test *right*: The terminal used Ctrl+Shift+right (next\_tab) instead of sending the expected bytes to the program.
- Test *home*: The terminal used Ctrl+Shift+home (scroll\_home) instead of sending the expected bytes to the program.
- Test *end*: The terminal used Ctrl+Shift+end (scroll\_end) instead of sending the expected bytes to the program.

**What went wrong**

- Test *up*: expected the terminal to send `ESC [ 1 ; 6 A`; it sent nothing
- Test *down*: expected the terminal to send `ESC [ 1 ; 6 B`; it sent nothing
- Test *left*: expected the terminal to send `ESC [ 1 ; 6 D`; it sent nothing
- Test *right*: expected the terminal to send `ESC [ 1 ; 6 C`; it sent nothing
- Test *home*: expected the terminal to send `ESC [ 1 ; 6 H`; it sent nothing
- Test *end*: expected the terminal to send `ESC [ 1 ; 6 F`; it sent nothing

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 6. Stimuli admitted: 30. Stimuli proven delivered: 30. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#up` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#down` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#left` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#right` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#home` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#end` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T090536Z-36f4`, primary cold run of a paired acquisition, recorded 2026-11-27T09:05:36Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#up`: expected `(:INPUT (:BYTES 27 91 49 59 54 65))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#down`: expected `(:INPUT (:BYTES 27 91 49 59 54 66))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#left`: expected `(:INPUT (:BYTES 27 91 49 59 54 68))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#right`: expected `(:INPUT (:BYTES 27 91 49 59 54 67))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#home`: expected `(:INPUT (:BYTES 27 91 49 59 54 72))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#end`: expected `(:INPUT (:BYTES 27 91 49 59 54 70))`; input bytes `(empty capture) (fail) [hex: ] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-enter-exception"></a>

## ✅ Keeping Enter usable with disambiguation

Making ambiguous shortcuts distinct should still let Enter submit a command. The demo taps Enter with that feature enabled; it should send the ordinary carriage-return byte, displayed as 0x0D.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Keeping Enter usable with disambiguation on kitty in an isolated X11 window (test demo)](pairs/2026-11-20T215255Z-34ef/run.lisp.evidence/2026-11-20T215255Z-34ef/1/18/captures/kitty-keyboard-protocol-keyboard-legacy-enter-exception--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-enter-exception/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-enter-exception` · status verified · tests `kitty-keyboard-protocol/keyboard/legacy-enter-exception#scored` ✅, `kitty-keyboard-protocol/keyboard/legacy-enter-exception#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T215255Z-34ef`, primary cold run of a paired acquisition, recorded 2026-11-20T21:52:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys"></a>

## ❌ Arrow keys in normal mode

Without enhanced key reporting, the arrow, Home and End keys send cursor commands. A modifier adds a number to that command. The demo uses one key tap: Tap Up.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

*No screenshot was captured for this behaviour in this run.*

- Test *up*: Kitty used Ctrl+Shift+Up for its built-in scroll\_line\_up shortcut. The keys reached Kitty, but the application received nothing. The byte check failed; it did not measure how Kitty encodes that chord.

**What went wrong**

- Test *up*: expected the terminal to send `ESC [ 1 ; 6 A`; it sent nothing

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 6. Stimuli admitted: 5. Stimuli proven delivered: 5. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#up` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T115051Z-1bd0`, primary cold run of a paired acquisition, recorded 2026-11-27T11:50:51Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#up`: expected `(:INPUT (:BYTES 27 91 49 59 54 65))`; input bytes `(empty capture) (fail) [hex: ] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys"></a>

## ❌ Traditional editing-key reports

Insert, Delete, Page Up, Page Down and Menu identify themselves with a number and a tilde. A modifier adds a second number. The demo uses one key tap: Tap Insert.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

*No screenshot was captured for this behaviour in this run.*

- Test *insert*: The terminal used shift+insert (paste\_from\_selection) instead of sending the expected bytes to the program.
- Test *page-up*: The terminal used Ctrl+Shift+page\_up (scroll\_page\_up) instead of sending the expected bytes to the program.
- Test *page-down*: The terminal used Ctrl+Shift+page\_down (scroll\_page\_down) instead of sending the expected bytes to the program.

**What went wrong**

- Test *insert*: expected the terminal to send `ESC [ 2 ; 2 ~`; it sent nothing
- Test *page-up*: expected the terminal to send `ESC [ 5 ; 6 ~`; it sent nothing
- Test *page-down*: expected the terminal to send `ESC [ 6 ; 6 ~`; it sent nothing

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 5. Stimuli admitted: 14. Stimuli proven delivered: 14. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#insert` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-up` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-down` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T090937Z-a38e`, primary cold run of a paired acquisition, recorded 2026-11-27T09:09:37Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#insert`: expected `(:INPUT (:BYTES 27 91 50 59 50 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-up`: expected `(:INPUT (:BYTES 27 91 53 59 54 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-down`: expected `(:INPUT (:BYTES 27 91 54 59 54 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12"></a>

## ❌ Traditional function-key reports

The twelve function keys send short legacy reports. Depending on the key, the report ends in a letter or a tilde. The demo uses one key tap: Tap F3.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

*No screenshot was captured for this behaviour in this run.*

- Test *f1*: The terminal used Ctrl+Shift+f1 (show\_kitty\_doc) instead of sending the expected bytes to the program.
- Test *f3*: The terminal used Ctrl+Shift+f3 (command\_palette) instead of sending the expected bytes to the program.
- Test *f4*: No passive observer saw the key reach the terminal window, so the bytes cannot decide the test.
- Test *f5*: The terminal used Ctrl+Shift+f5 (reload\_config\_file) instead of sending the expected bytes to the program.
- Test *f6*: The terminal used Ctrl+Shift+f6 (debug\_config) instead of sending the expected bytes to the program.
- Test *f7*: The terminal used Ctrl+Shift+f7 (focus\_visible\_window) instead of sending the expected bytes to the program.
- Test *f8*: The terminal used Ctrl+Shift+f8 (swap\_with\_window) instead of sending the expected bytes to the program.
- Test *f9*: No passive observer saw the key reach the terminal window, so the bytes cannot decide the test.
- Test *f10*: The terminal used Ctrl+Shift+f10 (toggle\_maximized) instead of sending the expected bytes to the program.

**What went wrong**

- Test *f1*: expected the terminal to send `ESC [ 1 ; 6 P`; it sent nothing
- Test *f3*: expected the terminal to send `ESC [ 1 3 ; 6 ~`; it sent nothing
- Test *f5*: expected the terminal to send `ESC [ 1 5 ; 6 ~`; it sent nothing
- Test *f6*: expected the terminal to send `ESC [ 1 7 ; 6 ~`; it sent nothing
- Test *f7*: expected the terminal to send `ESC [ 1 8 ; 6 ~`; it sent nothing
- Test *f8*: expected the terminal to send `ESC [ 1 9 ; 6 ~`; it sent nothing
- Test *f10*: expected the terminal to send `ESC [ 2 1 ; 6 ~`; it sent nothing

**Why this could not be scored**

- Test *f4*: the test could not confirm delivery of the input this check needs
- Test *f9*: the test could not confirm delivery of the input this check needs

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 12. Stimuli admitted: 49. Stimuli proven delivered: 47. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f1` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f3` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f4` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f5` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f6` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f7` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f8` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f9` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f10` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T093429Z-b2a6`, primary cold run of a paired acquisition, recorded 2026-11-27T09:34:29Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f4`: No passive delivery proof for the focused terminal
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f9`: No passive delivery proof for the focused terminal
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f1`: expected `(:INPUT (:BYTES 27 91 49 59 54 80))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f3`: expected `(:INPUT (:BYTES 27 91 49 51 59 54 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f5`: expected `(:INPUT (:BYTES 27 91 49 53 59 54 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f6`: expected `(:INPUT (:BYTES 27 91 49 55 59 54 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f7`: expected `(:INPUT (:BYTES 27 91 49 56 59 54 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f8`: expected `(:INPUT (:BYTES 27 91 49 57 59 54 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f10`: expected `(:INPUT (:BYTES 27 91 50 49 59 54 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence"></a>

## ❔ Typing with the keypad in legacy mode

In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row. With Num Lock off it acts like the left arrow instead.

**What you should see:** The demo names the Num Lock-on gesture, shows 4 on the reference line, then shows what the terminal actually sent on the captured line.

![Typing with the keypad in legacy mode on kitty in an isolated X11 window (test demo)](pairs/2026-11-27T140808Z-4186/run.lisp.evidence/2026-11-27T140808Z-4186/1/7/captures/kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence--demo.png)

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 18. Stimuli admitted: 24. Stimuli proven delivered: 24. Rows matched: 6.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-divide` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-multiply` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-subtract` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-add` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-enter` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-equal` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T140808Z-4186`, primary cold run of a paired acquisition, recorded 2026-11-27T14:08:08Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix"></a>

## ❌ Traditional shortcuts on printable keys

A modifier can turn a letter, digit or punctuation key into its shifted character, add an escape prefix, or send a control byte. Control and Shift together are checked as a contrast. The demo uses one key tap: Tap Shift+4.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional shortcuts on printable keys on kitty in an isolated X11 window (test demo)](pairs/2026-11-27T094607Z-ebcf/run.lisp.evidence/2026-11-27T094607Z-ebcf/1/3/captures/kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix--demo.png)

- Test *period*: The terminal used Ctrl+Shift+. (move\_tab\_forward) instead of sending the expected bytes to the program.
- Test *slash*: The terminal used Ctrl+Shift+/ (search\_scrollback) instead of sending the expected bytes to the program.

**What went wrong**

- Test *period*: expected the terminal to send `>`; it sent nothing
- Test *slash*: expected the terminal to send `0x7F`; it sent nothing

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 47. Stimuli admitted: 12. Stimuli proven delivered: 12. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#period` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#slash` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T094607Z-ebcf`, primary cold run of a paired acquisition, recorded 2026-11-27T09:46:07Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#period`: expected `(:INPUT (:BYTES 62))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#slash`: expected `(:INPUT (:BYTES 127))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-lock-modifier-bits"></a>

## ❌ Caps Lock and Num Lock in key reports

An escape-code report can name the active locks. A regular text key can still type ordinary text with a lock on. Turning the locks on and off also tests the lock keys themselves. The demo shows one gesture: Tap A with both locks off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![Caps Lock and Num Lock in key reports on kitty in an isolated X11 window (test demo)](pairs/2026-11-27T140808Z-4186/run.lisp.evidence/2026-11-27T140808Z-4186/1/11/captures/kitty-keyboard-protocol-keyboard-lock-modifier-bits--demo.png)

- Test *caps-lock*: The Caps Lock press reports the previous state instead of including the effect of that press.
- Test *num-lock*: The Num Lock press reports the previous state instead of including the effect of that press.
- Test *caps-lock-and-num-lock*: The following letter reports both locks correctly; each lock press still reports its previous state.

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

- Run `2026-11-27T140808Z-4186`, primary cold run of a paired acquisition, recorded 2026-11-27T14:08:08Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Exact check for test `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock`: expected `(:INPUT  (:BYTES 27 91 53 55 51 53 56 59 54 53 117 27 91 57 55 59 54 53 117 27 91 53 55   51 53 56 117))`; input bytes `ESC [ 5 7 3 5 8 u + ESC [ 9 7 ; 6 5 u + ESC [ 5 7 3 5 8 ; 6 5 u (fail) [hex: 1B 5B 35 37 33 35 38 75 1B 5B 39 37 3B 36 35 75 1B 5B 35 37 33 35 38 3B 36 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/lock-modifier-bits#num-lock`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 57 55 59 49 50 57 117 27 91   53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 9 7 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 39 37 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock-and-num-lock`: expected `(:INPUT  (:BYTES 27 91 53 55 51 53 56 59 54 53 117 27 91 53 55 51 54 48 59 49 57 51 117   27 91 57 55 59 49 57 51 117 27 91 53 55 51 54 48 59 54 53 117 27 91 53 55 51   53 56 117))`; input bytes `ESC [ 5 7 3 5 8 u + ESC [ 5 7 3 6 0 ; 6 5 u + ESC [ 9 7 ; 1 9 3 u + ESC [ 5 7 3 6 0 ; 1 9 3 u + ESC [ 5 7 3 5 8 ; 6 5 u (fail) [hex: 1B 5B 35 37 33 35 38 75 1B 5B 35 37 33 36 30 3B 36 35 75 1B 5B 39 37 3B 31 39 33 75 1B 5B 35 37 33 36 30 3B 31 39 33 75 1B 5B 35 37 33 35 38 3B 36 35 75] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-modifier-as-key"></a>

## ❔ When a modifier reports itself

Tapping a modifier is normally silent. Asking for every key as an escape code can report the modifier itself, and enabling event types can report its release too. The demo shows one gesture: Tap and release left Shift.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![When a modifier reports itself on kitty in an isolated X11 window (test demo)](pairs/2026-11-27T141344Z-7959/run.lisp.evidence/2026-11-27T141344Z-7959/1/1/captures/kitty-keyboard-protocol-keyboard-modifier-as-key--demo.png)

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 16. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-as-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-as-key` · status draft · tests `kitty-keyboard-protocol/keyboard/modifier-as-key#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T141344Z-7959`, primary cold run of a paired acquisition, recorded 2026-11-27T14:13:44Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-modifier-mask"></a>

## ✅ Combining Shift and Control in a key report

A key report can identify several held modifier keys together. The demo taps Control-Shift-I; it should identify lowercase i as 105 and the two held modifiers together as 6.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Combining Shift and Control in a key report on kitty in an isolated X11 window (test demo)](pairs/2026-11-20T215255Z-34ef/run.lisp.evidence/2026-11-20T215255Z-34ef/1/20/captures/kitty-keyboard-protocol-keyboard-modifier-mask--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-mask/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-mask` · status verified · tests `kitty-keyboard-protocol/keyboard/modifier-mask#scored` ✅, `kitty-keyboard-protocol/keyboard/modifier-mask#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T215255Z-34ef`, primary cold run of a paired acquisition, recorded 2026-11-20T21:52:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-multi-pop"></a>

## ✅ Restoring several saved settings at once

A program can discard several temporary keyboard settings in one operation. The demo saves 1 and then 3, uses 9, and restores two levels at once; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring several saved settings at once on kitty in an isolated X11 window (test demo)](pairs/2026-11-20T215255Z-34ef/run.lisp.evidence/2026-11-20T215255Z-34ef/1/22/captures/kitty-keyboard-protocol-keyboard-multi-pop--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/multi-pop/README.md)

<sub>`kitty-keyboard-protocol/keyboard/multi-pop` · status verified · tests `kitty-keyboard-protocol/keyboard/multi-pop#scored` ✅, `kitty-keyboard-protocol/keyboard/multi-pop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T215255Z-34ef`, primary cold run of a paired acquisition, recorded 2026-11-20T21:52:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-nested-stack"></a>

## ✅ Restoring nested keyboard settings in order

Programs can save settings inside other temporary settings, like putting one bookmark inside another. The demo saves 1 and then 3, uses 9, and restores 3 followed by 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring nested keyboard settings in order on kitty in an isolated X11 window (test demo)](pairs/2026-11-20T215255Z-34ef/run.lisp.evidence/2026-11-20T215255Z-34ef/1/24/captures/kitty-keyboard-protocol-keyboard-nested-stack--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/nested-stack/README.md)

<sub>`kitty-keyboard-protocol/keyboard/nested-stack` · status verified · tests `kitty-keyboard-protocol/keyboard/nested-stack#scored` ✅, `kitty-keyboard-protocol/keyboard/nested-stack#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T215255Z-34ef`, primary cold run of a paired acquisition, recorded 2026-11-20T21:52:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-or-flags"></a>

## ✅ Adding keyboard settings without clearing others

A program can enable additional keyboard features without losing those already enabled. The demo starts with feature 1 and adds features 2 and 8; the answer should contain their combined value, 11.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 1 u.

![Adding keyboard settings without clearing others on kitty in an isolated X11 window (test demo)](pairs/2026-11-20T215255Z-34ef/run.lisp.evidence/2026-11-20T215255Z-34ef/1/26/captures/kitty-keyboard-protocol-keyboard-or-flags--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/or-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/or-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/or-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/or-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T215255Z-34ef`, primary cold run of a paired acquisition, recorded 2026-11-20T21:52:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-pop-default-one"></a>

## ✅ Restoring one saved keyboard setting

A program can restore its last saved keyboard settings. The demo saves setting 1, temporarily uses 8, and restores one saved setting without specifying a count; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring one saved keyboard setting on kitty in an isolated X11 window (test demo)](pairs/2026-11-20T215255Z-34ef/run.lisp.evidence/2026-11-20T215255Z-34ef/1/28/captures/kitty-keyboard-protocol-keyboard-pop-default-one--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/pop-default-one/README.md)

<sub>`kitty-keyboard-protocol/keyboard/pop-default-one` · status verified · tests `kitty-keyboard-protocol/keyboard/pop-default-one#scored` ✅, `kitty-keyboard-protocol/keyboard/pop-default-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T215255Z-34ef`, primary cold run of a paired acquisition, recorded 2026-11-20T21:52:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-push-default-zero"></a>

## ✅ Saving settings with a temporary empty mask

A program can save the current keyboard settings and temporarily turn all extra features off. The demo saves setting 9, checks that the temporary setting is 0, then restores 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Saving settings with a temporary empty mask on kitty in an isolated X11 window (test demo)](pairs/2026-11-20T215255Z-34ef/run.lisp.evidence/2026-11-20T215255Z-34ef/1/30/captures/kitty-keyboard-protocol-keyboard-push-default-zero--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/push-default-zero/README.md)

<sub>`kitty-keyboard-protocol/keyboard/push-default-zero` · status verified · tests `kitty-keyboard-protocol/keyboard/push-default-zero#scored` ✅, `kitty-keyboard-protocol/keyboard/push-default-zero#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T215255Z-34ef`, primary cold run of a paired acquisition, recorded 2026-11-20T21:52:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-query-current-flags"></a>

## ✅ Reading the current keyboard settings

Programs can ask which keyboard features are enabled without changing them. The demo selects setting 9 and asks twice; the final answer should still contain 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Reading the current keyboard settings on kitty in an isolated X11 window (test demo)](pairs/2026-11-20T215255Z-34ef/run.lisp.evidence/2026-11-20T215255Z-34ef/1/32/captures/kitty-keyboard-protocol-keyboard-query-current-flags--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/query-current-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/query-current-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/query-current-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/query-current-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T215255Z-34ef`, primary cold run of a paired acquisition, recorded 2026-11-20T21:52:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-release-event"></a>

## ✅ Reporting when Escape is released

A program can ask when a key is released, not just when it is pressed. The demo taps Escape; the expected bytes contain a press report followed by a release report whose event number is 3.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting when Escape is released on kitty in an isolated X11 window (test demo)](pairs/2026-11-20T215255Z-34ef/run.lisp.evidence/2026-11-20T215255Z-34ef/1/34/captures/kitty-keyboard-protocol-keyboard-release-event--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/release-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/release-event` · status verified · tests `kitty-keyboard-protocol/keyboard/release-event#scored` ✅, `kitty-keyboard-protocol/keyboard/release-event#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T215255Z-34ef`, primary cold run of a paired acquisition, recorded 2026-11-20T21:52:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-repeat-event"></a>

## ❔ Distinguishing a repeated key from its first press

Holding Escape sends a first press, then repeats, then a release. With event types enabled a program can tell them apart. The library cross-check encodes explicit events; it does not measure a physical hold.

**What you should see:** The Gesture line says to hold Escape once. The observed bytes start with ESC \[ 27 u (or an explicit first press), followed by one or more reports ending in :2u and a final :3u. The number of repeats can vary. On the repeat-off control there are none.

![Distinguishing a repeated key from its first press on kitty in an isolated X11 window (test demo)](pairs/2026-11-20T215255Z-34ef/run.lisp.evidence/2026-11-20T215255Z-34ef/1/36/captures/kitty-keyboard-protocol-keyboard-repeat-event--demo.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not confirm delivery of the input this check needs
- Test *demo*: the test could not confirm delivery of the input this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/repeat-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/repeat-event` · status draft · tests `kitty-keyboard-protocol/keyboard/repeat-event#scored` ❔, `kitty-keyboard-protocol/keyboard/repeat-event#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T215255Z-34ef`, primary cold run of a paired acquisition, recorded 2026-11-20T21:52:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Note from test `kitty-keyboard-protocol/keyboard/repeat-event#scored`: Controller action capability :KEY-REPEAT is unavailable
- Note from test `kitty-keyboard-protocol/keyboard/repeat-event#demo`: Controller action capability :KEY-REPEAT is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-replace-flags"></a>

## ✅ Replacing keyboard settings

A program can replace its keyboard settings instead of adding to them. The demo tries several settings, including turning them all off, and finishes with setting 8; the answer should contain 8.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 8 u.

![Replacing keyboard settings on kitty in an isolated X11 window (test demo)](pairs/2026-11-20T215255Z-34ef/run.lisp.evidence/2026-11-20T215255Z-34ef/1/38/captures/kitty-keyboard-protocol-keyboard-replace-flags--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/replace-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/replace-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/replace-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/replace-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T215255Z-34ef`, primary cold run of a paired acquisition, recorded 2026-11-20T21:52:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-shifted-alternate-key"></a>

## ✅ How Shift changes a shortcut report

Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. Other terminals may omit the uppercase letter. The demo uses one key tap: Tap and release I while holding Ctrl and Shift.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

![How Shift changes a shortcut report on kitty in an isolated X11 window (test demo)](pairs/2026-11-27T193718Z-e0bf/run.lisp.evidence/2026-11-27T193718Z-e0bf/1/17/captures/kitty-keyboard-protocol-keyboard-shifted-alternate-key--demo.png)

Rows expected: 1. Stimuli admitted: 2. Stimuli proven delivered: 2. Rows matched: 1.

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/shifted-alternate-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/shifted-alternate-key` · status verified · tests `kitty-keyboard-protocol/keyboard/shifted-alternate-key#i` ✅, `kitty-keyboard-protocol/keyboard/shifted-alternate-key#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T193718Z-e0bf`, primary cold run of a paired acquisition, recorded 2026-11-27T19:37:18Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest"></a>

## ✅ Which keyboard settings survive when the history fills up?

Think of eight spaces for saved settings. Adding a ninth should keep the newest eight in order and forget the oldest. The test also checks ordinary restoration while there is still room.

**What you should see:** The demo labels the expected countdown. Each reply is checked on the way down from 9 to 2. The final line should show a zero instead of 1.

![Which keyboard settings survive when the history fills up? on kitty in an isolated X11 window (test demo)](pairs/2026-11-27T192637Z-eef0/run.lisp.evidence/2026-11-27T192637Z-eef0/1/21/captures/kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest/README.md)

<sub>`kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest` · status draft · tests `kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest#scored` ✅, `kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T192637Z-eef0`, primary cold run of a paired acquisition, recorded 2026-11-27T19:26:37Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-stack-underflow"></a>

## ✅ Resetting settings after popping past saved levels

Restoring more saved keyboard settings than exist should turn all extra features off. The demo saves one level, restores two, and tries once more; both final answers should contain 0.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 0 u.

![Resetting settings after popping past saved levels on kitty in an isolated X11 window (test demo)](pairs/2026-11-20T215255Z-34ef/run.lisp.evidence/2026-11-20T215255Z-34ef/1/40/captures/kitty-keyboard-protocol-keyboard-stack-underflow--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/stack-underflow/README.md)

<sub>`kitty-keyboard-protocol/keyboard/stack-underflow` · status verified · tests `kitty-keyboard-protocol/keyboard/stack-underflow#scored` ✅, `kitty-keyboard-protocol/keyboard/stack-underflow#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T215255Z-34ef`, primary cold run of a paired acquisition, recorded 2026-11-20T21:52:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-super-hyper-meta-mask"></a>

## ✅ Separate bits for Super, Hyper and Meta

Super, Hyper and Meta each have their own modifier bit. Pressing them together combines those bits, and reporting all keys also identifies the modifier keys themselves. The demo shows one gesture: Tap A while holding Super.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![Separate bits for Super, Hyper and Meta on kitty in an isolated X11 window (test demo)](pairs/2026-11-27T193718Z-e0bf/run.lisp.evidence/2026-11-27T193718Z-e0bf/1/22/captures/kitty-keyboard-protocol-keyboard-super-hyper-meta-mask--demo.png)

Rows expected: 4. Stimuli admitted: 11. Stimuli proven delivered: 11. Rows matched: 4.

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/super-hyper-meta-mask/README.md)

<sub>`kitty-keyboard-protocol/keyboard/super-hyper-meta-mask` · status verified · tests `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super` ✅, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#hyper` ✅, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#meta` ✅, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super-and-hyper-and-meta` ✅, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T193718Z-e0bf`, primary cold run of a paired acquisition, recorded 2026-11-27T19:37:18Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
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
| kitty-keyboard-protocol | 74.3% (26/35) | 97.2% (35/36) | 36 | 26 | 9 | 0 | 0 | 1 | 0 | 0 |
| kitty-keyboard-protocol (own) | 74.3% (26/35) | 97.2% (35/36) | 36 | 26 | 9 | 0 | 0 | 1 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-keyboard-protocol | 100% (24/24) | 100% (24/24) | 24 | 24 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | 100% (24/24) | 100% (24/24) | 24 | 24 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-11-27T193718Z-e0bf`: primary cold run of a paired acquisition · no level limit · 5 behaviours
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-27T192637Z-eef0`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-27T141344Z-7959`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-27T140808Z-4186`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-27T140229Z-7e54`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-27T135804Z-8e3a`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-27T115051Z-1bd0`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-27T094607Z-ebcf`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-27T093429Z-b2a6`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-27T090937Z-a38e`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-27T090536Z-36f4`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-27T085753Z-8142`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-27T085256Z-f889`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-20T215255Z-34ef`: primary cold run of a paired acquisition · no level limit · 20 behaviours
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.

</details>

### Known-gap ratchet

The ratchet compares recorded outcomes, not just terminal defects. An unobservable case can differ from its expected outcome because a prerequisite failed; a missing case was not in this selection. Neither is a measured change in terminal behaviour.

| test | expected | got |
|---|---|---|
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-0` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-1` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-2` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-3` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-4` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#down` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#end` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#home` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#left` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#right` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#a` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#b` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-left` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-right` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#c` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#comma` | fail | missing |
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
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#e` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#f` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#g` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#grave` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#h` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#j` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#k` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#l` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#n` | unobservable | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#o` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#p` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#q` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#r` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#s` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#u` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#v` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#x` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#z` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f11` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f12` | unobservable | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f2` | unobservable | missing |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#at-sign` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#caret` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#question-mark` | fail | missing |

Prerequisite-blocked: 0. These cases did not execute; they are neither passes nor measured terminal failures.
