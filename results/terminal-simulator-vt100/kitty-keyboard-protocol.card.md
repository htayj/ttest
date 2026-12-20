# How Genuine VT100 firmware (emulated) did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

terminal-simulator running DEC's original VT100 firmware on an emulated VT100 board, a base VT100 without the Advanced Video Option. It is an emulator, not the physical terminal, and its picture comes through a CRT effect, so it is slightly curved and glows. ttest uses it only as the original to compare with, never scores it as a product.

The newest results counted 21 behaviours: 1 pass, 8 fail, 11 unsupported, 1 unobservable. 17 more were measured only in part and are not counted. Of the unobservable ones: 1 not checked yet.

<sub>Verification of the rules themselves: 24 verified; 14 draft.</sub>

<sub>ttest scorecard · terminal `terminal-simulator-vt100` 0-unstable-2024-03-03 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 21 of the 39 behaviours in [kitty comprehensive keyboard protocol (CSI u progressive enhancement)](../../library/README.md#kitty-keyboard-protocol). 17 more were measured only in part and are not counted. The remaining one has not been run on Genuine VT100 firmware (emulated) for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Reporting a letter as a key rather than text](#kitty-keyboard-protocol-keyboard-all-keys-as-escape) | Instead of receiving a typed letter, a program can ask to receive the identity of the key. |
| ❌ fail | [Including a shifted shortcut identity](#kitty-keyboard-protocol-keyboard-alternate-key-identity) | A shortcut can have both an ordinary and a shifted identity. |
| ❌ fail | [Including the typed letter inside a key report](#kitty-keyboard-protocol-keyboard-associated-text) | A program can ask for both the key identity and the letter it would type in one report. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [A shortcut can report its US key position](#kitty-keyboard-protocol-keyboard-base-layout-alternate-key) | Changing the active layout changes which letter the key produces. |
| 🚫 unsupported | [Turning off selected keyboard settings](#kitty-keyboard-protocol-keyboard-clear-selected-flags) | A program can turn off selected keyboard features without disturbing the others. |
| 🚫 unsupported | [Does the terminal answer the keyboard question first?](#kitty-keyboard-protocol-keyboard-detect-before-da1) | Two questions go out together. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Distinguishing shortcuts from typed text](#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords) | Disambiguation gives shortcuts and Escape explicit reports, so programs can distinguish them from characters with the same legacy bytes. |
| ❌ fail | [Telling Control-I apart from Tab](#kitty-keyboard-protocol-keyboard-disambiguated-control-i) | Control-I and Tab usually send the same character. |
| ❌ fail | [Telling Escape apart from the start of a command](#kitty-keyboard-protocol-keyboard-disambiguated-escape) | An Escape key can otherwise look like the beginning of a terminal command. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [When Enter, Tab and Backspace report releases](#kitty-keyboard-protocol-keyboard-editing-key-release-gated) | Turning on event reporting alone does not make the editing keys report releases. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Codes for keys that do not type text](#kitty-keyboard-protocol-keyboard-functional-key-codes) | With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key. |
| ❌ fail | [Keeping function-key endings distinct](#kitty-keyboard-protocol-keyboard-functional-key-table) | Not every key report ends in the letter u. |
| 🚫 unsupported | [Keeping main and alternate screen settings separate](#kitty-keyboard-protocol-keyboard-independent-screen-stacks) | A full-screen program has its own saved keyboard settings, separate from the normal screen. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [The number pad can report its own keys](#kitty-keyboard-protocol-keyboard-keypad-distinct-identity) | The same number-pad key can type a number or act as navigation. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Traditional Enter, Escape and Tab bytes](#kitty-keyboard-protocol-keyboard-legacy-c0-keys) | Enter, Escape, Backspace, Tab and Space can send a single byte rather than a named key report. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Which bytes Control shortcuts send](#kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map) | Control changes selected letters, punctuation and digits into control bytes. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Arrow keys in application mode](#kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode) | Application cursor mode changes the bytes of plain arrow, Home and End keys, but not their modified forms.<br>*The key was delivered, but the pinned terminfo entry provided no expected bytes for this chord. This could not be checked.* |
| ✅ pass | [Keeping Enter usable with disambiguation](#kitty-keyboard-protocol-keyboard-legacy-enter-exception) | Making ambiguous shortcuts distinct should still let Enter submit a command. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Arrow keys in normal mode](#kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys) | Without enhanced key reporting, the arrow, Home and End keys send cursor commands.<br>*The key was delivered, but the pinned terminfo entry provided no expected bytes for this chord. This could not be checked.* |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Traditional editing-key reports](#kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys) | Insert, Delete, Page Up, Page Down and Menu identify themselves with a number and a tilde.<br>*This could not be checked. The key was delivered, but the pinned terminfo entry provided no expected bytes for this chord.* |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Traditional function-key reports](#kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12) | The twelve function keys send short legacy reports.<br>*The key was delivered, but the pinned terminfo entry provided no expected bytes for this chord. This could not be checked.* |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Typing with the keypad in legacy mode](#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence) | In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row.<br>*This could not be checked. The key was delivered, but the pinned terminfo entry provided no expected bytes for this chord.* |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Traditional shortcuts on printable keys](#kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix) | A modifier can turn a letter, digit or punctuation key into its shifted character, add an escape prefix, or send a control byte. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Caps Lock and Num Lock in key reports](#kitty-keyboard-protocol-keyboard-lock-modifier-bits) | An escape-code report can name the active locks. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [When a modifier reports itself](#kitty-keyboard-protocol-keyboard-modifier-as-key) | Tapping a modifier is normally silent.<br>*This could not be checked.* |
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
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [How Shift changes a shortcut report](#kitty-keyboard-protocol-keyboard-shifted-alternate-key) | Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. |
| 🚫 unsupported | [Resetting settings after popping past saved levels](#kitty-keyboard-protocol-keyboard-stack-underflow) | Restoring more saved keyboard settings than exist should turn all extra features off. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Separate bits for Super, Hyper and Meta](#kitty-keyboard-protocol-keyboard-super-hyper-meta-mask) | Super, Hyper and Meta each have their own modifier bit. |

<a id="kitty-keyboard-protocol-keyboard-all-keys-as-escape"></a>

## ❌ Reporting a letter as a key rather than text

Instead of receiving a typed letter, a program can ask to receive the identity of the key. The demo taps the A key without Shift; the expected report contains 97, the number for lowercase a.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting a letter as a key rather than text on Genuine VT100 firmware (emulated) (test demo)](../media/11/117332d49ae322f337f6350852ce7ef51fc683458b00e7503ba6914aa11c562c.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *demo*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/all-keys-as-escape/README.md)

<sub>`kitty-keyboard-protocol/keyboard/all-keys-as-escape` · status verified · tests `kitty-keyboard-protocol/keyboard/all-keys-as-escape#scored` ❌, `kitty-keyboard-protocol/keyboard/all-keys-as-escape#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T144826Z-3a00`, single session with resets between cases, recorded 2026-12-19T14:48:26Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Exact check for test `kitty-keyboard-protocol/keyboard/all-keys-as-escape#scored`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/all-keys-as-escape#demo`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-alternate-key-identity"></a>

## ❌ Including a shifted shortcut identity

A shortcut can have both an ordinary and a shifted identity. The demo taps Control-Shift-I using the US keyboard layout; the report keeps lowercase i as 105 and may also include uppercase I as 73.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The shifted identity may be absent; a redundant US base identity is also accepted.

![Including a shifted shortcut identity on Genuine VT100 firmware (emulated) (test demo)](../media/fe/fe9cbd6c866129f5eb351ed5e2ce8a754b9b38daaa4c1d174dc3cf6aa7799c95.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 1 0 5 ; 6 u` or `ESC [ 1 0 5 : 7 3 ; 6 u` or `ESC [ 1 0 5 : 7 3 : 1 0 5 ; 6 u` or `ESC [ 1 0 5 : : 1 0 5 ; 6 u`; it sent `0x09`
- Test *demo*: expected the terminal to send `ESC [ 1 0 5 ; 6 u` or `ESC [ 1 0 5 : 7 3 ; 6 u` or `ESC [ 1 0 5 : 7 3 : 1 0 5 ; 6 u` or `ESC [ 1 0 5 : : 1 0 5 ; 6 u`; it sent `0x09`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/alternate-key-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/alternate-key-identity` · status verified · tests `kitty-keyboard-protocol/keyboard/alternate-key-identity#scored` ❌, `kitty-keyboard-protocol/keyboard/alternate-key-identity#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T144826Z-3a00`, single session with resets between cases, recorded 2026-12-19T14:48:26Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Exact check for test `kitty-keyboard-protocol/keyboard/alternate-key-identity#scored`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 49 48 53 59 54 117)   (:BYTES 27 91 49 48 53 58 55 51 59 54 117)   (:BYTES 27 91 49 48 53 58 55 51 58 49 48 53 59 54 117)   (:BYTES 27 91 49 48 53 58 58 49 48 53 59 54 117)))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/alternate-key-identity#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 49 48 53 59 54 117)   (:BYTES 27 91 49 48 53 58 55 51 59 54 117)   (:BYTES 27 91 49 48 53 58 55 51 58 49 48 53 59 54 117)   (:BYTES 27 91 49 48 53 58 58 49 48 53 59 54 117)))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-associated-text"></a>

## ❌ Including the typed letter inside a key report

A program can ask for both the key identity and the letter it would type in one report. The demo taps A without Shift; the expected report contains 97 twice, for the key and for lowercase a.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The observed report may spell out the default modifier as 1 between the two semicolons. ESC means the escape byte, and 0x0D means carriage return.

![Including the typed letter inside a key report on Genuine VT100 firmware (emulated) (test demo)](../media/b2/b2be35b160255886aba620119b5486e04fc23c60ed50f49729d710d21fb0c341.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 9 7 ; ; 9 7 u` or `ESC [ 9 7 ; 1 ; 9 7 u`; it sent `a`
- Test *demo*: expected the terminal to send `ESC [ 9 7 ; ; 9 7 u` or `ESC [ 9 7 ; 1 ; 9 7 u`; it sent `a`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/associated-text/README.md)

<sub>`kitty-keyboard-protocol/keyboard/associated-text` · status verified · tests `kitty-keyboard-protocol/keyboard/associated-text#scored` ❌, `kitty-keyboard-protocol/keyboard/associated-text#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T144826Z-3a00`, single session with resets between cases, recorded 2026-12-19T14:48:26Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Exact check for test `kitty-keyboard-protocol/keyboard/associated-text#scored`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 57 55 59 59 57 55 117)   (:BYTES 27 91 57 55 59 49 59 57 55 117)))`; input bytes `a (fail) [hex: 61] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/associated-text#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 57 55 59 59 57 55 117)   (:BYTES 27 91 57 55 59 49 59 57 55 117)))`; input bytes `a (fail) [hex: 61] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-base-layout-alternate-key"></a>

## ❌ A shortcut can report its US key position

Changing the active layout changes which letter the key produces. The demo holds Ctrl and taps the US Y position while German is active. The report gives both letters, even though Shift is not held.

**What you should see:** The first byte line shows Kitty's expected report: 122 names lowercase Z and 121 names lowercase Y. The empty slot between the two colons means there is no shifted letter. The second line shows what the terminal actually sent. ESC names the escape byte.

![A shortcut can report its US key position on Genuine VT100 firmware (emulated) (test demo)](../media/71/71ea2a3be546d612e6f6f55df78117fa37708b2142680a22d98d17808158d5d5.png)

**What went wrong**

- Test *y*: expected the terminal to send `ESC [ 1 2 1 : : 1 2 1 ; 5 u` or `ESC [ 1 2 1 ; 5 u`; it sent `0x19`

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: this could not be checked

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 1. Stimuli admitted: 1. Stimuli proven delivered: 1. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/base-layout-alternate-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/base-layout-alternate-key` · status verified · tests `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#y` ❌, `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T011738Z-10a5`, single cold capture, recorded 2026-12-20T01:17:38Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.
- Note from test `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#demo`: The VT100 simulator has no admitted route for this action
- Exact check for test `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#y`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 49 50 49 58 58 49 50 49 59 53 117)   (:BYTES 27 91 49 50 49 59 53 117)))`; input bytes `0x19 (fail) [hex: 19] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-clear-selected-flags"></a>

## 🚫 Turning off selected keyboard settings

A program can turn off selected keyboard features without disturbing the others. The demo enables all five features, then removes features 1 and 2; the remaining settings add up to 28.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 2 8 u.

![Turning off selected keyboard settings on Genuine VT100 firmware (emulated) (test demo)](../media/9b/9b56875d882f7ea80a4cbc0a4d227a3be7fd28b91fcbf1fb887b34b7795b7933.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/clear-selected-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/clear-selected-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/clear-selected-flags#scored` 🚫, `kitty-keyboard-protocol/keyboard/clear-selected-flags#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T144826Z-3a00`, single session with resets between cases, recorded 2026-12-19T14:48:26Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-keyboard-protocol/keyboard/clear-selected-flags#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/clear-selected-flags#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-detect-before-da1"></a>

## 🚫 Does the terminal answer the keyboard question first?

Two questions go out together. A terminal that understands the keyboard question should answer it before giving its identity. An identity alone means no keyboard answer was seen within the window.

**What you should see:** The demo shows the two questions in words and the actual reply bytes. Look for a number followed by u before the identity ending in c. Zero is a valid answer.

![Does the terminal answer the keyboard question first? on Genuine VT100 firmware (emulated) (test demo)](../media/51/5106182ddf3af5750343a01696ac9668bd620ae9a75c3f7f67940cbc5ebcadfb.png)

**What went wrong**

- Test *scored*: no flags reply within the 100 ms post-DA1 window
- Test *demo*: no flags reply within the 100 ms post-DA1 window

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/detect-before-da1/README.md)

<sub>`kitty-keyboard-protocol/keyboard/detect-before-da1` · status draft · tests `kitty-keyboard-protocol/keyboard/detect-before-da1#scored` 🚫, `kitty-keyboard-protocol/keyboard/detect-before-da1#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T144826Z-3a00`, single session with resets between cases, recorded 2026-12-19T14:48:26Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-keyboard-protocol/keyboard/detect-before-da1#scored`: no flags reply within the 100 ms post-DA1 window
- Note from test `kitty-keyboard-protocol/keyboard/detect-before-da1#demo`: no flags reply within the 100 ms post-DA1 window
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords"></a>

## ❌ Distinguishing shortcuts from typed text

Disambiguation gives shortcuts and Escape explicit reports, so programs can distinguish them from characters with the same legacy bytes. Plain text and the default Enter, Tab and Backspace bytes stay unchanged. The demo uses one key tap: Tap Control+Space with disambiguation.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Distinguishing shortcuts from typed text on Genuine VT100 firmware (emulated) (test demo)](../media/20/2021aefeed4eab7e9473fc8810a1b2c430d7bb5945da45c98fed384c09de49b6.png)

**What went wrong**

- Test *escape*: expected the terminal to send `ESC [ 2 7 u`; it sent `ESC`
- Test *i*: expected the terminal to send `ESC [ 1 0 5 ; 3 u`; it sent `ESC i`
- Test *semicolon*: expected the terminal to send `;`; it sent nothing
- Test *digit-3*: expected the terminal to send `ESC`; it sent nothing
- Test *space*: expected the terminal to send `ESC [ 3 2 ; 5 u`; it sent `0x00`
- Test *demo*: expected the terminal to send `ESC [ 3 2 ; 5 u`; it sent `0x00`

**Why this could not be scored**

- Test *backspace*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 8. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#escape` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#i` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#semicolon` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#digit-3` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#space` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#enter` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#tab` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#backspace` ❔, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T144826Z-3a00`, single session with resets between cases, recorded 2026-12-19T14:48:26Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#backspace`: No pinned terminfo bytes for this key chord
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#escape`: expected `(:INPUT (:BYTES 27 91 50 55 117))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#i`: expected `(:INPUT (:BYTES 27 91 49 48 53 59 51 117))`; input bytes `ESC i (fail) [hex: 1B 69] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#semicolon`: expected `(:INPUT (:BYTES 59))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#digit-3`: expected `(:INPUT (:BYTES 27))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#space`: expected `(:INPUT (:BYTES 27 91 51 50 59 53 117))`; input bytes `0x00 (fail) [hex: 00] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#demo`: expected `(:INPUT (:BYTES 27 91 51 50 59 53 117))`; input bytes `0x00 (fail) [hex: 00] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-control-i"></a>

## ❌ Telling Control-I apart from Tab

Control-I and Tab usually send the same character. The demo asks to tell them apart, then taps Control-I; the report should identify lowercase i as 105 and Control as 5.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Control-I apart from Tab on Genuine VT100 firmware (emulated) (test demo)](../media/04/0484701d782ae3aa470ab0c03bfd00ec07b95fcdafb53f7ba14cea38d7eefdd9.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 1 0 5 ; 5 u`; it sent `0x09`
- Test *demo*: expected the terminal to send `ESC [ 1 0 5 ; 5 u`; it sent `0x09`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-control-i/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-control-i` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-control-i#scored` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-control-i#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T144826Z-3a00`, single session with resets between cases, recorded 2026-12-19T14:48:26Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-control-i#scored`: expected `(:INPUT (:BYTES 27 91 49 48 53 59 53 117))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-control-i#demo`: expected `(:INPUT (:BYTES 27 91 49 48 53 59 53 117))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-escape"></a>

## ❌ Telling Escape apart from the start of a command

An Escape key can otherwise look like the beginning of a terminal command. The demo requests an unmistakable key report and taps Escape; the report should contain 27 instead of sending a lone escape byte.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Escape apart from the start of a command on Genuine VT100 firmware (emulated) (test demo)](../media/7f/7fa71e0aee06e822e76153b535759fee37349f8a828f3fdff5539823399fef32.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 2 7 u`; it sent `ESC`
- Test *demo*: expected the terminal to send `ESC [ 2 7 u`; it sent `ESC`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-escape/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-escape` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-escape#scored` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-escape#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T144826Z-3a00`, single session with resets between cases, recorded 2026-12-19T14:48:26Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-escape#scored`: expected `(:INPUT (:BYTES 27 91 50 55 117))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-escape#demo`: expected `(:INPUT (:BYTES 27 91 50 55 117))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-editing-key-release-gated"></a>

## ❌ When Enter, Tab and Backspace report releases

Turning on event reporting alone does not make the editing keys report releases. They need both escape-code reporting for all keys and event reporting to send the extra release bytes. The demo uses one key tap: Tap and release Enter with both options on.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![When Enter, Tab and Backspace report releases on Genuine VT100 firmware (emulated) (test demo)](../media/2a/2ad2ace13af3b1e1ef53019621d5d0e4f1d932e345d9abf4611867e5ac461c58.png)

**What went wrong**

- Test *enter*: expected the terminal to send `ESC [ 1 3 u`; it sent `0x0D`
- Test *tab*: expected the terminal to send `ESC [ 9 u`; it sent `0x09`
- Test *demo*: expected the terminal to send `ESC [ 1 3 u + ESC [ 1 3 ; 1 : 3 u` or `ESC [ 1 3 ; 1 : 1 u + ESC [ 1 3 ; 1 : 3 u`; it sent `0x0D`

**Why this could not be scored**

- Test *backspace*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 3. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/editing-key-release-gated/README.md)

<sub>`kitty-keyboard-protocol/keyboard/editing-key-release-gated` · status verified · tests `kitty-keyboard-protocol/keyboard/editing-key-release-gated#enter` ❌, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#tab` ❌, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#backspace` ❔, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T144826Z-3a00`, single session with resets between cases, recorded 2026-12-19T14:48:26Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-keyboard-protocol/keyboard/editing-key-release-gated#backspace`: No pinned terminfo bytes for this key chord
- Exact check for test `kitty-keyboard-protocol/keyboard/editing-key-release-gated#enter`: expected `(:INPUT (:BYTES 27 91 49 51 117))`; input bytes `0x0D (fail) [hex: 0D] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/editing-key-release-gated#tab`: expected `(:INPUT (:BYTES 27 91 57 117))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/editing-key-release-gated#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 49 51 117 27 91 49 51 59 49 58 51 117)   (:BYTES 27 91 49 51 59 49 58 49 117 27 91 49 51 59 49 58 51 117)))`; input bytes `0x0D (fail) [hex: 0D] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-functional-key-codes"></a>

## ❌ Codes for keys that do not type text

With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key. The demo uses one key tap: Tap and release F6.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

![Codes for keys that do not type text on Genuine VT100 firmware (emulated) (test demo)](../media/24/24e328a53a8836fb2eed584f5c8a16275538b736cb10f1033537ca5ef62d1e39.png)

**What went wrong**

- Test *escape*: expected the terminal to send `ESC [ 2 7 u`; it sent `ESC`
- Test *delete*: expected the terminal to send `ESC [ 3 ~`; it sent `0x7F`
- Test *f1*: expected the terminal to send `ESC [ P` or `ESC [ 1 1 ~`; it sent `ESC O P`
- Test *f2*: expected the terminal to send `ESC [ Q` or `ESC [ 1 2 ~`; it sent `ESC O Q`
- Test *f3*: expected the terminal to send `ESC [ 1 3 ~`; it sent `ESC O R`
- Test *f4*: expected the terminal to send `ESC [ S` or `ESC [ 1 4 ~`; it sent `ESC O S`

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *backspace*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *insert*: this could not be checked
- Test *page-up*: this could not be checked
- Test *page-down*: this could not be checked
- Test *home*: this could not be checked
- Test *end*: this could not be checked
- Test *print-screen*: this could not be checked
- Test *pause*: this could not be checked
- Test *menu*: this could not be checked
- Test *f5*: this could not be checked
- Test *f6*: this could not be checked
- Test *f7*: this could not be checked
- Test *f8*: this could not be checked
- Test *f9*: this could not be checked
- Test *f10*: this could not be checked
- Test *f11*: this could not be checked
- Test *f12*: this could not be checked
- Test *f13*: this could not be checked
- Test *f14*: this could not be checked
- Test *f15*: this could not be checked
- Test *f16*: this could not be checked
- Test *f17*: this could not be checked
- Test *f18*: this could not be checked
- Test *f19*: this could not be checked
- Test *f20*: this could not be checked
- Test *f21*: this could not be checked
- Test *f22*: this could not be checked
- Test *f23*: this could not be checked
- Test *f24*: this could not be checked
- Test *f25*: this could not be checked
- Test *f26*: this could not be checked
- Test *f27*: this could not be checked
- Test *f28*: this could not be checked
- Test *f29*: this could not be checked
- Test *f30*: this could not be checked
- Test *f31*: this could not be checked
- Test *f32*: this could not be checked
- Test *f33*: this could not be checked
- Test *f34*: this could not be checked
- Test *f35*: this could not be checked
- Test *media-play*: this could not be checked
- Test *media-pause*: this could not be checked
- Test *media-play-pause*: this could not be checked
- Test *media-reverse*: this could not be checked
- Test *media-stop*: this could not be checked
- Test *media-fast-forward*: this could not be checked
- Test *media-rewind*: this could not be checked
- Test *media-track-next*: this could not be checked
- Test *media-track-previous*: this could not be checked
- Test *media-record*: this could not be checked
- Test *lower-volume*: this could not be checked
- Test *raise-volume*: this could not be checked
- Test *mute-volume*: this could not be checked
- Test *demo*: this could not be checked

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 65. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-codes/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-codes` · status draft · tests `kitty-keyboard-protocol/keyboard/functional-key-codes#escape` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#enter` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#tab` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#backspace` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#insert` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#delete` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#page-up` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#page-down` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#up` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#down` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#right` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#left` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#home` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#end` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#print-screen` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#pause` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#menu` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f1` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f2` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f3` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f4` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f5` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f6` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f7` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f8` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f9` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f10` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f11` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f12` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f13` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f14` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f15` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f16` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f17` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f18` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f19` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f20` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f21` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f22` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f23` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f24` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f25` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f26` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f27` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f28` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f29` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f30` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f31` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f32` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f33` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f34` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f35` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-pause` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play-pause` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-reverse` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-stop` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-fast-forward` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-rewind` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-next` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-previous` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-record` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#lower-volume` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#raise-volume` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#mute-volume` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T144913Z-e878`, single session with resets between cases, recorded 2026-12-19T14:49:13Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#backspace`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#insert`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#page-up`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#page-down`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#home`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#end`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#print-screen`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#pause`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#menu`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f5`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f6`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f7`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f8`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f9`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f10`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f11`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f12`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f13`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f14`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f15`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f16`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f17`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f18`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f19`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f20`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f21`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f22`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f23`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f24`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f25`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f26`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f27`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f28`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f29`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f30`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f31`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f32`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f33`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f34`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f35`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-pause`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play-pause`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-reverse`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-stop`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-fast-forward`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-rewind`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-next`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-previous`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-record`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#lower-volume`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#raise-volume`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#mute-volume`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#demo`: No corresponding key on the admitted VT100 simulator keyboard
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#escape`: expected `(:INPUT (:BYTES 27 91 50 55 117))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#delete`: expected `(:INPUT (:BYTES 27 91 51 126))`; input bytes `0x7F (fail) [hex: 7F] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f1`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 80) (:BYTES 27 91 49 49 126)))`; input bytes `ESC O P (fail) [hex: 1B 4F 50] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f2`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 81) (:BYTES 27 91 49 50 126)))`; input bytes `ESC O Q (fail) [hex: 1B 4F 51] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f3`: expected `(:INPUT (:BYTES 27 91 49 51 126))`; input bytes `ESC O R (fail) [hex: 1B 4F 52] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f4`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 83) (:BYTES 27 91 49 52 126)))`; input bytes `ESC O S (fail) [hex: 1B 4F 53] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-functional-key-table"></a>

## ❌ Keeping function-key endings distinct

Not every key report ends in the letter u. The demo taps F3 with unambiguous reporting enabled; its report should contain 13 and end with a tilde.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Keeping function-key endings distinct on Genuine VT100 firmware (emulated) (test demo)](../media/7a/7a6f2e56bc806c4141409f3fa9a90732e7ab35c393951458e6b8d424198da15a.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 1 3 ~`; it sent `ESC O R`
- Test *demo*: expected the terminal to send `ESC [ 1 3 ~`; it sent `ESC O R`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-table/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-table` · status verified · tests `kitty-keyboard-protocol/keyboard/functional-key-table#scored` ❌, `kitty-keyboard-protocol/keyboard/functional-key-table#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T144913Z-e878`, single session with resets between cases, recorded 2026-12-19T14:49:13Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-table#scored`: expected `(:INPUT (:BYTES 27 91 49 51 126))`; input bytes `ESC O R (fail) [hex: 1B 4F 52] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-table#demo`: expected `(:INPUT (:BYTES 27 91 49 51 126))`; input bytes `ESC O R (fail) [hex: 1B 4F 52] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-independent-screen-stacks"></a>

## 🚫 Keeping main and alternate screen settings separate

A full-screen program has its own saved keyboard settings, separate from the normal screen. The demo temporarily switches screens and changes both settings, then returns and restores the normal screen setting to 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Keeping main and alternate screen settings separate on Genuine VT100 firmware (emulated) (test demo)](../media/26/2662f0ce25020bdd8c51c369cc182c03ec7fef2036da0dc7f4c948ea9d997df2.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/independent-screen-stacks/README.md)

<sub>`kitty-keyboard-protocol/keyboard/independent-screen-stacks` · status verified · tests `kitty-keyboard-protocol/keyboard/independent-screen-stacks#scored` 🚫, `kitty-keyboard-protocol/keyboard/independent-screen-stacks#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T144913Z-e878`, single session with resets between cases, recorded 2026-12-19T14:49:13Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-keyboard-protocol/keyboard/independent-screen-stacks#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/independent-screen-stacks#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-keypad-distinct-identity"></a>

## ❌ The number pad can report its own keys

The same number-pad key can type a number or act as navigation. Reporting every key as an escape code keeps the keypad identity distinct at either Num Lock setting. The demo shows one gesture: Tap keypad 1 with Num Lock off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![The number pad can report its own keys on Genuine VT100 firmware (emulated) (test demo)](../media/59/59d0da143b0453b5d1bed5410f46f2577e53932c67f9a219ee6537d2fef7624a.png)

**What went wrong**

- Test *demo*: expected the terminal to send `ESC [ 5 7 4 2 4 u`; it sent `1`

**Why this could not be scored**

- Test *kp-0*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *kp-1*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *kp-2*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *kp-3*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *kp-4*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *kp-5*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *kp-6*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *kp-7*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *kp-8*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *kp-9*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *kp-decimal*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *kp-divide*: this could not be checked
- Test *kp-multiply*: this could not be checked
- Test *kp-subtract*: this could not be checked
- Test *kp-add*: this could not be checked
- Test *kp-enter*: this could not be checked
- Test *kp-equal*: this could not be checked
- Test *kp-separator*: this could not be checked

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 18. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/keypad-distinct-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/keypad-distinct-identity` · status draft · tests `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-0` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-1` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-2` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-3` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-4` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-5` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-6` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-7` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-8` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-9` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-decimal` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-divide` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-multiply` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-subtract` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-add` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-enter` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-equal` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-separator` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145026Z-1e03`, single session with resets between cases, recorded 2026-12-19T14:50:26Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-0`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-1`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-2`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-3`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-4`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-5`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-6`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-7`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-8`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-9`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-decimal`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-divide`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-multiply`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-subtract`: The VT100 simulator admits taps without keyboard locks
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-add`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-enter`: The VT100 simulator admits taps without keyboard locks
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-equal`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-separator`: No corresponding key on the admitted VT100 simulator keyboard
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#demo`: expected `(:INPUT (:BYTES 27 91 53 55 52 50 52 117))`; input bytes `1 (fail) [hex: 31] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-c0-keys"></a>

## ❌ Traditional Enter, Escape and Tab bytes

Enter, Escape, Backspace, Tab and Space can send a single byte rather than a named key report. The modifier combinations have their own legacy meanings. The demo uses one key tap: Tap Shift+Tab.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional Enter, Escape and Tab bytes on Genuine VT100 firmware (emulated) (test demo)](../media/b7/b7b5e9b8a646c694405fa13ebd9f20e28630dbbe9e110993d4cba1ee7a78b25f.png)

**What went wrong**

- Test *escape*: expected the terminal to send `ESC ESC`; it sent `ESC`
- Test *tab*: expected the terminal to send `ESC [ Z`; it sent `0x09`
- Test *demo*: expected the terminal to send `ESC [ Z`; it sent `0x09`

**Why this could not be scored**

- Test *backspace*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 5. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-c0-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-c0-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-c0-keys#enter` ✅, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#escape` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#backspace` ❔, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#tab` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#space` ✅, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145026Z-1e03`, single session with resets between cases, recorded 2026-12-19T14:50:26Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#backspace`: No pinned terminfo bytes for this key chord
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#escape`: expected `(:INPUT (:BYTES 27 27))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#tab`: expected `(:INPUT (:BYTES 27 91 90))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#demo`: expected `(:INPUT (:BYTES 27 91 90))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map"></a>

## ❌ Which bytes Control shortcuts send

Control changes selected letters, punctuation and digits into control bytes. Some digits retain their printable byte. The demo uses one key tap: Tap Control+I.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Which bytes Control shortcuts send on Genuine VT100 firmware (emulated) (test demo)](../media/85/85a241c6735e0ea8f5e4292128c9bbb44cf00aecb827d33baacf058f86078cb2.png)

**What went wrong**

- Test *digit-0*: expected the terminal to send `0`; it sent nothing
- Test *digit-1*: expected the terminal to send `1`; it sent nothing
- Test *digit-2*: expected the terminal to send `0x00`; it sent nothing
- Test *digit-3*: expected the terminal to send `ESC`; it sent nothing
- Test *digit-4*: expected the terminal to send `0x1C`; it sent nothing
- Test *digit-5*: expected the terminal to send `0x1D`; it sent nothing
- Test *digit-6*: expected the terminal to send `0x1E`; it sent nothing
- Test *digit-7*: expected the terminal to send `0x1F`; it sent nothing
- Test *digit-8*: expected the terminal to send `0x7F`; it sent nothing
- Test *digit-9*: expected the terminal to send `9`; it sent nothing
- Test *question-mark*: expected the terminal to send `ESC [ 4 7 ; 6 u`; it sent `0x1F`
- Test *at-sign*: expected the terminal to send `ESC [ 5 0 ; 6 u`; it sent `2`
- Test *caret*: expected the terminal to send `ESC [ 5 4 ; 6 u`; it sent nothing
- Test *underscore*: expected the terminal to send `ESC [ 4 5 ; 6 u`; it sent nothing
- Test *tilde*: expected the terminal to send `ESC [ 9 6 ; 6 u`; it sent `0x1E`

**Why this could not be scored**

- Test *q*: this could not be checked
- Test *s*: this could not be checked

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 46. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#slash` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-0` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-1` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-2` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-3` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-4` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-5` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-6` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-7` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-8` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-9` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#bracket-left` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#backslash` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#bracket-right` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#question-mark` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#at-sign` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#caret` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#underscore` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#tilde` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#a` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#b` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#c` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#d` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#e` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#f` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#g` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#h` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#i` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#j` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#k` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#l` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#m` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#n` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#o` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#p` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#q` ❔, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#r` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#s` ❔, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#t` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#u` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#v` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#w` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#x` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#y` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#z` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#space` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145026Z-1e03`, single session with resets between cases, recorded 2026-12-19T14:50:26Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#q`: The VT100 serial line reserves Ctrl+S and Ctrl+Q for flow control
- Note from test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#s`: The VT100 serial line reserves Ctrl+S and Ctrl+Q for flow control
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-0`: expected `(:INPUT (:BYTES 48))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-1`: expected `(:INPUT (:BYTES 49))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-2`: expected `(:INPUT (:BYTES 0))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-3`: expected `(:INPUT (:BYTES 27))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-4`: expected `(:INPUT (:BYTES 28))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-5`: expected `(:INPUT (:BYTES 29))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-6`: expected `(:INPUT (:BYTES 30))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-7`: expected `(:INPUT (:BYTES 31))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-8`: expected `(:INPUT (:BYTES 127))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-9`: expected `(:INPUT (:BYTES 57))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#question-mark`: expected `(:INPUT (:BYTES 27 91 52 55 59 54 117))`; input bytes `0x1F (fail) [hex: 1F] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#at-sign`: expected `(:INPUT (:BYTES 27 91 53 48 59 54 117))`; input bytes `2 (fail) [hex: 32] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#caret`: expected `(:INPUT (:BYTES 27 91 53 52 59 54 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#underscore`: expected `(:INPUT (:BYTES 27 91 52 53 59 54 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#tilde`: expected `(:INPUT (:BYTES 27 91 57 54 59 54 117))`; input bytes `0x1E (fail) [hex: 1E] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode"></a>

## ❔ Arrow keys in application mode

Application cursor mode changes the bytes of plain arrow, Home and End keys, but not their modified forms. The demo uses one key tap: Tap Up.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Arrow keys in application mode on Genuine VT100 firmware (emulated) (test demo)](../media/e2/e2f9c47264ad5693201a6256417c3e87de54bd8036c38626fbf9306486e1d00f.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *up*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *down*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *left*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *right*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *home*: this could not be checked
- Test *end*: this could not be checked
- Test *demo*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 6. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#up` ❔, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#down` ❔, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#left` ❔, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#right` ❔, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#home` ❔, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#end` ❔, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145201Z-b78a`, single session with resets between cases, recorded 2026-12-19T14:52:01Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#up`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#down`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#left`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#right`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#home`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#end`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#demo`: No pinned terminfo bytes for this key chord
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-enter-exception"></a>

## ✅ Keeping Enter usable with disambiguation

Making ambiguous shortcuts distinct should still let Enter submit a command. The demo taps Enter with that feature enabled; it should send the ordinary carriage-return byte, displayed as 0x0D.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Keeping Enter usable with disambiguation on Genuine VT100 firmware (emulated) (test demo)](../media/7f/7f3eaea936a75f72246c8f749349eeb21a10719bfa3ecf6e5ade09225ac9fe87.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-enter-exception/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-enter-exception` · status verified · tests `kitty-keyboard-protocol/keyboard/legacy-enter-exception#scored` ✅, `kitty-keyboard-protocol/keyboard/legacy-enter-exception#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145201Z-b78a`, single session with resets between cases, recorded 2026-12-19T14:52:01Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys"></a>

## ❔ Arrow keys in normal mode

Without enhanced key reporting, the arrow, Home and End keys send cursor commands. A modifier adds a number to that command. The demo uses one key tap: Tap Up.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Arrow keys in normal mode on Genuine VT100 firmware (emulated) (test demo)](../media/a3/a3949301bd4e8c9b8663a2c3f1705b0cbd321b783c21f609e9c5041b3eaa00bb.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *up*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *down*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *left*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *right*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *home*: this could not be checked
- Test *end*: this could not be checked
- Test *demo*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 6. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#up` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#down` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#left` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#right` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#home` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#end` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145201Z-b78a`, single session with resets between cases, recorded 2026-12-19T14:52:01Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#up`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#down`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#left`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#right`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#home`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#end`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#demo`: No pinned terminfo bytes for this key chord
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys"></a>

## ❔ Traditional editing-key reports

Insert, Delete, Page Up, Page Down and Menu identify themselves with a number and a tilde. A modifier adds a second number. The demo uses one key tap: Tap Insert.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional editing-key reports on Genuine VT100 firmware (emulated) (test demo)](../media/11/1143859c317122d30f3d760fb0ff6b1a15e133dc50fac6e09a3dca8670215e2f.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *insert*: this could not be checked
- Test *delete*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *page-up*: this could not be checked
- Test *page-down*: this could not be checked
- Test *menu*: this could not be checked
- Test *demo*: this could not be checked

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 5. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#insert` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#delete` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-up` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-down` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#menu` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145201Z-b78a`, single session with resets between cases, recorded 2026-12-19T14:52:01Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#insert`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#delete`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-up`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-down`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#menu`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#demo`: No corresponding key on the admitted VT100 simulator keyboard
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12"></a>

## ❔ Traditional function-key reports

The twelve function keys send short legacy reports. Depending on the key, the report ends in a letter or a tilde. The demo uses one key tap: Tap F3.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional function-key reports on Genuine VT100 firmware (emulated) (test demo)](../media/10/10b9cdbdd513f6566d54fa8147eeecee4538cef935bef1b060191c63c28901bd.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *f2*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *f3*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *f4*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *f5*: this could not be checked
- Test *f6*: this could not be checked
- Test *f7*: this could not be checked
- Test *f8*: this could not be checked
- Test *f9*: this could not be checked
- Test *f10*: this could not be checked
- Test *f11*: this could not be checked
- Test *f12*: this could not be checked
- Test *demo*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 12. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f2` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f3` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f4` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f5` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f6` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f7` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f8` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f9` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f10` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f11` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f12` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145201Z-b78a`, single session with resets between cases, recorded 2026-12-19T14:52:01Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f2`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f3`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f4`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f5`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f6`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f7`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f8`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f9`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f10`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f11`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f12`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#demo`: No pinned terminfo bytes for this key chord
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence"></a>

## ❔ Typing with the keypad in legacy mode

In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row. With Num Lock off it acts like the left arrow instead.

**What you should see:** The demo names the Num Lock-on gesture, shows 4 on the reference line, then shows what the terminal actually sent on the captured line.

![Typing with the keypad in legacy mode on Genuine VT100 firmware (emulated) (test demo)](../media/b6/b6bd60413255673013241935089d03a238f628e898938acfc532851ec936ce2c.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *kp-0*: this could not be checked
- Test *kp-1*: this could not be checked
- Test *kp-2*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *kp-3*: this could not be checked
- Test *kp-4*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *kp-5*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *kp-6*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *kp-7*: this could not be checked
- Test *kp-8*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *kp-9*: this could not be checked
- Test *kp-decimal*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *kp-divide*: this could not be checked
- Test *kp-multiply*: this could not be checked
- Test *kp-subtract*: this could not be checked
- Test *kp-add*: this could not be checked
- Test *kp-enter*: this could not be checked
- Test *kp-equal*: this could not be checked
- Test *kp-separator*: this could not be checked
- Test *demo*: this could not be checked

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 18. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-0` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-1` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-2` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-3` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-4` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-5` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-6` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-7` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-8` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-9` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-decimal` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-divide` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-multiply` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-subtract` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-add` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-enter` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-equal` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-separator` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145201Z-b78a`, single session with resets between cases, recorded 2026-12-19T14:52:01Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-0`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-1`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-2`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-3`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-4`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-5`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-6`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-7`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-8`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-9`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-decimal`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-divide`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-multiply`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-subtract`: The VT100 simulator admits taps without keyboard locks
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-add`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-enter`: The VT100 simulator admits taps without keyboard locks
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-equal`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-separator`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#demo`: The VT100 simulator admits taps without keyboard locks
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix"></a>

## ❌ Traditional shortcuts on printable keys

A modifier can turn a letter, digit or punctuation key into its shifted character, add an escape prefix, or send a control byte. Control and Shift together are checked as a contrast. The demo uses one key tap: Tap Shift+4.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional shortcuts on printable keys on Genuine VT100 firmware (emulated) (test demo)](../media/df/df0c5f9585b2a44c039d26e4e3330c71c3c973b963bae21c227ec52cf73786fe.png)

**What went wrong**

- Test *b*: expected the terminal to send `ESC [ 9 8 ; 6 u`; it sent `0x02`
- Test *c*: expected the terminal to send `ESC [ 9 9 ; 6 u`; it sent `0x03`
- Test *d*: expected the terminal to send `ESC [ 1 0 0 ; 6 u`; it sent `0x04`
- Test *e*: expected the terminal to send `ESC [ 1 0 1 ; 6 u`; it sent `0x05`
- Test *f*: expected the terminal to send `ESC [ 1 0 2 ; 6 u`; it sent `0x06`
- Test *g*: expected the terminal to send `ESC [ 1 0 3 ; 6 u`; it sent `0x07`
- Test *h*: expected the terminal to send `ESC [ 1 0 4 ; 6 u`; it sent `0x08`
- Test *i*: expected the terminal to send `ESC [ 1 0 5 ; 6 u`; it sent `0x09`
- Test *j*: expected the terminal to send `ESC [ 1 0 6 ; 6 u`; it sent `0x0A`
- Test *k*: expected the terminal to send `ESC [ 1 0 7 ; 6 u`; it sent `0x0B`
- Test *l*: expected the terminal to send `ESC [ 1 0 8 ; 6 u`; it sent `0x0C`
- Test *m*: expected the terminal to send `ESC [ 1 0 9 ; 6 u`; it sent `0x0D`
- Test *n*: expected the terminal to send `ESC [ 1 1 0 ; 6 u`; it sent `0x0E`
- Test *o*: expected the terminal to send `ESC [ 1 1 1 ; 6 u`; it sent `0x0F`
- Test *p*: expected the terminal to send `ESC [ 1 1 2 ; 6 u`; it sent `0x10`
- Test *r*: expected the terminal to send `ESC [ 1 1 4 ; 6 u`; it sent `0x12`
- Test *t*: expected the terminal to send `ESC [ 1 1 6 ; 6 u`; it sent `0x14`
- Test *u*: expected the terminal to send `ESC [ 1 1 7 ; 6 u`; it sent `0x15`
- Test *v*: expected the terminal to send `ESC [ 1 1 8 ; 6 u`; it sent `0x16`
- Test *w*: expected the terminal to send `ESC [ 1 1 9 ; 6 u`; it sent `0x17`
- Test *x*: expected the terminal to send `ESC [ 1 2 0 ; 6 u`; it sent `0x18`
- Test *y*: expected the terminal to send `ESC [ 1 2 1 ; 6 u`; it sent `0x19`
- Test *z*: expected the terminal to send `ESC [ 1 2 2 ; 6 u`; it sent `0x1A`
- Test *digit-0*: expected the terminal to send `0`; it sent nothing
- Test *digit-1*: expected the terminal to send `1`; it sent nothing
- Test *digit-2*: expected the terminal to send `0x00`; it sent nothing
- Test *digit-3*: expected the terminal to send `ESC`; it sent nothing
- Test *digit-4*: expected the terminal to send `0x1C`; it sent nothing
- Test *digit-5*: expected the terminal to send `0x1D`; it sent nothing
- Test *digit-6*: expected the terminal to send `0x1E`; it sent nothing
- Test *digit-7*: expected the terminal to send `0x1F`; it sent nothing
- Test *digit-8*: expected the terminal to send `0x7F`; it sent nothing
- Test *digit-9*: expected the terminal to send `9`; it sent nothing
- Test *grave*: expected the terminal to send `````; it sent `0x1E`
- Test *minus*: expected the terminal to send `-`; it sent nothing
- Test *equal*: expected the terminal to send `=`; it sent nothing
- Test *bracket-left*: expected the terminal to send `ESC [ 9 1 ; 6 u`; it sent `ESC`
- Test *bracket-right*: expected the terminal to send `ESC [ 9 3 ; 6 u`; it sent `0x1D`
- Test *backslash*: expected the terminal to send `ESC [ 9 2 ; 6 u`; it sent `0x1C`
- Test *semicolon*: expected the terminal to send `;`; it sent nothing
- Test *apostrophe*: expected the terminal to send `'`; it sent nothing
- Test *period*: expected the terminal to send `.`; it sent nothing
- Test *slash*: expected the terminal to send `ESC [ 4 7 ; 6 u`; it sent `0x1F`

**Why this could not be scored**

- Test *q*: this could not be checked
- Test *s*: this could not be checked

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 47. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#b` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#c` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#d` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#e` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#f` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#g` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#h` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#i` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#j` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#k` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#l` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#m` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#n` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#o` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#p` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#q` ❔, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#r` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#s` ❔, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#t` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#u` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#v` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#w` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#x` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#y` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#z` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-0` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-1` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-2` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-3` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-4` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-5` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-6` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-7` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-8` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-9` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#grave` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#minus` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#equal` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-left` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-right` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#backslash` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#semicolon` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#apostrophe` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#period` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#slash` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145310Z-284b`, single session with resets between cases, recorded 2026-12-19T14:53:10Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#q`: The VT100 serial line reserves Ctrl+S and Ctrl+Q for flow control
- Note from test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#s`: The VT100 serial line reserves Ctrl+S and Ctrl+Q for flow control
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#b`: expected `(:INPUT (:BYTES 27 91 57 56 59 54 117))`; input bytes `0x02 (fail) [hex: 02] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#c`: expected `(:INPUT (:BYTES 27 91 57 57 59 54 117))`; input bytes `0x03 (fail) [hex: 03] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#d`: expected `(:INPUT (:BYTES 27 91 49 48 48 59 54 117))`; input bytes `0x04 (fail) [hex: 04] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#e`: expected `(:INPUT (:BYTES 27 91 49 48 49 59 54 117))`; input bytes `0x05 (fail) [hex: 05] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#f`: expected `(:INPUT (:BYTES 27 91 49 48 50 59 54 117))`; input bytes `0x06 (fail) [hex: 06] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#g`: expected `(:INPUT (:BYTES 27 91 49 48 51 59 54 117))`; input bytes `0x07 (fail) [hex: 07] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#h`: expected `(:INPUT (:BYTES 27 91 49 48 52 59 54 117))`; input bytes `0x08 (fail) [hex: 08] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#i`: expected `(:INPUT (:BYTES 27 91 49 48 53 59 54 117))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#j`: expected `(:INPUT (:BYTES 27 91 49 48 54 59 54 117))`; input bytes `0x0A (fail) [hex: 0A] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#k`: expected `(:INPUT (:BYTES 27 91 49 48 55 59 54 117))`; input bytes `0x0B (fail) [hex: 0B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#l`: expected `(:INPUT (:BYTES 27 91 49 48 56 59 54 117))`; input bytes `0x0C (fail) [hex: 0C] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#m`: expected `(:INPUT (:BYTES 27 91 49 48 57 59 54 117))`; input bytes `0x0D (fail) [hex: 0D] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#n`: expected `(:INPUT (:BYTES 27 91 49 49 48 59 54 117))`; input bytes `0x0E (fail) [hex: 0E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#o`: expected `(:INPUT (:BYTES 27 91 49 49 49 59 54 117))`; input bytes `0x0F (fail) [hex: 0F] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#p`: expected `(:INPUT (:BYTES 27 91 49 49 50 59 54 117))`; input bytes `0x10 (fail) [hex: 10] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#r`: expected `(:INPUT (:BYTES 27 91 49 49 52 59 54 117))`; input bytes `0x12 (fail) [hex: 12] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#t`: expected `(:INPUT (:BYTES 27 91 49 49 54 59 54 117))`; input bytes `0x14 (fail) [hex: 14] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#u`: expected `(:INPUT (:BYTES 27 91 49 49 55 59 54 117))`; input bytes `0x15 (fail) [hex: 15] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#v`: expected `(:INPUT (:BYTES 27 91 49 49 56 59 54 117))`; input bytes `0x16 (fail) [hex: 16] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#w`: expected `(:INPUT (:BYTES 27 91 49 49 57 59 54 117))`; input bytes `0x17 (fail) [hex: 17] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#x`: expected `(:INPUT (:BYTES 27 91 49 50 48 59 54 117))`; input bytes `0x18 (fail) [hex: 18] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#y`: expected `(:INPUT (:BYTES 27 91 49 50 49 59 54 117))`; input bytes `0x19 (fail) [hex: 19] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#z`: expected `(:INPUT (:BYTES 27 91 49 50 50 59 54 117))`; input bytes `0x1A (fail) [hex: 1A] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-0`: expected `(:INPUT (:BYTES 48))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-1`: expected `(:INPUT (:BYTES 49))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-2`: expected `(:INPUT (:BYTES 0))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-3`: expected `(:INPUT (:BYTES 27))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-4`: expected `(:INPUT (:BYTES 28))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-5`: expected `(:INPUT (:BYTES 29))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-6`: expected `(:INPUT (:BYTES 30))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-7`: expected `(:INPUT (:BYTES 31))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-8`: expected `(:INPUT (:BYTES 127))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-9`: expected `(:INPUT (:BYTES 57))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#grave`: expected `(:INPUT (:BYTES 96))`; input bytes `0x1E (fail) [hex: 1E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#minus`: expected `(:INPUT (:BYTES 45))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#equal`: expected `(:INPUT (:BYTES 61))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-left`: expected `(:INPUT (:BYTES 27 91 57 49 59 54 117))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-right`: expected `(:INPUT (:BYTES 27 91 57 51 59 54 117))`; input bytes `0x1D (fail) [hex: 1D] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#backslash`: expected `(:INPUT (:BYTES 27 91 57 50 59 54 117))`; input bytes `0x1C (fail) [hex: 1C] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#semicolon`: expected `(:INPUT (:BYTES 59))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#apostrophe`: expected `(:INPUT (:BYTES 39))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#period`: expected `(:INPUT (:BYTES 46))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#slash`: expected `(:INPUT (:BYTES 27 91 52 55 59 54 117))`; input bytes `0x1F (fail) [hex: 1F] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-lock-modifier-bits"></a>

## ❌ Caps Lock and Num Lock in key reports

An escape-code report can name the active locks. A regular text key can still type ordinary text with a lock on. Turning the locks on and off also tests the lock keys themselves. The demo shows one gesture: Tap A with both locks off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![Caps Lock and Num Lock in key reports on Genuine VT100 firmware (emulated) (test demo)](../media/18/18ff4e74afbfc7d7ea27a1c56a6f0f6642162fed72b0f58de9bae66b9593c760.png)

**What went wrong**

- Test *demo*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`

**Why this could not be scored**

- Test *caps-lock*: this could not be checked
- Test *num-lock*: this could not be checked
- Test *caps-lock-and-num-lock*: this could not be checked

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 3. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/lock-modifier-bits/README.md)

<sub>`kitty-keyboard-protocol/keyboard/lock-modifier-bits` · status draft · tests `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock` ❔, `kitty-keyboard-protocol/keyboard/lock-modifier-bits#num-lock` ❔, `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock-and-num-lock` ❔, `kitty-keyboard-protocol/keyboard/lock-modifier-bits#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145310Z-284b`, single session with resets between cases, recorded 2026-12-19T14:53:10Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock`: The VT100 simulator admits taps without keyboard locks
- Note from test `kitty-keyboard-protocol/keyboard/lock-modifier-bits#num-lock`: The VT100 simulator admits taps without keyboard locks
- Note from test `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock-and-num-lock`: The VT100 simulator admits taps without keyboard locks
- Exact check for test `kitty-keyboard-protocol/keyboard/lock-modifier-bits#demo`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-modifier-as-key"></a>

## ❔ When a modifier reports itself

Tapping a modifier is normally silent. Asking for every key as an escape code can report the modifier itself, and enabling event types can report its release too. The demo shows one gesture: Tap and release left Shift.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

- Test *hyper-right*: this could not be checked
- Test *meta-right*: this could not be checked

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 16. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-as-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-as-key` · status draft · tests `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-right` ❔, `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-right` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T011738Z-10a5`, single cold capture, recorded 2026-12-20T01:17:38Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.
- Note from test `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-right`: The VT100 simulator has no admitted route for this action
- Note from test `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-right`: The VT100 simulator has no admitted route for this action

</details>

<a id="kitty-keyboard-protocol-keyboard-modifier-mask"></a>

## ❌ Combining Shift and Control in a key report

A key report can identify several held modifier keys together. The demo taps Control-Shift-I; it should identify lowercase i as 105 and the two held modifiers together as 6.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Combining Shift and Control in a key report on Genuine VT100 firmware (emulated) (test demo)](../media/16/16d25123616336b8524e0c19410ddf196dcf88ac2e17d16ac36c20440c2b619a.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 1 0 5 ; 6 u`; it sent `0x09`
- Test *demo*: expected the terminal to send `ESC [ 1 0 5 ; 6 u`; it sent `0x09`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-mask/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-mask` · status verified · tests `kitty-keyboard-protocol/keyboard/modifier-mask#scored` ❌, `kitty-keyboard-protocol/keyboard/modifier-mask#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145310Z-284b`, single session with resets between cases, recorded 2026-12-19T14:53:10Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-mask#scored`: expected `(:INPUT (:BYTES 27 91 49 48 53 59 54 117))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-mask#demo`: expected `(:INPUT (:BYTES 27 91 49 48 53 59 54 117))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-multi-pop"></a>

## 🚫 Restoring several saved settings at once

A program can discard several temporary keyboard settings in one operation. The demo saves 1 and then 3, uses 9, and restores two levels at once; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring several saved settings at once on Genuine VT100 firmware (emulated) (test demo)](../media/c5/c5aae06d7c51a56f7a47b7ae11f8c9fe950f0cd5453228adc58274f86fc18299.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/multi-pop/README.md)

<sub>`kitty-keyboard-protocol/keyboard/multi-pop` · status verified · tests `kitty-keyboard-protocol/keyboard/multi-pop#scored` 🚫, `kitty-keyboard-protocol/keyboard/multi-pop#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145310Z-284b`, single session with resets between cases, recorded 2026-12-19T14:53:10Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-keyboard-protocol/keyboard/multi-pop#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/multi-pop#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-nested-stack"></a>

## 🚫 Restoring nested keyboard settings in order

Programs can save settings inside other temporary settings, like putting one bookmark inside another. The demo saves 1 and then 3, uses 9, and restores 3 followed by 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring nested keyboard settings in order on Genuine VT100 firmware (emulated) (test demo)](../media/b2/b26ab706125b1170784ce4d32ba20376df7e3c2350c66eb087f74535ec7960d1.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/nested-stack/README.md)

<sub>`kitty-keyboard-protocol/keyboard/nested-stack` · status verified · tests `kitty-keyboard-protocol/keyboard/nested-stack#scored` 🚫, `kitty-keyboard-protocol/keyboard/nested-stack#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145310Z-284b`, single session with resets between cases, recorded 2026-12-19T14:53:10Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-keyboard-protocol/keyboard/nested-stack#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/nested-stack#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-or-flags"></a>

## 🚫 Adding keyboard settings without clearing others

A program can enable additional keyboard features without losing those already enabled. The demo starts with feature 1 and adds features 2 and 8; the answer should contain their combined value, 11.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 1 u.

![Adding keyboard settings without clearing others on Genuine VT100 firmware (emulated) (test demo)](../media/f2/f2183e129ae3430a6213d90ff879df6b730da05b69deb49eca009243f484e88b.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/or-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/or-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/or-flags#scored` 🚫, `kitty-keyboard-protocol/keyboard/or-flags#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145310Z-284b`, single session with resets between cases, recorded 2026-12-19T14:53:10Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-keyboard-protocol/keyboard/or-flags#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/or-flags#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-pop-default-one"></a>

## 🚫 Restoring one saved keyboard setting

A program can restore its last saved keyboard settings. The demo saves setting 1, temporarily uses 8, and restores one saved setting without specifying a count; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring one saved keyboard setting on Genuine VT100 firmware (emulated) (test demo)](../media/7f/7f42933b2219c8ac5c5ce0dbf4a4f598721e070ca2207b87bb29938c54f0971c.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/pop-default-one/README.md)

<sub>`kitty-keyboard-protocol/keyboard/pop-default-one` · status verified · tests `kitty-keyboard-protocol/keyboard/pop-default-one#scored` 🚫, `kitty-keyboard-protocol/keyboard/pop-default-one#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145310Z-284b`, single session with resets between cases, recorded 2026-12-19T14:53:10Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-keyboard-protocol/keyboard/pop-default-one#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/pop-default-one#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-push-default-zero"></a>

## 🚫 Saving settings with a temporary empty mask

A program can save the current keyboard settings and temporarily turn all extra features off. The demo saves setting 9, checks that the temporary setting is 0, then restores 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Saving settings with a temporary empty mask on Genuine VT100 firmware (emulated) (test demo)](../media/e9/e96ee7d10dc77b8c037feb8c6b48957f12b3b38f82d91dc8c257ed4cae918091.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/push-default-zero/README.md)

<sub>`kitty-keyboard-protocol/keyboard/push-default-zero` · status verified · tests `kitty-keyboard-protocol/keyboard/push-default-zero#scored` 🚫, `kitty-keyboard-protocol/keyboard/push-default-zero#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145556Z-da25`, single session with resets between cases, recorded 2026-12-19T14:55:56Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-keyboard-protocol/keyboard/push-default-zero#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/push-default-zero#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-query-current-flags"></a>

## 🚫 Reading the current keyboard settings

Programs can ask which keyboard features are enabled without changing them. The demo selects setting 9 and asks twice; the final answer should still contain 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Reading the current keyboard settings on Genuine VT100 firmware (emulated) (test demo)](../media/38/3838146f523b9a11722614e0cbba4c807c4f2321ac2423e48dfa62c351d542f5.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/query-current-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/query-current-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/query-current-flags#scored` 🚫, `kitty-keyboard-protocol/keyboard/query-current-flags#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145556Z-da25`, single session with resets between cases, recorded 2026-12-19T14:55:56Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-keyboard-protocol/keyboard/query-current-flags#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/query-current-flags#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-release-event"></a>

## ❌ Reporting when Escape is released

A program can ask when a key is released, not just when it is pressed. The demo taps Escape; the expected bytes contain a press report followed by a release report whose event number is 3.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting when Escape is released on Genuine VT100 firmware (emulated) (test demo)](../media/fd/fd19050eceabd237cbb49ff878f14074135af13f7bef1dd0ec94b795e2518cbf.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 2 7 u + ESC [ 2 7 ; 1 : 3 u` or `ESC [ 2 7 ; 1 : 1 u + ESC [ 2 7 ; 1 : 3 u`; it sent `ESC`
- Test *demo*: expected the terminal to send `ESC [ 2 7 u + ESC [ 2 7 ; 1 : 3 u` or `ESC [ 2 7 ; 1 : 1 u + ESC [ 2 7 ; 1 : 3 u`; it sent `ESC`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/release-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/release-event` · status verified · tests `kitty-keyboard-protocol/keyboard/release-event#scored` ❌, `kitty-keyboard-protocol/keyboard/release-event#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145556Z-da25`, single session with resets between cases, recorded 2026-12-19T14:55:56Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Exact check for test `kitty-keyboard-protocol/keyboard/release-event#scored`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 50 55 117 27 91 50 55 59 49 58 51 117)   (:BYTES 27 91 50 55 59 49 58 49 117 27 91 50 55 59 49 58 51 117)))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/release-event#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 50 55 117 27 91 50 55 59 49 58 51 117)   (:BYTES 27 91 50 55 59 49 58 49 117 27 91 50 55 59 49 58 51 117)))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-repeat-event"></a>

## ❔ Distinguishing a repeated key from its first press

Holding Escape sends a first press, then repeats, then a release. With event types enabled a program can tell them apart. The library cross-check encodes explicit events; it does not measure a physical hold.

**What you should see:** The Gesture line says to hold Escape once. The observed bytes start with ESC \[ 27 u (or an explicit first press), followed by one or more reports ending in :2u and a final :3u. The number of repeats can vary. On the repeat-off control there are none.

![Distinguishing a repeated key from its first press on Genuine VT100 firmware (emulated) (test demo)](../media/5b/5bbf6c6c0cedcd5eaeb26a7a8aaa0b621d59c6e8de4f7dfd99d6ac9a2a9eea97.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not confirm delivery of the input this check needs
- Test *demo*: the test could not confirm delivery of the input this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/repeat-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/repeat-event` · status draft · tests `kitty-keyboard-protocol/keyboard/repeat-event#scored` ❔, `kitty-keyboard-protocol/keyboard/repeat-event#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145556Z-da25`, single session with resets between cases, recorded 2026-12-19T14:55:56Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-keyboard-protocol/keyboard/repeat-event#scored`: Controller action capability :ESCAPE-HOLD is unavailable
- Note from test `kitty-keyboard-protocol/keyboard/repeat-event#demo`: Controller action capability :ESCAPE-HOLD is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-replace-flags"></a>

## 🚫 Replacing keyboard settings

A program can replace its keyboard settings instead of adding to them. The demo tries several settings, including turning them all off, and finishes with setting 8; the answer should contain 8.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 8 u.

![Replacing keyboard settings on Genuine VT100 firmware (emulated) (test demo)](../media/f1/f1bba921d358d549ea2aaa742b756fbfb84b2b7154b1da5b79eee65d23e2e082.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/replace-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/replace-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/replace-flags#scored` 🚫, `kitty-keyboard-protocol/keyboard/replace-flags#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145556Z-da25`, single session with resets between cases, recorded 2026-12-19T14:55:56Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-keyboard-protocol/keyboard/replace-flags#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/replace-flags#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-shifted-alternate-key"></a>

## ❌ How Shift changes a shortcut report

Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. Other terminals may omit the uppercase letter. The demo uses one key tap: Tap and release I while holding Ctrl and Shift.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

![How Shift changes a shortcut report on Genuine VT100 firmware (emulated) (test demo)](../media/5f/5ff5d5eff15616684aa0e1f61c68d9fe4b62e6ddd56f6e55e070188f0a790790.png)

**What went wrong**

- Test *i*: expected the terminal to send `ESC [ 1 0 5 : : 1 0 5 ; 5 u` or `ESC [ 1 0 5 ; 5 u`; it sent `0x09`
- Test *demo*: expected the terminal to send `ESC [ 1 0 5 : 7 3 : 1 0 5 ; 6 u` or `ESC [ 1 0 5 : 7 3 ; 6 u` or `ESC [ 1 0 5 : : 1 0 5 ; 6 u` or `ESC [ 1 0 5 ; 6 u`; it sent `0x09`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 1. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/shifted-alternate-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/shifted-alternate-key` · status verified · tests `kitty-keyboard-protocol/keyboard/shifted-alternate-key#i` ❌, `kitty-keyboard-protocol/keyboard/shifted-alternate-key#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145556Z-da25`, single session with resets between cases, recorded 2026-12-19T14:55:56Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Exact check for test `kitty-keyboard-protocol/keyboard/shifted-alternate-key#i`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 49 48 53 58 58 49 48 53 59 53 117)   (:BYTES 27 91 49 48 53 59 53 117)))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/shifted-alternate-key#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 49 48 53 58 55 51 58 49 48 53 59 54 117)   (:BYTES 27 91 49 48 53 58 55 51 59 54 117)   (:BYTES 27 91 49 48 53 58 58 49 48 53 59 54 117)   (:BYTES 27 91 49 48 53 59 54 117)))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-stack-underflow"></a>

## 🚫 Resetting settings after popping past saved levels

Restoring more saved keyboard settings than exist should turn all extra features off. The demo saves one level, restores two, and tries once more; both final answers should contain 0.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 0 u.

![Resetting settings after popping past saved levels on Genuine VT100 firmware (emulated) (test demo)](../media/b5/b590dc6746c5c74cf3fd8ea0ed428db2cd2567779c910204bcd600f816ae6911.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/stack-underflow/README.md)

<sub>`kitty-keyboard-protocol/keyboard/stack-underflow` · status verified · tests `kitty-keyboard-protocol/keyboard/stack-underflow#scored` 🚫, `kitty-keyboard-protocol/keyboard/stack-underflow#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145556Z-da25`, single session with resets between cases, recorded 2026-12-19T14:55:56Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `kitty-keyboard-protocol/keyboard/stack-underflow#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/stack-underflow#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-super-hyper-meta-mask"></a>

## ❌ Separate bits for Super, Hyper and Meta

Super, Hyper and Meta each have their own modifier bit. Pressing them together combines those bits, and reporting all keys also identifies the modifier keys themselves. The demo shows one gesture: Tap A while holding Super.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *hyper*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *meta*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *super-and-hyper-and-meta*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 4. Stimuli admitted: 3. Stimuli proven delivered: 3. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/super-hyper-meta-mask/README.md)

<sub>`kitty-keyboard-protocol/keyboard/super-hyper-meta-mask` · status verified · tests `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#hyper` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#meta` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super-and-hyper-and-meta` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T011738Z-10a5`, single cold capture, recorded 2026-12-20T01:17:38Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#hyper`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#meta`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super-and-hyper-and-meta`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`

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
| kitty-keyboard-protocol | 5% (1/20) | 95.2% (20/21) | 21 | 1 | 8 | 0 | 11 | 1 | 0 | 0 |
| kitty-keyboard-protocol (own) | 5% (1/20) | 95.2% (20/21) | 21 | 1 | 8 | 0 | 11 | 1 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-keyboard-protocol | 5.3% (1/19) | 100% (19/19) | 19 | 1 | 8 | 0 | 10 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | 5.3% (1/19) | 100% (19/19) | 19 | 1 | 8 | 0 | 10 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-20T011738Z-10a5`: single cold capture · no level limit · 3 behaviours
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-19T145556Z-da25`: single session with resets between cases · no level limit · 7 behaviours
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-19T145310Z-284b`: single session with resets between cases · no level limit · 7 behaviours
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-19T145201Z-b78a`: single session with resets between cases · no level limit · 6 behaviours
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-19T145026Z-1e03`: single session with resets between cases · no level limit · 3 behaviours
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-19T144913Z-e878`: single session with resets between cases · no level limit · 3 behaviours
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-19T144826Z-3a00`: single session with resets between cases · no level limit · 9 behaviours
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.

</details>
