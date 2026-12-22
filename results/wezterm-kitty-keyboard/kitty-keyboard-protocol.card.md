# How WezTerm with the kitty keyboard protocol turned on did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

The same WezTerm program as the default WezTerm subject, on a private display with a fixed font and a fresh configuration, except that its configuration turns on enable\_kitty\_keyboard. WezTerm leaves that protocol off unless asked, so this subject shows what WezTerm does when it is enabled. Results here are never merged with the default WezTerm subject.

The newest results recorded outcomes for 38 behaviours: 17 pass, 21 fail.

<sub>Verification of the rules themselves: 24 verified; 14 draft.</sub>

<sub>ttest scorecard · terminal `wezterm-kitty-keyboard` 0-unstable-2026-11-08 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 38 of the 39 behaviours in [kitty comprehensive keyboard protocol (CSI u progressive enhancement)](../../library/README.md#kitty-keyboard-protocol). The other one has not been run on WezTerm with the kitty keyboard protocol turned on for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Reporting a letter as a key rather than text](#kitty-keyboard-protocol-keyboard-all-keys-as-escape) | Instead of receiving a typed letter, a program can ask to receive the identity of the key. |
| ✅ pass | [Including a shifted shortcut identity](#kitty-keyboard-protocol-keyboard-alternate-key-identity) | A shortcut can have both an ordinary and a shifted identity. |
| ❌ fail | [Including the typed letter inside a key report](#kitty-keyboard-protocol-keyboard-associated-text) | A program can ask for both the key identity and the letter it would type in one report. |
| ✅ pass | [A shortcut can report its US key position](#kitty-keyboard-protocol-keyboard-base-layout-alternate-key) | Changing the active layout changes which letter the key produces. |
| ✅ pass | [Turning off selected keyboard settings](#kitty-keyboard-protocol-keyboard-clear-selected-flags) | A program can turn off selected keyboard features without disturbing the others. |
| ✅ pass | [Does the terminal answer the keyboard question first?](#kitty-keyboard-protocol-keyboard-detect-before-da1) | Two questions go out together. |
| ❌ fail | [Distinguishing shortcuts from typed text](#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords) | Disambiguation gives shortcuts and Escape explicit reports, so programs can distinguish them from characters with the same legacy bytes. |
| ✅ pass | [Telling Control-I apart from Tab](#kitty-keyboard-protocol-keyboard-disambiguated-control-i) | Control-I and Tab usually send the same character. |
| ❌ fail | [Telling Escape apart from the start of a command](#kitty-keyboard-protocol-keyboard-disambiguated-escape) | An Escape key can otherwise look like the beginning of a terminal command. |
| ❌ fail | [When Enter, Tab and Backspace report releases](#kitty-keyboard-protocol-keyboard-editing-key-release-gated) | Turning on event reporting alone does not make the editing keys report releases. |
| ❌ fail | [Codes for keys that do not type text](#kitty-keyboard-protocol-keyboard-functional-key-codes) | With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key. |
| ❌ fail | [Keeping function-key endings distinct](#kitty-keyboard-protocol-keyboard-functional-key-table) | Not every key report ends in the letter u. |
| ✅ pass | [Keeping main and alternate screen settings separate](#kitty-keyboard-protocol-keyboard-independent-screen-stacks) | A full-screen program has its own saved keyboard settings, separate from the normal screen. |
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
| ✅ pass | [Saving settings with a temporary empty mask](#kitty-keyboard-protocol-keyboard-push-default-zero) | A program can save the current keyboard settings and temporarily turn all extra features off. |
| ✅ pass | [Reading the current keyboard settings](#kitty-keyboard-protocol-keyboard-query-current-flags) | Programs can ask which keyboard features are enabled without changing them. |
| ❌ fail | [Reporting when Escape is released](#kitty-keyboard-protocol-keyboard-release-event) | A program can ask when a key is released, not just when it is pressed. |
| ❌ fail | [Distinguishing a repeated key from its first press](#kitty-keyboard-protocol-keyboard-repeat-event) | Holding Escape sends a first press, then repeats, then a release. |
| ✅ pass | [Replacing keyboard settings](#kitty-keyboard-protocol-keyboard-replace-flags) | A program can replace its keyboard settings instead of adding to them. |
| ✅ pass | [How Shift changes a shortcut report](#kitty-keyboard-protocol-keyboard-shifted-alternate-key) | Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. |
| ✅ pass | [Resetting settings after popping past saved levels](#kitty-keyboard-protocol-keyboard-stack-underflow) | Restoring more saved keyboard settings than exist should turn all extra features off. |
| ❌ fail | [Separate bits for Super, Hyper and Meta](#kitty-keyboard-protocol-keyboard-super-hyper-meta-mask) | Super, Hyper and Meta each have their own modifier bit. |

<a id="kitty-keyboard-protocol-keyboard-all-keys-as-escape"></a>

## ❌ Reporting a letter as a key rather than text

Instead of receiving a typed letter, a program can ask to receive the identity of the key. The demo taps the A key without Shift; the expected report contains 97, the number for lowercase a.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting a letter as a key rather than text on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/cc/cc4b1a3959c0df872b30779d59f1771c8b3e65ad30a2c4059298f3002fb14c8d.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *demo*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/all-keys-as-escape/README.md)

<sub>`kitty-keyboard-protocol/keyboard/all-keys-as-escape` · status verified · tests `kitty-keyboard-protocol/keyboard/all-keys-as-escape#scored` ❌, `kitty-keyboard-protocol/keyboard/all-keys-as-escape#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T132015Z-592a`, single session with resets between cases, recorded 2026-12-19T13:20:15Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6121089e0673f648025902867c1f1f59148bd6fee3dcc2c261f7cc3537d5f64.
- Exact check for test `kitty-keyboard-protocol/keyboard/all-keys-as-escape#scored`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/all-keys-as-escape#demo`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-alternate-key-identity"></a>

## ✅ Including a shifted shortcut identity

A shortcut can have both an ordinary and a shifted identity. The demo taps Control-Shift-I using the US keyboard layout; the report keeps lowercase i as 105 and may also include uppercase I as 73.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The shifted identity may be absent; a redundant US base identity is also accepted.

![Including a shifted shortcut identity on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/82/826f783927d84a68cf5f7a5df99487c0a7c0c61f95a89fc5e7a127dceafa7165.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/alternate-key-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/alternate-key-identity` · status verified · tests `kitty-keyboard-protocol/keyboard/alternate-key-identity#scored` ✅, `kitty-keyboard-protocol/keyboard/alternate-key-identity#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T132015Z-592a`, single session with resets between cases, recorded 2026-12-19T13:20:15Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6121089e0673f648025902867c1f1f59148bd6fee3dcc2c261f7cc3537d5f64.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-associated-text"></a>

## ❌ Including the typed letter inside a key report

A program can ask for both the key identity and the letter it would type in one report. The demo taps A without Shift; the expected report contains 97 twice, for the key and for lowercase a.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The observed report may spell out the default modifier as 1 between the two semicolons. ESC means the escape byte, and 0x0D means carriage return.

![Including the typed letter inside a key report on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/75/75f0973ed59b1421e861e32e31144f6fd3b788ce956b99e0f8c67506b65a3d7d.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 9 7 ; ; 9 7 u` or `ESC [ 9 7 ; 1 ; 9 7 u`; it sent `a`
- Test *demo*: expected the terminal to send `ESC [ 9 7 ; ; 9 7 u` or `ESC [ 9 7 ; 1 ; 9 7 u`; it sent `a`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/associated-text/README.md)

<sub>`kitty-keyboard-protocol/keyboard/associated-text` · status verified · tests `kitty-keyboard-protocol/keyboard/associated-text#scored` ❌, `kitty-keyboard-protocol/keyboard/associated-text#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T132015Z-592a`, single session with resets between cases, recorded 2026-12-19T13:20:15Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6121089e0673f648025902867c1f1f59148bd6fee3dcc2c261f7cc3537d5f64.
- Exact check for test `kitty-keyboard-protocol/keyboard/associated-text#scored`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 57 55 59 59 57 55 117)   (:BYTES 27 91 57 55 59 49 59 57 55 117)))`; input bytes `a (fail) [hex: 61] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/associated-text#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 57 55 59 59 57 55 117)   (:BYTES 27 91 57 55 59 49 59 57 55 117)))`; input bytes `a (fail) [hex: 61] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-base-layout-alternate-key"></a>

## ✅ A shortcut can report its US key position

Changing the active layout changes which letter the key produces. The demo holds Ctrl and taps the US Y position while German is active. The report gives both letters, even though Shift is not held.

**What you should see:** The first byte line shows Kitty's expected report: 122 names lowercase Z and 121 names lowercase Y. The empty slot between the two colons means there is no shifted letter. The second line shows what the terminal actually sent. ESC names the escape byte.

![A shortcut can report its US key position on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/05/05696533ce9f6947fa73f0caaff0be356ec9084981b75dff7fa1303fab6b7b59.png)

Rows expected: 1. Stimuli admitted: 3. Stimuli proven delivered: 3. Rows matched: 1.

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/base-layout-alternate-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/base-layout-alternate-key` · status verified · tests `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#y` ✅, `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T145755Z-8554`, primary cold run of a paired acquisition, recorded 2026-11-27T14:57:55Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-clear-selected-flags"></a>

## ✅ Turning off selected keyboard settings

A program can turn off selected keyboard features without disturbing the others. The demo enables all five features, then removes features 1 and 2; the remaining settings add up to 28.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 2 8 u.

![Turning off selected keyboard settings on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/65/65816467ac5016252b1c10de97bcbefd91e9a59d7261da4e21afbc6a2a6eefd5.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/clear-selected-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/clear-selected-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/clear-selected-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/clear-selected-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T132015Z-592a`, single session with resets between cases, recorded 2026-12-19T13:20:15Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6121089e0673f648025902867c1f1f59148bd6fee3dcc2c261f7cc3537d5f64.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-detect-before-da1"></a>

## ✅ Does the terminal answer the keyboard question first?

Two questions go out together. A terminal that understands the keyboard question should answer it before giving its identity. An identity alone means no keyboard answer was seen within the window.

**What you should see:** The demo shows the two questions in words and the actual reply bytes. Look for a number followed by u before the identity ending in c. Zero is a valid answer.

![Does the terminal answer the keyboard question first? on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/36/36e48233814b86d649e080c2c72eda994a1184f0b8a911ae955b0cebcaf16c22.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/detect-before-da1/README.md)

<sub>`kitty-keyboard-protocol/keyboard/detect-before-da1` · status draft · tests `kitty-keyboard-protocol/keyboard/detect-before-da1#scored` ✅, `kitty-keyboard-protocol/keyboard/detect-before-da1#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T132015Z-592a`, single session with resets between cases, recorded 2026-12-19T13:20:15Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6121089e0673f648025902867c1f1f59148bd6fee3dcc2c261f7cc3537d5f64.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords"></a>

## ❌ Distinguishing shortcuts from typed text

Disambiguation gives shortcuts and Escape explicit reports, so programs can distinguish them from characters with the same legacy bytes. Plain text and the default Enter, Tab and Backspace bytes stay unchanged. The demo uses one key tap: Tap Control+Space with disambiguation.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Distinguishing shortcuts from typed text on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/04/0406442e92080a2276f9d740fb168a110d512e4c86e832b04ae96d3a81888839.png)

- Test *escape*: Neither cold run matched the expected response.
- Test *i*: Neither cold run matched the expected response.
- Test *digit-3*: Neither cold run matched the expected response.
- Test *space*: Neither cold run matched the expected response.

**What went wrong**

- Test *escape*: expected the terminal to send `ESC [ 2 7 u`; it sent `ESC [ 2 7 ; 1 u`
- Test *i*: expected the terminal to send `ESC 0x09`; it sent `ESC ESC 0x09`
- Test *digit-3*: expected the terminal to send `ESC ESC`; it sent `ESC ESC ESC`
- Test *space*: expected the terminal to send `0x00`; it sent `ESC [ 3 2 ; 5 u`

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 8. Stimuli admitted: 25. Stimuli proven delivered: 25. Rows matched: 4.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#escape` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#i` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#semicolon` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#digit-3` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#space` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#enter` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#tab` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#backspace` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T110257Z-5724`, primary cold run of a paired acquisition, recorded 2026-11-27T11:02:57Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#escape`: expected `(:INPUT (:BYTES 27 91 50 55 117))`; input bytes `ESC [ 2 7 ; 1 u (fail) [hex: 1B 5B 32 37 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#i`: expected `(:INPUT (:BYTES 27 9))`; input bytes `ESC ESC 0x09 (fail) [hex: 1B 1B 09] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#digit-3`: expected `(:INPUT (:BYTES 27 27))`; input bytes `ESC ESC ESC (fail) [hex: 1B 1B 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#space`: expected `(:INPUT (:BYTES 0))`; input bytes `ESC [ 3 2 ; 5 u (fail) [hex: 1B 5B 33 32 3B 35 75] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-control-i"></a>

## ✅ Telling Control-I apart from Tab

Control-I and Tab usually send the same character. The demo asks to tell them apart, then taps Control-I; the report should identify lowercase i as 105 and Control as 5.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Control-I apart from Tab on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/02/024214468117a0e6ff602307c5342e2171d68e4127aca64361095b078a895b72.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-control-i/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-control-i` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-control-i#scored` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-control-i#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T132015Z-592a`, single session with resets between cases, recorded 2026-12-19T13:20:15Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6121089e0673f648025902867c1f1f59148bd6fee3dcc2c261f7cc3537d5f64.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-escape"></a>

## ❌ Telling Escape apart from the start of a command

An Escape key can otherwise look like the beginning of a terminal command. The demo requests an unmistakable key report and taps Escape; the report should contain 27 instead of sending a lone escape byte.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Escape apart from the start of a command on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/06/06804a610bd139ed025e6f6d8fb0f41bce50d6df0c64d075907bda632b770fa8.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 2 7 u`; it sent `ESC [ 2 7 ; 1 u`
- Test *demo*: expected the terminal to send `ESC [ 2 7 u`; it sent `ESC [ 2 7 ; 1 u`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-escape/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-escape` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-escape#scored` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-escape#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T132015Z-592a`, single session with resets between cases, recorded 2026-12-19T13:20:15Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6121089e0673f648025902867c1f1f59148bd6fee3dcc2c261f7cc3537d5f64.
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-escape#scored`: expected `(:INPUT (:BYTES 27 91 50 55 117))`; input bytes `ESC [ 2 7 ; 1 u (fail) [hex: 1B 5B 32 37 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-escape#demo`: expected `(:INPUT (:BYTES 27 91 50 55 117))`; input bytes `ESC [ 2 7 ; 1 u (fail) [hex: 1B 5B 32 37 3B 31 75] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-editing-key-release-gated"></a>

## ❌ When Enter, Tab and Backspace report releases

Turning on event reporting alone does not make the editing keys report releases. They need both escape-code reporting for all keys and event reporting to send the extra release bytes. The demo uses one key tap: Tap and release Enter with both options on.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

*No screenshot was captured for this behaviour in this run.*

- Test *enter*: Neither cold run matched the expected response.
- Test *tab*: Neither cold run matched the expected response.
- Test *backspace*: Neither cold run matched the expected response.

**What went wrong**

- Test *enter*: expected the terminal to send `0x0D`; it sent `0x0D + ESC [ 1 3 ; 1 : 3 u`
- Test *tab*: expected the terminal to send `0x09`; it sent `0x09 + ESC [ 9 ; 1 : 3 u`
- Test *backspace*: expected the terminal to send `0x7F`; it sent `0x7F + ESC [ 1 2 7 ; 1 : 3 u`

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 3. Stimuli admitted: 3. Stimuli proven delivered: 3. Rows matched: 0.

**Other recorded cases** These cases come from separate runs. They do not contribute to the rule’s score or delivery counts.

| Case | Result | Capture | Target | Run |
|---|---|---|---|---|
| `demo` | ❌ fail | Two launches | kitty-keyboard-protocol | `2026-11-27T110630Z-a82a` |

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/editing-key-release-gated/README.md)

<sub>`kitty-keyboard-protocol/keyboard/editing-key-release-gated` · status verified · tests `kitty-keyboard-protocol/keyboard/editing-key-release-gated#enter` ❌, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#tab` ❌, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#backspace` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T110257Z-5724`, primary cold run of a paired acquisition, recorded 2026-11-27T11:02:57Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Exact check for test `kitty-keyboard-protocol/keyboard/editing-key-release-gated#enter`: expected `(:INPUT (:BYTES 13))`; input bytes `0x0D + ESC [ 1 3 ; 1 : 3 u (fail) [hex: 0D 1B 5B 31 33 3B 31 3A 33 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/editing-key-release-gated#tab`: expected `(:INPUT (:BYTES 9))`; input bytes `0x09 + ESC [ 9 ; 1 : 3 u (fail) [hex: 09 1B 5B 39 3B 31 3A 33 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/editing-key-release-gated#backspace`: expected `(:INPUT (:BYTES 127))`; input bytes `0x7F + ESC [ 1 2 7 ; 1 : 3 u (fail) [hex: 7F 1B 5B 31 32 37 3B 31 3A 33 75] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-functional-key-codes"></a>

## ❌ Codes for keys that do not type text

With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key. The demo uses one key tap: Tap and release F6.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *f13*: expected the terminal to send `ESC [ 5 7 3 7 6 u`; it sent `ESC [ 5 7 3 7 6 ; 1 u`
- Test *f14*: expected the terminal to send `ESC [ 5 7 3 7 7 u`; it sent `ESC [ 5 7 3 7 7 ; 1 u`
- Test *f15*: expected the terminal to send `ESC [ 5 7 3 7 8 u`; it sent `ESC [ 5 7 3 7 8 ; 1 u`
- Test *f16*: expected the terminal to send `ESC [ 5 7 3 7 9 u`; it sent `ESC [ 5 7 3 7 9 ; 1 u`
- Test *f17*: expected the terminal to send `ESC [ 5 7 3 8 0 u`; it sent `ESC [ 5 7 3 8 0 ; 1 u`
- Test *f18*: expected the terminal to send `ESC [ 5 7 3 8 1 u`; it sent `ESC [ 5 7 3 8 1 ; 1 u`
- Test *f19*: expected the terminal to send `ESC [ 5 7 3 8 2 u`; it sent `ESC [ 5 7 3 8 2 ; 1 u`
- Test *f20*: expected the terminal to send `ESC [ 5 7 3 8 3 u`; it sent `ESC [ 5 7 3 8 3 ; 1 u`
- Test *f21*: expected the terminal to send `ESC [ 5 7 3 8 4 u`; it sent `ESC [ 5 7 3 8 4 ; 1 u`
- Test *f22*: expected the terminal to send `ESC [ 5 7 3 8 5 u`; it sent `ESC [ 5 7 3 8 5 ; 1 u`
- Test *f23*: expected the terminal to send `ESC [ 5 7 3 8 6 u`; it sent `ESC [ 5 7 3 8 6 ; 1 u`
- Test *f24*: expected the terminal to send `ESC [ 5 7 3 8 7 u`; it sent `ESC [ 5 7 3 8 7 ; 1 u`
- Test *f25*: expected the terminal to send `ESC [ 5 7 3 8 8 u`; it sent nothing
- Test *f26*: expected the terminal to send `ESC [ 5 7 3 8 9 u`; it sent nothing
- Test *f27*: expected the terminal to send `ESC [ 5 7 3 9 0 u`; it sent nothing
- Test *f28*: expected the terminal to send `ESC [ 5 7 3 9 1 u`; it sent nothing
- Test *f29*: expected the terminal to send `ESC [ 5 7 3 9 2 u`; it sent nothing
- Test *f30*: expected the terminal to send `ESC [ 5 7 3 9 3 u`; it sent nothing
- Test *f31*: expected the terminal to send `ESC [ 5 7 3 9 4 u`; it sent nothing
- Test *f32*: expected the terminal to send `ESC [ 5 7 3 9 5 u`; it sent nothing
- Test *f33*: expected the terminal to send `ESC [ 5 7 3 9 6 u`; it sent nothing
- Test *f34*: expected the terminal to send `ESC [ 5 7 3 9 7 u`; it sent nothing
- Test *f35*: expected the terminal to send `ESC [ 5 7 3 9 8 u`; it sent nothing
- Test *media-play-pause*: expected the terminal to send `ESC [ 5 7 4 3 0 u`; it sent nothing

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 65. Stimuli admitted: 24. Stimuli proven delivered: 24. Rows matched: 0.

**Other recorded cases** These cases come from separate runs. They do not contribute to the rule’s score or delivery counts.

| Case | Result | Capture | Target | Run |
|---|---|---|---|---|
| `escape` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T145755Z-8554` |
| `enter` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T145755Z-8554` |
| `tab` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T145755Z-8554` |
| `backspace` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T145755Z-8554` |
| `insert` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T145755Z-8554` |
| `delete` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T145755Z-8554` |
| `page-up` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T145755Z-8554` |
| `page-down` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T145755Z-8554` |
| `up` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T145755Z-8554` |
| `down` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T145755Z-8554` |
| `right` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150026Z-91c3` |
| `left` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150026Z-91c3` |
| `home` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150026Z-91c3` |
| `end` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150026Z-91c3` |
| `print-screen` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150026Z-91c3` |
| `pause` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150026Z-91c3` |
| `menu` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150026Z-91c3` |
| `f1` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150026Z-91c3` |
| `f2` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150026Z-91c3` |
| `f3` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150026Z-91c3` |
| `f4` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150026Z-91c3` |
| `f5` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150026Z-91c3` |
| `f6` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150256Z-158d` |
| `f7` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150256Z-158d` |
| `f8` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150256Z-158d` |
| `f9` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150256Z-158d` |
| `f10` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150256Z-158d` |
| `f11` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150256Z-158d` |
| `f12` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150256Z-158d` |
| `media-play` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150256Z-158d` |
| `media-pause` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150256Z-158d` |
| `media-reverse` | Input unconfirmed | Shared session | kitty-keyboard-protocol | `2026-12-19T132015Z-592a` |
| `media-stop` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150256Z-158d` |
| `media-fast-forward` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150256Z-158d` |
| `media-rewind` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150256Z-158d` |
| `media-track-next` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150526Z-18f9` |
| `media-track-previous` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150526Z-18f9` |
| `media-record` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150526Z-18f9` |
| `lower-volume` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150526Z-18f9` |
| `raise-volume` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150526Z-18f9` |
| `mute-volume` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T150526Z-18f9` |
| `demo` | ❌ fail | Two launches | kitty-keyboard-protocol | `2026-11-27T150526Z-18f9` |

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-codes/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-codes` · status draft · tests `kitty-keyboard-protocol/keyboard/functional-key-codes#f13` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f14` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f15` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f16` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f17` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f18` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f19` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f20` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f21` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f22` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f23` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f24` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f25` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f26` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f27` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f28` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f29` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f30` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f31` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f32` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f33` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f34` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f35` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play-pause` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T082727Z-a6d4`, primary cold run of a paired acquisition, recorded 2026-12-20T08:27:27Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 02257b5226e03667d3e9e8e5d1ab69f0d2e4c196acd06b7fa72a954288f37e58.
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f13`: expected `(:INPUT (:BYTES 27 91 53 55 51 55 54 117))`; input bytes `ESC [ 5 7 3 7 6 ; 1 u (fail) [hex: 1B 5B 35 37 33 37 36 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f14`: expected `(:INPUT (:BYTES 27 91 53 55 51 55 55 117))`; input bytes `ESC [ 5 7 3 7 7 ; 1 u (fail) [hex: 1B 5B 35 37 33 37 37 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f15`: expected `(:INPUT (:BYTES 27 91 53 55 51 55 56 117))`; input bytes `ESC [ 5 7 3 7 8 ; 1 u (fail) [hex: 1B 5B 35 37 33 37 38 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f16`: expected `(:INPUT (:BYTES 27 91 53 55 51 55 57 117))`; input bytes `ESC [ 5 7 3 7 9 ; 1 u (fail) [hex: 1B 5B 35 37 33 37 39 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f17`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 48 117))`; input bytes `ESC [ 5 7 3 8 0 ; 1 u (fail) [hex: 1B 5B 35 37 33 38 30 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f18`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 49 117))`; input bytes `ESC [ 5 7 3 8 1 ; 1 u (fail) [hex: 1B 5B 35 37 33 38 31 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f19`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 50 117))`; input bytes `ESC [ 5 7 3 8 2 ; 1 u (fail) [hex: 1B 5B 35 37 33 38 32 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f20`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 51 117))`; input bytes `ESC [ 5 7 3 8 3 ; 1 u (fail) [hex: 1B 5B 35 37 33 38 33 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f21`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 52 117))`; input bytes `ESC [ 5 7 3 8 4 ; 1 u (fail) [hex: 1B 5B 35 37 33 38 34 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f22`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 53 117))`; input bytes `ESC [ 5 7 3 8 5 ; 1 u (fail) [hex: 1B 5B 35 37 33 38 35 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f23`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 54 117))`; input bytes `ESC [ 5 7 3 8 6 ; 1 u (fail) [hex: 1B 5B 35 37 33 38 36 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f24`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 55 117))`; input bytes `ESC [ 5 7 3 8 7 ; 1 u (fail) [hex: 1B 5B 35 37 33 38 37 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f25`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 56 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f26`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 57 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f27`: expected `(:INPUT (:BYTES 27 91 53 55 51 57 48 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f28`: expected `(:INPUT (:BYTES 27 91 53 55 51 57 49 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f29`: expected `(:INPUT (:BYTES 27 91 53 55 51 57 50 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f30`: expected `(:INPUT (:BYTES 27 91 53 55 51 57 51 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f31`: expected `(:INPUT (:BYTES 27 91 53 55 51 57 52 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f32`: expected `(:INPUT (:BYTES 27 91 53 55 51 57 53 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f33`: expected `(:INPUT (:BYTES 27 91 53 55 51 57 54 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f34`: expected `(:INPUT (:BYTES 27 91 53 55 51 57 55 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f35`: expected `(:INPUT (:BYTES 27 91 53 55 51 57 56 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play-pause`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 48 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-functional-key-table"></a>

## ❌ Keeping function-key endings distinct

Not every key report ends in the letter u. The demo taps F3 with unambiguous reporting enabled; its report should contain 13 and end with a tilde.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Keeping function-key endings distinct on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/93/93f46564b6491cd420a99a4fabefc21051b0e470378d703ac7b128e81a850521.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 1 3 ~`; it sent `ESC [ 1 3 ; 1 ~`
- Test *demo*: expected the terminal to send `ESC [ 1 3 ~`; it sent `ESC [ 1 3 ; 1 ~`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-table/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-table` · status verified · tests `kitty-keyboard-protocol/keyboard/functional-key-table#scored` ❌, `kitty-keyboard-protocol/keyboard/functional-key-table#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T132015Z-592a`, single session with resets between cases, recorded 2026-12-19T13:20:15Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6121089e0673f648025902867c1f1f59148bd6fee3dcc2c261f7cc3537d5f64.
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-table#scored`: expected `(:INPUT (:BYTES 27 91 49 51 126))`; input bytes `ESC [ 1 3 ; 1 ~ (fail) [hex: 1B 5B 31 33 3B 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-table#demo`: expected `(:INPUT (:BYTES 27 91 49 51 126))`; input bytes `ESC [ 1 3 ; 1 ~ (fail) [hex: 1B 5B 31 33 3B 31 7E] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-independent-screen-stacks"></a>

## ✅ Keeping main and alternate screen settings separate

A full-screen program has its own saved keyboard settings, separate from the normal screen. The demo temporarily switches screens and changes both settings, then returns and restores the normal screen setting to 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Keeping main and alternate screen settings separate on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/8c/8cedf873b58e5a4c1d05aaf2574c262da3117c280067bc1c9b4fec364f2f3e23.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/independent-screen-stacks/README.md)

<sub>`kitty-keyboard-protocol/keyboard/independent-screen-stacks` · status verified · tests `kitty-keyboard-protocol/keyboard/independent-screen-stacks#scored` ✅, `kitty-keyboard-protocol/keyboard/independent-screen-stacks#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T132015Z-592a`, single session with resets between cases, recorded 2026-12-19T13:20:15Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6121089e0673f648025902867c1f1f59148bd6fee3dcc2c261f7cc3537d5f64.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-keypad-distinct-identity"></a>

## ❌ The number pad can report its own keys

The same number-pad key can type a number or act as navigation. Reporting every key as an escape code keeps the keypad identity distinct at either Num Lock setting. The demo shows one gesture: Tap keypad 1 with Num Lock off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![The number pad can report its own keys on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/60/605bdc15150aff1b1633317b5c2aaf70466fe843749f311bf6c8f3733ea87f7a.png)

**What went wrong**

- Test *kp-0*: expected the terminal to send `ESC [ 2 ~`; it sent `ESC [ 5 7 4 2 5 ; 1 u`
- Test *kp-1*: expected the terminal to send `ESC [ F` or `ESC [ 8 ~`; it sent `ESC [ 5 7 4 2 4 ; 1 u`
- Test *kp-2*: expected the terminal to send `ESC [ B`; it sent `ESC [ 5 7 4 2 0 ; 1 u`
- Test *kp-3*: expected the terminal to send `ESC [ 6 ~`; it sent `ESC [ 5 7 4 2 2 ; 1 u`
- Test *kp-4*: expected the terminal to send `ESC [ D`; it sent `ESC [ 5 7 4 1 7 ; 1 u`
- Test *kp-6*: expected the terminal to send `ESC [ C`; it sent `ESC [ 5 7 4 1 8 ; 1 u`
- Test *kp-7*: expected the terminal to send `ESC [ H` or `ESC [ 7 ~`; it sent `ESC [ 5 7 4 2 3 ; 1 u`
- Test *kp-8*: expected the terminal to send `ESC [ A`; it sent `ESC [ 5 7 4 1 9 ; 1 u`
- Test *kp-9*: expected the terminal to send `ESC [ 5 ~`; it sent `ESC [ 5 7 4 2 1 ; 1 u`
- Test *kp-decimal*: expected the terminal to send `ESC [ 3 ~`; it sent `0x08`
- Test *kp-divide*: expected the terminal to send `ESC [ 5 7 4 1 0 u`; it sent `ESC [ 5 7 4 1 0 ; 1 u`
- Test *kp-multiply*: expected the terminal to send `ESC [ 5 7 4 1 1 u`; it sent `ESC [ 5 7 4 1 1 ; 1 u`
- Test *kp-subtract*: expected the terminal to send `ESC [ 5 7 4 1 2 u`; it sent `ESC [ 5 7 4 1 2 ; 1 u`
- Test *kp-add*: expected the terminal to send `ESC [ 5 7 4 1 3 u`; it sent `ESC [ 5 7 4 1 3 ; 1 u`
- Test *kp-enter*: expected the terminal to send `ESC [ 5 7 4 1 4 u`; it sent `0x0D`
- Test *kp-equal*: expected the terminal to send `ESC [ 5 7 4 1 5 u`; it sent `=`
- Test *kp-separator*: expected the terminal to send `ESC [ 5 7 4 1 6 u`; it sent `,`
- Test *demo*: expected the terminal to send `ESC [ 5 7 4 2 4 u`; it sent `ESC [ 5 7 4 2 4 ; 1 u`

**Why this could not be scored**

- Test *kp-5*: The first key matched its input sequence. The recording stopped there because the original check had no normal-mode reference.

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 18. Stimuli admitted: 44. Stimuli proven delivered: 44. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/keypad-distinct-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/keypad-distinct-identity` · status draft · tests `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-0` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-1` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-2` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-3` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-4` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-5` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-6` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-7` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-8` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-9` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-decimal` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-divide` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-multiply` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-subtract` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-add` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-enter` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-equal` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-separator` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T111055Z-884d`, primary cold run of a paired acquisition, recorded 2026-12-21T11:10:55Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 862252080b29441936d287d3bbd4ca445e6a9ae785545760a2945a8e3ff6a288.
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-1`: The first key did not match the input bytes from the terminal’s pinned terminfo entry.
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-2`: The first key did not match the input bytes from the terminal’s pinned terminfo entry.
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-4`: The first key did not match the input bytes from the terminal’s pinned terminfo entry.
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-5`: The first key matched its input sequence. The recording stopped there because the original check had no normal-mode reference.
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-0`: expected `(:INPUT (:BYTES 27 91 50 126))`; input bytes `ESC [ 5 7 4 2 5 ; 1 u (fail) [hex: 1B 5B 35 37 34 32 35 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-1`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 70) (:BYTES 27 91 56 126)))`; input bytes `ESC [ 5 7 4 2 4 ; 1 u (fail) [hex: 1B 5B 35 37 34 32 34 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-2`: expected `(:INPUT (:BYTES 27 91 66))`; input bytes `ESC [ 5 7 4 2 0 ; 1 u (fail) [hex: 1B 5B 35 37 34 32 30 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-3`: expected `(:INPUT (:BYTES 27 91 54 126))`; input bytes `ESC [ 5 7 4 2 2 ; 1 u (fail) [hex: 1B 5B 35 37 34 32 32 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-4`: expected `(:INPUT (:BYTES 27 91 68))`; input bytes `ESC [ 5 7 4 1 7 ; 1 u (fail) [hex: 1B 5B 35 37 34 31 37 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-6`: expected `(:INPUT (:BYTES 27 91 67))`; input bytes `ESC [ 5 7 4 1 8 ; 1 u (fail) [hex: 1B 5B 35 37 34 31 38 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-7`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 72) (:BYTES 27 91 55 126)))`; input bytes `ESC [ 5 7 4 2 3 ; 1 u (fail) [hex: 1B 5B 35 37 34 32 33 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-8`: expected `(:INPUT (:BYTES 27 91 65))`; input bytes `ESC [ 5 7 4 1 9 ; 1 u (fail) [hex: 1B 5B 35 37 34 31 39 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-9`: expected `(:INPUT (:BYTES 27 91 53 126))`; input bytes `ESC [ 5 7 4 2 1 ; 1 u (fail) [hex: 1B 5B 35 37 34 32 31 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-decimal`: expected `(:INPUT (:BYTES 27 91 51 126))`; input bytes `0x08 (fail) [hex: 08] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-divide`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 48 117))`; input bytes `ESC [ 5 7 4 1 0 ; 1 u (fail) [hex: 1B 5B 35 37 34 31 30 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-multiply`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 49 117))`; input bytes `ESC [ 5 7 4 1 1 ; 1 u (fail) [hex: 1B 5B 35 37 34 31 31 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-subtract`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 50 117))`; input bytes `ESC [ 5 7 4 1 2 ; 1 u (fail) [hex: 1B 5B 35 37 34 31 32 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-add`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 51 117))`; input bytes `ESC [ 5 7 4 1 3 ; 1 u (fail) [hex: 1B 5B 35 37 34 31 33 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-enter`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 52 117))`; input bytes `0x0D (fail) [hex: 0D] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-equal`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 53 117))`; input bytes `= (fail) [hex: 3D] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-separator`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 54 117))`; input bytes `, (fail) [hex: 2C] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#demo`: expected `(:INPUT (:BYTES 27 91 53 55 52 50 52 117))`; input bytes `ESC [ 5 7 4 2 4 ; 1 u (fail) [hex: 1B 5B 35 37 34 32 34 3B 31 75] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-c0-keys"></a>

## ❌ Traditional Enter, Escape and Tab bytes

Enter, Escape, Backspace, Tab and Space can send a single byte rather than a named key report. The modifier combinations have their own legacy meanings. The demo uses one key tap: Tap Shift+Tab.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional Enter, Escape and Tab bytes on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/de/de9b84a622b32d3bf08c81c2a4f522d43f0aaf6a04a831e352c54995037caf9c.png)

- Test *enter*: Neither cold run matched the expected response.
- Test *escape*: Neither cold run matched the expected response.
- Test *backspace*: Neither cold run matched the expected response.
- Test *tab*: Neither cold run matched the expected response.
- Test *space*: Neither cold run matched the expected response.
- Test *demo*: Neither cold run matched the expected response.

**What went wrong**

- Test *enter*: expected the terminal to send `0x0D`; it sent `ESC [ 1 3 ; 5 u`
- Test *escape*: expected the terminal to send `ESC`; it sent `ESC [ 2 7 ; 5 u`
- Test *backspace*: expected the terminal to send `0x08`; it sent `ESC [ 1 2 7 ; 5 u`
- Test *tab*: expected the terminal to send `0x09`; it sent nothing
- Test *space*: expected the terminal to send `0x00`; it sent `ESC [ 3 2 ; 5 u`
- Test *demo*: expected the terminal to send `ESC [ Z`; it sent `ESC [ 9 ; 2 u`

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 5. Stimuli admitted: 10. Stimuli proven delivered: 10. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-c0-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-c0-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-c0-keys#enter` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#escape` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#backspace` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#tab` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#space` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T110630Z-a82a`, primary cold run of a paired acquisition, recorded 2026-11-27T11:06:30Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#enter`: expected `(:INPUT (:BYTES 13))`; input bytes `ESC [ 1 3 ; 5 u (fail) [hex: 1B 5B 31 33 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#escape`: expected `(:INPUT (:BYTES 27))`; input bytes `ESC [ 2 7 ; 5 u (fail) [hex: 1B 5B 32 37 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#backspace`: expected `(:INPUT (:BYTES 8))`; input bytes `ESC [ 1 2 7 ; 5 u (fail) [hex: 1B 5B 31 32 37 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#tab`: expected `(:INPUT (:BYTES 9))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#space`: expected `(:INPUT (:BYTES 0))`; input bytes `ESC [ 3 2 ; 5 u (fail) [hex: 1B 5B 33 32 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#demo`: expected `(:INPUT (:BYTES 27 91 90))`; input bytes `ESC [ 9 ; 2 u (fail) [hex: 1B 5B 39 3B 32 75] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map"></a>

## ❌ Which bytes Control shortcuts send

Control changes selected letters, punctuation and digits into control bytes. Some digits retain their printable byte. The demo uses one key tap: Tap Control+I.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

*No screenshot was captured for this behaviour in this run.*

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *digit-0*: expected the terminal to send `0`; it sent nothing
- Test *question-mark*: expected the terminal to send `ESC [ 4 7 ; 6 u`; it sent `0x7F`
- Test *at-sign*: expected the terminal to send `ESC [ 5 0 ; 6 u`; it sent nothing
- Test *caret*: expected the terminal to send `ESC [ 5 4 ; 6 u`; it sent nothing
- Test *underscore*: expected the terminal to send `ESC [ 4 5 ; 6 u`; it sent nothing
- Test *tilde*: expected the terminal to send `ESC [ 9 6 ; 6 u`; it sent `0x1E`
- Test *space*: expected the terminal to send `0x00`; it sent `ESC [ 3 2 ; 5 u`

Rows expected: 46. Stimuli admitted: 46. Stimuli proven delivered: 46. Rows matched: 39.

**Other recorded cases** These cases come from separate runs. They do not contribute to the rule’s score or delivery counts.

| Case | Result | Capture | Target | Run |
|---|---|---|---|---|
| `demo` | ✅ pass | Two launches | kitty-keyboard-protocol | `2026-11-27T112036Z-ae19` |

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#slash` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-0` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-1` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-2` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-3` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-4` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-5` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-6` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-7` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-8` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-9` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#bracket-left` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#backslash` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#bracket-right` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#question-mark` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#at-sign` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#caret` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#underscore` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#tilde` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#a` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#b` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#c` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#d` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#e` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#f` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#g` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#h` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#i` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#j` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#k` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#l` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#m` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#n` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#o` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#p` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#q` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#r` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#s` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#t` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#u` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#v` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#w` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#x` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#y` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#z` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#space` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T082727Z-a6d4`, primary cold run of a paired acquisition, recorded 2026-12-20T08:27:27Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 02257b5226e03667d3e9e8e5d1ab69f0d2e4c196acd06b7fa72a954288f37e58.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-0`: expected `(:INPUT (:BYTES 48))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#question-mark`: expected `(:INPUT (:BYTES 27 91 52 55 59 54 117))`; input bytes `0x7F (fail) [hex: 7F] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#at-sign`: expected `(:INPUT (:BYTES 27 91 53 48 59 54 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#caret`: expected `(:INPUT (:BYTES 27 91 53 52 59 54 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#underscore`: expected `(:INPUT (:BYTES 27 91 52 53 59 54 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#tilde`: expected `(:INPUT (:BYTES 27 91 57 54 59 54 117))`; input bytes `0x1E (fail) [hex: 1E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#space`: expected `(:INPUT (:BYTES 0))`; input bytes `ESC [ 3 2 ; 5 u (fail) [hex: 1B 5B 33 32 3B 35 75] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode"></a>

## ❌ Arrow keys in application mode

Application cursor mode changes the bytes of plain arrow, Home and End keys, but not their modified forms. The demo uses one key tap: Tap Up.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

*No screenshot was captured for this behaviour in this run.*

- Test *up*: Neither cold run matched the expected response.
- Test *down*: Neither cold run matched the expected response.
- Test *left*: Neither cold run matched the expected response.
- Test *right*: Neither cold run matched the expected response.
- Test *home*: Neither cold run matched the expected response.
- Test *end*: Neither cold run matched the expected response.

**What went wrong**

- Test *up*: expected the terminal to send `ESC O A`; it sent `ESC [ 1 ; 1 A`
- Test *down*: expected the terminal to send `ESC O B`; it sent `ESC [ 1 ; 1 B`
- Test *left*: expected the terminal to send `ESC O D`; it sent `ESC [ 1 ; 1 D`
- Test *right*: expected the terminal to send `ESC O C`; it sent `ESC [ 1 ; 1 C`
- Test *home*: expected the terminal to send `ESC O H` or `ESC [ 7 ~`; it sent `ESC [ 1 ; 1 H`
- Test *end*: expected the terminal to send `ESC O F` or `ESC [ 8 ~`; it sent `ESC [ 1 ; 1 F`

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 6. Stimuli admitted: 6. Stimuli proven delivered: 6. Rows matched: 0.

**Other recorded cases** These cases come from separate runs. They do not contribute to the rule’s score or delivery counts.

| Case | Result | Capture | Target | Run |
|---|---|---|---|---|
| `demo` | ❌ fail | Two launches | kitty-keyboard-protocol | `2026-11-27T112326Z-ebbf` |

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#up` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#down` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#left` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#right` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#home` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#end` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T112036Z-ae19`, primary cold run of a paired acquisition, recorded 2026-11-27T11:20:36Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#up`: expected `(:INPUT (:BYTES 27 79 65))`; input bytes `ESC [ 1 ; 1 A (fail) [hex: 1B 5B 31 3B 31 41] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#down`: expected `(:INPUT (:BYTES 27 79 66))`; input bytes `ESC [ 1 ; 1 B (fail) [hex: 1B 5B 31 3B 31 42] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#left`: expected `(:INPUT (:BYTES 27 79 68))`; input bytes `ESC [ 1 ; 1 D (fail) [hex: 1B 5B 31 3B 31 44] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#right`: expected `(:INPUT (:BYTES 27 79 67))`; input bytes `ESC [ 1 ; 1 C (fail) [hex: 1B 5B 31 3B 31 43] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#home`: expected `(:INPUT (:ONE-OF (:BYTES 27 79 72) (:BYTES 27 91 55 126)))`; input bytes `ESC [ 1 ; 1 H (fail) [hex: 1B 5B 31 3B 31 48] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#end`: expected `(:INPUT (:ONE-OF (:BYTES 27 79 70) (:BYTES 27 91 56 126)))`; input bytes `ESC [ 1 ; 1 F (fail) [hex: 1B 5B 31 3B 31 46] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-enter-exception"></a>

## ✅ Keeping Enter usable with disambiguation

Making ambiguous shortcuts distinct should still let Enter submit a command. The demo taps Enter with that feature enabled; it should send the ordinary carriage-return byte, displayed as 0x0D.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Keeping Enter usable with disambiguation on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/02/0228bed53b668b2db510ffd31ad1a3e1632392004350aa112d79b85e8060defe.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-enter-exception/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-enter-exception` · status verified · tests `kitty-keyboard-protocol/keyboard/legacy-enter-exception#scored` ✅, `kitty-keyboard-protocol/keyboard/legacy-enter-exception#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T132015Z-592a`, single session with resets between cases, recorded 2026-12-19T13:20:15Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6121089e0673f648025902867c1f1f59148bd6fee3dcc2c261f7cc3537d5f64.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys"></a>

## ❌ Arrow keys in normal mode

Without enhanced key reporting, the arrow, Home and End keys send cursor commands. A modifier adds a number to that command. The demo uses one key tap: Tap Up.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Arrow keys in normal mode on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/60/6045af93dee9734adcb2a1633acdce2ff9080fb9fd193b10364ac2ae7ff0386b.png)

- Test *up*: Neither cold run matched the expected response.
- Test *down*: Neither cold run matched the expected response.
- Test *left*: Neither cold run matched the expected response.
- Test *right*: Neither cold run matched the expected response.
- Test *home*: Neither cold run matched the expected response.
- Test *end*: This terminal's own key description (terminfo) has no entry for this chord, so there were no expected bytes to compare.
- Test *demo*: Neither cold run matched the expected response.

**What went wrong**

- Test *up*: expected the terminal to send `ESC [ A`; it sent `ESC [ 1 ; 1 A`
- Test *down*: expected the terminal to send `ESC [ B`; it sent `ESC [ 1 ; 1 B`
- Test *left*: expected the terminal to send `ESC [ D`; it sent `ESC [ 1 ; 1 D`
- Test *right*: expected the terminal to send `ESC [ C`; it sent `ESC [ 1 ; 1 C`
- Test *home*: expected the terminal to send `ESC [ H` or `ESC [ 7 ~`; it sent `ESC [ 1 ; 1 H`
- Test *end*: expected the terminal to send `ESC [ F` or `ESC [ 8 ~`; it sent `ESC [ 1 ; 1 F`
- Test *demo*: expected the terminal to send `ESC [ A`; it sent `ESC [ 1 ; 1 A`

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 6. Stimuli admitted: 6. Stimuli proven delivered: 6. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#up` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#down` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#left` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#right` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#home` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#end` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T112326Z-ebbf`, primary cold run of a paired acquisition, recorded 2026-11-27T11:23:26Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#down`: The first key did not match the input bytes from the terminal’s pinned terminfo entry.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#left`: The first key did not match the input bytes from the terminal’s pinned terminfo entry.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#end`: The first key did not match the input bytes from the terminal’s pinned terminfo entry.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#up`: expected `(:INPUT (:BYTES 27 91 65))`; input bytes `ESC [ 1 ; 1 A (fail) [hex: 1B 5B 31 3B 31 41] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#down`: expected `(:INPUT (:BYTES 27 91 66))`; input bytes `ESC [ 1 ; 1 B (fail) [hex: 1B 5B 31 3B 31 42] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#left`: expected `(:INPUT (:BYTES 27 91 68))`; input bytes `ESC [ 1 ; 1 D (fail) [hex: 1B 5B 31 3B 31 44] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#right`: expected `(:INPUT (:BYTES 27 91 67))`; input bytes `ESC [ 1 ; 1 C (fail) [hex: 1B 5B 31 3B 31 43] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#home`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 72) (:BYTES 27 91 55 126)))`; input bytes `ESC [ 1 ; 1 H (fail) [hex: 1B 5B 31 3B 31 48] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#end`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 70) (:BYTES 27 91 56 126)))`; input bytes `ESC [ 1 ; 1 F (fail) [hex: 1B 5B 31 3B 31 46] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#demo`: expected `(:INPUT (:BYTES 27 91 65))`; input bytes `ESC [ 1 ; 1 A (fail) [hex: 1B 5B 31 3B 31 41] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys"></a>

## ❌ Traditional editing-key reports

Insert, Delete, Page Up, Page Down and Menu identify themselves with a number and a tilde. A modifier adds a second number. The demo uses one key tap: Tap Insert.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional editing-key reports on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/a1/a116ef4d2afc336fbfc7831905071e045f1621fac85846d84855d8d60e9c2fb0.png)

- Test *menu*: Neither cold run matched the expected response.
- Test *demo*: Neither cold run matched the expected response.

**What went wrong**

- Test *menu*: expected the terminal to send `ESC [ 1 ; 2 S`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ 2 ~`; it sent `ESC [ 2 ; 1 ~`

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 5. Stimuli admitted: 1. Stimuli proven delivered: 1. Rows matched: 0.

**Other recorded cases** These cases come from separate runs. They do not contribute to the rule’s score or delivery counts.

| Case | Result | Capture | Target | Run |
|---|---|---|---|---|
| `insert` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T112326Z-ebbf` |
| `delete` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T112326Z-ebbf` |
| `page-up` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T112326Z-ebbf` |
| `page-down` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T112326Z-ebbf` |

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#menu` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T112619Z-9944`, primary cold run of a paired acquisition, recorded 2026-11-27T11:26:19Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#menu`: expected `(:INPUT (:BYTES 27 91 49 59 50 83))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#demo`: expected `(:INPUT (:BYTES 27 91 50 126))`; input bytes `ESC [ 2 ; 1 ~ (fail) [hex: 1B 5B 32 3B 31 7E] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12"></a>

## ❌ Traditional function-key reports

The twelve function keys send short legacy reports. Depending on the key, the report ends in a letter or a tilde. The demo uses one key tap: Tap F3.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional function-key reports on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/7d/7d2f3e2aca1f1532e55d22d11a41dc4c442e74dae61a02bafe6ac16e0527d16d.png)

- Test *f11*: Neither cold run matched the expected response.
- Test *f12*: Neither cold run matched the expected response.
- Test *demo*: Neither cold run matched the expected response.

**What went wrong**

- Test *f11*: expected the terminal to send `ESC [ 2 3 ~`; it sent `ESC [ 2 3 ; 1 ~`
- Test *f12*: expected the terminal to send `ESC [ 2 4 ~`; it sent `ESC [ 2 4 ; 1 ~`
- Test *demo*: expected the terminal to send `ESC O R`; it sent `ESC [ 1 3 ; 1 ~`

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 12. Stimuli admitted: 2. Stimuli proven delivered: 2. Rows matched: 0.

**Other recorded cases** These cases come from separate runs. They do not contribute to the rule’s score or delivery counts.

| Case | Result | Capture | Target | Run |
|---|---|---|---|---|
| `f1` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T112619Z-9944` |
| `f2` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T112619Z-9944` |
| `f3` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T112619Z-9944` |
| `f4` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T112619Z-9944` |
| `f5` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T112619Z-9944` |
| `f6` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T112619Z-9944` |
| `f7` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T112619Z-9944` |
| `f8` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T112619Z-9944` |
| `f9` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T112619Z-9944` |
| `f10` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T112619Z-9944` |

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f11` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f12` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T112911Z-538a`, primary cold run of a paired acquisition, recorded 2026-11-27T11:29:11Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f11`: expected `(:INPUT (:BYTES 27 91 50 51 126))`; input bytes `ESC [ 2 3 ; 1 ~ (fail) [hex: 1B 5B 32 33 3B 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f12`: expected `(:INPUT (:BYTES 27 91 50 52 126))`; input bytes `ESC [ 2 4 ; 1 ~ (fail) [hex: 1B 5B 32 34 3B 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#demo`: expected `(:INPUT (:BYTES 27 79 82))`; input bytes `ESC [ 1 3 ; 1 ~ (fail) [hex: 1B 5B 31 33 3B 31 7E] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence"></a>

## ❌ Typing with the keypad in legacy mode

In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row. With Num Lock off it acts like the left arrow instead.

**What you should see:** The demo names the Num Lock-on gesture, shows 4 on the reference line, then shows what the terminal actually sent on the captured line.

*No screenshot was captured for this behaviour in this run.*

- Test *kp-0*: Neither cold run matched the expected response.
- Test *kp-1*: This terminal's own key description (terminfo) has no entry for this chord, so there were no expected bytes to compare.
- Test *kp-2*: Neither cold run matched the expected response.
- Test *kp-3*: Neither cold run matched the expected response.
- Test *kp-4*: Neither cold run matched the expected response.
- Test *kp-5*: This terminal's own key description (terminfo) has no entry for this chord, so there were no expected bytes to compare.
- Test *kp-6*: Neither cold run matched the expected response.
- Test *kp-7*: Neither cold run matched the expected response.
- Test *kp-8*: Neither cold run matched the expected response.
- Test *kp-9*: Neither cold run matched the expected response.
- Test *kp-decimal*: Neither cold run matched the expected response.

**What went wrong**

- Test *kp-0*: expected the terminal to send `ESC [ 2 ~`; it sent `ESC [ 2 ; 1 ~`
- Test *kp-1*: expected the terminal to send `ESC [ F` or `ESC [ 8 ~`; it sent `ESC [ 1 ; 1 F`
- Test *kp-2*: expected the terminal to send `ESC [ B`; it sent `ESC [ 1 ; 1 B`
- Test *kp-3*: expected the terminal to send `ESC [ 6 ~`; it sent `ESC [ 6 ; 1 ~`
- Test *kp-4*: expected the terminal to send `ESC [ D`; it sent `ESC [ 1 ; 1 D`
- Test *kp-6*: expected the terminal to send `ESC [ C`; it sent `ESC [ 1 ; 1 C`
- Test *kp-7*: expected the terminal to send `ESC [ H` or `ESC [ 7 ~`; it sent `ESC [ 1 ; 1 H`
- Test *kp-8*: expected the terminal to send `ESC [ A`; it sent `ESC [ 1 ; 1 A`
- Test *kp-9*: expected the terminal to send `ESC [ 5 ~`; it sent `ESC [ 5 ; 1 ~`
- Test *kp-decimal*: expected the terminal to send `ESC [ 3 ~`; it sent `0x08`

**Why this could not be scored**

- Test *kp-5*: The first key matched its input sequence. The recording stopped there because the original check had no normal-mode reference.

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 18. Stimuli admitted: 11. Stimuli proven delivered: 11. Rows matched: 0.

**Other recorded cases** These cases come from separate runs. They do not contribute to the rule’s score or delivery counts.

| Case | Result | Capture | Target | Run |
|---|---|---|---|---|
| `kp-divide` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T151323Z-cb92` |
| `kp-multiply` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T151323Z-cb92` |
| `kp-subtract` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T151323Z-cb92` |
| `kp-add` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T151323Z-cb92` |
| `kp-enter` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T151323Z-cb92` |
| `kp-equal` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T151323Z-cb92` |
| `kp-separator` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-12-20T082727Z-a6d4` |
| `demo` | ✅ pass | Two launches | kitty-keyboard-protocol | `2026-11-27T151323Z-cb92` |

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-0` ❌, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-1` ❌, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-2` ❌, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-3` ❌, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-4` ❌, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-5` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-6` ❌, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-7` ❌, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-8` ❌, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-9` ❌, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-decimal` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T151041Z-07db`, primary cold run of a paired acquisition, recorded 2026-11-27T15:10:41Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-1`: The first key did not match the input bytes from the terminal’s pinned terminfo entry.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-2`: The first key did not match the input bytes from the terminal’s pinned terminfo entry.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-4`: The first key did not match the input bytes from the terminal’s pinned terminfo entry.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-5`: The first key matched its input sequence. The recording stopped there because the original check had no normal-mode reference.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-0`: expected `(:INPUT (:BYTES 27 91 50 126))`; input bytes `ESC [ 2 ; 1 ~ (fail) [hex: 1B 5B 32 3B 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-1`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 70) (:BYTES 27 91 56 126)))`; input bytes `ESC [ 1 ; 1 F (fail) [hex: 1B 5B 31 3B 31 46] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-2`: expected `(:INPUT (:BYTES 27 91 66))`; input bytes `ESC [ 1 ; 1 B (fail) [hex: 1B 5B 31 3B 31 42] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-3`: expected `(:INPUT (:BYTES 27 91 54 126))`; input bytes `ESC [ 6 ; 1 ~ (fail) [hex: 1B 5B 36 3B 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-4`: expected `(:INPUT (:BYTES 27 91 68))`; input bytes `ESC [ 1 ; 1 D (fail) [hex: 1B 5B 31 3B 31 44] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-6`: expected `(:INPUT (:BYTES 27 91 67))`; input bytes `ESC [ 1 ; 1 C (fail) [hex: 1B 5B 31 3B 31 43] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-7`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 72) (:BYTES 27 91 55 126)))`; input bytes `ESC [ 1 ; 1 H (fail) [hex: 1B 5B 31 3B 31 48] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-8`: expected `(:INPUT (:BYTES 27 91 65))`; input bytes `ESC [ 1 ; 1 A (fail) [hex: 1B 5B 31 3B 31 41] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-9`: expected `(:INPUT (:BYTES 27 91 53 126))`; input bytes `ESC [ 5 ; 1 ~ (fail) [hex: 1B 5B 35 3B 31 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-decimal`: expected `(:INPUT (:BYTES 27 91 51 126))`; input bytes `0x08 (fail) [hex: 08] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix"></a>

## ❌ Traditional shortcuts on printable keys

A modifier can turn a letter, digit or punctuation key into its shifted character, add an escape prefix, or send a control byte. Control and Shift together are checked as a contrast. The demo uses one key tap: Tap Shift+4.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional shortcuts on printable keys on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/2c/2c775d37a40cc6b0179065629095ace7f859ca04a389927ffeb636735b781ede.png)

**What went wrong**

- Test *a*: expected the terminal to send `ESC 0x01`; it sent `ESC ESC 0x01`
- Test *b*: expected the terminal to send `ESC 0x02`; it sent `ESC ESC 0x02`
- Test *c*: expected the terminal to send `ESC 0x03`; it sent `ESC ESC 0x03`
- Test *d*: expected the terminal to send `ESC 0x04`; it sent `ESC ESC 0x04`
- Test *e*: expected the terminal to send `ESC 0x05`; it sent `ESC ESC 0x05`
- Test *f*: expected the terminal to send `ESC 0x06`; it sent `ESC ESC 0x06`
- Test *g*: expected the terminal to send `ESC 0x07`; it sent `ESC ESC 0x07`
- Test *h*: expected the terminal to send `ESC 0x08`; it sent `ESC ESC 0x08`
- Test *i*: expected the terminal to send `ESC 0x09`; it sent `ESC ESC 0x09`
- Test *j*: expected the terminal to send `ESC 0x0A`; it sent `ESC ESC 0x0A`
- Test *k*: expected the terminal to send `ESC 0x0B`; it sent `ESC ESC 0x0B`
- Test *l*: expected the terminal to send `ESC 0x0C`; it sent `ESC ESC 0x0C`
- Test *o*: expected the terminal to send `ESC 0x0F`; it sent `ESC ESC 0x0F`
- Test *p*: expected the terminal to send `ESC 0x10`; it sent `ESC ESC 0x10`
- Test *q*: expected the terminal to send `ESC 0x11`; it sent `ESC ESC 0x11`
- Test *r*: expected the terminal to send `ESC 0x12`; it sent `ESC ESC 0x12`
- Test *s*: expected the terminal to send `ESC 0x13`; it sent `ESC ESC 0x13`
- Test *u*: expected the terminal to send `ESC 0x15`; it sent `ESC ESC 0x15`
- Test *v*: expected the terminal to send `ESC 0x16`; it sent `ESC ESC 0x16`
- Test *w*: expected the terminal to send `ESC 0x17`; it sent `ESC ESC 0x17`
- Test *x*: expected the terminal to send `ESC 0x18`; it sent `ESC ESC 0x18`
- Test *y*: expected the terminal to send `ESC 0x19`; it sent `ESC ESC 0x19`
- Test *z*: expected the terminal to send `ESC 0x1A`; it sent `ESC ESC 0x1A`
- Test *digit-0*: expected the terminal to send `0`; it sent nothing
- Test *digit-1*: expected the terminal to send `ESC 1`; it sent `ESC ESC 1`
- Test *digit-2*: expected the terminal to send `ESC 0x00`; it sent `ESC ESC 0x00`
- Test *digit-3*: expected the terminal to send `ESC ESC`; it sent `ESC ESC ESC`
- Test *digit-4*: expected the terminal to send `ESC 0x1C`; it sent `ESC ESC 0x1C`
- Test *digit-5*: expected the terminal to send `ESC 0x1D`; it sent `ESC ESC 0x1D`
- Test *digit-6*: expected the terminal to send `ESC 0x1E`; it sent `ESC ESC 0x1E`
- Test *digit-7*: expected the terminal to send `ESC 0x1F`; it sent `ESC ESC 0x1F`
- Test *digit-8*: expected the terminal to send `ESC 0x7F`; it sent `ESC ESC 0x7F`
- Test *digit-9*: expected the terminal to send `ESC 9`; it sent `ESC ESC 9`
- Test *grave*: expected the terminal to send `````; it sent `0x00`
- Test *minus*: expected the terminal to send `-`; it sent nothing
- Test *equal*: expected the terminal to send `=`; it sent nothing
- Test *bracket-left*: expected the terminal to send `ESC ESC`; it sent `ESC ESC ESC`
- Test *bracket-right*: expected the terminal to send `ESC 0x1D`; it sent `ESC ESC 0x1D`
- Test *backslash*: expected the terminal to send `ESC 0x1C`; it sent `ESC ESC 0x1C`
- Test *semicolon*: expected the terminal to send `ESC ;`; it sent `ESC ESC ;`
- Test *apostrophe*: expected the terminal to send `ESC '`; it sent `ESC ESC '`
- Test *comma*: expected the terminal to send `ESC ,`; it sent `ESC ESC ,`
- Test *period*: expected the terminal to send `ESC .`; it sent `ESC ESC .`
- Test *slash*: expected the terminal to send `ESC 0x1F`; it sent `ESC ESC 0x1F`

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 47. Stimuli admitted: 212. Stimuli proven delivered: 212. Rows matched: 0.

**Other recorded cases** These cases come from separate runs. They do not contribute to the rule’s score or delivery counts.

| Case | Result | Capture | Target | Run |
|---|---|---|---|---|
| `m` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T113229Z-1027` |
| `n` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T113229Z-1027` |
| `t` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T113229Z-1027` |

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#a` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#b` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#c` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#d` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#e` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#f` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#g` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#h` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#i` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#j` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#k` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#l` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#o` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#p` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#q` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#r` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#s` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#u` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#v` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#w` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#x` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#y` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#z` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-0` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-1` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-2` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-3` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-4` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-5` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-6` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-7` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-8` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-9` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#grave` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#minus` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#equal` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-left` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-right` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#backslash` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#semicolon` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#apostrophe` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#comma` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#period` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#slash` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T111318Z-e43a`, primary cold run of a paired acquisition, recorded 2026-12-21T11:13:18Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 862252080b29441936d287d3bbd4ca445e6a9ae785545760a2945a8e3ff6a288.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#a`: expected `(:INPUT (:BYTES 27 1))`; input bytes `ESC ESC 0x01 (fail) [hex: 1B 1B 01] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#b`: expected `(:INPUT (:BYTES 27 2))`; input bytes `ESC ESC 0x02 (fail) [hex: 1B 1B 02] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#c`: expected `(:INPUT (:BYTES 27 3))`; input bytes `ESC ESC 0x03 (fail) [hex: 1B 1B 03] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#d`: expected `(:INPUT (:BYTES 27 4))`; input bytes `ESC ESC 0x04 (fail) [hex: 1B 1B 04] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#e`: expected `(:INPUT (:BYTES 27 5))`; input bytes `ESC ESC 0x05 (fail) [hex: 1B 1B 05] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#f`: expected `(:INPUT (:BYTES 27 6))`; input bytes `ESC ESC 0x06 (fail) [hex: 1B 1B 06] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#g`: expected `(:INPUT (:BYTES 27 7))`; input bytes `ESC ESC 0x07 (fail) [hex: 1B 1B 07] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#h`: expected `(:INPUT (:BYTES 27 8))`; input bytes `ESC ESC 0x08 (fail) [hex: 1B 1B 08] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#i`: expected `(:INPUT (:BYTES 27 9))`; input bytes `ESC ESC 0x09 (fail) [hex: 1B 1B 09] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#j`: expected `(:INPUT (:BYTES 27 10))`; input bytes `ESC ESC 0x0A (fail) [hex: 1B 1B 0A] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#k`: expected `(:INPUT (:BYTES 27 11))`; input bytes `ESC ESC 0x0B (fail) [hex: 1B 1B 0B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#l`: expected `(:INPUT (:BYTES 27 12))`; input bytes `ESC ESC 0x0C (fail) [hex: 1B 1B 0C] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#o`: expected `(:INPUT (:BYTES 27 15))`; input bytes `ESC ESC 0x0F (fail) [hex: 1B 1B 0F] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#p`: expected `(:INPUT (:BYTES 27 16))`; input bytes `ESC ESC 0x10 (fail) [hex: 1B 1B 10] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#q`: expected `(:INPUT (:BYTES 27 17))`; input bytes `ESC ESC 0x11 (fail) [hex: 1B 1B 11] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#r`: expected `(:INPUT (:BYTES 27 18))`; input bytes `ESC ESC 0x12 (fail) [hex: 1B 1B 12] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#s`: expected `(:INPUT (:BYTES 27 19))`; input bytes `ESC ESC 0x13 (fail) [hex: 1B 1B 13] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#u`: expected `(:INPUT (:BYTES 27 21))`; input bytes `ESC ESC 0x15 (fail) [hex: 1B 1B 15] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#v`: expected `(:INPUT (:BYTES 27 22))`; input bytes `ESC ESC 0x16 (fail) [hex: 1B 1B 16] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#w`: expected `(:INPUT (:BYTES 27 23))`; input bytes `ESC ESC 0x17 (fail) [hex: 1B 1B 17] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#x`: expected `(:INPUT (:BYTES 27 24))`; input bytes `ESC ESC 0x18 (fail) [hex: 1B 1B 18] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#y`: expected `(:INPUT (:BYTES 27 25))`; input bytes `ESC ESC 0x19 (fail) [hex: 1B 1B 19] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#z`: expected `(:INPUT (:BYTES 27 26))`; input bytes `ESC ESC 0x1A (fail) [hex: 1B 1B 1A] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-0`: expected `(:INPUT (:BYTES 48))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-1`: expected `(:INPUT (:BYTES 27 49))`; input bytes `ESC ESC 1 (fail) [hex: 1B 1B 31] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-2`: expected `(:INPUT (:BYTES 27 0))`; input bytes `ESC ESC 0x00 (fail) [hex: 1B 1B 00] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-3`: expected `(:INPUT (:BYTES 27 27))`; input bytes `ESC ESC ESC (fail) [hex: 1B 1B 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-4`: expected `(:INPUT (:BYTES 27 28))`; input bytes `ESC ESC 0x1C (fail) [hex: 1B 1B 1C] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-5`: expected `(:INPUT (:BYTES 27 29))`; input bytes `ESC ESC 0x1D (fail) [hex: 1B 1B 1D] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-6`: expected `(:INPUT (:BYTES 27 30))`; input bytes `ESC ESC 0x1E (fail) [hex: 1B 1B 1E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-7`: expected `(:INPUT (:BYTES 27 31))`; input bytes `ESC ESC 0x1F (fail) [hex: 1B 1B 1F] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-8`: expected `(:INPUT (:BYTES 27 127))`; input bytes `ESC ESC 0x7F (fail) [hex: 1B 1B 7F] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-9`: expected `(:INPUT (:BYTES 27 57))`; input bytes `ESC ESC 9 (fail) [hex: 1B 1B 39] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#grave`: expected `(:INPUT (:BYTES 96))`; input bytes `0x00 (fail) [hex: 00] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#minus`: expected `(:INPUT (:BYTES 45))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#equal`: expected `(:INPUT (:BYTES 61))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-left`: expected `(:INPUT (:BYTES 27 27))`; input bytes `ESC ESC ESC (fail) [hex: 1B 1B 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-right`: expected `(:INPUT (:BYTES 27 29))`; input bytes `ESC ESC 0x1D (fail) [hex: 1B 1B 1D] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#backslash`: expected `(:INPUT (:BYTES 27 28))`; input bytes `ESC ESC 0x1C (fail) [hex: 1B 1B 1C] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#semicolon`: expected `(:INPUT (:BYTES 27 59))`; input bytes `ESC ESC ; (fail) [hex: 1B 1B 3B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#apostrophe`: expected `(:INPUT (:BYTES 27 39))`; input bytes `ESC ESC ' (fail) [hex: 1B 1B 27] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#comma`: expected `(:INPUT (:BYTES 27 44))`; input bytes `ESC ESC , (fail) [hex: 1B 1B 2C] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#period`: expected `(:INPUT (:BYTES 27 46))`; input bytes `ESC ESC . (fail) [hex: 1B 1B 2E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#slash`: expected `(:INPUT (:BYTES 27 31))`; input bytes `ESC ESC 0x1F (fail) [hex: 1B 1B 1F] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-lock-modifier-bits"></a>

## ❌ Caps Lock and Num Lock in key reports

An escape-code report can name the active locks. A regular text key can still type ordinary text with a lock on. Turning the locks on and off also tests the lock keys themselves. The demo shows one gesture: Tap A with both locks off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![Caps Lock and Num Lock in key reports on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/0e/0ec6399a08da7102dde4ec182348b66a55040fbcad3dace51dce9a62fcbaa59f.png)

- Test *caps-lock*: Neither cold run matched the expected response.
- Test *num-lock*: Neither cold run matched the expected response.
- Test *caps-lock-and-num-lock*: Neither cold run matched the expected response.
- Test *demo*: Neither cold run matched the expected response.

**What went wrong**

- Test *caps-lock*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *num-lock*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *caps-lock-and-num-lock*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *demo*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 3. Stimuli admitted: 9. Stimuli proven delivered: 9. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/lock-modifier-bits/README.md)

<sub>`kitty-keyboard-protocol/keyboard/lock-modifier-bits` · status draft · tests `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock` ❌, `kitty-keyboard-protocol/keyboard/lock-modifier-bits#num-lock` ❌, `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock-and-num-lock` ❌, `kitty-keyboard-protocol/keyboard/lock-modifier-bits#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T151323Z-cb92`, primary cold run of a paired acquisition, recorded 2026-11-27T15:13:23Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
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

![When a modifier reports itself on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/a4/a402736930fdcc70b43a3b5d8c96cce24687ab64c3fd09556d1a74277f12c11f.png)

**What went wrong**

- Test *both-control-keys*: expected the terminal to send `ESC [ 5 7 4 4 2 ; 5 u + ESC [ 5 7 4 4 8 ; 5 u + ESC [ 5 7 4 4 8 ; 5 : 3 u + ESC [ 5 7 4 4 2 ; 1 : 3 u` or `ESC [ 5 7 4 4 2 ; 5 u + ESC [ 5 7 4 4 8 ; 5 : 1 u + ESC [ 5 7 4 4 8 ; 5 : 3 u + ESC [ 5 7 4 4 2 ; 1 : 3 u` or `ESC [ 5 7 4 4 2 ; 5 : 1 u + ESC [ 5 7 4 4 8 ; 5 u + ESC [ 5 7 4 4 8 ; 5 : 3 u + ESC [ 5 7 4 4 2 ; 1 : 3 u` or `ESC [ 5 7 4 4 2 ; 5 : 1 u + ESC [ 5 7 4 4 8 ; 5 : 1 u + ESC [ 5 7 4 4 8 ; 5 : 3 u + ESC [ 5 7 4 4 2 ; 1 : 3 u`; it sent `ESC [ 5 7 4 4 2 ; 1 u + ESC [ 5 7 4 4 8 ; 5 u + ESC [ 5 7 4 4 8 ; 5 : 3 u + ESC [ 5 7 4 4 2 ; 5 : 3 u`
- Test *shift-left*: expected the terminal to send `ESC [ 5 7 4 4 1 ; 2 u`; it sent `ESC [ 5 7 4 4 1 ; 1 u`
- Test *shift-right*: expected the terminal to send `ESC [ 5 7 4 4 7 ; 2 u`; it sent `ESC [ 5 7 4 4 7 ; 1 u`
- Test *control-left*: expected the terminal to send `ESC [ 5 7 4 4 2 ; 5 u`; it sent `ESC [ 5 7 4 4 2 ; 1 u`
- Test *control-right*: expected the terminal to send `ESC [ 5 7 4 4 8 ; 5 u`; it sent `ESC [ 5 7 4 4 8 ; 1 u`
- Test *alt-left*: expected the terminal to send `ESC [ 5 7 4 4 3 ; 3 u`; it sent `ESC [ 5 7 4 4 3 ; 1 u`
- Test *alt-right*: expected the terminal to send `ESC [ 5 7 4 4 9 ; 3 u`; it sent `ESC [ 5 7 4 4 9 ; 1 u`
- Test *super-left*: expected the terminal to send `ESC [ 5 7 4 4 4 ; 9 u`; it sent `ESC [ 5 7 4 4 4 ; 1 u`
- Test *super-right*: expected the terminal to send `ESC [ 5 7 4 5 0 ; 9 u`; it sent `ESC [ 5 7 4 5 0 ; 1 u`
- Test *hyper-left*: expected the terminal to send `ESC [ 5 7 4 4 5 ; 1 7 u`; it sent nothing
- Test *hyper-right*: expected the terminal to send `ESC [ 5 7 4 5 1 ; 1 7 u`; it sent `ESC [ 5 7 4 5 0 ; 1 u`
- Test *meta-left*: expected the terminal to send `ESC [ 5 7 4 4 6 ; 3 3 u`; it sent nothing
- Test *meta-right*: expected the terminal to send `ESC [ 5 7 4 5 2 ; 3 3 u`; it sent nothing
- Test *iso-level3-shift*: expected the terminal to send `ESC [ 5 7 4 5 3 u`; it sent nothing
- Test *iso-level5-shift*: expected the terminal to send `ESC [ 5 7 4 5 4 u`; it sent nothing
- Test *scroll-lock*: expected the terminal to send `ESC [ 5 7 3 5 9 u`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ 5 7 4 4 1 ; 2 u + ESC [ 5 7 4 4 1 ; 1 : 3 u` or `ESC [ 5 7 4 4 1 ; 2 : 1 u + ESC [ 5 7 4 4 1 ; 1 : 3 u`; it sent `ESC [ 5 7 4 4 1 ; 1 u + ESC [ 5 7 4 4 1 ; 2 : 3 u`

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 16. Stimuli admitted: 46. Stimuli proven delivered: 46. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-as-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-as-key` · status draft · tests `kitty-keyboard-protocol/keyboard/modifier-as-key#both-control-keys` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-left` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#control-left` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#control-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-left` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#super-left` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#super-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-left` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-left` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level3-shift` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level5-shift` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#scroll-lock` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T111958Z-d362`, primary cold run of a paired acquisition, recorded 2026-12-21T11:19:58Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 862252080b29441936d287d3bbd4ca445e6a9ae785545760a2945a8e3ff6a288.
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#both-control-keys`: expected `(:INPUT  (:ONE-OF   (:BYTES 27 91 53 55 52 52 50 59 53 117 27 91 53 55 52 52 56 59 53 117 27 91    53 55 52 52 56 59 53 58 51 117 27 91 53 55 52 52 50 59 49 58 51 117)   (:BYTES 27 91 53 55 52 52 50 59 53 117 27 91 53 55 52 52 56 59 53 58 49 117    27 91 53 55 52 52 56 59 53 58 51 117 27 91 53 55 52 52 50 59 49 58 51 117)   (:BYTES 27 91 53 55 52 52 50 59 53 58 49 117 27 91 53 55 52 52 56 59 53 117    27 91 53 55 52 52 56 59 53 58 51 117 27 91 53 55 52 52 50 59 49 58 51 117)   (:BYTES 27 91 53 55 52 52 50 59 53 58 49 117 27 91 53 55 52 52 56 59 53 58 49    117 27 91 53 55 52 52 56 59 53 58 51 117 27 91 53 55 52 52 50 59 49 58 51    117)))`; input bytes `ESC [ 5 7 4 4 2 ; 1 u + ESC [ 5 7 4 4 8 ; 5 u + ESC [ 5 7 4 4 8 ; 5 : 3 u + ESC [ 5 7 4 4 2 ; 5 : 3 u (fail) [hex: 1B 5B 35 37 34 34 32 3B 31 75 1B 5B 35 37 34 34 38 3B 35 75 1B 5B 35 37 34 34 38 3B 35 3A 33 75 1B 5B 35 37 34 34 32 3B 35 3A 33 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 49 59 50 117))`; input bytes `ESC [ 5 7 4 4 1 ; 1 u (fail) [hex: 1B 5B 35 37 34 34 31 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 55 59 50 117))`; input bytes `ESC [ 5 7 4 4 7 ; 1 u (fail) [hex: 1B 5B 35 37 34 34 37 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#control-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 50 59 53 117))`; input bytes `ESC [ 5 7 4 4 2 ; 1 u (fail) [hex: 1B 5B 35 37 34 34 32 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#control-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 56 59 53 117))`; input bytes `ESC [ 5 7 4 4 8 ; 1 u (fail) [hex: 1B 5B 35 37 34 34 38 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 51 59 51 117))`; input bytes `ESC [ 5 7 4 4 3 ; 1 u (fail) [hex: 1B 5B 35 37 34 34 33 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 57 59 51 117))`; input bytes `ESC [ 5 7 4 4 9 ; 1 u (fail) [hex: 1B 5B 35 37 34 34 39 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#super-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 52 59 57 117))`; input bytes `ESC [ 5 7 4 4 4 ; 1 u (fail) [hex: 1B 5B 35 37 34 34 34 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#super-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 48 59 57 117))`; input bytes `ESC [ 5 7 4 5 0 ; 1 u (fail) [hex: 1B 5B 35 37 34 35 30 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 53 59 49 55 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 49 59 49 55 117))`; input bytes `ESC [ 5 7 4 5 0 ; 1 u (fail) [hex: 1B 5B 35 37 34 35 30 3B 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 54 59 51 51 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 50 59 51 51 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level3-shift`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 51 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level5-shift`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 52 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#scroll-lock`: expected `(:INPUT (:BYTES 27 91 53 55 51 53 57 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#demo`: expected `(:INPUT  (:ONE-OF   (:BYTES 27 91 53 55 52 52 49 59 50 117 27 91 53 55 52 52 49 59 49 58 51 117)   (:BYTES 27 91 53 55 52 52 49 59 50 58 49 117 27 91 53 55 52 52 49 59 49 58 51    117)))`; input bytes `ESC [ 5 7 4 4 1 ; 1 u + ESC [ 5 7 4 4 1 ; 2 : 3 u (fail) [hex: 1B 5B 35 37 34 34 31 3B 31 75 1B 5B 35 37 34 34 31 3B 32 3A 33 75] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-modifier-mask"></a>

## ✅ Combining Shift and Control in a key report

A key report can identify several held modifier keys together. The demo taps Control-Shift-I; it should identify lowercase i as 105 and the two held modifiers together as 6.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Combining Shift and Control in a key report on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/fc/fc908b31bcb170f582c1ad80691fc2f3adbcfe658a94f161aad27777971882b5.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-mask/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-mask` · status verified · tests `kitty-keyboard-protocol/keyboard/modifier-mask#scored` ✅, `kitty-keyboard-protocol/keyboard/modifier-mask#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T132015Z-592a`, single session with resets between cases, recorded 2026-12-19T13:20:15Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6121089e0673f648025902867c1f1f59148bd6fee3dcc2c261f7cc3537d5f64.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-multi-pop"></a>

## ✅ Restoring several saved settings at once

A program can discard several temporary keyboard settings in one operation. The demo saves 1 and then 3, uses 9, and restores two levels at once; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring several saved settings at once on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/8f/8f2a2c927d7e2fbca0774bbe554f4a4ab46895c0680b3fa68916a20d8e8f6a9f.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/multi-pop/README.md)

<sub>`kitty-keyboard-protocol/keyboard/multi-pop` · status verified · tests `kitty-keyboard-protocol/keyboard/multi-pop#scored` ✅, `kitty-keyboard-protocol/keyboard/multi-pop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T132015Z-592a`, single session with resets between cases, recorded 2026-12-19T13:20:15Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6121089e0673f648025902867c1f1f59148bd6fee3dcc2c261f7cc3537d5f64.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-nested-stack"></a>

## ✅ Restoring nested keyboard settings in order

Programs can save settings inside other temporary settings, like putting one bookmark inside another. The demo saves 1 and then 3, uses 9, and restores 3 followed by 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring nested keyboard settings in order on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/87/87bf9ebc91cceeabdf86b29d7deece1177d887f70c8bed421c5de38b22af080c.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/nested-stack/README.md)

<sub>`kitty-keyboard-protocol/keyboard/nested-stack` · status verified · tests `kitty-keyboard-protocol/keyboard/nested-stack#scored` ✅, `kitty-keyboard-protocol/keyboard/nested-stack#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T132015Z-592a`, single session with resets between cases, recorded 2026-12-19T13:20:15Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6121089e0673f648025902867c1f1f59148bd6fee3dcc2c261f7cc3537d5f64.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-or-flags"></a>

## ✅ Adding keyboard settings without clearing others

A program can enable additional keyboard features without losing those already enabled. The demo starts with feature 1 and adds features 2 and 8; the answer should contain their combined value, 11.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 1 u.

![Adding keyboard settings without clearing others on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/4e/4e8f19eda75cd6656af7e02399179c221b9e48f643a7e9f6ec81a16952ec20a0.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/or-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/or-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/or-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/or-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T132015Z-592a`, single session with resets between cases, recorded 2026-12-19T13:20:15Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6121089e0673f648025902867c1f1f59148bd6fee3dcc2c261f7cc3537d5f64.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-pop-default-one"></a>

## ✅ Restoring one saved keyboard setting

A program can restore its last saved keyboard settings. The demo saves setting 1, temporarily uses 8, and restores one saved setting without specifying a count; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring one saved keyboard setting on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/78/788815357a6e4874a3a6f33bafe3f0047533b515d54c795f7cac9bd0cb6b00fe.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/pop-default-one/README.md)

<sub>`kitty-keyboard-protocol/keyboard/pop-default-one` · status verified · tests `kitty-keyboard-protocol/keyboard/pop-default-one#scored` ✅, `kitty-keyboard-protocol/keyboard/pop-default-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T132015Z-592a`, single session with resets between cases, recorded 2026-12-19T13:20:15Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6121089e0673f648025902867c1f1f59148bd6fee3dcc2c261f7cc3537d5f64.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-push-default-zero"></a>

## ✅ Saving settings with a temporary empty mask

A program can save the current keyboard settings and temporarily turn all extra features off. The demo saves setting 9, checks that the temporary setting is 0, then restores 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Saving settings with a temporary empty mask on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/aa/aa1245cf73c45cee5ce03e9f570a017bd91824a95318371b556e08d57e94e9db.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/push-default-zero/README.md)

<sub>`kitty-keyboard-protocol/keyboard/push-default-zero` · status verified · tests `kitty-keyboard-protocol/keyboard/push-default-zero#scored` ✅, `kitty-keyboard-protocol/keyboard/push-default-zero#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T132015Z-592a`, single session with resets between cases, recorded 2026-12-19T13:20:15Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6121089e0673f648025902867c1f1f59148bd6fee3dcc2c261f7cc3537d5f64.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-query-current-flags"></a>

## ✅ Reading the current keyboard settings

Programs can ask which keyboard features are enabled without changing them. The demo selects setting 9 and asks twice; the final answer should still contain 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Reading the current keyboard settings on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/e5/e527b493c67848a90f022eec50dcfd16bec56c27e7d13bdf53ecd950b1816f24.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/query-current-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/query-current-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/query-current-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/query-current-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T132015Z-592a`, single session with resets between cases, recorded 2026-12-19T13:20:15Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6121089e0673f648025902867c1f1f59148bd6fee3dcc2c261f7cc3537d5f64.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-release-event"></a>

## ❌ Reporting when Escape is released

A program can ask when a key is released, not just when it is pressed. The demo taps Escape; the expected bytes contain a press report followed by a release report whose event number is 3.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting when Escape is released on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/30/30bb34f6a5809319ce267d200affbf5977d2831213f4a8013a73aaaa33f4e795.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 2 7 u + ESC [ 2 7 ; 1 : 3 u` or `ESC [ 2 7 ; 1 : 1 u + ESC [ 2 7 ; 1 : 3 u`; it sent `ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u`
- Test *demo*: expected the terminal to send `ESC [ 2 7 u + ESC [ 2 7 ; 1 : 3 u` or `ESC [ 2 7 ; 1 : 1 u + ESC [ 2 7 ; 1 : 3 u`; it sent `ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/release-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/release-event` · status verified · tests `kitty-keyboard-protocol/keyboard/release-event#scored` ❌, `kitty-keyboard-protocol/keyboard/release-event#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T132015Z-592a`, single session with resets between cases, recorded 2026-12-19T13:20:15Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6121089e0673f648025902867c1f1f59148bd6fee3dcc2c261f7cc3537d5f64.
- Exact check for test `kitty-keyboard-protocol/keyboard/release-event#scored`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 50 55 117 27 91 50 55 59 49 58 51 117)   (:BYTES 27 91 50 55 59 49 58 49 117 27 91 50 55 59 49 58 51 117)))`; input bytes `ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u (fail) [hex: 1B 5B 32 37 3B 31 75 1B 5B 32 37 3B 31 3A 33 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/release-event#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 50 55 117 27 91 50 55 59 49 58 51 117)   (:BYTES 27 91 50 55 59 49 58 49 117 27 91 50 55 59 49 58 51 117)))`; input bytes `ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u (fail) [hex: 1B 5B 32 37 3B 31 75 1B 5B 32 37 3B 31 3A 33 75] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-repeat-event"></a>

## ❌ Distinguishing a repeated key from its first press

Holding Escape sends a first press, then repeats, then a release. With event types enabled a program can tell them apart. The library cross-check encodes explicit events; it does not measure a physical hold.

**What you should see:** The Gesture line says to hold Escape once. The observed bytes start with ESC \[ 27 u (or an explicit first press), followed by one or more reports ending in :2u and a final :3u. The number of repeats can vary. On the repeat-off control there are none.

![Distinguishing a repeated key from its first press on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/bd/bdd14eb24ef698322281c522b82ea3381265ee361ecb07519f71e3ccb5d80da4.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 2 7 u + ESC [ 2 7 ; 1 : 3 u` or `ESC [ 2 7 ; 1 : 1 u + ESC [ 2 7 ; 1 : 3 u`; it sent `ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u`
- Test *demo*: expected the terminal to send `ESC [ 2 7 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 3 u` or `ESC [ 2 7 ; 1 : 1 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 3 u`; it sent `ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u + ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u + ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u + ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u + ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u + ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u + ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u + ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u + ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u + ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u + ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/repeat-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/repeat-event` · status draft · tests `kitty-keyboard-protocol/keyboard/repeat-event#scored` ❌, `kitty-keyboard-protocol/keyboard/repeat-event#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T235909Z-efcc`, single cold capture, recorded 2026-12-19T23:59:09Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 79cc3f7cc06dabd4971c594e373b52311953a5a05938892a4c392924122a34db.
- Exact check for test `kitty-keyboard-protocol/keyboard/repeat-event#scored`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 50 55 117 27 91 50 55 59 49 58 51 117)   (:BYTES 27 91 50 55 59 49 58 49 117 27 91 50 55 59 49 58 51 117)))`; input bytes `ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u (fail) [hex: 1B 5B 32 37 3B 31 75 1B 5B 32 37 3B 31 3A 33 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/repeat-event#demo`: expected `(:INPUT  (:ONE-OF   (:BYTES 27 91 50 55 117 27 91 50 55 59 49 58 50 117 27 91 50 55 59 49 58 50    117 27 91 50 55 59 49 58 50 117 27 91 50 55 59 49 58 50 117 27 91 50 55 59    49 58 50 117 27 91 50 55 59 49 58 50 117 27 91 50 55 59 49 58 50 117 27 91    50 55 59 49 58 50 117 27 91 50 55 59 49 58 50 117 27 91 50 55 59 49 58 50    117 27 91 50 55 59 49 58 51 117)   (:BYTES 27 91 50 55 59 49 58 49 117 27 91 50 55 59 49 58 50 117 27 91 50 55    59 49 58 50 117 27 91 50 55 59 49 58 50 117 27 91 50 55 59 49 58 50 117 27    91 50 55 59 49 58 50 117 27 91 50 55 59 49 58 50 117 27 91 50 55 59 49 58 50    117 27 91 50 55 59 49 58 50 117 27 91 50 55 59 49 58 50 117 27 91 50 55 59    49 58 50 117 27 91 50 55 59 49 58 51 117)))`; input bytes `ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u + ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u + ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u + ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u + ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u + ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u + ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u + ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u + ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u + ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u + ESC [ 2 7 ; 1 u + ESC [ 2 7 ; 1 : 3 u (fail) [hex: 1B 5B 32 37 3B 31 75 1B 5B 32 37 3B 31 3A 33 75 1B 5B 32 37 3B 31 75 1B 5B 32 37 3B 31 3A 33 75 1B 5B 32 37 3B 31 75 1B 5B 32 37 3B 31 3A 33 75 1B 5B 32 37 3B 31 75 1B 5B 32 37 3B 31 3A 33 75 1B 5B 32 37 3B 31 75 1B 5B 32 37 3B 31 3A 33 75 1B 5B 32 37 3B 31 75 1B 5B 32 37 3B 31 3A 33 75 1B 5B 32 37 3B 31 75 1B 5B 32 37 3B 31 3A 33 75 1B 5B 32 37 3B 31 75 1B 5B 32 37 3B 31 3A 33 75 1B 5B 32 37 3B 31 75 1B 5B 32 37 3B 31 3A 33 75 1B 5B 32 37 3B 31 75 1B 5B 32 37 3B 31 3A 33 75 1B 5B 32 37 3B 31 75 1B 5B 32 37 3B 31 3A 33 75] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-replace-flags"></a>

## ✅ Replacing keyboard settings

A program can replace its keyboard settings instead of adding to them. The demo tries several settings, including turning them all off, and finishes with setting 8; the answer should contain 8.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 8 u.

![Replacing keyboard settings on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/e1/e1197e21a0f26d88e0b6517e71640312a0a769ea4ff570a5661fdee1474b19e0.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/replace-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/replace-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/replace-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/replace-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T132015Z-592a`, single session with resets between cases, recorded 2026-12-19T13:20:15Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6121089e0673f648025902867c1f1f59148bd6fee3dcc2c261f7cc3537d5f64.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-shifted-alternate-key"></a>

## ✅ How Shift changes a shortcut report

Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. Other terminals may omit the uppercase letter. The demo uses one key tap: Tap and release I while holding Ctrl and Shift.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

![How Shift changes a shortcut report on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/cd/cd21263c40dda51a024da5b4c309d5f8f10e312e95e3d484dd0fa1f748489f91.png)

Rows expected: 1. Stimuli admitted: 2. Stimuli proven delivered: 2. Rows matched: 1.

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/shifted-alternate-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/shifted-alternate-key` · status verified · tests `kitty-keyboard-protocol/keyboard/shifted-alternate-key#i` ✅, `kitty-keyboard-protocol/keyboard/shifted-alternate-key#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T151856Z-92d9`, primary cold run of a paired acquisition, recorded 2026-11-27T15:18:56Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-stack-underflow"></a>

## ✅ Resetting settings after popping past saved levels

Restoring more saved keyboard settings than exist should turn all extra features off. The demo saves one level, restores two, and tries once more; both final answers should contain 0.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 0 u.

![Resetting settings after popping past saved levels on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/02/02e00beae3b233d60aa06684a163ede434ad7505cf536a073795b7e413e1a8e4.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/stack-underflow/README.md)

<sub>`kitty-keyboard-protocol/keyboard/stack-underflow` · status verified · tests `kitty-keyboard-protocol/keyboard/stack-underflow#scored` ✅, `kitty-keyboard-protocol/keyboard/stack-underflow#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T132015Z-592a`, single session with resets between cases, recorded 2026-12-19T13:20:15Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d6121089e0673f648025902867c1f1f59148bd6fee3dcc2c261f7cc3537d5f64.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-super-hyper-meta-mask"></a>

## ❌ Separate bits for Super, Hyper and Meta

Super, Hyper and Meta each have their own modifier bit. Pressing them together combines those bits, and reporting all keys also identifies the modifier keys themselves. The demo shows one gesture: Tap A while holding Super.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![Separate bits for Super, Hyper and Meta on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/bc/bc2f906d5e92879fdd384a299775a090f84da243cc1188f588c7c1241df4ce6d.png)

- Test *super*: Neither cold run matched the expected response.
- Test *hyper*: Neither cold run matched the expected response.
- Test *meta*: Neither cold run matched the expected response.
- Test *super-and-hyper-and-meta*: Neither cold run matched the expected response.
- Test *demo*: Neither cold run matched the expected response.

**What went wrong**

- Test *super*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *hyper*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *meta*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *super-and-hyper-and-meta*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *demo*: expected the terminal to send `ESC [ 5 7 4 4 4 ; 9 u + ESC [ 9 7 ; 9 u`; it sent `ESC [ 5 7 4 4 4 ; 1 u + ESC [ 9 7 ; 9 u`

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 4. Stimuli admitted: 4. Stimuli proven delivered: 4. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/super-hyper-meta-mask/README.md)

<sub>`kitty-keyboard-protocol/keyboard/super-hyper-meta-mask` · status verified · tests `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#hyper` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#meta` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super-and-hyper-and-meta` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T151856Z-92d9`, primary cold run of a paired acquisition, recorded 2026-11-27T15:18:56Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#hyper`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#meta`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super-and-hyper-and-meta`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#demo`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 52 59 57 117 27 91 57 55 59 57 117))`; input bytes `ESC [ 5 7 4 4 4 ; 1 u + ESC [ 9 7 ; 9 u (fail) [hex: 1B 5B 35 37 34 34 34 3B 31 75 1B 5B 39 37 3B 39 75] (gui)`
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
| kitty-keyboard-protocol | 44.7% (17/38) | 100% (38/38) | 38 | 17 | 21 | 0 | 0 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | 44.7% (17/38) | 100% (38/38) | 38 | 17 | 21 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-keyboard-protocol | 66.7% (16/24) | 100% (24/24) | 24 | 16 | 8 | 0 | 0 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | 66.7% (16/24) | 100% (24/24) | 24 | 16 | 8 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-21T111958Z-d362`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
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
- Run `2026-12-21T111318Z-e43a`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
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
- Run `2026-12-21T111055Z-884d`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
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
- Run `2026-12-20T082727Z-a6d4`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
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
- Run `2026-12-20T081842Z-e481`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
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
- Run `2026-12-19T235909Z-efcc`: single cold capture · no level limit · 1 behaviour
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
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
- Run `2026-12-19T132015Z-592a`: single session with resets between cases · no level limit · 20 behaviours
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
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
- Run `2026-11-27T151856Z-92d9`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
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
- Run `2026-11-27T151323Z-cb92`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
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
- Run `2026-11-27T151041Z-07db`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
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
- Run `2026-11-27T145755Z-8554`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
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
- Run `2026-11-27T112911Z-538a`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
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
- Run `2026-11-27T112619Z-9944`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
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
- Run `2026-11-27T112326Z-ebbf`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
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
- Run `2026-11-27T112036Z-ae19`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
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
- Run `2026-11-27T110630Z-a82a`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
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
- Run `2026-11-27T110257Z-5724`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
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
| `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-left` | pass | fail |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-left` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#minus` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#equal` | pass | fail |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-separator` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f13` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f14` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f15` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f16` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f17` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f18` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f19` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f20` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f21` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f22` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f23` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f24` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f25` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f26` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f27` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f28` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f29` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f30` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f31` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f32` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f33` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f34` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f35` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play-pause` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#underscore` | pass | fail |
| `kitty-keyboard-protocol/keyboard/repeat-event#scored` | pass | fail |
| `kitty-keyboard-protocol/keyboard/repeat-event#demo` | pass | fail |
| `kitty-keyboard-protocol/keyboard/all-keys-as-escape#scored` | pass | fail |
| `kitty-keyboard-protocol/keyboard/all-keys-as-escape#demo` | pass | fail |
| `kitty-keyboard-protocol/keyboard/associated-text#scored` | pass | fail |
| `kitty-keyboard-protocol/keyboard/associated-text#demo` | pass | fail |
| `kitty-keyboard-protocol/keyboard/disambiguated-escape#scored` | pass | fail |
| `kitty-keyboard-protocol/keyboard/disambiguated-escape#demo` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-table#scored` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-table#demo` | pass | fail |
| `kitty-keyboard-protocol/keyboard/release-event#scored` | pass | fail |
| `kitty-keyboard-protocol/keyboard/release-event#demo` | pass | fail |
| `kitty-keyboard-protocol/keyboard/editing-key-release-gated#demo` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#demo` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#delete` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#insert` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-down` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-up` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f1` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f10` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f2` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f3` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f4` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f5` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f6` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f7` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f8` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f9` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#m` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#n` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#t` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#delete` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#demo` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#down` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#end` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#escape` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f1` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f10` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f11` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f12` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f2` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f3` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f4` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f5` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f6` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f7` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f8` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f9` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#home` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#insert` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#left` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#lower-volume` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#media-fast-forward` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#media-pause` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#media-record` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#media-rewind` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#media-stop` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-next` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-previous` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#menu` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#mute-volume` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#page-down` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#page-up` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#pause` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#print-screen` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#raise-volume` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#right` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#up` | fail | missing |

Prerequisite-blocked: 0. These cases did not execute; they are neither passes nor measured terminal failures.
