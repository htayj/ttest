# How xterm with a VT220 programmable keyboard did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

xterm identifying as a VT220 with its VT220 keyboard compatibility selected. Programs can load text into a shifted function key, then read that text when the key is pressed. This is a modern stand-in, not DEC firmware.

The newest results counted 21 behaviours: 1 pass, 9 fail, 11 unsupported. 17 more were measured only in part and are not counted.

<sub>Verification of the rules themselves: 24 verified; 14 draft.</sub>

<sub>ttest scorecard · terminal `xterm-220-udk` 412 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 21 of the 39 behaviours in [kitty comprehensive keyboard protocol (CSI u progressive enhancement)](../../library/README.md#kitty-keyboard-protocol). 17 more were measured only in part and are not counted. The remaining one has not been run on xterm with a VT220 programmable keyboard for this card.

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
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Arrow keys in application mode](#kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode) | Application cursor mode changes the bytes of plain arrow, Home and End keys, but not their modified forms. |
| ✅ pass | [Keeping Enter usable with disambiguation](#kitty-keyboard-protocol-keyboard-legacy-enter-exception) | Making ambiguous shortcuts distinct should still let Enter submit a command. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Arrow keys in normal mode](#kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys) | Without enhanced key reporting, the arrow, Home and End keys send cursor commands. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Traditional editing-key reports](#kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys) | Insert, Delete, Page Up, Page Down and Menu identify themselves with a number and a tilde. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Traditional function-key reports](#kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12) | The twelve function keys send short legacy reports. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Typing with the keypad in legacy mode](#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence) | In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row.<br>*The two runs did not measure every required step for this rule.* |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Traditional shortcuts on printable keys](#kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix) | A modifier can turn a letter, digit or punctuation key into its shifted character, add an escape prefix, or send a control byte. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Caps Lock and Num Lock in key reports](#kitty-keyboard-protocol-keyboard-lock-modifier-bits) | An escape-code report can name the active locks. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [When a modifier reports itself](#kitty-keyboard-protocol-keyboard-modifier-as-key) | Tapping a modifier is normally silent. |
| ❌ fail | [Combining Shift and Control in a key report](#kitty-keyboard-protocol-keyboard-modifier-mask) | A key report can identify several held modifier keys together. |
| 🚫 unsupported | [Restoring several saved settings at once](#kitty-keyboard-protocol-keyboard-multi-pop) | A program can discard several temporary keyboard settings in one operation. |
| 🚫 unsupported | [Restoring nested keyboard settings in order](#kitty-keyboard-protocol-keyboard-nested-stack) | Programs can save settings inside other temporary settings, like putting one bookmark inside another. |
| 🚫 unsupported | [Adding keyboard settings without clearing others](#kitty-keyboard-protocol-keyboard-or-flags) | A program can enable additional keyboard features without losing those already enabled. |
| 🚫 unsupported | [Restoring one saved keyboard setting](#kitty-keyboard-protocol-keyboard-pop-default-one) | A program can restore its last saved keyboard settings. |
| 🚫 unsupported | [Saving settings with a temporary empty mask](#kitty-keyboard-protocol-keyboard-push-default-zero) | A program can save the current keyboard settings and temporarily turn all extra features off. |
| 🚫 unsupported | [Reading the current keyboard settings](#kitty-keyboard-protocol-keyboard-query-current-flags) | Programs can ask which keyboard features are enabled without changing them. |
| ❌ fail | [Reporting when Escape is released](#kitty-keyboard-protocol-keyboard-release-event) | A program can ask when a key is released, not just when it is pressed. |
| ❌ fail | [Distinguishing a repeated key from its first press](#kitty-keyboard-protocol-keyboard-repeat-event) | Holding Escape sends a first press, then repeats, then a release. |
| 🚫 unsupported | [Replacing keyboard settings](#kitty-keyboard-protocol-keyboard-replace-flags) | A program can replace its keyboard settings instead of adding to them. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [How Shift changes a shortcut report](#kitty-keyboard-protocol-keyboard-shifted-alternate-key) | Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. |
| 🚫 unsupported | [Resetting settings after popping past saved levels](#kitty-keyboard-protocol-keyboard-stack-underflow) | Restoring more saved keyboard settings than exist should turn all extra features off. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Separate bits for Super, Hyper and Meta](#kitty-keyboard-protocol-keyboard-super-hyper-meta-mask) | Super, Hyper and Meta each have their own modifier bit. |

<a id="kitty-keyboard-protocol-keyboard-all-keys-as-escape"></a>

## ❌ Reporting a letter as a key rather than text

Instead of receiving a typed letter, a program can ask to receive the identity of the key. The demo taps the A key without Shift; the expected report contains 97, the number for lowercase a.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting a letter as a key rather than text on xterm with a VT220 programmable keyboard (test demo)](../media/4c/4c8a3a6a0755ddd407b6807c37ba87ea81c07d575dea2ee6d8207c90c5af6614.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *demo*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/all-keys-as-escape/README.md)

<sub>`kitty-keyboard-protocol/keyboard/all-keys-as-escape` · status verified · tests `kitty-keyboard-protocol/keyboard/all-keys-as-escape#scored` ❌, `kitty-keyboard-protocol/keyboard/all-keys-as-escape#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133341Z-e0f9`, single session with resets between cases, recorded 2026-12-19T13:33:41Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Exact check for test `kitty-keyboard-protocol/keyboard/all-keys-as-escape#scored`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/all-keys-as-escape#demo`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-alternate-key-identity"></a>

## ❌ Including a shifted shortcut identity

A shortcut can have both an ordinary and a shifted identity. The demo taps Control-Shift-I using the US keyboard layout; the report keeps lowercase i as 105 and may also include uppercase I as 73.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The shifted identity may be absent; a redundant US base identity is also accepted.

![Including a shifted shortcut identity on xterm with a VT220 programmable keyboard (test demo)](../media/05/054cc47c8a0626bf8c0cf71acd373f91fc091dff80d564d98e5c751d3add8d5b.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 1 0 5 ; 6 u` or `ESC [ 1 0 5 : 7 3 ; 6 u` or `ESC [ 1 0 5 : 7 3 : 1 0 5 ; 6 u` or `ESC [ 1 0 5 : : 1 0 5 ; 6 u`; it sent `0x09`
- Test *demo*: expected the terminal to send `ESC [ 1 0 5 ; 6 u` or `ESC [ 1 0 5 : 7 3 ; 6 u` or `ESC [ 1 0 5 : 7 3 : 1 0 5 ; 6 u` or `ESC [ 1 0 5 : : 1 0 5 ; 6 u`; it sent `0x09`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/alternate-key-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/alternate-key-identity` · status verified · tests `kitty-keyboard-protocol/keyboard/alternate-key-identity#scored` ❌, `kitty-keyboard-protocol/keyboard/alternate-key-identity#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133341Z-e0f9`, single session with resets between cases, recorded 2026-12-19T13:33:41Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Exact check for test `kitty-keyboard-protocol/keyboard/alternate-key-identity#scored`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 49 48 53 59 54 117)   (:BYTES 27 91 49 48 53 58 55 51 59 54 117)   (:BYTES 27 91 49 48 53 58 55 51 58 49 48 53 59 54 117)   (:BYTES 27 91 49 48 53 58 58 49 48 53 59 54 117)))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/alternate-key-identity#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 49 48 53 59 54 117)   (:BYTES 27 91 49 48 53 58 55 51 59 54 117)   (:BYTES 27 91 49 48 53 58 55 51 58 49 48 53 59 54 117)   (:BYTES 27 91 49 48 53 58 58 49 48 53 59 54 117)))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-associated-text"></a>

## ❌ Including the typed letter inside a key report

A program can ask for both the key identity and the letter it would type in one report. The demo taps A without Shift; the expected report contains 97 twice, for the key and for lowercase a.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The observed report may spell out the default modifier as 1 between the two semicolons. ESC means the escape byte, and 0x0D means carriage return.

![Including the typed letter inside a key report on xterm with a VT220 programmable keyboard (test demo)](../media/aa/aa50c48fe6ed5463197ae67fb0fc939bdb0e1e551fa12f9f38c235195bc3eebf.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 9 7 ; ; 9 7 u` or `ESC [ 9 7 ; 1 ; 9 7 u`; it sent `a`
- Test *demo*: expected the terminal to send `ESC [ 9 7 ; ; 9 7 u` or `ESC [ 9 7 ; 1 ; 9 7 u`; it sent `a`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/associated-text/README.md)

<sub>`kitty-keyboard-protocol/keyboard/associated-text` · status verified · tests `kitty-keyboard-protocol/keyboard/associated-text#scored` ❌, `kitty-keyboard-protocol/keyboard/associated-text#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133341Z-e0f9`, single session with resets between cases, recorded 2026-12-19T13:33:41Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Exact check for test `kitty-keyboard-protocol/keyboard/associated-text#scored`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 57 55 59 59 57 55 117)   (:BYTES 27 91 57 55 59 49 59 57 55 117)))`; input bytes `a (fail) [hex: 61] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/associated-text#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 57 55 59 59 57 55 117)   (:BYTES 27 91 57 55 59 49 59 57 55 117)))`; input bytes `a (fail) [hex: 61] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-base-layout-alternate-key"></a>

## ❌ A shortcut can report its US key position

Changing the active layout changes which letter the key produces. The demo holds Ctrl and taps the US Y position while German is active. The report gives both letters, even though Shift is not held.

**What you should see:** The first byte line shows Kitty's expected report: 122 names lowercase Z and 121 names lowercase Y. The empty slot between the two colons means there is no shifted letter. The second line shows what the terminal actually sent. ESC names the escape byte.

![A shortcut can report its US key position on xterm with a VT220 programmable keyboard (test demo)](../media/ab/abba95df7686e04005977db72174d06343cd9ed6e4de8199951645e5ce21adf8.png)

**What went wrong**

- Test *y*: expected the terminal to send `ESC [ 1 2 1 : : 1 2 1 ; 5 u` or `ESC [ 1 2 1 ; 5 u`; it sent `0x19`
- Test *demo*: expected the terminal to send `ESC [ 1 2 2 : : 1 2 1 ; 5 u` or `ESC [ 1 2 2 ; 5 u`; it sent `0x1A`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 1. Stimuli admitted: 1. Stimuli proven delivered: 1. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/base-layout-alternate-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/base-layout-alternate-key` · status verified · tests `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#y` ❌, `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T001121Z-0cd3`, single cold capture, recorded 2026-12-20T00:11:21Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment ec43b48174e7b86992ea9d15a8beff81f91c9e763cecd2ee8044e97a1ea142ea.
- Exact check for test `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#y`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 49 50 49 58 58 49 50 49 59 53 117)   (:BYTES 27 91 49 50 49 59 53 117)))`; input bytes `0x19 (fail) [hex: 19] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 49 50 50 58 58 49 50 49 59 53 117)   (:BYTES 27 91 49 50 50 59 53 117)))`; input bytes `0x1A (fail) [hex: 1A] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-clear-selected-flags"></a>

## 🚫 Turning off selected keyboard settings

A program can turn off selected keyboard features without disturbing the others. The demo enables all five features, then removes features 1 and 2; the remaining settings add up to 28.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 2 8 u.

![Turning off selected keyboard settings on xterm with a VT220 programmable keyboard (test demo)](../media/dd/ddfe03d0975909bcc70fab19cceef3da99eac4ca0983f380b61a0e19d0dfa77d.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/clear-selected-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/clear-selected-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/clear-selected-flags#scored` 🚫, `kitty-keyboard-protocol/keyboard/clear-selected-flags#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133341Z-e0f9`, single session with resets between cases, recorded 2026-12-19T13:33:41Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Note from test `kitty-keyboard-protocol/keyboard/clear-selected-flags#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/clear-selected-flags#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-detect-before-da1"></a>

## 🚫 Does the terminal answer the keyboard question first?

Two questions go out together. A terminal that understands the keyboard question should answer it before giving its identity. An identity alone means no keyboard answer was seen within the window.

**What you should see:** The demo shows the two questions in words and the actual reply bytes. Look for a number followed by u before the identity ending in c. Zero is a valid answer.

![Does the terminal answer the keyboard question first? on xterm with a VT220 programmable keyboard (test demo)](../media/26/2668ffac5b689fec2621f45a9c67fefd685942f2f3656b75cdee7d63f2fd9340.png)

**What went wrong**

- Test *scored*: no flags reply within the 100 ms post-DA1 window
- Test *demo*: no flags reply within the 100 ms post-DA1 window

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/detect-before-da1/README.md)

<sub>`kitty-keyboard-protocol/keyboard/detect-before-da1` · status draft · tests `kitty-keyboard-protocol/keyboard/detect-before-da1#scored` 🚫, `kitty-keyboard-protocol/keyboard/detect-before-da1#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133341Z-e0f9`, single session with resets between cases, recorded 2026-12-19T13:33:41Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Note from test `kitty-keyboard-protocol/keyboard/detect-before-da1#scored`: no flags reply within the 100 ms post-DA1 window
- Note from test `kitty-keyboard-protocol/keyboard/detect-before-da1#demo`: no flags reply within the 100 ms post-DA1 window
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords"></a>

## ❌ Distinguishing shortcuts from typed text

Disambiguation gives shortcuts and Escape explicit reports, so programs can distinguish them from characters with the same legacy bytes. Plain text and the default Enter, Tab and Backspace bytes stay unchanged. The demo uses one key tap: Tap Control+Space with disambiguation.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Distinguishing shortcuts from typed text on xterm with a VT220 programmable keyboard (test demo)](../media/99/99c9082ea93796ae73e91c0eb27d15ab7a165f879bd8fdcb00b2f79e5112dd7c.png)

**What went wrong**

- Test *escape*: expected the terminal to send `ESC [ 2 7 u`; it sent `ESC`
- Test *i*: expected the terminal to send `ESC i`; it sent `0xC3 0xA9`
- Test *semicolon*: expected the terminal to send `ESC [ 5 9 ; 5 u`; it sent `;`
- Test *digit-3*: expected the terminal to send `ESC [ 5 1 ; 5 u`; it sent `ESC`
- Test *space*: expected the terminal to send `ESC [ 3 2 ; 5 u`; it sent `0x00`
- Test *backspace*: expected the terminal to send `0x7F`; it sent `0x08`
- Test *demo*: expected the terminal to send `ESC [ 3 2 ; 5 u`; it sent `0x00`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 8. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#escape` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#i` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#semicolon` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#digit-3` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#space` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#enter` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#tab` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#backspace` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133341Z-e0f9`, single session with resets between cases, recorded 2026-12-19T13:33:41Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#escape`: expected `(:INPUT (:BYTES 27 91 50 55 117))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#i`: expected `(:INPUT (:BYTES 27 105))`; input bytes `0xC3 0xA9 (fail) [hex: C3 A9] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#semicolon`: expected `(:INPUT (:BYTES 27 91 53 57 59 53 117))`; input bytes `; (fail) [hex: 3B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#digit-3`: expected `(:INPUT (:BYTES 27 91 53 49 59 53 117))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#space`: expected `(:INPUT (:BYTES 27 91 51 50 59 53 117))`; input bytes `0x00 (fail) [hex: 00] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#backspace`: expected `(:INPUT (:BYTES 127))`; input bytes `0x08 (fail) [hex: 08] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#demo`: expected `(:INPUT (:BYTES 27 91 51 50 59 53 117))`; input bytes `0x00 (fail) [hex: 00] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-control-i"></a>

## ❌ Telling Control-I apart from Tab

Control-I and Tab usually send the same character. The demo asks to tell them apart, then taps Control-I; the report should identify lowercase i as 105 and Control as 5.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Control-I apart from Tab on xterm with a VT220 programmable keyboard (test demo)](../media/e2/e220f43f3f4c5dc0fafc8ed1f6bba773d6ed20e3a98ea11b398676a3527cf391.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 1 0 5 ; 5 u`; it sent `0x09`
- Test *demo*: expected the terminal to send `ESC [ 1 0 5 ; 5 u`; it sent `0x09`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-control-i/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-control-i` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-control-i#scored` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-control-i#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133341Z-e0f9`, single session with resets between cases, recorded 2026-12-19T13:33:41Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-control-i#scored`: expected `(:INPUT (:BYTES 27 91 49 48 53 59 53 117))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-control-i#demo`: expected `(:INPUT (:BYTES 27 91 49 48 53 59 53 117))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-escape"></a>

## ❌ Telling Escape apart from the start of a command

An Escape key can otherwise look like the beginning of a terminal command. The demo requests an unmistakable key report and taps Escape; the report should contain 27 instead of sending a lone escape byte.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Escape apart from the start of a command on xterm with a VT220 programmable keyboard (test demo)](../media/06/06e05d0996360c89d2b1b4e62a65ee4c45f11865dadd37ef2f0b868a2bfa55f7.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 2 7 u`; it sent `ESC`
- Test *demo*: expected the terminal to send `ESC [ 2 7 u`; it sent `ESC`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-escape/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-escape` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-escape#scored` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-escape#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133341Z-e0f9`, single session with resets between cases, recorded 2026-12-19T13:33:41Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-escape#scored`: expected `(:INPUT (:BYTES 27 91 50 55 117))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-escape#demo`: expected `(:INPUT (:BYTES 27 91 50 55 117))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-editing-key-release-gated"></a>

## ❌ When Enter, Tab and Backspace report releases

Turning on event reporting alone does not make the editing keys report releases. They need both escape-code reporting for all keys and event reporting to send the extra release bytes. The demo uses one key tap: Tap and release Enter with both options on.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![When Enter, Tab and Backspace report releases on xterm with a VT220 programmable keyboard (test demo)](../media/11/11e531bb7c84cb52fc7d02d4c1ae5828528b7cb853872322b94c79193cf2239c.png)

**What went wrong**

- Test *enter*: expected the terminal to send `ESC [ 1 3 u`; it sent `0x0D`
- Test *tab*: expected the terminal to send `ESC [ 9 u`; it sent `0x09`
- Test *backspace*: expected the terminal to send `0x7F`; it sent `0x08`
- Test *demo*: expected the terminal to send `ESC [ 1 3 u + ESC [ 1 3 ; 1 : 3 u` or `ESC [ 1 3 ; 1 : 1 u + ESC [ 1 3 ; 1 : 3 u`; it sent `0x0D`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 3. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/editing-key-release-gated/README.md)

<sub>`kitty-keyboard-protocol/keyboard/editing-key-release-gated` · status verified · tests `kitty-keyboard-protocol/keyboard/editing-key-release-gated#enter` ❌, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#tab` ❌, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#backspace` ❌, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133341Z-e0f9`, single session with resets between cases, recorded 2026-12-19T13:33:41Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Exact check for test `kitty-keyboard-protocol/keyboard/editing-key-release-gated#enter`: expected `(:INPUT (:BYTES 27 91 49 51 117))`; input bytes `0x0D (fail) [hex: 0D] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/editing-key-release-gated#tab`: expected `(:INPUT (:BYTES 27 91 57 117))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/editing-key-release-gated#backspace`: expected `(:INPUT (:BYTES 127))`; input bytes `0x08 (fail) [hex: 08] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/editing-key-release-gated#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 49 51 117 27 91 49 51 59 49 58 51 117)   (:BYTES 27 91 49 51 59 49 58 49 117 27 91 49 51 59 49 58 51 117)))`; input bytes `0x0D (fail) [hex: 0D] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-functional-key-codes"></a>

## ❌ Codes for keys that do not type text

With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key. The demo uses one key tap: Tap and release F6.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *f13*: expected the terminal to send `ESC [ 5 7 3 7 6 u`; it sent `ESC [ 2 5 ~`
- Test *f14*: expected the terminal to send `ESC [ 5 7 3 7 7 u`; it sent `ESC [ 2 6 ~`
- Test *f15*: expected the terminal to send `ESC [ 5 7 3 7 8 u`; it sent `ESC [ 2 8 ~`
- Test *f16*: expected the terminal to send `ESC [ 5 7 3 7 9 u`; it sent `ESC [ 2 9 ~`
- Test *f17*: expected the terminal to send `ESC [ 5 7 3 8 0 u`; it sent `ESC [ 3 1 ~`
- Test *f18*: expected the terminal to send `ESC [ 5 7 3 8 1 u`; it sent `ESC [ 3 2 ~`
- Test *f19*: expected the terminal to send `ESC [ 5 7 3 8 2 u`; it sent `ESC [ 3 3 ~`
- Test *f20*: expected the terminal to send `ESC [ 5 7 3 8 3 u`; it sent `ESC [ 3 4 ~`
- Test *f21*: expected the terminal to send `ESC [ 5 7 3 8 4 u`; it sent `ESC [ 4 2 ~`
- Test *f22*: expected the terminal to send `ESC [ 5 7 3 8 5 u`; it sent `ESC [ 4 3 ~`
- Test *f23*: expected the terminal to send `ESC [ 5 7 3 8 6 u`; it sent `ESC [ 4 4 ~`
- Test *f24*: expected the terminal to send `ESC [ 5 7 3 8 7 u`; it sent `ESC [ 4 5 ~`
- Test *f25*: expected the terminal to send `ESC [ 5 7 3 8 8 u`; it sent `ESC [ 4 6 ~`
- Test *f26*: expected the terminal to send `ESC [ 5 7 3 8 9 u`; it sent `ESC [ 4 7 ~`
- Test *f27*: expected the terminal to send `ESC [ 5 7 3 9 0 u`; it sent `ESC [ 4 8 ~`
- Test *f28*: expected the terminal to send `ESC [ 5 7 3 9 1 u`; it sent `ESC [ 4 9 ~`
- Test *f29*: expected the terminal to send `ESC [ 5 7 3 9 2 u`; it sent `ESC [ 5 0 ~`
- Test *f30*: expected the terminal to send `ESC [ 5 7 3 9 3 u`; it sent `ESC [ 5 1 ~`
- Test *f31*: expected the terminal to send `ESC [ 5 7 3 9 4 u`; it sent `ESC [ 5 2 ~`
- Test *f32*: expected the terminal to send `ESC [ 5 7 3 9 5 u`; it sent `ESC [ 5 3 ~`
- Test *f33*: expected the terminal to send `ESC [ 5 7 3 9 6 u`; it sent `ESC [ 5 4 ~`
- Test *f34*: expected the terminal to send `ESC [ 5 7 3 9 7 u`; it sent `ESC [ 5 5 ~`
- Test *f35*: expected the terminal to send `ESC [ 5 7 3 9 8 u`; it sent `ESC [ 5 6 ~`
- Test *media-play-pause*: expected the terminal to send `ESC [ 5 7 4 3 0 u`; it sent nothing

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 65. Stimuli admitted: 24. Stimuli proven delivered: 24. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-codes/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-codes` · status draft · tests `kitty-keyboard-protocol/keyboard/functional-key-codes#f13` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f14` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f15` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f16` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f17` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f18` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f19` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f20` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f21` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f22` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f23` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f24` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f25` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f26` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f27` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f28` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f29` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f30` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f31` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f32` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f33` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f34` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f35` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play-pause` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T001121Z-0cd3`, single cold capture, recorded 2026-12-20T00:11:21Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment ec43b48174e7b86992ea9d15a8beff81f91c9e763cecd2ee8044e97a1ea142ea.
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f13`: expected `(:INPUT (:BYTES 27 91 53 55 51 55 54 117))`; input bytes `ESC [ 2 5 ~ (fail) [hex: 1B 5B 32 35 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f14`: expected `(:INPUT (:BYTES 27 91 53 55 51 55 55 117))`; input bytes `ESC [ 2 6 ~ (fail) [hex: 1B 5B 32 36 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f15`: expected `(:INPUT (:BYTES 27 91 53 55 51 55 56 117))`; input bytes `ESC [ 2 8 ~ (fail) [hex: 1B 5B 32 38 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f16`: expected `(:INPUT (:BYTES 27 91 53 55 51 55 57 117))`; input bytes `ESC [ 2 9 ~ (fail) [hex: 1B 5B 32 39 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f17`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 48 117))`; input bytes `ESC [ 3 1 ~ (fail) [hex: 1B 5B 33 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f18`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 49 117))`; input bytes `ESC [ 3 2 ~ (fail) [hex: 1B 5B 33 32 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f19`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 50 117))`; input bytes `ESC [ 3 3 ~ (fail) [hex: 1B 5B 33 33 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f20`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 51 117))`; input bytes `ESC [ 3 4 ~ (fail) [hex: 1B 5B 33 34 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f21`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 52 117))`; input bytes `ESC [ 4 2 ~ (fail) [hex: 1B 5B 34 32 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f22`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 53 117))`; input bytes `ESC [ 4 3 ~ (fail) [hex: 1B 5B 34 33 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f23`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 54 117))`; input bytes `ESC [ 4 4 ~ (fail) [hex: 1B 5B 34 34 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f24`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 55 117))`; input bytes `ESC [ 4 5 ~ (fail) [hex: 1B 5B 34 35 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f25`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 56 117))`; input bytes `ESC [ 4 6 ~ (fail) [hex: 1B 5B 34 36 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f26`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 57 117))`; input bytes `ESC [ 4 7 ~ (fail) [hex: 1B 5B 34 37 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f27`: expected `(:INPUT (:BYTES 27 91 53 55 51 57 48 117))`; input bytes `ESC [ 4 8 ~ (fail) [hex: 1B 5B 34 38 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f28`: expected `(:INPUT (:BYTES 27 91 53 55 51 57 49 117))`; input bytes `ESC [ 4 9 ~ (fail) [hex: 1B 5B 34 39 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f29`: expected `(:INPUT (:BYTES 27 91 53 55 51 57 50 117))`; input bytes `ESC [ 5 0 ~ (fail) [hex: 1B 5B 35 30 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f30`: expected `(:INPUT (:BYTES 27 91 53 55 51 57 51 117))`; input bytes `ESC [ 5 1 ~ (fail) [hex: 1B 5B 35 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f31`: expected `(:INPUT (:BYTES 27 91 53 55 51 57 52 117))`; input bytes `ESC [ 5 2 ~ (fail) [hex: 1B 5B 35 32 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f32`: expected `(:INPUT (:BYTES 27 91 53 55 51 57 53 117))`; input bytes `ESC [ 5 3 ~ (fail) [hex: 1B 5B 35 33 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f33`: expected `(:INPUT (:BYTES 27 91 53 55 51 57 54 117))`; input bytes `ESC [ 5 4 ~ (fail) [hex: 1B 5B 35 34 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f34`: expected `(:INPUT (:BYTES 27 91 53 55 51 57 55 117))`; input bytes `ESC [ 5 5 ~ (fail) [hex: 1B 5B 35 35 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f35`: expected `(:INPUT (:BYTES 27 91 53 55 51 57 56 117))`; input bytes `ESC [ 5 6 ~ (fail) [hex: 1B 5B 35 36 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play-pause`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 48 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-functional-key-table"></a>

## ❌ Keeping function-key endings distinct

Not every key report ends in the letter u. The demo taps F3 with unambiguous reporting enabled; its report should contain 13 and end with a tilde.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Keeping function-key endings distinct on xterm with a VT220 programmable keyboard (test demo)](../media/dc/dce544384551e988ac0cfa182f311501d32b5113eef4d3dc1fc0a746aa77515a.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 1 3 ~`; it sent `ESC O R`
- Test *demo*: expected the terminal to send `ESC [ 1 3 ~`; it sent `ESC O R`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-table/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-table` · status verified · tests `kitty-keyboard-protocol/keyboard/functional-key-table#scored` ❌, `kitty-keyboard-protocol/keyboard/functional-key-table#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133341Z-e0f9`, single session with resets between cases, recorded 2026-12-19T13:33:41Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-table#scored`: expected `(:INPUT (:BYTES 27 91 49 51 126))`; input bytes `ESC O R (fail) [hex: 1B 4F 52] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-table#demo`: expected `(:INPUT (:BYTES 27 91 49 51 126))`; input bytes `ESC O R (fail) [hex: 1B 4F 52] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-independent-screen-stacks"></a>

## 🚫 Keeping main and alternate screen settings separate

A full-screen program has its own saved keyboard settings, separate from the normal screen. The demo temporarily switches screens and changes both settings, then returns and restores the normal screen setting to 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Keeping main and alternate screen settings separate on xterm with a VT220 programmable keyboard (test demo)](../media/08/0840e9547844ea1e840298941f5d56b786c9e90e65843a0042d3d5271fa7bb0a.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/independent-screen-stacks/README.md)

<sub>`kitty-keyboard-protocol/keyboard/independent-screen-stacks` · status verified · tests `kitty-keyboard-protocol/keyboard/independent-screen-stacks#scored` 🚫, `kitty-keyboard-protocol/keyboard/independent-screen-stacks#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133341Z-e0f9`, single session with resets between cases, recorded 2026-12-19T13:33:41Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Note from test `kitty-keyboard-protocol/keyboard/independent-screen-stacks#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/independent-screen-stacks#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-keypad-distinct-identity"></a>

## ❌ The number pad can report its own keys

The same number-pad key can type a number or act as navigation. Reporting every key as an escape code keeps the keypad identity distinct at either Num Lock setting. The demo shows one gesture: Tap keypad 1 with Num Lock off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *kp-separator*: expected the terminal to send `ESC [ 5 7 4 1 6 u`; it sent `,`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 18. Stimuli admitted: 5. Stimuli proven delivered: 5. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/keypad-distinct-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/keypad-distinct-identity` · status draft · tests `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-separator` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T001121Z-0cd3`, single cold capture, recorded 2026-12-20T00:11:21Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment ec43b48174e7b86992ea9d15a8beff81f91c9e763cecd2ee8044e97a1ea142ea.
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-separator`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 54 117))`; input bytes `, (fail) [hex: 2C] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-c0-keys"></a>

## ❌ Traditional Enter, Escape and Tab bytes

Enter, Escape, Backspace, Tab and Space can send a single byte rather than a named key report. The modifier combinations have their own legacy meanings. The demo uses one key tap: Tap Shift+Tab.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional Enter, Escape and Tab bytes on xterm with a VT220 programmable keyboard (test demo)](../media/fd/fd535fcf8f0360f4390cf709f089c1e9e7e170355be513ad032194ffb4f69f07.png)

**What went wrong**

- Test *enter*: expected the terminal to send `ESC 0x0D`; it sent nothing
- Test *escape*: expected the terminal to send `ESC ESC`; it sent `0xC2 0x9B`
- Test *backspace*: expected the terminal to send `0x7F`; it sent `0x08`
- Test *tab*: expected the terminal to send `ESC 0x09`; it sent `0xC2 0x89`
- Test *space*: expected the terminal to send `ESC 0x20`; it sent `0xC2 0xA0`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 5. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-c0-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-c0-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-c0-keys#enter` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#escape` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#backspace` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#tab` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#space` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133432Z-3545`, single session with resets between cases, recorded 2026-12-19T13:34:32Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#enter`: expected `(:INPUT (:BYTES 27 13))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#escape`: expected `(:INPUT (:BYTES 27 27))`; input bytes `0xC2 0x9B (fail) [hex: C2 9B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#backspace`: expected `(:INPUT (:BYTES 127))`; input bytes `0x08 (fail) [hex: 08] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#tab`: expected `(:INPUT (:BYTES 27 9))`; input bytes `0xC2 0x89 (fail) [hex: C2 89] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#space`: expected `(:INPUT (:BYTES 27 32))`; input bytes `0xC2 0xA0 (fail) [hex: C2 A0] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map"></a>

## ❌ Which bytes Control shortcuts send

Control changes selected letters, punctuation and digits into control bytes. Some digits retain their printable byte. The demo uses one key tap: Tap Control+I.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Which bytes Control shortcuts send on xterm with a VT220 programmable keyboard (test demo)](../media/95/95dcf2911a572c7d89786bc8a6530ce13b9e3178609f5a1f3924dff4a149a811.png)

**What went wrong**

- Test *question-mark*: expected the terminal to send `ESC [ 4 7 ; 6 u`; it sent `0x7F`
- Test *at-sign*: expected the terminal to send `ESC [ 5 0 ; 6 u`; it sent `0x00`
- Test *caret*: expected the terminal to send `ESC [ 5 4 ; 6 u`; it sent `0x1E`
- Test *underscore*: expected the terminal to send `ESC [ 4 5 ; 6 u`; it sent `0x1F`
- Test *tilde*: expected the terminal to send `ESC [ 9 6 ; 6 u`; it sent `0x1E`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 46. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#slash` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-0` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-1` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-2` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-3` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-4` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-5` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-6` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-7` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-8` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-9` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#bracket-left` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#backslash` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#bracket-right` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#question-mark` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#at-sign` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#caret` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#underscore` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#tilde` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#a` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#b` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#c` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#d` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#e` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#f` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#g` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#h` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#i` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#j` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#k` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#l` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#m` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#n` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#o` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#p` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#q` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#r` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#s` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#t` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#u` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#v` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#w` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#x` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#y` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#z` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#space` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133432Z-3545`, single session with resets between cases, recorded 2026-12-19T13:34:32Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#question-mark`: expected `(:INPUT (:BYTES 27 91 52 55 59 54 117))`; input bytes `0x7F (fail) [hex: 7F] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#at-sign`: expected `(:INPUT (:BYTES 27 91 53 48 59 54 117))`; input bytes `0x00 (fail) [hex: 00] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#caret`: expected `(:INPUT (:BYTES 27 91 53 52 59 54 117))`; input bytes `0x1E (fail) [hex: 1E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#underscore`: expected `(:INPUT (:BYTES 27 91 52 53 59 54 117))`; input bytes `0x1F (fail) [hex: 1F] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#tilde`: expected `(:INPUT (:BYTES 27 91 57 54 59 54 117))`; input bytes `0x1E (fail) [hex: 1E] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode"></a>

## ❌ Arrow keys in application mode

Application cursor mode changes the bytes of plain arrow, Home and End keys, but not their modified forms. The demo uses one key tap: Tap Up.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Arrow keys in application mode on xterm with a VT220 programmable keyboard (test demo)](../media/99/99a479f6035c2e398ac8e32d2724167df5b00f4327ff44945762cbc33495d499.png)

**What went wrong**

- Test *up*: expected the terminal to send `ESC [ 1 ; 5 A`; it sent `ESC O A`
- Test *down*: expected the terminal to send `ESC [ 1 ; 5 B`; it sent `ESC O B`
- Test *left*: expected the terminal to send `ESC [ 1 ; 5 D`; it sent `ESC O D`
- Test *right*: expected the terminal to send `ESC [ 1 ; 5 C`; it sent `ESC O C`
- Test *home*: expected the terminal to send `ESC O H` or `ESC [ 7 ~`; it sent `ESC [ 1 ~`
- Test *end*: expected the terminal to send `ESC O F` or `ESC [ 8 ~`; it sent `ESC [ 4 ~`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 6. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#up` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#down` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#left` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#right` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#home` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#end` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133555Z-670c`, single session with resets between cases, recorded 2026-12-19T13:35:55Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#up`: expected `(:INPUT (:BYTES 27 91 49 59 53 65))`; input bytes `ESC O A (fail) [hex: 1B 4F 41] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#down`: expected `(:INPUT (:BYTES 27 91 49 59 53 66))`; input bytes `ESC O B (fail) [hex: 1B 4F 42] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#left`: expected `(:INPUT (:BYTES 27 91 49 59 53 68))`; input bytes `ESC O D (fail) [hex: 1B 4F 44] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#right`: expected `(:INPUT (:BYTES 27 91 49 59 53 67))`; input bytes `ESC O C (fail) [hex: 1B 4F 43] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#home`: expected `(:INPUT (:ONE-OF (:BYTES 27 79 72) (:BYTES 27 91 55 126)))`; input bytes `ESC [ 1 ~ (fail) [hex: 1B 5B 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#end`: expected `(:INPUT (:ONE-OF (:BYTES 27 79 70) (:BYTES 27 91 56 126)))`; input bytes `ESC [ 4 ~ (fail) [hex: 1B 5B 34 7E] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-enter-exception"></a>

## ✅ Keeping Enter usable with disambiguation

Making ambiguous shortcuts distinct should still let Enter submit a command. The demo taps Enter with that feature enabled; it should send the ordinary carriage-return byte, displayed as 0x0D.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Keeping Enter usable with disambiguation on xterm with a VT220 programmable keyboard (test demo)](../media/92/929637d5bbd5e293fd1328135ff900389e8181fbed9e0fcf21a70fc866c7ad13.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-enter-exception/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-enter-exception` · status verified · tests `kitty-keyboard-protocol/keyboard/legacy-enter-exception#scored` ✅, `kitty-keyboard-protocol/keyboard/legacy-enter-exception#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133555Z-670c`, single session with resets between cases, recorded 2026-12-19T13:35:55Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys"></a>

## ❌ Arrow keys in normal mode

Without enhanced key reporting, the arrow, Home and End keys send cursor commands. A modifier adds a number to that command. The demo uses one key tap: Tap Up.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Arrow keys in normal mode on xterm with a VT220 programmable keyboard (test demo)](../media/be/be15d8d77bf90d25ebce83fb9409e6c363814c76b57dfdf86c04584aee482639.png)

**What went wrong**

- Test *up*: expected the terminal to send `ESC [ 1 ; 5 A`; it sent `ESC [ A`
- Test *down*: expected the terminal to send `0x0A`; it sent `ESC [ B`
- Test *left*: expected the terminal to send `0x08`; it sent `ESC [ D`
- Test *right*: expected the terminal to send `ESC [ 1 ; 5 C`; it sent `ESC [ C`
- Test *home*: expected the terminal to send `ESC [ H` or `ESC [ 7 ~`; it sent `ESC [ 1 ~`

**Why this could not be scored**

- Test *end*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 6. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#up` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#down` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#left` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#right` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#home` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#end` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133555Z-670c`, single session with resets between cases, recorded 2026-12-19T13:35:55Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#end`: No pinned terminfo bytes for this key chord
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#up`: expected `(:INPUT (:BYTES 27 91 49 59 53 65))`; input bytes `ESC [ A (fail) [hex: 1B 5B 41] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#down`: expected `(:INPUT (:BYTES 10))`; input bytes `ESC [ B (fail) [hex: 1B 5B 42] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#left`: expected `(:INPUT (:BYTES 8))`; input bytes `ESC [ D (fail) [hex: 1B 5B 44] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#right`: expected `(:INPUT (:BYTES 27 91 49 59 53 67))`; input bytes `ESC [ C (fail) [hex: 1B 5B 43] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#home`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 72) (:BYTES 27 91 55 126)))`; input bytes `ESC [ 1 ~ (fail) [hex: 1B 5B 31 7E] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys"></a>

## ❌ Traditional editing-key reports

Insert, Delete, Page Up, Page Down and Menu identify themselves with a number and a tilde. A modifier adds a second number. The demo uses one key tap: Tap Insert.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional editing-key reports on xterm with a VT220 programmable keyboard (test demo)](../media/ed/edf2a6fcc68653c408b07c0baee23657e5a3224436c2e7e7e704815aaec09db9.png)

**What went wrong**

- Test *insert*: expected the terminal to send `ESC [ 2 ; 5 ~`; it sent `ESC [ 2 ~`
- Test *delete*: expected the terminal to send `ESC [ 3 ; 5 ~`; it sent `ESC [ 3 ~`
- Test *page-up*: expected the terminal to send `ESC [ 5 ; 5 ~`; it sent `ESC [ 5 ~`
- Test *page-down*: expected the terminal to send `ESC [ 6 ; 5 ~`; it sent `ESC [ 6 ~`
- Test *menu*: expected the terminal to send `ESC [ 1 ; 2 S`; it sent `ESC [ 2 9 ~`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 5. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#insert` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#delete` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-up` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-down` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#menu` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133555Z-670c`, single session with resets between cases, recorded 2026-12-19T13:35:55Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#insert`: expected `(:INPUT (:BYTES 27 91 50 59 53 126))`; input bytes `ESC [ 2 ~ (fail) [hex: 1B 5B 32 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#delete`: expected `(:INPUT (:BYTES 27 91 51 59 53 126))`; input bytes `ESC [ 3 ~ (fail) [hex: 1B 5B 33 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-up`: expected `(:INPUT (:BYTES 27 91 53 59 53 126))`; input bytes `ESC [ 5 ~ (fail) [hex: 1B 5B 35 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-down`: expected `(:INPUT (:BYTES 27 91 54 59 53 126))`; input bytes `ESC [ 6 ~ (fail) [hex: 1B 5B 36 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#menu`: expected `(:INPUT (:BYTES 27 91 49 59 50 83))`; input bytes `ESC [ 2 9 ~ (fail) [hex: 1B 5B 32 39 7E] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12"></a>

## ❌ Traditional function-key reports

The twelve function keys send short legacy reports. Depending on the key, the report ends in a letter or a tilde. The demo uses one key tap: Tap F3.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional function-key reports on xterm with a VT220 programmable keyboard (test demo)](../media/d2/d28832911d3fd0db8d8aa556e863a272f959a2b5d2cdf53da9d1844a8cee40a1.png)

**What went wrong**

- Test *f1*: expected the terminal to send `ESC [ 1 ; 5 P` or `ESC [ 1 1 ; 5 ~`; it sent `ESC [ 2 3 ~`
- Test *f2*: expected the terminal to send `ESC [ 1 ; 5 Q` or `ESC [ 1 2 ; 5 ~`; it sent `ESC [ 2 4 ~`
- Test *f3*: expected the terminal to send `ESC [ 1 ; 5 R`; it sent `ESC [ 2 5 ~`
- Test *f4*: expected the terminal to send `ESC [ 1 ; 5 S` or `ESC [ 1 4 ; 5 ~`; it sent `ESC [ 2 6 ~`
- Test *f5*: expected the terminal to send `ESC [ 1 5 ; 5 ~`; it sent `ESC [ 2 8 ~`
- Test *f6*: expected the terminal to send `ESC [ 1 7 ; 5 ~`; it sent `ESC [ 2 9 ~`
- Test *f7*: expected the terminal to send `ESC [ 1 8 ; 5 ~`; it sent `ESC [ 3 1 ~`
- Test *f8*: expected the terminal to send `ESC [ 1 9 ; 5 ~`; it sent `ESC [ 3 2 ~`
- Test *f9*: expected the terminal to send `ESC [ 2 0 ; 5 ~`; it sent `ESC [ 3 3 ~`
- Test *f10*: expected the terminal to send `ESC [ 2 1 ; 5 ~`; it sent `ESC [ 3 4 ~`
- Test *f11*: expected the terminal to send `ESC [ 2 3 ; 5 ~`; it sent `ESC [ 4 2 ~`
- Test *f12*: expected the terminal to send `ESC [ 2 4 ; 5 ~`; it sent `ESC [ 4 3 ~`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 12. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f1` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f2` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f3` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f4` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f5` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f6` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f7` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f8` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f9` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f10` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f11` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f12` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133555Z-670c`, single session with resets between cases, recorded 2026-12-19T13:35:55Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f1`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 49 59 53 80) (:BYTES 27 91 49 49 59 53 126)))`; input bytes `ESC [ 2 3 ~ (fail) [hex: 1B 5B 32 33 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f2`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 49 59 53 81) (:BYTES 27 91 49 50 59 53 126)))`; input bytes `ESC [ 2 4 ~ (fail) [hex: 1B 5B 32 34 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f3`: expected `(:INPUT (:BYTES 27 91 49 59 53 82))`; input bytes `ESC [ 2 5 ~ (fail) [hex: 1B 5B 32 35 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f4`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 49 59 53 83) (:BYTES 27 91 49 52 59 53 126)))`; input bytes `ESC [ 2 6 ~ (fail) [hex: 1B 5B 32 36 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f5`: expected `(:INPUT (:BYTES 27 91 49 53 59 53 126))`; input bytes `ESC [ 2 8 ~ (fail) [hex: 1B 5B 32 38 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f6`: expected `(:INPUT (:BYTES 27 91 49 55 59 53 126))`; input bytes `ESC [ 2 9 ~ (fail) [hex: 1B 5B 32 39 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f7`: expected `(:INPUT (:BYTES 27 91 49 56 59 53 126))`; input bytes `ESC [ 3 1 ~ (fail) [hex: 1B 5B 33 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f8`: expected `(:INPUT (:BYTES 27 91 49 57 59 53 126))`; input bytes `ESC [ 3 2 ~ (fail) [hex: 1B 5B 33 32 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f9`: expected `(:INPUT (:BYTES 27 91 50 48 59 53 126))`; input bytes `ESC [ 3 3 ~ (fail) [hex: 1B 5B 33 33 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f10`: expected `(:INPUT (:BYTES 27 91 50 49 59 53 126))`; input bytes `ESC [ 3 4 ~ (fail) [hex: 1B 5B 33 34 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f11`: expected `(:INPUT (:BYTES 27 91 50 51 59 53 126))`; input bytes `ESC [ 4 2 ~ (fail) [hex: 1B 5B 34 32 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f12`: expected `(:INPUT (:BYTES 27 91 50 52 59 53 126))`; input bytes `ESC [ 4 3 ~ (fail) [hex: 1B 5B 34 33 7E] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence"></a>

## ❔ Typing with the keypad in legacy mode

In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row. With Num Lock off it acts like the left arrow instead.

**What you should see:** The demo names the Num Lock-on gesture, shows 4 on the reference line, then shows what the terminal actually sent on the captured line.

*No screenshot was captured for this behaviour in this run.*

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 18. Stimuli admitted: 4. Stimuli proven delivered: 4. Rows matched: 1.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-separator` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T001121Z-0cd3`, single cold capture, recorded 2026-12-20T00:11:21Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment ec43b48174e7b86992ea9d15a8beff81f91c9e763cecd2ee8044e97a1ea142ea.

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix"></a>

## ❌ Traditional shortcuts on printable keys

A modifier can turn a letter, digit or punctuation key into its shifted character, add an escape prefix, or send a control byte. Control and Shift together are checked as a contrast. The demo uses one key tap: Tap Shift+4.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional shortcuts on printable keys on xterm with a VT220 programmable keyboard (test demo)](../media/6d/6d76196275368f47a7fdf4c734f0e4a5f740feb99574ccfb766803f7a5926071.png)

**What went wrong**

- Test *a*: expected the terminal to send `ESC a`; it sent `0xC3 0xA1`
- Test *b*: expected the terminal to send `ESC b`; it sent `0xC3 0xA2`
- Test *c*: expected the terminal to send `ESC c`; it sent `0xC3 0xA3`
- Test *d*: expected the terminal to send `ESC d`; it sent `0xC3 0xA4`
- Test *e*: expected the terminal to send `ESC e`; it sent `0xC3 0xA5`
- Test *f*: expected the terminal to send `ESC f`; it sent `0xC3 0xA6`
- Test *g*: expected the terminal to send `ESC g`; it sent `0xC3 0xA7`
- Test *h*: expected the terminal to send `ESC h`; it sent `0xC3 0xA8`
- Test *i*: expected the terminal to send `ESC i`; it sent `0xC3 0xA9`
- Test *j*: expected the terminal to send `ESC j`; it sent `0xC3 0xAA`
- Test *k*: expected the terminal to send `ESC k`; it sent `0xC3 0xAB`
- Test *l*: expected the terminal to send `ESC l`; it sent `0xC3 0xAC`
- Test *m*: expected the terminal to send `ESC m`; it sent `0xC3 0xAD`
- Test *n*: expected the terminal to send `ESC n`; it sent `0xC3 0xAE`
- Test *o*: expected the terminal to send `ESC o`; it sent `0xC3 0xAF`
- Test *p*: expected the terminal to send `ESC p`; it sent `0xC3 0xB0`
- Test *q*: expected the terminal to send `ESC q`; it sent `0xC3 0xB1`
- Test *r*: expected the terminal to send `ESC r`; it sent `0xC3 0xB2`
- Test *s*: expected the terminal to send `ESC s`; it sent `0xC3 0xB3`
- Test *t*: expected the terminal to send `ESC t`; it sent `0xC3 0xB4`
- Test *u*: expected the terminal to send `ESC u`; it sent `0xC3 0xB5`
- Test *v*: expected the terminal to send `ESC v`; it sent `0xC3 0xB6`
- Test *w*: expected the terminal to send `ESC w`; it sent `0xC3 0xB7`
- Test *x*: expected the terminal to send `ESC x`; it sent `0xC3 0xB8`
- Test *y*: expected the terminal to send `ESC y`; it sent `0xC3 0xB9`
- Test *z*: expected the terminal to send `ESC z`; it sent `0xC3 0xBA`
- Test *digit-0*: expected the terminal to send `ESC 0`; it sent `0xC2 0xB0`
- Test *digit-1*: expected the terminal to send `ESC 1`; it sent `0xC2 0xB1`
- Test *digit-2*: expected the terminal to send `ESC 2`; it sent `0xC2 0xB2`
- Test *digit-3*: expected the terminal to send `ESC 3`; it sent `0xC2 0xB3`
- Test *digit-4*: expected the terminal to send `ESC 4`; it sent `0xC2 0xB4`
- Test *digit-5*: expected the terminal to send `ESC 5`; it sent `0xC2 0xB5`
- Test *digit-6*: expected the terminal to send `ESC 6`; it sent `0xC2 0xB6`
- Test *digit-7*: expected the terminal to send `ESC 7`; it sent `0xC2 0xB7`
- Test *digit-8*: expected the terminal to send `ESC 8`; it sent `0xC2 0xB8`
- Test *digit-9*: expected the terminal to send `ESC 9`; it sent `0xC2 0xB9`
- Test *grave*: expected the terminal to send ``ESC ```; it sent `0xC3 0xA0`
- Test *minus*: expected the terminal to send `ESC -`; it sent `0xC2 0xAD`
- Test *equal*: expected the terminal to send `ESC =`; it sent `0xC2 0xBD`
- Test *bracket-left*: expected the terminal to send `ESC [`; it sent `0xC3 0x9B`
- Test *bracket-right*: expected the terminal to send `ESC ]`; it sent `0xC3 0x9D`
- Test *backslash*: expected the terminal to send `ESC \\`; it sent `0xC3 0x9C`
- Test *semicolon*: expected the terminal to send `ESC ;`; it sent `0xC2 0xBB`
- Test *apostrophe*: expected the terminal to send `ESC '`; it sent `0xC2 0xA7`
- Test *comma*: expected the terminal to send `ESC ,`; it sent `0xC2 0xAC`
- Test *period*: expected the terminal to send `ESC .`; it sent `0xC2 0xAE`
- Test *slash*: expected the terminal to send `ESC /`; it sent `0xC2 0xAF`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 47. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#a` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#b` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#c` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#d` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#e` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#f` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#g` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#h` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#i` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#j` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#k` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#l` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#m` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#n` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#o` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#p` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#q` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#r` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#s` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#t` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#u` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#v` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#w` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#x` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#y` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#z` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-0` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-1` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-2` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-3` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-4` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-5` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-6` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-7` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-8` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-9` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#grave` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#minus` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#equal` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-left` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-right` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#backslash` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#semicolon` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#apostrophe` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#comma` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#period` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#slash` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133733Z-c8f2`, single session with resets between cases, recorded 2026-12-19T13:37:33Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#a`: expected `(:INPUT (:BYTES 27 97))`; input bytes `0xC3 0xA1 (fail) [hex: C3 A1] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#b`: expected `(:INPUT (:BYTES 27 98))`; input bytes `0xC3 0xA2 (fail) [hex: C3 A2] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#c`: expected `(:INPUT (:BYTES 27 99))`; input bytes `0xC3 0xA3 (fail) [hex: C3 A3] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#d`: expected `(:INPUT (:BYTES 27 100))`; input bytes `0xC3 0xA4 (fail) [hex: C3 A4] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#e`: expected `(:INPUT (:BYTES 27 101))`; input bytes `0xC3 0xA5 (fail) [hex: C3 A5] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#f`: expected `(:INPUT (:BYTES 27 102))`; input bytes `0xC3 0xA6 (fail) [hex: C3 A6] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#g`: expected `(:INPUT (:BYTES 27 103))`; input bytes `0xC3 0xA7 (fail) [hex: C3 A7] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#h`: expected `(:INPUT (:BYTES 27 104))`; input bytes `0xC3 0xA8 (fail) [hex: C3 A8] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#i`: expected `(:INPUT (:BYTES 27 105))`; input bytes `0xC3 0xA9 (fail) [hex: C3 A9] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#j`: expected `(:INPUT (:BYTES 27 106))`; input bytes `0xC3 0xAA (fail) [hex: C3 AA] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#k`: expected `(:INPUT (:BYTES 27 107))`; input bytes `0xC3 0xAB (fail) [hex: C3 AB] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#l`: expected `(:INPUT (:BYTES 27 108))`; input bytes `0xC3 0xAC (fail) [hex: C3 AC] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#m`: expected `(:INPUT (:BYTES 27 109))`; input bytes `0xC3 0xAD (fail) [hex: C3 AD] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#n`: expected `(:INPUT (:BYTES 27 110))`; input bytes `0xC3 0xAE (fail) [hex: C3 AE] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#o`: expected `(:INPUT (:BYTES 27 111))`; input bytes `0xC3 0xAF (fail) [hex: C3 AF] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#p`: expected `(:INPUT (:BYTES 27 112))`; input bytes `0xC3 0xB0 (fail) [hex: C3 B0] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#q`: expected `(:INPUT (:BYTES 27 113))`; input bytes `0xC3 0xB1 (fail) [hex: C3 B1] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#r`: expected `(:INPUT (:BYTES 27 114))`; input bytes `0xC3 0xB2 (fail) [hex: C3 B2] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#s`: expected `(:INPUT (:BYTES 27 115))`; input bytes `0xC3 0xB3 (fail) [hex: C3 B3] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#t`: expected `(:INPUT (:BYTES 27 116))`; input bytes `0xC3 0xB4 (fail) [hex: C3 B4] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#u`: expected `(:INPUT (:BYTES 27 117))`; input bytes `0xC3 0xB5 (fail) [hex: C3 B5] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#v`: expected `(:INPUT (:BYTES 27 118))`; input bytes `0xC3 0xB6 (fail) [hex: C3 B6] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#w`: expected `(:INPUT (:BYTES 27 119))`; input bytes `0xC3 0xB7 (fail) [hex: C3 B7] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#x`: expected `(:INPUT (:BYTES 27 120))`; input bytes `0xC3 0xB8 (fail) [hex: C3 B8] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#y`: expected `(:INPUT (:BYTES 27 121))`; input bytes `0xC3 0xB9 (fail) [hex: C3 B9] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#z`: expected `(:INPUT (:BYTES 27 122))`; input bytes `0xC3 0xBA (fail) [hex: C3 BA] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-0`: expected `(:INPUT (:BYTES 27 48))`; input bytes `0xC2 0xB0 (fail) [hex: C2 B0] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-1`: expected `(:INPUT (:BYTES 27 49))`; input bytes `0xC2 0xB1 (fail) [hex: C2 B1] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-2`: expected `(:INPUT (:BYTES 27 50))`; input bytes `0xC2 0xB2 (fail) [hex: C2 B2] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-3`: expected `(:INPUT (:BYTES 27 51))`; input bytes `0xC2 0xB3 (fail) [hex: C2 B3] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-4`: expected `(:INPUT (:BYTES 27 52))`; input bytes `0xC2 0xB4 (fail) [hex: C2 B4] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-5`: expected `(:INPUT (:BYTES 27 53))`; input bytes `0xC2 0xB5 (fail) [hex: C2 B5] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-6`: expected `(:INPUT (:BYTES 27 54))`; input bytes `0xC2 0xB6 (fail) [hex: C2 B6] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-7`: expected `(:INPUT (:BYTES 27 55))`; input bytes `0xC2 0xB7 (fail) [hex: C2 B7] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-8`: expected `(:INPUT (:BYTES 27 56))`; input bytes `0xC2 0xB8 (fail) [hex: C2 B8] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-9`: expected `(:INPUT (:BYTES 27 57))`; input bytes `0xC2 0xB9 (fail) [hex: C2 B9] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#grave`: expected `(:INPUT (:BYTES 27 96))`; input bytes `0xC3 0xA0 (fail) [hex: C3 A0] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#minus`: expected `(:INPUT (:BYTES 27 45))`; input bytes `0xC2 0xAD (fail) [hex: C2 AD] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#equal`: expected `(:INPUT (:BYTES 27 61))`; input bytes `0xC2 0xBD (fail) [hex: C2 BD] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-left`: expected `(:INPUT (:BYTES 27 91))`; input bytes `0xC3 0x9B (fail) [hex: C3 9B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-right`: expected `(:INPUT (:BYTES 27 93))`; input bytes `0xC3 0x9D (fail) [hex: C3 9D] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#backslash`: expected `(:INPUT (:BYTES 27 92))`; input bytes `0xC3 0x9C (fail) [hex: C3 9C] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#semicolon`: expected `(:INPUT (:BYTES 27 59))`; input bytes `0xC2 0xBB (fail) [hex: C2 BB] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#apostrophe`: expected `(:INPUT (:BYTES 27 39))`; input bytes `0xC2 0xA7 (fail) [hex: C2 A7] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#comma`: expected `(:INPUT (:BYTES 27 44))`; input bytes `0xC2 0xAC (fail) [hex: C2 AC] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#period`: expected `(:INPUT (:BYTES 27 46))`; input bytes `0xC2 0xAE (fail) [hex: C2 AE] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#slash`: expected `(:INPUT (:BYTES 27 47))`; input bytes `0xC2 0xAF (fail) [hex: C2 AF] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-lock-modifier-bits"></a>

## ❌ Caps Lock and Num Lock in key reports

An escape-code report can name the active locks. A regular text key can still type ordinary text with a lock on. Turning the locks on and off also tests the lock keys themselves. The demo shows one gesture: Tap A with both locks off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![Caps Lock and Num Lock in key reports on xterm with a VT220 programmable keyboard (test demo)](../media/0d/0dff85234f6ccc726c9ba0486ef24cc54c23090d20b6c93b4ce6fced93a33f8b.png)

**What went wrong**

- Test *caps-lock*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *num-lock*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *caps-lock-and-num-lock*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *demo*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 3. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/lock-modifier-bits/README.md)

<sub>`kitty-keyboard-protocol/keyboard/lock-modifier-bits` · status draft · tests `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock` ❌, `kitty-keyboard-protocol/keyboard/lock-modifier-bits#num-lock` ❌, `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock-and-num-lock` ❌, `kitty-keyboard-protocol/keyboard/lock-modifier-bits#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133733Z-c8f2`, single session with resets between cases, recorded 2026-12-19T13:37:33Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Exact check for test `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/lock-modifier-bits#num-lock`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock-and-num-lock`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/lock-modifier-bits#demo`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-modifier-as-key"></a>

## ❌ When a modifier reports itself

Tapping a modifier is normally silent. Asking for every key as an escape code can report the modifier itself, and enabling event types can report its release too. The demo shows one gesture: Tap and release left Shift.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *hyper-left*: expected the terminal to send `ESC [ 5 7 4 4 5 ; 1 7 u`; it sent nothing
- Test *hyper-right*: expected the terminal to send `ESC [ 5 7 4 5 1 ; 1 7 u`; it sent nothing
- Test *meta-left*: expected the terminal to send `ESC [ 5 7 4 4 6 ; 3 3 u`; it sent nothing
- Test *meta-right*: expected the terminal to send `ESC [ 5 7 4 5 2 ; 3 3 u`; it sent nothing

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 16. Stimuli admitted: 14. Stimuli proven delivered: 14. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-as-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-as-key` · status draft · tests `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-left` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-left` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-right` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T001121Z-0cd3`, single cold capture, recorded 2026-12-20T00:11:21Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment ec43b48174e7b86992ea9d15a8beff81f91c9e763cecd2ee8044e97a1ea142ea.
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 53 59 49 55 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 49 59 49 55 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 54 59 51 51 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 50 59 51 51 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-modifier-mask"></a>

## ❌ Combining Shift and Control in a key report

A key report can identify several held modifier keys together. The demo taps Control-Shift-I; it should identify lowercase i as 105 and the two held modifiers together as 6.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Combining Shift and Control in a key report on xterm with a VT220 programmable keyboard (test demo)](../media/13/13476bd30f81fd30ceccb7e0cda01032c73c4a3775d458e8c96f62144832d58d.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 1 0 5 ; 6 u`; it sent `0x09`
- Test *demo*: expected the terminal to send `ESC [ 1 0 5 ; 6 u`; it sent `0x09`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-mask/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-mask` · status verified · tests `kitty-keyboard-protocol/keyboard/modifier-mask#scored` ❌, `kitty-keyboard-protocol/keyboard/modifier-mask#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133733Z-c8f2`, single session with resets between cases, recorded 2026-12-19T13:37:33Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-mask#scored`: expected `(:INPUT (:BYTES 27 91 49 48 53 59 54 117))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-mask#demo`: expected `(:INPUT (:BYTES 27 91 49 48 53 59 54 117))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-multi-pop"></a>

## 🚫 Restoring several saved settings at once

A program can discard several temporary keyboard settings in one operation. The demo saves 1 and then 3, uses 9, and restores two levels at once; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring several saved settings at once on xterm with a VT220 programmable keyboard (test demo)](../media/f8/f8fc0d3af7ad4fc580d637c8750699518e92ffe806afee9ef56fc61b18a81f94.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/multi-pop/README.md)

<sub>`kitty-keyboard-protocol/keyboard/multi-pop` · status verified · tests `kitty-keyboard-protocol/keyboard/multi-pop#scored` 🚫, `kitty-keyboard-protocol/keyboard/multi-pop#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133733Z-c8f2`, single session with resets between cases, recorded 2026-12-19T13:37:33Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Note from test `kitty-keyboard-protocol/keyboard/multi-pop#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/multi-pop#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-nested-stack"></a>

## 🚫 Restoring nested keyboard settings in order

Programs can save settings inside other temporary settings, like putting one bookmark inside another. The demo saves 1 and then 3, uses 9, and restores 3 followed by 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring nested keyboard settings in order on xterm with a VT220 programmable keyboard (test demo)](../media/fd/fd1ca55320be9b9692059ed2a7936bd1fb0c5d2cf65b232d543a1295ffc9c7e2.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/nested-stack/README.md)

<sub>`kitty-keyboard-protocol/keyboard/nested-stack` · status verified · tests `kitty-keyboard-protocol/keyboard/nested-stack#scored` 🚫, `kitty-keyboard-protocol/keyboard/nested-stack#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133733Z-c8f2`, single session with resets between cases, recorded 2026-12-19T13:37:33Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Note from test `kitty-keyboard-protocol/keyboard/nested-stack#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/nested-stack#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-or-flags"></a>

## 🚫 Adding keyboard settings without clearing others

A program can enable additional keyboard features without losing those already enabled. The demo starts with feature 1 and adds features 2 and 8; the answer should contain their combined value, 11.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 1 u.

![Adding keyboard settings without clearing others on xterm with a VT220 programmable keyboard (test demo)](../media/78/78b3cd45837a3ace29678051be2f743e6b747c2c1a9383d4bef568b5cbce4cf1.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/or-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/or-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/or-flags#scored` 🚫, `kitty-keyboard-protocol/keyboard/or-flags#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133733Z-c8f2`, single session with resets between cases, recorded 2026-12-19T13:37:33Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Note from test `kitty-keyboard-protocol/keyboard/or-flags#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/or-flags#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-pop-default-one"></a>

## 🚫 Restoring one saved keyboard setting

A program can restore its last saved keyboard settings. The demo saves setting 1, temporarily uses 8, and restores one saved setting without specifying a count; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring one saved keyboard setting on xterm with a VT220 programmable keyboard (test demo)](../media/2c/2cdb5a5081db581ffb2b55c75a4bd562aa16e9bd6f86f21c50dfe058d5292ab7.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/pop-default-one/README.md)

<sub>`kitty-keyboard-protocol/keyboard/pop-default-one` · status verified · tests `kitty-keyboard-protocol/keyboard/pop-default-one#scored` 🚫, `kitty-keyboard-protocol/keyboard/pop-default-one#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133733Z-c8f2`, single session with resets between cases, recorded 2026-12-19T13:37:33Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Note from test `kitty-keyboard-protocol/keyboard/pop-default-one#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/pop-default-one#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-push-default-zero"></a>

## 🚫 Saving settings with a temporary empty mask

A program can save the current keyboard settings and temporarily turn all extra features off. The demo saves setting 9, checks that the temporary setting is 0, then restores 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Saving settings with a temporary empty mask on xterm with a VT220 programmable keyboard (test demo)](../media/ef/ef900a8f2bd34fc34039201ccc123dc8f306d56b9746416a0e907641322274aa.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/push-default-zero/README.md)

<sub>`kitty-keyboard-protocol/keyboard/push-default-zero` · status verified · tests `kitty-keyboard-protocol/keyboard/push-default-zero#scored` 🚫, `kitty-keyboard-protocol/keyboard/push-default-zero#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133839Z-1e0b`, single session with resets between cases, recorded 2026-12-19T13:38:39Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Note from test `kitty-keyboard-protocol/keyboard/push-default-zero#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/push-default-zero#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-query-current-flags"></a>

## 🚫 Reading the current keyboard settings

Programs can ask which keyboard features are enabled without changing them. The demo selects setting 9 and asks twice; the final answer should still contain 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Reading the current keyboard settings on xterm with a VT220 programmable keyboard (test demo)](../media/f9/f9e51210651a019c5042626b121a85be5cacc5dc35522ac28cb09352c1b28986.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/query-current-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/query-current-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/query-current-flags#scored` 🚫, `kitty-keyboard-protocol/keyboard/query-current-flags#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133839Z-1e0b`, single session with resets between cases, recorded 2026-12-19T13:38:39Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Note from test `kitty-keyboard-protocol/keyboard/query-current-flags#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/query-current-flags#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-release-event"></a>

## ❌ Reporting when Escape is released

A program can ask when a key is released, not just when it is pressed. The demo taps Escape; the expected bytes contain a press report followed by a release report whose event number is 3.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting when Escape is released on xterm with a VT220 programmable keyboard (test demo)](../media/69/69c7092c7b4018c2571551169d1aaa67a131e45199db91d4835f8c6087d4b908.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 2 7 u + ESC [ 2 7 ; 1 : 3 u` or `ESC [ 2 7 ; 1 : 1 u + ESC [ 2 7 ; 1 : 3 u`; it sent `ESC`
- Test *demo*: expected the terminal to send `ESC [ 2 7 u + ESC [ 2 7 ; 1 : 3 u` or `ESC [ 2 7 ; 1 : 1 u + ESC [ 2 7 ; 1 : 3 u`; it sent `ESC`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/release-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/release-event` · status verified · tests `kitty-keyboard-protocol/keyboard/release-event#scored` ❌, `kitty-keyboard-protocol/keyboard/release-event#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133839Z-1e0b`, single session with resets between cases, recorded 2026-12-19T13:38:39Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Exact check for test `kitty-keyboard-protocol/keyboard/release-event#scored`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 50 55 117 27 91 50 55 59 49 58 51 117)   (:BYTES 27 91 50 55 59 49 58 49 117 27 91 50 55 59 49 58 51 117)))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/release-event#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 50 55 117 27 91 50 55 59 49 58 51 117)   (:BYTES 27 91 50 55 59 49 58 49 117 27 91 50 55 59 49 58 51 117)))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-repeat-event"></a>

## ❌ Distinguishing a repeated key from its first press

Holding Escape sends a first press, then repeats, then a release. With event types enabled a program can tell them apart. The library cross-check encodes explicit events; it does not measure a physical hold.

**What you should see:** The Gesture line says to hold Escape once. The observed bytes start with ESC \[ 27 u (or an explicit first press), followed by one or more reports ending in :2u and a final :3u. The number of repeats can vary. On the repeat-off control there are none.

![Distinguishing a repeated key from its first press on xterm with a VT220 programmable keyboard (test demo)](../media/03/03ee39411007586ffdbc8e775d8d3e4e674df6102c545a6d29125a24ece68151.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 2 7 u + ESC [ 2 7 ; 1 : 3 u` or `ESC [ 2 7 ; 1 : 1 u + ESC [ 2 7 ; 1 : 3 u`; it sent `ESC`
- Test *demo*: expected the terminal to send `ESC [ 2 7 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 3 u` or `ESC [ 2 7 ; 1 : 1 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 3 u`; it sent `ESC ESC ESC ESC ESC ESC ESC ESC ESC ESC ESC`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/repeat-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/repeat-event` · status draft · tests `kitty-keyboard-protocol/keyboard/repeat-event#scored` ❌, `kitty-keyboard-protocol/keyboard/repeat-event#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T001121Z-0cd3`, single cold capture, recorded 2026-12-20T00:11:21Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment ec43b48174e7b86992ea9d15a8beff81f91c9e763cecd2ee8044e97a1ea142ea.
- Exact check for test `kitty-keyboard-protocol/keyboard/repeat-event#scored`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 50 55 117 27 91 50 55 59 49 58 51 117)   (:BYTES 27 91 50 55 59 49 58 49 117 27 91 50 55 59 49 58 51 117)))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/repeat-event#demo`: expected `(:INPUT  (:ONE-OF   (:BYTES 27 91 50 55 117 27 91 50 55 59 49 58 50 117 27 91 50 55 59 49 58 50    117 27 91 50 55 59 49 58 50 117 27 91 50 55 59 49 58 50 117 27 91 50 55 59    49 58 50 117 27 91 50 55 59 49 58 50 117 27 91 50 55 59 49 58 50 117 27 91    50 55 59 49 58 50 117 27 91 50 55 59 49 58 50 117 27 91 50 55 59 49 58 50    117 27 91 50 55 59 49 58 51 117)   (:BYTES 27 91 50 55 59 49 58 49 117 27 91 50 55 59 49 58 50 117 27 91 50 55    59 49 58 50 117 27 91 50 55 59 49 58 50 117 27 91 50 55 59 49 58 50 117 27    91 50 55 59 49 58 50 117 27 91 50 55 59 49 58 50 117 27 91 50 55 59 49 58 50    117 27 91 50 55 59 49 58 50 117 27 91 50 55 59 49 58 50 117 27 91 50 55 59    49 58 50 117 27 91 50 55 59 49 58 51 117)))`; input bytes `ESC ESC ESC ESC ESC ESC ESC ESC ESC ESC ESC (fail) [hex: 1B 1B 1B 1B 1B 1B 1B 1B 1B 1B 1B] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-replace-flags"></a>

## 🚫 Replacing keyboard settings

A program can replace its keyboard settings instead of adding to them. The demo tries several settings, including turning them all off, and finishes with setting 8; the answer should contain 8.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 8 u.

![Replacing keyboard settings on xterm with a VT220 programmable keyboard (test demo)](../media/16/166f8a431a1711fc4c0f30146ea85395546cbc8c0100f331e39b976b7a2efec9.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/replace-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/replace-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/replace-flags#scored` 🚫, `kitty-keyboard-protocol/keyboard/replace-flags#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133839Z-1e0b`, single session with resets between cases, recorded 2026-12-19T13:38:39Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Note from test `kitty-keyboard-protocol/keyboard/replace-flags#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/replace-flags#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-shifted-alternate-key"></a>

## ❌ How Shift changes a shortcut report

Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. Other terminals may omit the uppercase letter. The demo uses one key tap: Tap and release I while holding Ctrl and Shift.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

![How Shift changes a shortcut report on xterm with a VT220 programmable keyboard (test demo)](../media/30/305d9819b48c078a302f546cd22acdd483f7d96ffe844e46d585edee05759ae6.png)

**What went wrong**

- Test *i*: expected the terminal to send `ESC [ 1 0 5 : : 1 0 5 ; 5 u` or `ESC [ 1 0 5 ; 5 u`; it sent `0x09`
- Test *demo*: expected the terminal to send `ESC [ 1 0 5 : 7 3 : 1 0 5 ; 6 u` or `ESC [ 1 0 5 : 7 3 ; 6 u` or `ESC [ 1 0 5 : : 1 0 5 ; 6 u` or `ESC [ 1 0 5 ; 6 u`; it sent `0x09`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 1. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/shifted-alternate-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/shifted-alternate-key` · status verified · tests `kitty-keyboard-protocol/keyboard/shifted-alternate-key#i` ❌, `kitty-keyboard-protocol/keyboard/shifted-alternate-key#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133839Z-1e0b`, single session with resets between cases, recorded 2026-12-19T13:38:39Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
- Exact check for test `kitty-keyboard-protocol/keyboard/shifted-alternate-key#i`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 49 48 53 58 58 49 48 53 59 53 117)   (:BYTES 27 91 49 48 53 59 53 117)))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/shifted-alternate-key#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 49 48 53 58 55 51 58 49 48 53 59 54 117)   (:BYTES 27 91 49 48 53 58 55 51 59 54 117)   (:BYTES 27 91 49 48 53 58 58 49 48 53 59 54 117)   (:BYTES 27 91 49 48 53 59 54 117)))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-stack-underflow"></a>

## 🚫 Resetting settings after popping past saved levels

Restoring more saved keyboard settings than exist should turn all extra features off. The demo saves one level, restores two, and tries once more; both final answers should contain 0.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 0 u.

![Resetting settings after popping past saved levels on xterm with a VT220 programmable keyboard (test demo)](../media/07/07f4dd7ee50e9fd1ecc0a0595cdb1facdfcdb78f2823badfe42adf6de13657fe.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/stack-underflow/README.md)

<sub>`kitty-keyboard-protocol/keyboard/stack-underflow` · status verified · tests `kitty-keyboard-protocol/keyboard/stack-underflow#scored` 🚫, `kitty-keyboard-protocol/keyboard/stack-underflow#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T133839Z-1e0b`, single session with resets between cases, recorded 2026-12-19T13:38:39Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment fbf7e16a757d02a34f2419c5eada4b7d49411ae587a57784f6bd7512abfc8580.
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

- Run `2026-12-20T001121Z-0cd3`, single cold capture, recorded 2026-12-20T00:11:21Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment ec43b48174e7b86992ea9d15a8beff81f91c9e763cecd2ee8044e97a1ea142ea.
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
| kitty-keyboard-protocol | 4.8% (1/21) | 100% (21/21) | 21 | 1 | 9 | 0 | 11 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | 4.8% (1/21) | 100% (21/21) | 21 | 1 | 9 | 0 | 11 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-keyboard-protocol | 5.3% (1/19) | 100% (19/19) | 19 | 1 | 8 | 0 | 10 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | 5.3% (1/19) | 100% (19/19) | 19 | 1 | 8 | 0 | 10 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-20T001121Z-0cd3`: single cold capture · no level limit · 7 behaviours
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
- screen print (Media Copy): `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints, with bold, underline, blink, reverse and invisible. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Run `2026-12-19T133839Z-1e0b`: single session with resets between cases · no level limit · 6 behaviours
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
- screen print (Media Copy): `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints, with bold, underline, blink, reverse and invisible. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Run `2026-12-19T133733Z-c8f2`: single session with resets between cases · no level limit · 7 behaviours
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
- screen print (Media Copy): `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints, with bold, underline, blink, reverse and invisible. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Run `2026-12-19T133555Z-670c`: single session with resets between cases · no level limit · 5 behaviours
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
- screen print (Media Copy): `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints, with bold, underline, blink, reverse and invisible. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Run `2026-12-19T133432Z-3545`: single session with resets between cases · no level limit · 2 behaviours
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
- screen print (Media Copy): `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints, with bold, underline, blink, reverse and invisible. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Run `2026-12-19T133341Z-e0f9`: single session with resets between cases · no level limit · 11 behaviours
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
- screen print (Media Copy): `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints, with bold, underline, blink, reverse and invisible. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.

</details>
