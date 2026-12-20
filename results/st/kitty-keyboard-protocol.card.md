# How st in an isolated X11 window did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

st running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results counted 21 behaviours: 1 pass, 9 fail, 11 unsupported. 17 more were measured only in part and are not counted.

<sub>Verification of the rules themselves: 24 verified; 14 draft.</sub>

<sub>ttest scorecard · terminal `st` 0.9.3 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 21 of the 39 behaviours in [kitty comprehensive keyboard protocol (CSI u progressive enhancement)](../../library/README.md#kitty-keyboard-protocol). 17 more were measured only in part and are not counted. The remaining one has not been run on st in an isolated X11 window for this card.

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
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Arrow keys in application mode](#kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode) | Application cursor mode changes the bytes of plain arrow, Home and End keys, but not their modified forms.<br>*The key was delivered, but the pinned terminfo entry provided no expected bytes for this chord.* |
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

![Reporting a letter as a key rather than text on st in an isolated X11 window (test demo)](../media/23/2367d1dc4abb410e3c6907797d0c46170def63e440078af8d83f7eb313f5bc7a.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *demo*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/all-keys-as-escape/README.md)

<sub>`kitty-keyboard-protocol/keyboard/all-keys-as-escape` · status verified · tests `kitty-keyboard-protocol/keyboard/all-keys-as-escape#scored` ❌, `kitty-keyboard-protocol/keyboard/all-keys-as-escape#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T150328Z-9451`, single session with resets between cases, recorded 2026-12-19T15:03:28Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6859dd05d6fea24ca987dc1e7da47a19f0b5a49b9375fc9f23ee5167bc799eb1.
- Exact check for test `kitty-keyboard-protocol/keyboard/all-keys-as-escape#scored`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/all-keys-as-escape#demo`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-alternate-key-identity"></a>

## ❌ Including a shifted shortcut identity

A shortcut can have both an ordinary and a shifted identity. The demo taps Control-Shift-I using the US keyboard layout; the report keeps lowercase i as 105 and may also include uppercase I as 73.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The shifted identity may be absent; a redundant US base identity is also accepted.

![Including a shifted shortcut identity on st in an isolated X11 window (test demo)](../media/ec/ec7c2a53cc725e887ce403b0f236d28987e03cc30ea29cf7a5f4bcf88b35f05f.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 1 0 5 ; 6 u` or `ESC [ 1 0 5 : 7 3 ; 6 u` or `ESC [ 1 0 5 : 7 3 : 1 0 5 ; 6 u` or `ESC [ 1 0 5 : : 1 0 5 ; 6 u`; it sent `0x09`
- Test *demo*: expected the terminal to send `ESC [ 1 0 5 ; 6 u` or `ESC [ 1 0 5 : 7 3 ; 6 u` or `ESC [ 1 0 5 : 7 3 : 1 0 5 ; 6 u` or `ESC [ 1 0 5 : : 1 0 5 ; 6 u`; it sent `0x09`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/alternate-key-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/alternate-key-identity` · status verified · tests `kitty-keyboard-protocol/keyboard/alternate-key-identity#scored` ❌, `kitty-keyboard-protocol/keyboard/alternate-key-identity#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T150328Z-9451`, single session with resets between cases, recorded 2026-12-19T15:03:28Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6859dd05d6fea24ca987dc1e7da47a19f0b5a49b9375fc9f23ee5167bc799eb1.
- Exact check for test `kitty-keyboard-protocol/keyboard/alternate-key-identity#scored`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 49 48 53 59 54 117)   (:BYTES 27 91 49 48 53 58 55 51 59 54 117)   (:BYTES 27 91 49 48 53 58 55 51 58 49 48 53 59 54 117)   (:BYTES 27 91 49 48 53 58 58 49 48 53 59 54 117)))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/alternate-key-identity#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 49 48 53 59 54 117)   (:BYTES 27 91 49 48 53 58 55 51 59 54 117)   (:BYTES 27 91 49 48 53 58 55 51 58 49 48 53 59 54 117)   (:BYTES 27 91 49 48 53 58 58 49 48 53 59 54 117)))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-associated-text"></a>

## ❌ Including the typed letter inside a key report

A program can ask for both the key identity and the letter it would type in one report. The demo taps A without Shift; the expected report contains 97 twice, for the key and for lowercase a.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The observed report may spell out the default modifier as 1 between the two semicolons. ESC means the escape byte, and 0x0D means carriage return.

![Including the typed letter inside a key report on st in an isolated X11 window (test demo)](../media/6d/6d530bae6af5e49fe3a8d57181dcf83ca51c18a5d6411e264f2c6e28bfc69703.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 9 7 ; ; 9 7 u` or `ESC [ 9 7 ; 1 ; 9 7 u`; it sent `a`
- Test *demo*: expected the terminal to send `ESC [ 9 7 ; ; 9 7 u` or `ESC [ 9 7 ; 1 ; 9 7 u`; it sent `a`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/associated-text/README.md)

<sub>`kitty-keyboard-protocol/keyboard/associated-text` · status verified · tests `kitty-keyboard-protocol/keyboard/associated-text#scored` ❌, `kitty-keyboard-protocol/keyboard/associated-text#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T150328Z-9451`, single session with resets between cases, recorded 2026-12-19T15:03:28Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6859dd05d6fea24ca987dc1e7da47a19f0b5a49b9375fc9f23ee5167bc799eb1.
- Exact check for test `kitty-keyboard-protocol/keyboard/associated-text#scored`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 57 55 59 59 57 55 117)   (:BYTES 27 91 57 55 59 49 59 57 55 117)))`; input bytes `a (fail) [hex: 61] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/associated-text#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 57 55 59 59 57 55 117)   (:BYTES 27 91 57 55 59 49 59 57 55 117)))`; input bytes `a (fail) [hex: 61] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-base-layout-alternate-key"></a>

## ❌ A shortcut can report its US key position

Changing the active layout changes which letter the key produces. The demo holds Ctrl and taps the US Y position while German is active. The report gives both letters, even though Shift is not held.

**What you should see:** The first byte line shows Kitty's expected report: 122 names lowercase Z and 121 names lowercase Y. The empty slot between the two colons means there is no shifted letter. The second line shows what the terminal actually sent. ESC names the escape byte.

![A shortcut can report its US key position on st in an isolated X11 window (test demo)](../media/a9/a96df65f460c06d10a967e2ec220345bcca99bee6cf98ded781e11bee04c452d.png)

**What went wrong**

- Test *y*: expected the terminal to send `ESC [ 1 2 1 : : 1 2 1 ; 5 u` or `ESC [ 1 2 1 ; 5 u`; it sent `0x19`
- Test *demo*: expected the terminal to send `ESC [ 1 2 2 : : 1 2 1 ; 5 u` or `ESC [ 1 2 2 ; 5 u`; it sent `0x1A`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 1. Stimuli admitted: 1. Stimuli proven delivered: 1. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/base-layout-alternate-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/base-layout-alternate-key` · status verified · tests `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#y` ❌, `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T235038Z-c5e0`, single cold capture, recorded 2026-12-19T23:50:38Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 7618c2bf7c0aa9ae48b2388a8d9c2ab388579edcb7032e8420252f21a07f0e36.
- Exact check for test `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#y`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 49 50 49 58 58 49 50 49 59 53 117)   (:BYTES 27 91 49 50 49 59 53 117)))`; input bytes `0x19 (fail) [hex: 19] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 49 50 50 58 58 49 50 49 59 53 117)   (:BYTES 27 91 49 50 50 59 53 117)))`; input bytes `0x1A (fail) [hex: 1A] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-clear-selected-flags"></a>

## 🚫 Turning off selected keyboard settings

A program can turn off selected keyboard features without disturbing the others. The demo enables all five features, then removes features 1 and 2; the remaining settings add up to 28.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 2 8 u.

*No screenshot was captured for this behaviour in this run.*

![Turning off selected keyboard settings on st in an isolated X11 window (test demo)](../media/80/808219eccd08fcea65ef9d2c39a89f8b800aeb5f6fb46e98cae7845a13f2fd55.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/clear-selected-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/clear-selected-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/clear-selected-flags#scored` 🚫, `kitty-keyboard-protocol/keyboard/clear-selected-flags#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T214936Z-8872`, primary cold run of a paired acquisition, recorded 2026-11-16T21:49:36Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.
- Note from test `kitty-keyboard-protocol/keyboard/clear-selected-flags#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/clear-selected-flags#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-detect-before-da1"></a>

## 🚫 Does the terminal answer the keyboard question first?

Two questions go out together. A terminal that understands the keyboard question should answer it before giving its identity. An identity alone means no keyboard answer was seen within the window.

**What you should see:** The demo shows the two questions in words and the actual reply bytes. Look for a number followed by u before the identity ending in c. Zero is a valid answer.

![Does the terminal answer the keyboard question first? on st in an isolated X11 window (test demo)](../media/7b/7b005d9eae46915cfed2263392987abae98dc786a124863e159c13bb9e3dab0f.png)

**What went wrong**

- Test *scored*: no flags reply within the 100 ms post-DA1 window
- Test *demo*: no flags reply within the 100 ms post-DA1 window

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/detect-before-da1/README.md)

<sub>`kitty-keyboard-protocol/keyboard/detect-before-da1` · status draft · tests `kitty-keyboard-protocol/keyboard/detect-before-da1#scored` 🚫, `kitty-keyboard-protocol/keyboard/detect-before-da1#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T124621Z-6b2d`, single session with resets between cases, recorded 2026-12-19T12:46:21Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 4dc884e66924c636687814a7d485cfd59e75cb586fdafee5760c298e11000f17.
- Note from test `kitty-keyboard-protocol/keyboard/detect-before-da1#scored`: no flags reply within the 100 ms post-DA1 window
- Note from test `kitty-keyboard-protocol/keyboard/detect-before-da1#demo`: no flags reply within the 100 ms post-DA1 window
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords"></a>

## ❌ Distinguishing shortcuts from typed text

Disambiguation gives shortcuts and Escape explicit reports, so programs can distinguish them from characters with the same legacy bytes. Plain text and the default Enter, Tab and Backspace bytes stay unchanged. The demo uses one key tap: Tap Control+Space with disambiguation.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Distinguishing shortcuts from typed text on st in an isolated X11 window (test demo)](../media/39/3968802ccf546a17f8625b4247cc01a4c528d367bb4bab0b7c7e881f3418f6f6.png)

**What went wrong**

- Test *escape*: expected the terminal to send `ESC [ 2 7 u`; it sent `ESC`
- Test *i*: expected the terminal to send `ESC [ 1 0 5 ; 3 u`; it sent `ESC i`
- Test *semicolon*: expected the terminal to send `ESC [ 5 9 ; 5 u`; it sent `;`
- Test *digit-3*: expected the terminal to send `ESC [ 5 1 ; 5 u`; it sent `ESC`
- Test *space*: expected the terminal to send `ESC [ 3 2 ; 5 u`; it sent `0x00`
- Test *demo*: expected the terminal to send `ESC [ 3 2 ; 5 u`; it sent `0x00`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 8. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#escape` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#i` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#semicolon` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#digit-3` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#space` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#enter` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#tab` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#backspace` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T124621Z-6b2d`, single session with resets between cases, recorded 2026-12-19T12:46:21Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 4dc884e66924c636687814a7d485cfd59e75cb586fdafee5760c298e11000f17.
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#escape`: expected `(:INPUT (:BYTES 27 91 50 55 117))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#i`: expected `(:INPUT (:BYTES 27 91 49 48 53 59 51 117))`; input bytes `ESC i (fail) [hex: 1B 69] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#semicolon`: expected `(:INPUT (:BYTES 27 91 53 57 59 53 117))`; input bytes `; (fail) [hex: 3B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#digit-3`: expected `(:INPUT (:BYTES 27 91 53 49 59 53 117))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#space`: expected `(:INPUT (:BYTES 27 91 51 50 59 53 117))`; input bytes `0x00 (fail) [hex: 00] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#demo`: expected `(:INPUT (:BYTES 27 91 51 50 59 53 117))`; input bytes `0x00 (fail) [hex: 00] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-control-i"></a>

## ❌ Telling Control-I apart from Tab

Control-I and Tab usually send the same character. The demo asks to tell them apart, then taps Control-I; the report should identify lowercase i as 105 and Control as 5.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Control-I apart from Tab on st in an isolated X11 window (test demo)](../media/5d/5d376c74f115e6773b15eb498108d9a8e033a0cfd5829e9b85486f1a30e63253.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 1 0 5 ; 5 u`; it sent `0x09`
- Test *demo*: expected the terminal to send `ESC [ 1 0 5 ; 5 u`; it sent `0x09`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-control-i/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-control-i` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-control-i#scored` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-control-i#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T150328Z-9451`, single session with resets between cases, recorded 2026-12-19T15:03:28Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6859dd05d6fea24ca987dc1e7da47a19f0b5a49b9375fc9f23ee5167bc799eb1.
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-control-i#scored`: expected `(:INPUT (:BYTES 27 91 49 48 53 59 53 117))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-control-i#demo`: expected `(:INPUT (:BYTES 27 91 49 48 53 59 53 117))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-escape"></a>

## ❌ Telling Escape apart from the start of a command

An Escape key can otherwise look like the beginning of a terminal command. The demo requests an unmistakable key report and taps Escape; the report should contain 27 instead of sending a lone escape byte.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Escape apart from the start of a command on st in an isolated X11 window (test demo)](../media/e0/e0d1e725d0e9b4ff188736cf8ab165edfe4a57090f29a817a31e1bdeb26d3924.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 2 7 u`; it sent `ESC`
- Test *demo*: expected the terminal to send `ESC [ 2 7 u`; it sent `ESC`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-escape/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-escape` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-escape#scored` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-escape#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T150328Z-9451`, single session with resets between cases, recorded 2026-12-19T15:03:28Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6859dd05d6fea24ca987dc1e7da47a19f0b5a49b9375fc9f23ee5167bc799eb1.
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-escape#scored`: expected `(:INPUT (:BYTES 27 91 50 55 117))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-escape#demo`: expected `(:INPUT (:BYTES 27 91 50 55 117))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-editing-key-release-gated"></a>

## ❌ When Enter, Tab and Backspace report releases

Turning on event reporting alone does not make the editing keys report releases. They need both escape-code reporting for all keys and event reporting to send the extra release bytes. The demo uses one key tap: Tap and release Enter with both options on.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![When Enter, Tab and Backspace report releases on st in an isolated X11 window (test demo)](../media/9c/9ce45a5c18308ff94bc9551f8b6b48d341edffcf337a570cdcf390b6b42e7a5d.png)

**What went wrong**

- Test *enter*: expected the terminal to send `ESC [ 1 3 u`; it sent `0x0D`
- Test *tab*: expected the terminal to send `ESC [ 9 u`; it sent `0x09`
- Test *backspace*: expected the terminal to send `ESC [ 1 2 7 u`; it sent `0x7F`
- Test *demo*: expected the terminal to send `ESC [ 1 3 u + ESC [ 1 3 ; 1 : 3 u` or `ESC [ 1 3 ; 1 : 1 u + ESC [ 1 3 ; 1 : 3 u`; it sent `0x0D`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 3. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/editing-key-release-gated/README.md)

<sub>`kitty-keyboard-protocol/keyboard/editing-key-release-gated` · status verified · tests `kitty-keyboard-protocol/keyboard/editing-key-release-gated#enter` ❌, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#tab` ❌, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#backspace` ❌, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T124621Z-6b2d`, single session with resets between cases, recorded 2026-12-19T12:46:21Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 4dc884e66924c636687814a7d485cfd59e75cb586fdafee5760c298e11000f17.
- Exact check for test `kitty-keyboard-protocol/keyboard/editing-key-release-gated#enter`: expected `(:INPUT (:BYTES 27 91 49 51 117))`; input bytes `0x0D (fail) [hex: 0D] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/editing-key-release-gated#tab`: expected `(:INPUT (:BYTES 27 91 57 117))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/editing-key-release-gated#backspace`: expected `(:INPUT (:BYTES 27 91 49 50 55 117))`; input bytes `0x7F (fail) [hex: 7F] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/editing-key-release-gated#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 49 51 117 27 91 49 51 59 49 58 51 117)   (:BYTES 27 91 49 51 59 49 58 49 117 27 91 49 51 59 49 58 51 117)))`; input bytes `0x0D (fail) [hex: 0D] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-functional-key-codes"></a>

## ❌ Codes for keys that do not type text

With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key. The demo uses one key tap: Tap and release F6.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *f13*: expected the terminal to send `ESC [ 5 7 3 7 6 u`; it sent `ESC [ 1 ; 2 P`
- Test *f14*: expected the terminal to send `ESC [ 5 7 3 7 7 u`; it sent `ESC [ 1 ; 2 Q`
- Test *f15*: expected the terminal to send `ESC [ 5 7 3 7 8 u`; it sent `ESC [ 1 ; 2 R`
- Test *f16*: expected the terminal to send `ESC [ 5 7 3 7 9 u`; it sent `ESC [ 1 ; 2 S`
- Test *f17*: expected the terminal to send `ESC [ 5 7 3 8 0 u`; it sent `ESC [ 1 5 ; 2 ~`
- Test *f18*: expected the terminal to send `ESC [ 5 7 3 8 1 u`; it sent `ESC [ 1 7 ; 2 ~`
- Test *f19*: expected the terminal to send `ESC [ 5 7 3 8 2 u`; it sent `ESC [ 1 8 ; 2 ~`
- Test *f20*: expected the terminal to send `ESC [ 5 7 3 8 3 u`; it sent `ESC [ 1 9 ; 2 ~`
- Test *f21*: expected the terminal to send `ESC [ 5 7 3 8 4 u`; it sent `ESC [ 2 0 ; 2 ~`
- Test *f22*: expected the terminal to send `ESC [ 5 7 3 8 5 u`; it sent `ESC [ 2 1 ; 2 ~`
- Test *f23*: expected the terminal to send `ESC [ 5 7 3 8 6 u`; it sent `ESC [ 2 3 ; 2 ~`
- Test *f24*: expected the terminal to send `ESC [ 5 7 3 8 7 u`; it sent `ESC [ 2 4 ; 2 ~`
- Test *f25*: expected the terminal to send `ESC [ 5 7 3 8 8 u`; it sent `ESC [ 1 ; 5 P`
- Test *f26*: expected the terminal to send `ESC [ 5 7 3 8 9 u`; it sent `ESC [ 1 ; 5 Q`
- Test *f27*: expected the terminal to send `ESC [ 5 7 3 9 0 u`; it sent `ESC [ 1 ; 5 R`
- Test *f28*: expected the terminal to send `ESC [ 5 7 3 9 1 u`; it sent `ESC [ 1 ; 5 S`
- Test *f29*: expected the terminal to send `ESC [ 5 7 3 9 2 u`; it sent `ESC [ 1 5 ; 5 ~`
- Test *f30*: expected the terminal to send `ESC [ 5 7 3 9 3 u`; it sent `ESC [ 1 7 ; 5 ~`
- Test *f31*: expected the terminal to send `ESC [ 5 7 3 9 4 u`; it sent `ESC [ 1 8 ; 5 ~`
- Test *f32*: expected the terminal to send `ESC [ 5 7 3 9 5 u`; it sent `ESC [ 1 9 ; 5 ~`
- Test *f33*: expected the terminal to send `ESC [ 5 7 3 9 6 u`; it sent `ESC [ 2 0 ; 5 ~`
- Test *f34*: expected the terminal to send `ESC [ 5 7 3 9 7 u`; it sent `ESC [ 2 1 ; 5 ~`
- Test *f35*: expected the terminal to send `ESC [ 5 7 3 9 8 u`; it sent `ESC [ 2 3 ; 5 ~`
- Test *media-play-pause*: expected the terminal to send `ESC [ 5 7 4 3 0 u`; it sent nothing

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 65. Stimuli admitted: 24. Stimuli proven delivered: 24. Rows matched: 0.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-codes/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-codes` · status draft · tests `kitty-keyboard-protocol/keyboard/functional-key-codes#f13` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f14` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f15` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f16` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f17` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f18` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f19` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f20` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f21` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f22` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f23` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f24` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f25` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f26` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f27` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f28` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f29` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f30` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f31` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f32` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f33` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f34` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f35` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play-pause` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T235038Z-c5e0`, single cold capture, recorded 2026-12-19T23:50:38Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 7618c2bf7c0aa9ae48b2388a8d9c2ab388579edcb7032e8420252f21a07f0e36.
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f13`: expected `(:INPUT (:BYTES 27 91 53 55 51 55 54 117))`; input bytes `ESC [ 1 ; 2 P (fail) [hex: 1B 5B 31 3B 32 50] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f14`: expected `(:INPUT (:BYTES 27 91 53 55 51 55 55 117))`; input bytes `ESC [ 1 ; 2 Q (fail) [hex: 1B 5B 31 3B 32 51] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f15`: expected `(:INPUT (:BYTES 27 91 53 55 51 55 56 117))`; input bytes `ESC [ 1 ; 2 R (fail) [hex: 1B 5B 31 3B 32 52] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f16`: expected `(:INPUT (:BYTES 27 91 53 55 51 55 57 117))`; input bytes `ESC [ 1 ; 2 S (fail) [hex: 1B 5B 31 3B 32 53] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f17`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 48 117))`; input bytes `ESC [ 1 5 ; 2 ~ (fail) [hex: 1B 5B 31 35 3B 32 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f18`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 49 117))`; input bytes `ESC [ 1 7 ; 2 ~ (fail) [hex: 1B 5B 31 37 3B 32 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f19`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 50 117))`; input bytes `ESC [ 1 8 ; 2 ~ (fail) [hex: 1B 5B 31 38 3B 32 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f20`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 51 117))`; input bytes `ESC [ 1 9 ; 2 ~ (fail) [hex: 1B 5B 31 39 3B 32 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f21`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 52 117))`; input bytes `ESC [ 2 0 ; 2 ~ (fail) [hex: 1B 5B 32 30 3B 32 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f22`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 53 117))`; input bytes `ESC [ 2 1 ; 2 ~ (fail) [hex: 1B 5B 32 31 3B 32 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f23`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 54 117))`; input bytes `ESC [ 2 3 ; 2 ~ (fail) [hex: 1B 5B 32 33 3B 32 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f24`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 55 117))`; input bytes `ESC [ 2 4 ; 2 ~ (fail) [hex: 1B 5B 32 34 3B 32 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f25`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 56 117))`; input bytes `ESC [ 1 ; 5 P (fail) [hex: 1B 5B 31 3B 35 50] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f26`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 57 117))`; input bytes `ESC [ 1 ; 5 Q (fail) [hex: 1B 5B 31 3B 35 51] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f27`: expected `(:INPUT (:BYTES 27 91 53 55 51 57 48 117))`; input bytes `ESC [ 1 ; 5 R (fail) [hex: 1B 5B 31 3B 35 52] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f28`: expected `(:INPUT (:BYTES 27 91 53 55 51 57 49 117))`; input bytes `ESC [ 1 ; 5 S (fail) [hex: 1B 5B 31 3B 35 53] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f29`: expected `(:INPUT (:BYTES 27 91 53 55 51 57 50 117))`; input bytes `ESC [ 1 5 ; 5 ~ (fail) [hex: 1B 5B 31 35 3B 35 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f30`: expected `(:INPUT (:BYTES 27 91 53 55 51 57 51 117))`; input bytes `ESC [ 1 7 ; 5 ~ (fail) [hex: 1B 5B 31 37 3B 35 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f31`: expected `(:INPUT (:BYTES 27 91 53 55 51 57 52 117))`; input bytes `ESC [ 1 8 ; 5 ~ (fail) [hex: 1B 5B 31 38 3B 35 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f32`: expected `(:INPUT (:BYTES 27 91 53 55 51 57 53 117))`; input bytes `ESC [ 1 9 ; 5 ~ (fail) [hex: 1B 5B 31 39 3B 35 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f33`: expected `(:INPUT (:BYTES 27 91 53 55 51 57 54 117))`; input bytes `ESC [ 2 0 ; 5 ~ (fail) [hex: 1B 5B 32 30 3B 35 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f34`: expected `(:INPUT (:BYTES 27 91 53 55 51 57 55 117))`; input bytes `ESC [ 2 1 ; 5 ~ (fail) [hex: 1B 5B 32 31 3B 35 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f35`: expected `(:INPUT (:BYTES 27 91 53 55 51 57 56 117))`; input bytes `ESC [ 2 3 ; 5 ~ (fail) [hex: 1B 5B 32 33 3B 35 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play-pause`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 48 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-functional-key-table"></a>

## ❌ Keeping function-key endings distinct

Not every key report ends in the letter u. The demo taps F3 with unambiguous reporting enabled; its report should contain 13 and end with a tilde.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Keeping function-key endings distinct on st in an isolated X11 window (test demo)](../media/8a/8a9eba13a311bfadbd6f4aa99a17b9a6c06758bdc08343b1821649cf70cf6f79.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 1 3 ~`; it sent `ESC O R`
- Test *demo*: expected the terminal to send `ESC [ 1 3 ~`; it sent `ESC O R`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-table/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-table` · status verified · tests `kitty-keyboard-protocol/keyboard/functional-key-table#scored` ❌, `kitty-keyboard-protocol/keyboard/functional-key-table#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T150328Z-9451`, single session with resets between cases, recorded 2026-12-19T15:03:28Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6859dd05d6fea24ca987dc1e7da47a19f0b5a49b9375fc9f23ee5167bc799eb1.
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-table#scored`: expected `(:INPUT (:BYTES 27 91 49 51 126))`; input bytes `ESC O R (fail) [hex: 1B 4F 52] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-table#demo`: expected `(:INPUT (:BYTES 27 91 49 51 126))`; input bytes `ESC O R (fail) [hex: 1B 4F 52] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-independent-screen-stacks"></a>

## 🚫 Keeping main and alternate screen settings separate

A full-screen program has its own saved keyboard settings, separate from the normal screen. The demo temporarily switches screens and changes both settings, then returns and restores the normal screen setting to 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

*No screenshot was captured for this behaviour in this run.*

![Keeping main and alternate screen settings separate on st in an isolated X11 window (test demo)](../media/84/8432068478958504b1169eb36a484e2b0e2e1e1e9e73a8587aecb2124fe95f7f.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/independent-screen-stacks/README.md)

<sub>`kitty-keyboard-protocol/keyboard/independent-screen-stacks` · status verified · tests `kitty-keyboard-protocol/keyboard/independent-screen-stacks#scored` 🚫, `kitty-keyboard-protocol/keyboard/independent-screen-stacks#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T215027Z-0a9b`, primary cold run of a paired acquisition, recorded 2026-11-16T21:50:27Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.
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

- Run `2026-12-19T235038Z-c5e0`, single cold capture, recorded 2026-12-19T23:50:38Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 7618c2bf7c0aa9ae48b2388a8d9c2ab388579edcb7032e8420252f21a07f0e36.
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-separator`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 54 117))`; input bytes `, (fail) [hex: 2C] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-c0-keys"></a>

## ❌ Traditional Enter, Escape and Tab bytes

Enter, Escape, Backspace, Tab and Space can send a single byte rather than a named key report. The modifier combinations have their own legacy meanings. The demo uses one key tap: Tap Shift+Tab.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional Enter, Escape and Tab bytes on st in an isolated X11 window (test demo)](../media/9d/9d10d77568da091a175865b8b81543226acd5cc400638488a9b2858bed82a4be.png)

**What went wrong**

- Test *enter*: expected the terminal to send `ESC 0x0D`; it sent `0x0D`
- Test *backspace*: expected the terminal to send `0x7F`; it sent `0x08`
- Test *tab*: expected the terminal to send `ESC [ Z`; it sent nothing

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 5. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-c0-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-c0-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-c0-keys#enter` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#escape` ✅, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#backspace` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#tab` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#space` ✅, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T124704Z-6c08`, single session with resets between cases, recorded 2026-12-19T12:47:04Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 4dc884e66924c636687814a7d485cfd59e75cb586fdafee5760c298e11000f17.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#enter`: expected `(:INPUT (:BYTES 27 13))`; input bytes `0x0D (fail) [hex: 0D] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#backspace`: expected `(:INPUT (:BYTES 127))`; input bytes `0x08 (fail) [hex: 08] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#tab`: expected `(:INPUT (:BYTES 27 91 90))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map"></a>

## ❌ Which bytes Control shortcuts send

Control changes selected letters, punctuation and digits into control bytes. Some digits retain their printable byte. The demo uses one key tap: Tap Control+I.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Which bytes Control shortcuts send on st in an isolated X11 window (test demo)](../media/ca/ca4f4a024d13582dcc55a27ff1284803f9bec4e52c407e6549004038255c4895.png)

**What went wrong**

- Test *question-mark*: expected the terminal to send `ESC [ 4 7 ; 6 u`; it sent `?`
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

- Run `2026-12-19T124704Z-6c08`, single session with resets between cases, recorded 2026-12-19T12:47:04Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 4dc884e66924c636687814a7d485cfd59e75cb586fdafee5760c298e11000f17.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#question-mark`: expected `(:INPUT (:BYTES 27 91 52 55 59 54 117))`; input bytes `? (fail) [hex: 3F] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#at-sign`: expected `(:INPUT (:BYTES 27 91 53 48 59 54 117))`; input bytes `0x00 (fail) [hex: 00] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#caret`: expected `(:INPUT (:BYTES 27 91 53 52 59 54 117))`; input bytes `0x1E (fail) [hex: 1E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#underscore`: expected `(:INPUT (:BYTES 27 91 52 53 59 54 117))`; input bytes `0x1F (fail) [hex: 1F] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#tilde`: expected `(:INPUT (:BYTES 27 91 57 54 59 54 117))`; input bytes `0x1E (fail) [hex: 1E] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode"></a>

## ❔ Arrow keys in application mode

Application cursor mode changes the bytes of plain arrow, Home and End keys, but not their modified forms. The demo uses one key tap: Tap Up.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Arrow keys in application mode on st in an isolated X11 window (test demo)](../media/91/91bbf785ee08c2ad5341239af0352eb4d7128e464c4c1d12a2f5e4fd7e0638e9.png)

**Why this could not be scored**

- Test *up*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *down*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *left*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *right*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *home*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *end*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 6. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#up` ❔, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#down` ❔, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#left` ❔, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#right` ❔, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#home` ❔, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#end` ❔, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T124704Z-6c08`, single session with resets between cases, recorded 2026-12-19T12:47:04Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 4dc884e66924c636687814a7d485cfd59e75cb586fdafee5760c298e11000f17.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#up`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#down`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#left`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#right`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#home`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#end`: No pinned terminfo bytes for this key chord
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-enter-exception"></a>

## ✅ Keeping Enter usable with disambiguation

Making ambiguous shortcuts distinct should still let Enter submit a command. The demo taps Enter with that feature enabled; it should send the ordinary carriage-return byte, displayed as 0x0D.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Keeping Enter usable with disambiguation on st in an isolated X11 window (test demo)](../media/5f/5f2dc6b1c13c36fe8ba0e058b946d2ff48ee94602d1848c5645aa17d475a697e.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-enter-exception/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-enter-exception` · status verified · tests `kitty-keyboard-protocol/keyboard/legacy-enter-exception#scored` ✅, `kitty-keyboard-protocol/keyboard/legacy-enter-exception#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T150328Z-9451`, single session with resets between cases, recorded 2026-12-19T15:03:28Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6859dd05d6fea24ca987dc1e7da47a19f0b5a49b9375fc9f23ee5167bc799eb1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys"></a>

## ❌ Arrow keys in normal mode

Without enhanced key reporting, the arrow, Home and End keys send cursor commands. A modifier adds a number to that command. The demo uses one key tap: Tap Up.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Arrow keys in normal mode on st in an isolated X11 window (test demo)](../media/8a/8a2c6a97cae89877a309f2f0bb3704713ef1b5cad72d4544b0b09af0c80bcab3.png)

**What went wrong**

- Test *down*: expected the terminal to send `0x0A`; it sent `ESC [ B`
- Test *left*: expected the terminal to send `0x08`; it sent `ESC [ D`

**Why this could not be scored**

- Test *up*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *right*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *home*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *end*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 6. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#up` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#down` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#left` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#right` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#home` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#end` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T124704Z-6c08`, single session with resets between cases, recorded 2026-12-19T12:47:04Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 4dc884e66924c636687814a7d485cfd59e75cb586fdafee5760c298e11000f17.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#up`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#right`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#home`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#end`: No pinned terminfo bytes for this key chord
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#down`: expected `(:INPUT (:BYTES 10))`; input bytes `ESC [ B (fail) [hex: 1B 5B 42] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#left`: expected `(:INPUT (:BYTES 8))`; input bytes `ESC [ D (fail) [hex: 1B 5B 44] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys"></a>

## ❌ Traditional editing-key reports

Insert, Delete, Page Up, Page Down and Menu identify themselves with a number and a tilde. A modifier adds a second number. The demo uses one key tap: Tap Insert.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional editing-key reports on st in an isolated X11 window (test demo)](../media/dc/dc6beb707f7519a730d78d384f590ec62601467ae84dbb9d486c09fc386c784a.png)

**What went wrong**

- Test *insert*: expected the terminal to send `ESC [ 2 ~`; it sent `ESC [ 4 h`
- Test *delete*: expected the terminal to send `ESC [ 3 ~`; it sent `ESC [ P`
- Test *page-up*: expected the terminal to send `ESC [ 5 ; 3 ~`; it sent `ESC [ 5 ~`
- Test *page-down*: expected the terminal to send `ESC [ 6 ; 3 ~`; it sent `ESC [ 6 ~`
- Test *menu*: expected the terminal to send `ESC [ 1 ; 2 S`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ 2 ~`; it sent `ESC [ 4 h`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 5. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#insert` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#delete` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-up` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-down` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#menu` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T124704Z-6c08`, single session with resets between cases, recorded 2026-12-19T12:47:04Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 4dc884e66924c636687814a7d485cfd59e75cb586fdafee5760c298e11000f17.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#insert`: expected `(:INPUT (:BYTES 27 91 50 126))`; input bytes `ESC [ 4 h (fail) [hex: 1B 5B 34 68] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#delete`: expected `(:INPUT (:BYTES 27 91 51 126))`; input bytes `ESC [ P (fail) [hex: 1B 5B 50] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-up`: expected `(:INPUT (:BYTES 27 91 53 59 51 126))`; input bytes `ESC [ 5 ~ (fail) [hex: 1B 5B 35 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-down`: expected `(:INPUT (:BYTES 27 91 54 59 51 126))`; input bytes `ESC [ 6 ~ (fail) [hex: 1B 5B 36 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#menu`: expected `(:INPUT (:BYTES 27 91 49 59 50 83))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#demo`: expected `(:INPUT (:BYTES 27 91 50 126))`; input bytes `ESC [ 4 h (fail) [hex: 1B 5B 34 68] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12"></a>

## ❌ Traditional function-key reports

The twelve function keys send short legacy reports. Depending on the key, the report ends in a letter or a tilde. The demo uses one key tap: Tap F3.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional function-key reports on st in an isolated X11 window (test demo)](../media/81/81324f6ea9ec1f8871165f7851783ea65fe1dba30eff84bb63542c2ea7f26fae.png)

**What went wrong**

- Test *f1*: expected the terminal to send `ESC [ 1 ; 6 P` or `ESC [ 1 1 ; 6 ~`; it sent nothing
- Test *f2*: expected the terminal to send `ESC [ 1 ; 6 Q` or `ESC [ 1 2 ; 6 ~`; it sent nothing
- Test *f3*: expected the terminal to send `ESC [ 1 ; 6 R`; it sent nothing
- Test *f4*: expected the terminal to send `ESC [ 1 ; 6 S` or `ESC [ 1 4 ; 6 ~`; it sent nothing
- Test *f5*: expected the terminal to send `ESC [ 1 5 ; 6 ~`; it sent nothing
- Test *f6*: expected the terminal to send `ESC [ 1 7 ; 6 ~`; it sent nothing
- Test *f7*: expected the terminal to send `ESC [ 1 8 ; 6 ~`; it sent nothing
- Test *f8*: expected the terminal to send `ESC [ 1 9 ; 6 ~`; it sent nothing
- Test *f9*: expected the terminal to send `ESC [ 2 0 ; 6 ~`; it sent nothing
- Test *f10*: expected the terminal to send `ESC [ 2 1 ; 6 ~`; it sent nothing
- Test *f11*: expected the terminal to send `ESC [ 2 3 ; 6 ~`; it sent nothing
- Test *f12*: expected the terminal to send `ESC [ 2 4 ; 6 ~`; it sent nothing

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 12. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f1` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f2` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f3` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f4` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f5` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f6` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f7` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f8` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f9` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f10` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f11` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f12` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T124747Z-c48f`, single session with resets between cases, recorded 2026-12-19T12:47:47Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 4dc884e66924c636687814a7d485cfd59e75cb586fdafee5760c298e11000f17.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f1`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 49 59 54 80) (:BYTES 27 91 49 49 59 54 126)))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f2`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 49 59 54 81) (:BYTES 27 91 49 50 59 54 126)))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f3`: expected `(:INPUT (:BYTES 27 91 49 59 54 82))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f4`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 49 59 54 83) (:BYTES 27 91 49 52 59 54 126)))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f5`: expected `(:INPUT (:BYTES 27 91 49 53 59 54 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f6`: expected `(:INPUT (:BYTES 27 91 49 55 59 54 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f7`: expected `(:INPUT (:BYTES 27 91 49 56 59 54 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f8`: expected `(:INPUT (:BYTES 27 91 49 57 59 54 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f9`: expected `(:INPUT (:BYTES 27 91 50 48 59 54 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f10`: expected `(:INPUT (:BYTES 27 91 50 49 59 54 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f11`: expected `(:INPUT (:BYTES 27 91 50 51 59 54 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f12`: expected `(:INPUT (:BYTES 27 91 50 52 59 54 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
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

- Run `2026-12-19T235038Z-c5e0`, single cold capture, recorded 2026-12-19T23:50:38Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 7618c2bf7c0aa9ae48b2388a8d9c2ab388579edcb7032e8420252f21a07f0e36.

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix"></a>

## ❌ Traditional shortcuts on printable keys

A modifier can turn a letter, digit or punctuation key into its shifted character, add an escape prefix, or send a control byte. Control and Shift together are checked as a contrast. The demo uses one key tap: Tap Shift+4.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional shortcuts on printable keys on st in an isolated X11 window (test demo)](../media/85/85a17e9989d93739cebffa495a08658b00249d9ee1470401a935c1459474dad7.png)

**What went wrong**

- Test *a*: expected the terminal to send `ESC [ 9 7 ; 6 u`; it sent `0x01`
- Test *b*: expected the terminal to send `ESC [ 9 8 ; 6 u`; it sent `0x02`
- Test *c*: expected the terminal to send `ESC [ 9 9 ; 6 u`; it sent nothing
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
- Test *q*: expected the terminal to send `ESC [ 1 1 3 ; 6 u`; it sent `0x11`
- Test *r*: expected the terminal to send `ESC [ 1 1 4 ; 6 u`; it sent `0x12`
- Test *s*: expected the terminal to send `ESC [ 1 1 5 ; 6 u`; it sent `0x13`
- Test *t*: expected the terminal to send `ESC [ 1 1 6 ; 6 u`; it sent `0x14`
- Test *u*: expected the terminal to send `ESC [ 1 1 7 ; 6 u`; it sent `0x15`
- Test *v*: expected the terminal to send `ESC [ 1 1 8 ; 6 u`; it sent nothing
- Test *w*: expected the terminal to send `ESC [ 1 1 9 ; 6 u`; it sent `0x17`
- Test *x*: expected the terminal to send `ESC [ 1 2 0 ; 6 u`; it sent `0x18`
- Test *y*: expected the terminal to send `ESC [ 1 2 1 ; 6 u`; it sent nothing
- Test *z*: expected the terminal to send `ESC [ 1 2 2 ; 6 u`; it sent `0x1A`
- Test *digit-0*: expected the terminal to send `ESC [ 4 8 ; 6 u`; it sent `)`
- Test *digit-1*: expected the terminal to send `ESC [ 4 9 ; 6 u`; it sent `!`
- Test *digit-2*: expected the terminal to send `ESC [ 5 0 ; 6 u`; it sent `0x00`
- Test *digit-3*: expected the terminal to send `ESC [ 5 1 ; 6 u`; it sent `#`
- Test *digit-4*: expected the terminal to send `ESC [ 5 2 ; 6 u`; it sent `$`
- Test *digit-5*: expected the terminal to send `ESC [ 5 3 ; 6 u`; it sent `%`
- Test *digit-6*: expected the terminal to send `ESC [ 5 4 ; 6 u`; it sent `0x1E`
- Test *digit-7*: expected the terminal to send `ESC [ 5 5 ; 6 u`; it sent `&`
- Test *digit-8*: expected the terminal to send `ESC [ 5 6 ; 6 u`; it sent `*`
- Test *digit-9*: expected the terminal to send `ESC [ 5 7 ; 6 u`; it sent `(`
- Test *grave*: expected the terminal to send `````; it sent `0x00`
- Test *minus*: expected the terminal to send `ESC [ 4 5 ; 6 u`; it sent `0x1F`
- Test *equal*: expected the terminal to send `ESC [ 6 1 ; 6 u`; it sent `+`
- Test *bracket-left*: expected the terminal to send `ESC [ 9 1 ; 6 u`; it sent `ESC`
- Test *bracket-right*: expected the terminal to send `ESC [ 9 3 ; 6 u`; it sent `0x1D`
- Test *backslash*: expected the terminal to send `ESC [ 9 2 ; 6 u`; it sent `0x1C`
- Test *semicolon*: expected the terminal to send `ESC [ 5 9 ; 6 u`; it sent `:`
- Test *apostrophe*: expected the terminal to send `ESC [ 3 9 ; 6 u`; it sent `"`
- Test *comma*: expected the terminal to send `ESC [ 4 4 ; 6 u`; it sent `<`
- Test *period*: expected the terminal to send `ESC [ 4 6 ; 6 u`; it sent `>`
- Test *slash*: expected the terminal to send `ESC [ 4 7 ; 6 u`; it sent `?`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 47. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#a` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#b` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#c` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#d` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#e` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#f` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#g` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#h` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#i` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#j` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#k` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#l` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#m` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#n` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#o` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#p` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#q` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#r` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#s` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#t` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#u` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#v` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#w` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#x` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#y` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#z` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-0` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-1` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-2` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-3` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-4` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-5` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-6` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-7` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-8` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-9` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#grave` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#minus` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#equal` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-left` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-right` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#backslash` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#semicolon` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#apostrophe` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#comma` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#period` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#slash` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T124827Z-70cf`, single session with resets between cases, recorded 2026-12-19T12:48:27Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 4dc884e66924c636687814a7d485cfd59e75cb586fdafee5760c298e11000f17.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#a`: expected `(:INPUT (:BYTES 27 91 57 55 59 54 117))`; input bytes `0x01 (fail) [hex: 01] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#b`: expected `(:INPUT (:BYTES 27 91 57 56 59 54 117))`; input bytes `0x02 (fail) [hex: 02] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#c`: expected `(:INPUT (:BYTES 27 91 57 57 59 54 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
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
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#q`: expected `(:INPUT (:BYTES 27 91 49 49 51 59 54 117))`; input bytes `0x11 (fail) [hex: 11] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#r`: expected `(:INPUT (:BYTES 27 91 49 49 52 59 54 117))`; input bytes `0x12 (fail) [hex: 12] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#s`: expected `(:INPUT (:BYTES 27 91 49 49 53 59 54 117))`; input bytes `0x13 (fail) [hex: 13] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#t`: expected `(:INPUT (:BYTES 27 91 49 49 54 59 54 117))`; input bytes `0x14 (fail) [hex: 14] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#u`: expected `(:INPUT (:BYTES 27 91 49 49 55 59 54 117))`; input bytes `0x15 (fail) [hex: 15] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#v`: expected `(:INPUT (:BYTES 27 91 49 49 56 59 54 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#w`: expected `(:INPUT (:BYTES 27 91 49 49 57 59 54 117))`; input bytes `0x17 (fail) [hex: 17] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#x`: expected `(:INPUT (:BYTES 27 91 49 50 48 59 54 117))`; input bytes `0x18 (fail) [hex: 18] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#y`: expected `(:INPUT (:BYTES 27 91 49 50 49 59 54 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#z`: expected `(:INPUT (:BYTES 27 91 49 50 50 59 54 117))`; input bytes `0x1A (fail) [hex: 1A] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-0`: expected `(:INPUT (:BYTES 27 91 52 56 59 54 117))`; input bytes `) (fail) [hex: 29] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-1`: expected `(:INPUT (:BYTES 27 91 52 57 59 54 117))`; input bytes `! (fail) [hex: 21] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-2`: expected `(:INPUT (:BYTES 27 91 53 48 59 54 117))`; input bytes `0x00 (fail) [hex: 00] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-3`: expected `(:INPUT (:BYTES 27 91 53 49 59 54 117))`; input bytes `# (fail) [hex: 23] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-4`: expected `(:INPUT (:BYTES 27 91 53 50 59 54 117))`; input bytes `$ (fail) [hex: 24] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-5`: expected `(:INPUT (:BYTES 27 91 53 51 59 54 117))`; input bytes `% (fail) [hex: 25] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-6`: expected `(:INPUT (:BYTES 27 91 53 52 59 54 117))`; input bytes `0x1E (fail) [hex: 1E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-7`: expected `(:INPUT (:BYTES 27 91 53 53 59 54 117))`; input bytes `& (fail) [hex: 26] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-8`: expected `(:INPUT (:BYTES 27 91 53 54 59 54 117))`; input bytes `* (fail) [hex: 2A] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-9`: expected `(:INPUT (:BYTES 27 91 53 55 59 54 117))`; input bytes `( (fail) [hex: 28] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#grave`: expected `(:INPUT (:BYTES 96))`; input bytes `0x00 (fail) [hex: 00] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#minus`: expected `(:INPUT (:BYTES 27 91 52 53 59 54 117))`; input bytes `0x1F (fail) [hex: 1F] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#equal`: expected `(:INPUT (:BYTES 27 91 54 49 59 54 117))`; input bytes `+ (fail) [hex: 2B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-left`: expected `(:INPUT (:BYTES 27 91 57 49 59 54 117))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-right`: expected `(:INPUT (:BYTES 27 91 57 51 59 54 117))`; input bytes `0x1D (fail) [hex: 1D] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#backslash`: expected `(:INPUT (:BYTES 27 91 57 50 59 54 117))`; input bytes `0x1C (fail) [hex: 1C] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#semicolon`: expected `(:INPUT (:BYTES 27 91 53 57 59 54 117))`; input bytes `: (fail) [hex: 3A] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#apostrophe`: expected `(:INPUT (:BYTES 27 91 51 57 59 54 117))`; input bytes `" (fail) [hex: 22] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#comma`: expected `(:INPUT (:BYTES 27 91 52 52 59 54 117))`; input bytes `< (fail) [hex: 3C] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#period`: expected `(:INPUT (:BYTES 27 91 52 54 59 54 117))`; input bytes `> (fail) [hex: 3E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#slash`: expected `(:INPUT (:BYTES 27 91 52 55 59 54 117))`; input bytes `? (fail) [hex: 3F] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-lock-modifier-bits"></a>

## ❌ Caps Lock and Num Lock in key reports

An escape-code report can name the active locks. A regular text key can still type ordinary text with a lock on. Turning the locks on and off also tests the lock keys themselves. The demo shows one gesture: Tap A with both locks off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![Caps Lock and Num Lock in key reports on st in an isolated X11 window (test demo)](../media/bd/bd8b52a93984b4c2ff09970a7acb2225a014078c208a1c5ee446a601561f25d7.png)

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

- Run `2026-12-19T124827Z-70cf`, single session with resets between cases, recorded 2026-12-19T12:48:27Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 4dc884e66924c636687814a7d485cfd59e75cb586fdafee5760c298e11000f17.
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

- Run `2026-12-19T235038Z-c5e0`, single cold capture, recorded 2026-12-19T23:50:38Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 7618c2bf7c0aa9ae48b2388a8d9c2ab388579edcb7032e8420252f21a07f0e36.
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 53 59 49 55 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 49 59 49 55 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 54 59 51 51 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 50 59 51 51 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-modifier-mask"></a>

## ❌ Combining Shift and Control in a key report

A key report can identify several held modifier keys together. The demo taps Control-Shift-I; it should identify lowercase i as 105 and the two held modifiers together as 6.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Combining Shift and Control in a key report on st in an isolated X11 window (test demo)](../media/e1/e18fa15f910a1f681d75246b8dd9f955dd47d1083d7bfa1b3a952216198098d0.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 1 0 5 ; 6 u`; it sent `0x09`
- Test *demo*: expected the terminal to send `ESC [ 1 0 5 ; 6 u`; it sent `0x09`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-mask/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-mask` · status verified · tests `kitty-keyboard-protocol/keyboard/modifier-mask#scored` ❌, `kitty-keyboard-protocol/keyboard/modifier-mask#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T150328Z-9451`, single session with resets between cases, recorded 2026-12-19T15:03:28Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6859dd05d6fea24ca987dc1e7da47a19f0b5a49b9375fc9f23ee5167bc799eb1.
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-mask#scored`: expected `(:INPUT (:BYTES 27 91 49 48 53 59 54 117))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-mask#demo`: expected `(:INPUT (:BYTES 27 91 49 48 53 59 54 117))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-multi-pop"></a>

## 🚫 Restoring several saved settings at once

A program can discard several temporary keyboard settings in one operation. The demo saves 1 and then 3, uses 9, and restores two levels at once; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring several saved settings at once on st in an isolated X11 window (test demo)](../media/01/0102774d3683ee1d0da94b332427fb0ed1400cd6acf95fcad028e9a0bb9c64d5.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: the terminal did not answer at all, so it does not support this
- Test *scored*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/multi-pop/README.md)

<sub>`kitty-keyboard-protocol/keyboard/multi-pop` · status verified · tests `kitty-keyboard-protocol/keyboard/multi-pop#demo` 🚫, `kitty-keyboard-protocol/keyboard/multi-pop#scored` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T215013Z-b839`, primary cold run of a paired acquisition, recorded 2026-11-16T21:50:13Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.
- Note from test `kitty-keyboard-protocol/keyboard/multi-pop#demo`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/multi-pop#scored`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-nested-stack"></a>

## 🚫 Restoring nested keyboard settings in order

Programs can save settings inside other temporary settings, like putting one bookmark inside another. The demo saves 1 and then 3, uses 9, and restores 3 followed by 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

*No screenshot was captured for this behaviour in this run.*

![Restoring nested keyboard settings in order on st in an isolated X11 window (test demo)](../media/70/70b356c4d706816bbc06354cda7be3cac69c935d5993225e3e4bcda1089b1f8c.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/nested-stack/README.md)

<sub>`kitty-keyboard-protocol/keyboard/nested-stack` · status verified · tests `kitty-keyboard-protocol/keyboard/nested-stack#scored` 🚫, `kitty-keyboard-protocol/keyboard/nested-stack#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T215118Z-a34a`, primary cold run of a paired acquisition, recorded 2026-11-16T21:51:18Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.
- Note from test `kitty-keyboard-protocol/keyboard/nested-stack#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/nested-stack#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-or-flags"></a>

## 🚫 Adding keyboard settings without clearing others

A program can enable additional keyboard features without losing those already enabled. The demo starts with feature 1 and adds features 2 and 8; the answer should contain their combined value, 11.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 1 u.

![Adding keyboard settings without clearing others on st in an isolated X11 window (test demo)](../media/0c/0c3468bc7ebfe237f1faa28a31c2e00767de0e469bfc6fd2ebba199a0bcfc2c8.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: the terminal did not answer at all, so it does not support this
- Test *scored*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/or-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/or-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/or-flags#demo` 🚫, `kitty-keyboard-protocol/keyboard/or-flags#scored` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T215039Z-c228`, primary cold run of a paired acquisition, recorded 2026-11-16T21:50:39Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.
- Note from test `kitty-keyboard-protocol/keyboard/or-flags#demo`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/or-flags#scored`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-pop-default-one"></a>

## 🚫 Restoring one saved keyboard setting

A program can restore its last saved keyboard settings. The demo saves setting 1, temporarily uses 8, and restores one saved setting without specifying a count; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

*No screenshot was captured for this behaviour in this run.*

![Restoring one saved keyboard setting on st in an isolated X11 window (test demo)](../media/1c/1c616f8fe6bfc3137e1f4d946ecc86a0e7b19ae2512d3858eb34692d194c5771.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/pop-default-one/README.md)

<sub>`kitty-keyboard-protocol/keyboard/pop-default-one` · status verified · tests `kitty-keyboard-protocol/keyboard/pop-default-one#scored` 🚫, `kitty-keyboard-protocol/keyboard/pop-default-one#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T215142Z-8637`, primary cold run of a paired acquisition, recorded 2026-11-16T21:51:42Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.
- Note from test `kitty-keyboard-protocol/keyboard/pop-default-one#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/pop-default-one#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-push-default-zero"></a>

## 🚫 Saving settings with a temporary empty mask

A program can save the current keyboard settings and temporarily turn all extra features off. The demo saves setting 9, checks that the temporary setting is 0, then restores 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Saving settings with a temporary empty mask on st in an isolated X11 window (test demo)](../media/a7/a761354b8d5dc2103c2a9a5487d51a559131010949f8ebe9d63d05e969c5683d.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: the terminal did not answer at all, so it does not support this
- Test *scored*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/push-default-zero/README.md)

<sub>`kitty-keyboard-protocol/keyboard/push-default-zero` · status verified · tests `kitty-keyboard-protocol/keyboard/push-default-zero#demo` 🚫, `kitty-keyboard-protocol/keyboard/push-default-zero#scored` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T215106Z-6c47`, primary cold run of a paired acquisition, recorded 2026-11-16T21:51:06Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.
- Note from test `kitty-keyboard-protocol/keyboard/push-default-zero#demo`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/push-default-zero#scored`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-query-current-flags"></a>

## 🚫 Reading the current keyboard settings

Programs can ask which keyboard features are enabled without changing them. The demo selects setting 9 and asks twice; the final answer should still contain 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

*No screenshot was captured for this behaviour in this run.*

![Reading the current keyboard settings on st in an isolated X11 window (test demo)](../media/1c/1c6d28024b28ea62fe6a48e0961530bab5302ae264e079980f13278eba0dbd6a.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/query-current-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/query-current-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/query-current-flags#scored` 🚫, `kitty-keyboard-protocol/keyboard/query-current-flags#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T215207Z-e6e1`, primary cold run of a paired acquisition, recorded 2026-11-16T21:52:07Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.
- Note from test `kitty-keyboard-protocol/keyboard/query-current-flags#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/query-current-flags#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-release-event"></a>

## ❌ Reporting when Escape is released

A program can ask when a key is released, not just when it is pressed. The demo taps Escape; the expected bytes contain a press report followed by a release report whose event number is 3.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting when Escape is released on st in an isolated X11 window (test demo)](../media/38/3869913a09b0741a70177a623122c84736640ca1f9131793080fbf625ec1c7b9.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 2 7 u + ESC [ 2 7 ; 1 : 3 u` or `ESC [ 2 7 ; 1 : 1 u + ESC [ 2 7 ; 1 : 3 u`; it sent `ESC`
- Test *demo*: expected the terminal to send `ESC [ 2 7 u + ESC [ 2 7 ; 1 : 3 u` or `ESC [ 2 7 ; 1 : 1 u + ESC [ 2 7 ; 1 : 3 u`; it sent `ESC`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/release-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/release-event` · status verified · tests `kitty-keyboard-protocol/keyboard/release-event#scored` ❌, `kitty-keyboard-protocol/keyboard/release-event#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T150328Z-9451`, single session with resets between cases, recorded 2026-12-19T15:03:28Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6859dd05d6fea24ca987dc1e7da47a19f0b5a49b9375fc9f23ee5167bc799eb1.
- Exact check for test `kitty-keyboard-protocol/keyboard/release-event#scored`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 50 55 117 27 91 50 55 59 49 58 51 117)   (:BYTES 27 91 50 55 59 49 58 49 117 27 91 50 55 59 49 58 51 117)))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/release-event#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 50 55 117 27 91 50 55 59 49 58 51 117)   (:BYTES 27 91 50 55 59 49 58 49 117 27 91 50 55 59 49 58 51 117)))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-repeat-event"></a>

## ❌ Distinguishing a repeated key from its first press

Holding Escape sends a first press, then repeats, then a release. With event types enabled a program can tell them apart. The library cross-check encodes explicit events; it does not measure a physical hold.

**What you should see:** The Gesture line says to hold Escape once. The observed bytes start with ESC \[ 27 u (or an explicit first press), followed by one or more reports ending in :2u and a final :3u. The number of repeats can vary. On the repeat-off control there are none.

![Distinguishing a repeated key from its first press on st in an isolated X11 window (test demo)](../media/30/30801fc165b322eaca7d23d5d0287264cc8c4da99d1c077d3e1ecef8025add2a.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 2 7 u + ESC [ 2 7 ; 1 : 3 u` or `ESC [ 2 7 ; 1 : 1 u + ESC [ 2 7 ; 1 : 3 u`; it sent `ESC`
- Test *demo*: expected the terminal to send `ESC [ 2 7 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 3 u` or `ESC [ 2 7 ; 1 : 1 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 3 u`; it sent `ESC ESC ESC ESC ESC ESC ESC ESC ESC ESC ESC`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/repeat-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/repeat-event` · status draft · tests `kitty-keyboard-protocol/keyboard/repeat-event#scored` ❌, `kitty-keyboard-protocol/keyboard/repeat-event#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T112445Z-d731`, single cold capture, recorded 2026-12-19T11:24:45Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment e93eba5c3ae913834ebe1620f9fbd94c66383f29af11679c44b609f287470086.
- Exact check for test `kitty-keyboard-protocol/keyboard/repeat-event#scored`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 50 55 117 27 91 50 55 59 49 58 51 117)   (:BYTES 27 91 50 55 59 49 58 49 117 27 91 50 55 59 49 58 51 117)))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/repeat-event#demo`: expected `(:INPUT  (:ONE-OF   (:BYTES 27 91 50 55 117 27 91 50 55 59 49 58 50 117 27 91 50 55 59 49 58 50    117 27 91 50 55 59 49 58 50 117 27 91 50 55 59 49 58 50 117 27 91 50 55 59    49 58 50 117 27 91 50 55 59 49 58 50 117 27 91 50 55 59 49 58 50 117 27 91    50 55 59 49 58 50 117 27 91 50 55 59 49 58 50 117 27 91 50 55 59 49 58 50    117 27 91 50 55 59 49 58 51 117)   (:BYTES 27 91 50 55 59 49 58 49 117 27 91 50 55 59 49 58 50 117 27 91 50 55    59 49 58 50 117 27 91 50 55 59 49 58 50 117 27 91 50 55 59 49 58 50 117 27    91 50 55 59 49 58 50 117 27 91 50 55 59 49 58 50 117 27 91 50 55 59 49 58 50    117 27 91 50 55 59 49 58 50 117 27 91 50 55 59 49 58 50 117 27 91 50 55 59    49 58 50 117 27 91 50 55 59 49 58 51 117)))`; input bytes `ESC ESC ESC ESC ESC ESC ESC ESC ESC ESC ESC (fail) [hex: 1B 1B 1B 1B 1B 1B 1B 1B 1B 1B 1B] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-replace-flags"></a>

## 🚫 Replacing keyboard settings

A program can replace its keyboard settings instead of adding to them. The demo tries several settings, including turning them all off, and finishes with setting 8; the answer should contain 8.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 8 u.

![Replacing keyboard settings on st in an isolated X11 window (test demo)](../media/65/654304d6aa369fb89c2394b2cca40ebd258bfa41f0a26534f156978cce4f7933.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: the terminal did not answer at all, so it does not support this
- Test *scored*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/replace-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/replace-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/replace-flags#demo` 🚫, `kitty-keyboard-protocol/keyboard/replace-flags#scored` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T215200Z-6dbb`, primary cold run of a paired acquisition, recorded 2026-11-16T21:52:00Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.
- Note from test `kitty-keyboard-protocol/keyboard/replace-flags#demo`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/replace-flags#scored`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-shifted-alternate-key"></a>

## ❌ How Shift changes a shortcut report

Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. Other terminals may omit the uppercase letter. The demo uses one key tap: Tap and release I while holding Ctrl and Shift.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

![How Shift changes a shortcut report on st in an isolated X11 window (test demo)](../media/37/3766b3b961973fa5c5f848f17a09375518e5f2a6c627ef885ef0a3415a687eab.png)

**What went wrong**

- Test *i*: expected the terminal to send `ESC [ 1 0 5 : : 1 0 5 ; 5 u` or `ESC [ 1 0 5 ; 5 u`; it sent `0x09`
- Test *demo*: expected the terminal to send `ESC [ 1 0 5 : 7 3 : 1 0 5 ; 6 u` or `ESC [ 1 0 5 : 7 3 ; 6 u` or `ESC [ 1 0 5 : : 1 0 5 ; 6 u` or `ESC [ 1 0 5 ; 6 u`; it sent `0x09`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 1. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/shifted-alternate-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/shifted-alternate-key` · status verified · tests `kitty-keyboard-protocol/keyboard/shifted-alternate-key#i` ❌, `kitty-keyboard-protocol/keyboard/shifted-alternate-key#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T124827Z-70cf`, single session with resets between cases, recorded 2026-12-19T12:48:27Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 4dc884e66924c636687814a7d485cfd59e75cb586fdafee5760c298e11000f17.
- Exact check for test `kitty-keyboard-protocol/keyboard/shifted-alternate-key#i`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 49 48 53 58 58 49 48 53 59 53 117)   (:BYTES 27 91 49 48 53 59 53 117)))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/shifted-alternate-key#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 49 48 53 58 55 51 58 49 48 53 59 54 117)   (:BYTES 27 91 49 48 53 58 55 51 59 54 117)   (:BYTES 27 91 49 48 53 58 58 49 48 53 59 54 117)   (:BYTES 27 91 49 48 53 59 54 117)))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-stack-underflow"></a>

## 🚫 Resetting settings after popping past saved levels

Restoring more saved keyboard settings than exist should turn all extra features off. The demo saves one level, restores two, and tries once more; both final answers should contain 0.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 0 u.

*No screenshot was captured for this behaviour in this run.*

![Resetting settings after popping past saved levels on st in an isolated X11 window (test demo)](../media/53/53f033eb24dd8555956e9b61ffb654a832e035dec3fd29d7f4e56c48ccc8bb42.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/stack-underflow/README.md)

<sub>`kitty-keyboard-protocol/keyboard/stack-underflow` · status verified · tests `kitty-keyboard-protocol/keyboard/stack-underflow#scored` 🚫, `kitty-keyboard-protocol/keyboard/stack-underflow#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T215256Z-93f5`, primary cold run of a paired acquisition, recorded 2026-11-16T21:52:56Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.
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

- Run `2026-12-19T235038Z-c5e0`, single cold capture, recorded 2026-12-19T23:50:38Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 7618c2bf7c0aa9ae48b2388a8d9c2ab388579edcb7032e8420252f21a07f0e36.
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

- Run `2026-12-19T235038Z-c5e0`: single cold capture · no level limit · 6 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :text :attributes nil :rows 24 :dumps ("c573d73f0c30b96dba7a825b403265d7ffb2aeff68b365e47bd53aba10c8a8f7" "d6b1220615917165143db37782fc203ba60bc2c376d685b5f0be615f2bed0e02"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Run `2026-12-19T150328Z-9451`: single session with resets between cases · no level limit · 9 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :text :attributes nil :rows 24 :dumps ("c573d73f0c30b96dba7a825b403265d7ffb2aeff68b365e47bd53aba10c8a8f7" "d6b1220615917165143db37782fc203ba60bc2c376d685b5f0be615f2bed0e02"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Run `2026-12-19T124827Z-70cf`: single session with resets between cases · no level limit · 3 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :text :attributes nil :rows 24 :dumps ("c573d73f0c30b96dba7a825b403265d7ffb2aeff68b365e47bd53aba10c8a8f7" "d6b1220615917165143db37782fc203ba60bc2c376d685b5f0be615f2bed0e02"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Run `2026-12-19T124747Z-c48f`: single session with resets between cases · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :text :attributes nil :rows 24 :dumps ("c573d73f0c30b96dba7a825b403265d7ffb2aeff68b365e47bd53aba10c8a8f7" "d6b1220615917165143db37782fc203ba60bc2c376d685b5f0be615f2bed0e02"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Run `2026-12-19T124704Z-6c08`: single session with resets between cases · no level limit · 5 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :text :attributes nil :rows 24 :dumps ("c573d73f0c30b96dba7a825b403265d7ffb2aeff68b365e47bd53aba10c8a8f7" "d6b1220615917165143db37782fc203ba60bc2c376d685b5f0be615f2bed0e02"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Run `2026-12-19T124621Z-6b2d`: single session with resets between cases · no level limit · 3 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :text :attributes nil :rows 24 :dumps ("c573d73f0c30b96dba7a825b403265d7ffb2aeff68b365e47bd53aba10c8a8f7" "d6b1220615917165143db37782fc203ba60bc2c376d685b5f0be615f2bed0e02"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Run `2026-12-19T112445Z-d731`: single cold capture · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :text :attributes nil :rows 24 :dumps ("c573d73f0c30b96dba7a825b403265d7ffb2aeff68b365e47bd53aba10c8a8f7" "d6b1220615917165143db37782fc203ba60bc2c376d685b5f0be615f2bed0e02"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Run `2026-11-16T215256Z-93f5`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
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
- Run `2026-11-16T215249Z-ddbc`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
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
- Run `2026-11-16T215207Z-e6e1`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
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
- Run `2026-11-16T215200Z-6dbb`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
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
- Run `2026-11-16T215157Z-fd4d`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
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
- Run `2026-11-16T215142Z-8637`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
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
- Run `2026-11-16T215131Z-153c`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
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
- Run `2026-11-16T215118Z-a34a`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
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
- Run `2026-11-16T215106Z-6c47`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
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
- Run `2026-11-16T215105Z-cda6`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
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
- Run `2026-11-16T215039Z-c228`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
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
- Run `2026-11-16T215035Z-f2e5`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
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
- Run `2026-11-16T215027Z-0a9b`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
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
- Run `2026-11-16T215013Z-b839`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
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
- Run `2026-11-16T215010Z-107e`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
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
- Run `2026-11-16T214944Z-75ba`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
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
- Run `2026-11-16T214936Z-8872`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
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
- Run `2026-11-16T214920Z-e3e4`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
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
- Run `2026-11-16T214916Z-f90a`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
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
- Run `2026-11-16T214855Z-4dca`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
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
