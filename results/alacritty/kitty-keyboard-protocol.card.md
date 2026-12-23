# How Alacritty in an isolated X11 window did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

Alacritty running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results counted 37 behaviours: 15 pass, 22 fail. 1 more was measured only in part and is not counted.

<sub>Verification of the rules themselves: 24 verified; 14 draft.</sub>

<sub>ttest scorecard · terminal `alacritty` 0.17.0 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 37 of the 39 behaviours in [kitty comprehensive keyboard protocol (CSI u progressive enhancement)](../../library/README.md#kitty-keyboard-protocol). 1 more was measured only in part and is not counted. The remaining one has not been run on Alacritty in an isolated X11 window for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Reporting a letter as a key rather than text](#kitty-keyboard-protocol-keyboard-all-keys-as-escape) | Instead of receiving a typed letter, a program can ask to receive the identity of the key. |
| ✅ pass | [Including a shifted shortcut identity](#kitty-keyboard-protocol-keyboard-alternate-key-identity) | A shortcut can have both an ordinary and a shifted identity. |
| ✅ pass | [Including the typed letter inside a key report](#kitty-keyboard-protocol-keyboard-associated-text) | A program can ask for both the key identity and the letter it would type in one report. |
| ✅ pass | [A shortcut can report its US key position](#kitty-keyboard-protocol-keyboard-base-layout-alternate-key) | Changing the active layout changes which letter the key produces. |
| ❌ fail | [Turning off selected keyboard settings](#kitty-keyboard-protocol-keyboard-clear-selected-flags) | A program can turn off selected keyboard features without disturbing the others. |
| ✅ pass | [Does the terminal answer the keyboard question first?](#kitty-keyboard-protocol-keyboard-detect-before-da1) | Two questions go out together. |
| ✅ pass | [Distinguishing shortcuts from typed text](#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords) | Disambiguation gives shortcuts and Escape explicit reports, so programs can distinguish them from characters with the same legacy bytes. |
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
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Traditional function-key reports](#kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12) | The twelve function keys send short legacy reports.<br>*The two runs did not measure every required step for this rule.* |
| ❌ fail | [Typing with the keypad in legacy mode](#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence) | In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row. |
| ❌ fail | [Traditional shortcuts on printable keys](#kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix) | A modifier can turn a letter, digit or punctuation key into its shifted character, add an escape prefix, or send a control byte. |
| ❌ fail | [Caps Lock and Num Lock in key reports](#kitty-keyboard-protocol-keyboard-lock-modifier-bits) | An escape-code report can name the active locks. |
| ❌ fail | [When a modifier reports itself](#kitty-keyboard-protocol-keyboard-modifier-as-key) | Tapping a modifier is normally silent. |
| ✅ pass | [Combining Shift and Control in a key report](#kitty-keyboard-protocol-keyboard-modifier-mask) | A key report can identify several held modifier keys together. |
| ❌ fail | [Restoring several saved settings at once](#kitty-keyboard-protocol-keyboard-multi-pop) | A program can discard several temporary keyboard settings in one operation. |
| ❌ fail | [Restoring nested keyboard settings in order](#kitty-keyboard-protocol-keyboard-nested-stack) | Programs can save settings inside other temporary settings, like putting one bookmark inside another. |
| ❌ fail | [Adding keyboard settings without clearing others](#kitty-keyboard-protocol-keyboard-or-flags) | A program can enable additional keyboard features without losing those already enabled. |
| ❌ fail | [Restoring one saved keyboard setting](#kitty-keyboard-protocol-keyboard-pop-default-one) | A program can restore its last saved keyboard settings. |
| ❌ fail | [Saving settings with a temporary empty mask](#kitty-keyboard-protocol-keyboard-push-default-zero) | A program can save the current keyboard settings and temporarily turn all extra features off. |
| ❌ fail | [Reading the current keyboard settings](#kitty-keyboard-protocol-keyboard-query-current-flags) | Programs can ask which keyboard features are enabled without changing them. |
| ✅ pass | [Reporting when Escape is released](#kitty-keyboard-protocol-keyboard-release-event) | A program can ask when a key is released, not just when it is pressed. |
| ✅ pass | [Distinguishing a repeated key from its first press](#kitty-keyboard-protocol-keyboard-repeat-event) | Holding Escape sends a first press, then repeats, then a release. |
| ❌ fail | [Replacing keyboard settings](#kitty-keyboard-protocol-keyboard-replace-flags) | A program can replace its keyboard settings instead of adding to them. |
| ✅ pass | [How Shift changes a shortcut report](#kitty-keyboard-protocol-keyboard-shifted-alternate-key) | Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. |
| ❌ fail | [Resetting settings after popping past saved levels](#kitty-keyboard-protocol-keyboard-stack-underflow) | Restoring more saved keyboard settings than exist should turn all extra features off. |
| ❌ fail | [Separate bits for Super, Hyper and Meta](#kitty-keyboard-protocol-keyboard-super-hyper-meta-mask) | Super, Hyper and Meta each have their own modifier bit. |

<a id="kitty-keyboard-protocol-keyboard-all-keys-as-escape"></a>

## ✅ Reporting a letter as a key rather than text

Instead of receiving a typed letter, a program can ask to receive the identity of the key. The demo taps the A key without Shift; the expected report contains 97, the number for lowercase a.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting a letter as a key rather than text on Alacritty in an isolated X11 window (test demo)](../media/94/947922f4ecd2eed046135bce2be20884bb2e737e34d379c5eb374a431a319c61.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/all-keys-as-escape/README.md)

<sub>`kitty-keyboard-protocol/keyboard/all-keys-as-escape` · status verified · tests `kitty-keyboard-protocol/keyboard/all-keys-as-escape#scored` ✅, `kitty-keyboard-protocol/keyboard/all-keys-as-escape#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T150250Z-2067`, single session with resets between cases, recorded 2026-12-19T15:02:50Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment acff8d35e4d0673e1dfcb88cbacdd85f606e4f06025d21ffebce59127fe0c6f6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-alternate-key-identity"></a>

## ✅ Including a shifted shortcut identity

A shortcut can have both an ordinary and a shifted identity. The demo taps Control-Shift-I using the US keyboard layout; the report keeps lowercase i as 105 and may also include uppercase I as 73.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The shifted identity may be absent; a redundant US base identity is also accepted.

![Including a shifted shortcut identity on Alacritty in an isolated X11 window (test demo)](../media/72/72a17aa1a82678eb9fb46c0c2246c54d657cedf1d37279b54c4a1c82d82c66b0.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/alternate-key-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/alternate-key-identity` · status verified · tests `kitty-keyboard-protocol/keyboard/alternate-key-identity#scored` ✅, `kitty-keyboard-protocol/keyboard/alternate-key-identity#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T150250Z-2067`, single session with resets between cases, recorded 2026-12-19T15:02:50Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment acff8d35e4d0673e1dfcb88cbacdd85f606e4f06025d21ffebce59127fe0c6f6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-associated-text"></a>

## ✅ Including the typed letter inside a key report

A program can ask for both the key identity and the letter it would type in one report. The demo taps A without Shift; the expected report contains 97 twice, for the key and for lowercase a.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The observed report may spell out the default modifier as 1 between the two semicolons. ESC means the escape byte, and 0x0D means carriage return.

![Including the typed letter inside a key report on Alacritty in an isolated X11 window (test demo)](../media/88/886fee8b2d41f75cf218a45f1adb8692c61b4ebef623383c5132dadcaac57dd8.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/associated-text/README.md)

<sub>`kitty-keyboard-protocol/keyboard/associated-text` · status verified · tests `kitty-keyboard-protocol/keyboard/associated-text#scored` ✅, `kitty-keyboard-protocol/keyboard/associated-text#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T150250Z-2067`, single session with resets between cases, recorded 2026-12-19T15:02:50Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment acff8d35e4d0673e1dfcb88cbacdd85f606e4f06025d21ffebce59127fe0c6f6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-base-layout-alternate-key"></a>

## ✅ A shortcut can report its US key position

Changing the active layout changes which letter the key produces. The demo holds Ctrl and taps the US Y position while German is active. The report gives both letters, even though Shift is not held.

**What you should see:** The first byte line shows Kitty's expected report: 122 names lowercase Z and 121 names lowercase Y. The empty slot between the two colons means there is no shifted letter. The second line shows what the terminal actually sent. ESC names the escape byte.

![A shortcut can report its US key position on Alacritty in an isolated X11 window (test demo)](../media/3f/3fa41644aff2ac799b3085b03c291b3d3d88a99aef496d674b07ee99caed0faa.png)

Rows expected: 1. Stimuli admitted: 3. Stimuli proven delivered: 3. Rows matched: 1.

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/base-layout-alternate-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/base-layout-alternate-key` · status verified · tests `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#y` ✅, `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T143602Z-8147`, primary cold run of a paired acquisition, recorded 2026-11-27T14:36:02Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment efe65e7154dc41ccf57111e6b677790044f7a51987b18927cd64ad86c9397423.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-clear-selected-flags"></a>

## ❌ Turning off selected keyboard settings

A program can turn off selected keyboard features without disturbing the others. The demo enables all five features, then removes features 1 and 2; the remaining settings add up to 28.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 2 8 u.

![Turning off selected keyboard settings on Alacritty in an isolated X11 window (test demo)](../media/5c/5c2d79dff7c6b32dabb11ba826b42fdbe2566ae2f789f9029707ffd367adcc1e.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: expected an answer like `ESC [ ? 3 1 u`; it answered `ESC [ ? 0 u`
- Test *scored*: expected an answer like `ESC [ ? 3 1 u`; it answered `ESC [ ? 0 u`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/clear-selected-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/clear-selected-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/clear-selected-flags#demo` ❌, `kitty-keyboard-protocol/keyboard/clear-selected-flags#scored` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T204618Z-c069`, primary cold run of a paired acquisition, recorded 2026-11-16T20:46:18Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 9318f6762217a6a71c7bce79f7de0dd27cc0a6bb51305744ccbc4ad096dbdd1e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-detect-before-da1"></a>

## ✅ Does the terminal answer the keyboard question first?

Two questions go out together. A terminal that understands the keyboard question should answer it before giving its identity. An identity alone means no keyboard answer was seen within the window.

**What you should see:** The demo shows the two questions in words and the actual reply bytes. Look for a number followed by u before the identity ending in c. Zero is a valid answer.

![Does the terminal answer the keyboard question first? on Alacritty in an isolated X11 window (test demo)](../media/54/54a84fd7e91e985383fa8d306196ba4ebdbc72b58aae84c067283814534f9b8c.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/detect-before-da1/README.md)

<sub>`kitty-keyboard-protocol/keyboard/detect-before-da1` · status draft · tests `kitty-keyboard-protocol/keyboard/detect-before-da1#scored` ✅, `kitty-keyboard-protocol/keyboard/detect-before-da1#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T123359Z-6fad`, single session with resets between cases, recorded 2026-12-19T12:33:59Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 9cbb8e5ed8dab0e67befe6bfa6e2beb0f9ddd6964cc5c3819ec99803765a95bd.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords"></a>

## ✅ Distinguishing shortcuts from typed text

Disambiguation gives shortcuts and Escape explicit reports, so programs can distinguish them from characters with the same legacy bytes. Plain text and the default Enter, Tab and Backspace bytes stay unchanged. The demo uses one key tap: Tap Control+Space with disambiguation.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Distinguishing shortcuts from typed text on Alacritty in an isolated X11 window (test demo)](../media/e4/e4354ea38e1932ccf39c6cfb42776869b70dcbc28c8e42c362b57bd0dddfa5cb.png)

Rows expected: 8. Stimuli admitted: 30. Stimuli proven delivered: 30. Rows matched: 8.

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#escape` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#i` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#semicolon` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#digit-3` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#space` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#enter` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#tab` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#backspace` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T094659Z-c9d6`, primary cold run of a paired acquisition, recorded 2026-11-27T09:46:59Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment efe65e7154dc41ccf57111e6b677790044f7a51987b18927cd64ad86c9397423.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-control-i"></a>

## ✅ Telling Control-I apart from Tab

Control-I and Tab usually send the same character. The demo asks to tell them apart, then taps Control-I; the report should identify lowercase i as 105 and Control as 5.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Control-I apart from Tab on Alacritty in an isolated X11 window (test demo)](../media/c4/c4790d89ec4ff4de79572045ab6f45b4b2b6ad5da58a9cd960558abcd5c67085.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-control-i/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-control-i` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-control-i#scored` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-control-i#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T150250Z-2067`, single session with resets between cases, recorded 2026-12-19T15:02:50Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment acff8d35e4d0673e1dfcb88cbacdd85f606e4f06025d21ffebce59127fe0c6f6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-escape"></a>

## ✅ Telling Escape apart from the start of a command

An Escape key can otherwise look like the beginning of a terminal command. The demo requests an unmistakable key report and taps Escape; the report should contain 27 instead of sending a lone escape byte.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Escape apart from the start of a command on Alacritty in an isolated X11 window (test demo)](../media/80/8030fdcbcfd26eee17a04c93a9fbc4a6c3a0544525fa92d354d0cf104bd2c884.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-escape/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-escape` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-escape#scored` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-escape#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T150250Z-2067`, single session with resets between cases, recorded 2026-12-19T15:02:50Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment acff8d35e4d0673e1dfcb88cbacdd85f606e4f06025d21ffebce59127fe0c6f6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-editing-key-release-gated"></a>

## ✅ When Enter, Tab and Backspace report releases

Turning on event reporting alone does not make the editing keys report releases. They need both escape-code reporting for all keys and event reporting to send the extra release bytes. The demo uses one key tap: Tap and release Enter with both options on.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

*No screenshot was captured for this behaviour in this run.*

![When Enter, Tab and Backspace report releases on Alacritty in an isolated X11 window (test demo)](../media/73/730a0d37a3ec0599eb92d26a44d7e909445363109c94305be93592b386eda933.png)

Rows expected: 3. Stimuli admitted: 9. Stimuli proven delivered: 9. Rows matched: 3.

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/editing-key-release-gated/README.md)

<sub>`kitty-keyboard-protocol/keyboard/editing-key-release-gated` · status verified · tests `kitty-keyboard-protocol/keyboard/editing-key-release-gated#enter` ✅, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#tab` ✅, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#backspace` ✅, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T094659Z-c9d6`, primary cold run of a paired acquisition, recorded 2026-11-27T09:46:59Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment efe65e7154dc41ccf57111e6b677790044f7a51987b18927cd64ad86c9397423.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-functional-key-codes"></a>

## ❌ Codes for keys that do not type text

With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key. The demo uses one key tap: Tap and release F6.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *media-play-pause*: expected the terminal to send `ESC [ 5 7 4 3 0 u`; it sent nothing

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 65. Stimuli admitted: 24. Stimuli proven delivered: 24. Rows matched: 23.

**Other recorded cases** These cases come from separate runs. They do not contribute to the rule’s score or delivery counts.

| Case | Result | Capture | Target | Run |
|---|---|---|---|---|
| `escape` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T143602Z-8147` |
| `enter` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T143602Z-8147` |
| `tab` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T143602Z-8147` |
| `backspace` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T143602Z-8147` |
| `insert` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T143602Z-8147` |
| `delete` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T143602Z-8147` |
| `page-up` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T143602Z-8147` |
| `page-down` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T143602Z-8147` |
| `up` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T143602Z-8147` |
| `down` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T143602Z-8147` |
| `right` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T143826Z-d3e4` |
| `left` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T143826Z-d3e4` |
| `home` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T143826Z-d3e4` |
| `end` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T143826Z-d3e4` |
| `print-screen` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T143826Z-d3e4` |
| `pause` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T143826Z-d3e4` |
| `menu` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T143826Z-d3e4` |
| `f1` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T143826Z-d3e4` |
| `f2` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T143826Z-d3e4` |
| `f3` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T143826Z-d3e4` |
| `f4` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T143826Z-d3e4` |
| `f5` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T143826Z-d3e4` |
| `f6` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T144049Z-4b0b` |
| `f7` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T144049Z-4b0b` |
| `f8` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T144049Z-4b0b` |
| `f9` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T144049Z-4b0b` |
| `f10` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T144049Z-4b0b` |
| `f11` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T144049Z-4b0b` |
| `f12` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T144049Z-4b0b` |
| `media-play` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T144049Z-4b0b` |
| `media-pause` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T144049Z-4b0b` |
| `media-reverse` | Input unconfirmed | Shared session | kitty-keyboard-protocol | `2026-12-19T123359Z-6fad` |
| `media-stop` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T144049Z-4b0b` |
| `media-fast-forward` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T144049Z-4b0b` |
| `media-rewind` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T144049Z-4b0b` |
| `media-track-next` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T144312Z-228e` |
| `media-track-previous` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T144312Z-228e` |
| `media-record` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T144312Z-228e` |
| `lower-volume` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T144312Z-228e` |
| `raise-volume` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T144312Z-228e` |
| `mute-volume` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T144312Z-228e` |
| `demo` | ✅ pass | Two launches | kitty-keyboard-protocol | `2026-11-27T144312Z-228e` |

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-codes/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-codes` · status draft · tests `kitty-keyboard-protocol/keyboard/functional-key-codes#f13` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f14` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f15` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f16` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f17` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f18` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f19` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f20` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f21` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f22` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f23` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f24` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f25` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f26` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f27` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f28` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f29` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f30` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f31` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f32` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f33` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f34` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f35` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play-pause` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T083540Z-20e5`, primary cold run of a paired acquisition, recorded 2026-12-20T08:35:40Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 4f58cc8efbe8184d3b6ceebf265334b9eb8c20bbe1d680a193484594bab0737e.
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play-pause`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 48 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-functional-key-table"></a>

## ✅ Keeping function-key endings distinct

Not every key report ends in the letter u. The demo taps F3 with unambiguous reporting enabled; its report should contain 13 and end with a tilde.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Keeping function-key endings distinct on Alacritty in an isolated X11 window (test demo)](../media/ef/ef4b26c0653f115b8dd3b8f11933db4e989b1fb7b850ed456744ddb660e08158.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-table/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-table` · status verified · tests `kitty-keyboard-protocol/keyboard/functional-key-table#scored` ✅, `kitty-keyboard-protocol/keyboard/functional-key-table#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T150250Z-2067`, single session with resets between cases, recorded 2026-12-19T15:02:50Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment acff8d35e4d0673e1dfcb88cbacdd85f606e4f06025d21ffebce59127fe0c6f6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-independent-screen-stacks"></a>

## ❌ Keeping main and alternate screen settings separate

A full-screen program has its own saved keyboard settings, separate from the normal screen. The demo temporarily switches screens and changes both settings, then returns and restores the normal screen setting to 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Keeping main and alternate screen settings separate on Alacritty in an isolated X11 window (test demo)](../media/74/7403f70222a30f3819c7727cb48c3809f7141dc01265f498d8034a5eee2257a2.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: expected an answer like `ESC [ ? 1 u`; it answered `ESC [ ? 0 u`
- Test *scored*: expected an answer like `ESC [ ? 1 u`; it answered `ESC [ ? 0 u`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/independent-screen-stacks/README.md)

<sub>`kitty-keyboard-protocol/keyboard/independent-screen-stacks` · status verified · tests `kitty-keyboard-protocol/keyboard/independent-screen-stacks#demo` ❌, `kitty-keyboard-protocol/keyboard/independent-screen-stacks#scored` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T204713Z-697c`, primary cold run of a paired acquisition, recorded 2026-11-16T20:47:13Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 9318f6762217a6a71c7bce79f7de0dd27cc0a6bb51305744ccbc4ad096dbdd1e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-keypad-distinct-identity"></a>

## ❌ The number pad can report its own keys

The same number-pad key can type a number or act as navigation. Reporting every key as an escape code keeps the keypad identity distinct at either Num Lock setting. The demo shows one gesture: Tap keypad 1 with Num Lock off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *kp-0*: expected the terminal to send `0`; it sent `ESC [ 5 7 3 9 9 u`
- Test *kp-1*: expected the terminal to send `1`; it sent `ESC [ 5 7 4 0 0 u`
- Test *kp-2*: expected the terminal to send `2`; it sent `ESC [ 5 7 4 0 1 u`
- Test *kp-3*: expected the terminal to send `3`; it sent `ESC [ 5 7 4 0 2 u`
- Test *kp-4*: expected the terminal to send `4`; it sent `ESC [ 5 7 4 0 3 u`
- Test *kp-5*: expected the terminal to send `ESC [ E` or `ESC [ 5 7 4 2 7 ~`; it sent nothing
- Test *kp-6*: expected the terminal to send `6`; it sent `ESC [ 5 7 4 0 5 u`
- Test *kp-7*: expected the terminal to send `7`; it sent `ESC [ 5 7 4 0 6 u`
- Test *kp-8*: expected the terminal to send `8`; it sent `ESC [ 5 7 4 0 7 u`
- Test *kp-9*: expected the terminal to send `9`; it sent `ESC [ 5 7 4 0 8 u`
- Test *kp-add*: expected the terminal to send `+`; it sent `ESC [ 5 7 4 1 3 u`
- Test *kp-decimal*: expected the terminal to send `.`; it sent `ESC [ 5 7 4 0 9 u`
- Test *kp-divide*: expected the terminal to send `/`; it sent `ESC [ 5 7 4 1 0 u`
- Test *kp-enter*: expected the terminal to send `0x0D`; it sent `0x0A`
- Test *kp-equal*: expected the terminal to send `=`; it sent `ESC [ 5 7 4 1 5 u`
- Test *kp-multiply*: expected the terminal to send `*`; it sent `ESC [ 5 7 4 1 1 u`
- Test *kp-separator*: expected the terminal to send `,`; it sent `ESC [ 4 4 u`
- Test *kp-subtract*: expected the terminal to send `-`; it sent `ESC [ 5 7 4 1 2 u`

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 18. Stimuli admitted: 60. Stimuli proven delivered: 60. Rows matched: 0.

**Other recorded cases** These cases come from separate runs. They do not contribute to the rule’s score or delivery counts.

| Case | Result | Capture | Target | Run |
|---|---|---|---|---|
| `demo` | ✅ pass | Two launches | kitty-keyboard-protocol | `2026-12-22T231613Z-8e88` |

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/keypad-distinct-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/keypad-distinct-identity` · status draft · tests `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-0` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-1` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-2` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-3` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-4` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-5` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-6` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-7` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-8` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-9` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-add` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-decimal` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-divide` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-enter` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-equal` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-multiply` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-separator` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-subtract` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T231641Z-8dac`, primary cold run of a paired acquisition, recorded 2026-12-22T23:16:41Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a332c990ea5862803a4f4c4dd888f7f31eca245`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 86c2641ed43bf0d1185e6bf19a7408fa6998524a858cca12597dc5c2b58947fd.
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-5`: An earlier tap had no pinned terminfo bytes. A later tap failed its own byte check.
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-0`: expected `(:INPUT (:BYTES 48))`; input bytes `ESC [ 5 7 3 9 9 u (fail) [hex: 1B 5B 35 37 33 39 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-1`: expected `(:INPUT (:BYTES 49))`; input bytes `ESC [ 5 7 4 0 0 u (fail) [hex: 1B 5B 35 37 34 30 30 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-2`: expected `(:INPUT (:BYTES 50))`; input bytes `ESC [ 5 7 4 0 1 u (fail) [hex: 1B 5B 35 37 34 30 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-3`: expected `(:INPUT (:BYTES 51))`; input bytes `ESC [ 5 7 4 0 2 u (fail) [hex: 1B 5B 35 37 34 30 32 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-4`: expected `(:INPUT (:BYTES 52))`; input bytes `ESC [ 5 7 4 0 3 u (fail) [hex: 1B 5B 35 37 34 30 33 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-5`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 69) (:BYTES 27 91 53 55 52 50 55 126)))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-6`: expected `(:INPUT (:BYTES 54))`; input bytes `ESC [ 5 7 4 0 5 u (fail) [hex: 1B 5B 35 37 34 30 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-7`: expected `(:INPUT (:BYTES 55))`; input bytes `ESC [ 5 7 4 0 6 u (fail) [hex: 1B 5B 35 37 34 30 36 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-8`: expected `(:INPUT (:BYTES 56))`; input bytes `ESC [ 5 7 4 0 7 u (fail) [hex: 1B 5B 35 37 34 30 37 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-9`: expected `(:INPUT (:BYTES 57))`; input bytes `ESC [ 5 7 4 0 8 u (fail) [hex: 1B 5B 35 37 34 30 38 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-add`: expected `(:INPUT (:BYTES 43))`; input bytes `ESC [ 5 7 4 1 3 u (fail) [hex: 1B 5B 35 37 34 31 33 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-decimal`: expected `(:INPUT (:BYTES 46))`; input bytes `ESC [ 5 7 4 0 9 u (fail) [hex: 1B 5B 35 37 34 30 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-divide`: expected `(:INPUT (:BYTES 47))`; input bytes `ESC [ 5 7 4 1 0 u (fail) [hex: 1B 5B 35 37 34 31 30 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-enter`: expected `(:INPUT (:BYTES 13))`; input bytes `0x0A (fail) [hex: 0A] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-equal`: expected `(:INPUT (:BYTES 61))`; input bytes `ESC [ 5 7 4 1 5 u (fail) [hex: 1B 5B 35 37 34 31 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-multiply`: expected `(:INPUT (:BYTES 42))`; input bytes `ESC [ 5 7 4 1 1 u (fail) [hex: 1B 5B 35 37 34 31 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-separator`: expected `(:INPUT (:BYTES 44))`; input bytes `ESC [ 4 4 u (fail) [hex: 1B 5B 34 34 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-subtract`: expected `(:INPUT (:BYTES 45))`; input bytes `ESC [ 5 7 4 1 2 u (fail) [hex: 1B 5B 35 37 34 31 32 75] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-c0-keys"></a>

## ❌ Traditional Enter, Escape and Tab bytes

Enter, Escape, Backspace, Tab and Space can send a single byte rather than a named key report. The modifier combinations have their own legacy meanings. The demo uses one key tap: Tap Shift+Tab.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional Enter, Escape and Tab bytes on Alacritty in an isolated X11 window (test demo)](../media/fd/fd535fcf8f0360f4390cf709f089c1e9e7e170355be513ad032194ffb4f69f07.png)

- Test *backspace*: Neither cold run matched the expected response.
- Test *tab*: Neither cold run matched the expected response.
- Test *space*: Neither cold run matched the expected response.

**What went wrong**

- Test *backspace*: expected the terminal to send `ESC 0x7F`; it sent `ESC 0x08`
- Test *tab*: expected the terminal to send `ESC [ Z`; it sent nothing
- Test *space*: expected the terminal to send `0x00`; it sent nothing

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 5. Stimuli admitted: 30. Stimuli proven delivered: 30. Rows matched: 2.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-c0-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-c0-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-c0-keys#enter` ✅, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#escape` ✅, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#backspace` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#tab` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#space` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T094959Z-684b`, primary cold run of a paired acquisition, recorded 2026-11-27T09:49:59Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment efe65e7154dc41ccf57111e6b677790044f7a51987b18927cd64ad86c9397423.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#backspace`: expected `(:INPUT (:BYTES 27 127))`; input bytes `ESC 0x08 (fail) [hex: 1B 08] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#tab`: expected `(:INPUT (:BYTES 27 91 90))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#space`: expected `(:INPUT (:BYTES 0))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map"></a>

## ❌ Which bytes Control shortcuts send

Control changes selected letters, punctuation and digits into control bytes. Some digits retain their printable byte. The demo uses one key tap: Tap Control+I.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

*No screenshot was captured for this behaviour in this run.*

*No screenshot was captured for this behaviour in this run.*

*No screenshot was captured for this behaviour in this run.*

*No screenshot was captured for this behaviour in this run.*

![Which bytes Control shortcuts send on Alacritty in an isolated X11 window (test demo)](../media/95/95dcf2911a572c7d89786bc8a6530ce13b9e3178609f5a1f3924dff4a149a811.png)

- Test *underscore*: Neither cold run matched the expected response.
- Test *tilde*: Neither cold run matched the expected response.

**What went wrong**

- Test *digit-0*: expected the terminal to send `0`; it sent nothing
- Test *question-mark*: expected the terminal to send `ESC [ 4 7 ; 6 u`; it sent `?`
- Test *at-sign*: expected the terminal to send `ESC [ 5 0 ; 6 u`; it sent `0x00`
- Test *caret*: expected the terminal to send `ESC [ 5 4 ; 6 u`; it sent `0x1E`
- Test *underscore*: expected the terminal to send `ESC [ 4 5 ; 6 u`; it sent `0x1F`
- Test *tilde*: expected the terminal to send `ESC [ 9 6 ; 6 u`; it sent `0x1E`

Rows expected: 46. Stimuli admitted: 46. Stimuli proven delivered: 46. Rows matched: 40.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#slash` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-0` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-1` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-2` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-3` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-4` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-5` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-6` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-7` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-8` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-9` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#bracket-left` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#backslash` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#bracket-right` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#question-mark` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#at-sign` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#caret` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#underscore` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#tilde` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#a` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#b` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#c` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#d` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#e` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#f` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#g` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#h` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#i` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#j` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#k` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#l` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#m` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#n` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#o` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#p` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#q` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#r` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#s` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#t` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#u` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#v` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#w` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#x` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#y` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#z` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#space` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T095837Z-3b8c`, primary cold run of a paired acquisition, recorded 2026-11-27T09:58:37Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment efe65e7154dc41ccf57111e6b677790044f7a51987b18927cd64ad86c9397423.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-0`: expected `(:INPUT (:BYTES 48))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#question-mark`: expected `(:INPUT (:BYTES 27 91 52 55 59 54 117))`; input bytes `? (fail) [hex: 3F] (gui)`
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

*No screenshot was captured for this behaviour in this run.*

- Test *home*: Neither cold run matched the expected response.
- Test *end*: Neither cold run matched the expected response.

**What went wrong**

- Test *home*: expected the terminal to send `ESC [ 1 ; 2 H` or `ESC [ 7 ; 2 ~`; it sent nothing
- Test *end*: expected the terminal to send `ESC [ 1 ; 2 F` or `ESC [ 8 ; 2 ~`; it sent nothing

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 6. Stimuli admitted: 36. Stimuli proven delivered: 36. Rows matched: 4.

**Other recorded cases** These cases come from separate runs. They do not contribute to the rule’s score or delivery counts.

| Case | Result | Capture | Target | Run |
|---|---|---|---|---|
| `demo` | ✅ pass | Two launches | kitty-keyboard-protocol | `2026-11-27T100611Z-3a22` |

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#up` ✅, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#down` ✅, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#left` ✅, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#right` ✅, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#home` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#end` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T100328Z-c977`, primary cold run of a paired acquisition, recorded 2026-11-27T10:03:28Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment efe65e7154dc41ccf57111e6b677790044f7a51987b18927cd64ad86c9397423.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#home`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 49 59 50 72) (:BYTES 27 91 55 59 50 126)))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#end`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 49 59 50 70) (:BYTES 27 91 56 59 50 126)))`; input bytes `(empty capture) (fail) [hex: ] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-enter-exception"></a>

## ✅ Keeping Enter usable with disambiguation

Making ambiguous shortcuts distinct should still let Enter submit a command. The demo taps Enter with that feature enabled; it should send the ordinary carriage-return byte, displayed as 0x0D.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Keeping Enter usable with disambiguation on Alacritty in an isolated X11 window (test demo)](../media/92/929637d5bbd5e293fd1328135ff900389e8181fbed9e0fcf21a70fc866c7ad13.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-enter-exception/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-enter-exception` · status verified · tests `kitty-keyboard-protocol/keyboard/legacy-enter-exception#scored` ✅, `kitty-keyboard-protocol/keyboard/legacy-enter-exception#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T150250Z-2067`, single session with resets between cases, recorded 2026-12-19T15:02:50Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment acff8d35e4d0673e1dfcb88cbacdd85f606e4f06025d21ffebce59127fe0c6f6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys"></a>

## ❌ Arrow keys in normal mode

Without enhanced key reporting, the arrow, Home and End keys send cursor commands. A modifier adds a number to that command. The demo uses one key tap: Tap Up.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Arrow keys in normal mode on Alacritty in an isolated X11 window (test demo)](../media/be/be15d8d77bf90d25ebce83fb9409e6c363814c76b57dfdf86c04584aee482639.png)

**What went wrong**

- Test *end*: expected the terminal to send `ESC [ 1 ; 2 F` or `ESC [ 8 ; 2 ~`; it sent nothing
- Test *home*: expected the terminal to send `ESC [ 1 ; 2 H` or `ESC [ 7 ; 2 ~`; it sent nothing

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 6. Stimuli admitted: 29. Stimuli proven delivered: 29. Rows matched: 3.

**Other recorded cases** These cases come from separate runs. They do not contribute to the rule’s score or delivery counts.

| Case | Result | Capture | Target | Run |
|---|---|---|---|---|
| `down` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-12-22T231613Z-8e88` |

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#demo` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#end` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#home` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#left` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#right` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#up` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T231641Z-8dac`, primary cold run of a paired acquisition, recorded 2026-12-22T23:16:41Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a332c990ea5862803a4f4c4dd888f7f31eca245`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 86c2641ed43bf0d1185e6bf19a7408fa6998524a858cca12597dc5c2b58947fd.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#end`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 49 59 50 70) (:BYTES 27 91 56 59 50 126)))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#home`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 49 59 50 72) (:BYTES 27 91 55 59 50 126)))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys"></a>

## ❌ Traditional editing-key reports

Insert, Delete, Page Up, Page Down and Menu identify themselves with a number and a tilde. A modifier adds a second number. The demo uses one key tap: Tap Insert.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional editing-key reports on Alacritty in an isolated X11 window (test demo)](../media/ed/edf2a6fcc68653c408b07c0baee23657e5a3224436c2e7e7e704815aaec09db9.png)

- Test *menu*: Neither cold run matched the expected response.

**What went wrong**

- Test *menu*: expected the terminal to send `ESC [ 1 ; 2 S`; it sent nothing

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 5. Stimuli admitted: 1. Stimuli proven delivered: 1. Rows matched: 0.

**Other recorded cases** These cases come from separate runs. They do not contribute to the rule’s score or delivery counts.

| Case | Result | Capture | Target | Run |
|---|---|---|---|---|
| `insert` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T100611Z-3a22` |
| `delete` | ✅ pass | Measured twice | kitty-keyboard-protocol | `2026-11-27T100611Z-3a22` |
| `page-up` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T100611Z-3a22` |
| `page-down` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T100611Z-3a22` |

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#menu` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T100855Z-36c0`, primary cold run of a paired acquisition, recorded 2026-11-27T10:08:55Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment efe65e7154dc41ccf57111e6b677790044f7a51987b18927cd64ad86c9397423.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#menu`: expected `(:INPUT (:BYTES 27 91 49 59 50 83))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12"></a>

## ❔ Traditional function-key reports

The twelve function keys send short legacy reports. Depending on the key, the report ends in a letter or a tilde. The demo uses one key tap: Tap F3.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

*No screenshot was captured for this behaviour in this run.*

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 12. Stimuli admitted: 77. Stimuli proven delivered: 77. Rows matched: 11.

**Other recorded cases** These cases come from separate runs. They do not contribute to the rule’s score or delivery counts.

| Case | Result | Capture | Target | Run |
|---|---|---|---|---|
| `f3` | ❔ unobservable | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-12-20T083540Z-20e5` |
| `demo` | ✅ pass | Two launches | kitty-keyboard-protocol | `2026-11-27T101344Z-ff0c` |

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f1` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f10` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f11` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f12` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f2` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f4` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f5` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f6` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f7` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f8` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f9` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T231951Z-470a`, primary cold run of a paired acquisition, recorded 2026-12-22T23:19:51Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a332c990ea5862803a4f4c4dd888f7f31eca245`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 86c2641ed43bf0d1185e6bf19a7408fa6998524a858cca12597dc5c2b58947fd.

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence"></a>

## ❌ Typing with the keypad in legacy mode

In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row. With Num Lock off it acts like the left arrow instead.

**What you should see:** The demo names the Num Lock-on gesture, shows 4 on the reference line, then shows what the terminal actually sent on the captured line.

![Typing with the keypad in legacy mode on Alacritty in an isolated X11 window (test demo)](../media/b4/b477c3cab589de4c768ab6365b9bb2575795db79c61a36c5ccc919c2481e5e82.png)

**What went wrong**

- Test *kp-enter*: expected the terminal to send `0x0D`; it sent `0x0A`

**Why this could not be scored**

- Test *kp-5*: The test could not determine the expected bytes for keypad 5 from the terminfo capability kbeg.

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 18. Stimuli admitted: 67. Stimuli proven delivered: 67. Rows matched: 16.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#demo` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-0` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-1` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-2` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-3` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-4` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-5` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-6` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-7` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-8` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-9` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-add` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-decimal` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-divide` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-enter` ❌, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-equal` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-multiply` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-separator` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-subtract` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T232139Z-6bea`, primary cold run of a paired acquisition, recorded 2026-12-22T23:21:39Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a332c990ea5862803a4f4c4dd888f7f31eca245`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 86c2641ed43bf0d1185e6bf19a7408fa6998524a858cca12597dc5c2b58947fd.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-5`: No pinned terminfo bytes for this key chord
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-enter`: expected `(:INPUT (:BYTES 13))`; input bytes `0x0A (fail) [hex: 0A] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix"></a>

## ❌ Traditional shortcuts on printable keys

A modifier can turn a letter, digit or punctuation key into its shifted character, add an escape prefix, or send a control byte. Control and Shift together are checked as a contrast. The demo uses one key tap: Tap Shift+4.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *b*: expected the terminal to send `ESC [ 9 8 ; 6 u`; it sent nothing
- Test *f*: expected the terminal to send `ESC [ 1 0 2 ; 6 u`; it sent nothing
- Test *minus*: expected the terminal to send `-`; it sent nothing
- Test *equal*: expected the terminal to send `=`; it sent nothing

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 47. Stimuli admitted: 18. Stimuli proven delivered: 18. Rows matched: 0.

**Other recorded cases** These cases come from separate runs. They do not contribute to the rule’s score or delivery counts.

| Case | Result | Capture | Target | Run |
|---|---|---|---|---|
| `a` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101344Z-ff0c` |
| `c` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101344Z-ff0c` |
| `d` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101344Z-ff0c` |
| `e` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101344Z-ff0c` |
| `g` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101344Z-ff0c` |
| `h` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101344Z-ff0c` |
| `i` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101344Z-ff0c` |
| `j` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101610Z-02cc` |
| `k` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101610Z-02cc` |
| `l` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101610Z-02cc` |
| `m` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101610Z-02cc` |
| `n` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101610Z-02cc` |
| `o` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101610Z-02cc` |
| `p` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101610Z-02cc` |
| `q` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101610Z-02cc` |
| `r` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101610Z-02cc` |
| `s` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101610Z-02cc` |
| `t` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101610Z-02cc` |
| `u` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101610Z-02cc` |
| `v` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101938Z-003e` |
| `w` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101938Z-003e` |
| `x` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101938Z-003e` |
| `y` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101938Z-003e` |
| `z` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101938Z-003e` |
| `digit-0` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T101938Z-003e` |
| `digit-1` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101938Z-003e` |
| `digit-2` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101938Z-003e` |
| `digit-3` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101938Z-003e` |
| `digit-4` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101938Z-003e` |
| `digit-5` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101938Z-003e` |
| `digit-6` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T101938Z-003e` |
| `digit-7` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T102358Z-a97d` |
| `digit-8` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T102358Z-a97d` |
| `digit-9` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T102358Z-a97d` |
| `grave` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T102358Z-a97d` |
| `bracket-left` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T102358Z-a97d` |
| `bracket-right` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T102358Z-a97d` |
| `backslash` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T102358Z-a97d` |
| `semicolon` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T102358Z-a97d` |
| `apostrophe` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T102358Z-a97d` |
| `comma` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T102358Z-a97d` |
| `period` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T102631Z-8588` |
| `slash` | ❌ fail | Measured twice | kitty-keyboard-protocol | `2026-11-27T102631Z-8588` |
| `demo` | ✅ pass | Two launches | kitty-keyboard-protocol | `2026-11-27T102631Z-8588` |

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#b` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#f` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#minus` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#equal` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T083540Z-20e5`, primary cold run of a paired acquisition, recorded 2026-12-20T08:35:40Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 4f58cc8efbe8184d3b6ceebf265334b9eb8c20bbe1d680a193484594bab0737e.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#b`: expected `(:INPUT (:BYTES 27 91 57 56 59 54 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#f`: expected `(:INPUT (:BYTES 27 91 49 48 50 59 54 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#minus`: expected `(:INPUT (:BYTES 45))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#equal`: expected `(:INPUT (:BYTES 61))`; input bytes `(empty capture) (fail) [hex: ] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-lock-modifier-bits"></a>

## ❌ Caps Lock and Num Lock in key reports

An escape-code report can name the active locks. A regular text key can still type ordinary text with a lock on. Turning the locks on and off also tests the lock keys themselves. The demo shows one gesture: Tap A with both locks off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![Caps Lock and Num Lock in key reports on Alacritty in an isolated X11 window (test demo)](../media/42/42674a8137c4e4aa7d0d7d5b3b41f1e40bbfc445877a792d39f456549558a624.png)

- Test *caps-lock*: Neither cold run matched the expected response.
- Test *num-lock*: Neither cold run matched the expected response.
- Test *caps-lock-and-num-lock*: Neither cold run matched the expected response.

**What went wrong**

- Test *caps-lock*: expected the terminal to send `ESC [ 5 7 3 5 8 ; 6 5 u + ESC [ 9 7 ; 6 5 u + ESC [ 5 7 3 5 8 u`; it sent `ESC [ 5 7 3 5 8 u + ESC [ 6 5 u + ESC [ 5 7 3 5 8 u`
- Test *num-lock*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 9 7 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 9 7 u + ESC [ 5 7 3 6 0 u`
- Test *caps-lock-and-num-lock*: expected the terminal to send `ESC [ 5 7 3 5 8 ; 6 5 u + ESC [ 5 7 3 6 0 ; 1 9 3 u + ESC [ 9 7 ; 1 9 3 u + ESC [ 5 7 3 6 0 ; 6 5 u + ESC [ 5 7 3 5 8 u`; it sent `ESC [ 5 7 3 5 8 u + ESC [ 5 7 3 6 0 u + ESC [ 6 5 u + ESC [ 5 7 3 6 0 u + ESC [ 5 7 3 5 8 u`

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 3. Stimuli admitted: 12. Stimuli proven delivered: 12. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/lock-modifier-bits/README.md)

<sub>`kitty-keyboard-protocol/keyboard/lock-modifier-bits` · status draft · tests `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock` ❌, `kitty-keyboard-protocol/keyboard/lock-modifier-bits#num-lock` ❌, `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock-and-num-lock` ❌, `kitty-keyboard-protocol/keyboard/lock-modifier-bits#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T145054Z-7a5c`, primary cold run of a paired acquisition, recorded 2026-11-27T14:50:54Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment efe65e7154dc41ccf57111e6b677790044f7a51987b18927cd64ad86c9397423.
- Exact check for test `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock`: expected `(:INPUT  (:BYTES 27 91 53 55 51 53 56 59 54 53 117 27 91 57 55 59 54 53 117 27 91 53 55   51 53 56 117))`; input bytes `ESC [ 5 7 3 5 8 u + ESC [ 6 5 u + ESC [ 5 7 3 5 8 u (fail) [hex: 1B 5B 35 37 33 35 38 75 1B 5B 36 35 75 1B 5B 35 37 33 35 38 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/lock-modifier-bits#num-lock`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 57 55 59 49 50 57 117 27 91   53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 9 7 u + ESC [ 5 7 3 6 0 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 39 37 75 1B 5B 35 37 33 36 30 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock-and-num-lock`: expected `(:INPUT  (:BYTES 27 91 53 55 51 53 56 59 54 53 117 27 91 53 55 51 54 48 59 49 57 51 117   27 91 57 55 59 49 57 51 117 27 91 53 55 51 54 48 59 54 53 117 27 91 53 55 51   53 56 117))`; input bytes `ESC [ 5 7 3 5 8 u + ESC [ 5 7 3 6 0 u + ESC [ 6 5 u + ESC [ 5 7 3 6 0 u + ESC [ 5 7 3 5 8 u (fail) [hex: 1B 5B 35 37 33 35 38 75 1B 5B 35 37 33 36 30 75 1B 5B 36 35 75 1B 5B 35 37 33 36 30 75 1B 5B 35 37 33 35 38 75] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-modifier-as-key"></a>

## ❌ When a modifier reports itself

Tapping a modifier is normally silent. Asking for every key as an escape code can report the modifier itself, and enabling event types can report its release too. The demo shows one gesture: Tap and release left Shift.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![When a modifier reports itself on Alacritty in an isolated X11 window (test demo)](../media/96/964babb7a2ef815b5beaa6460ff2185ce09d09a4f05d0fd14aa962e681214e10.png)

**What went wrong**

- Test *both-control-keys*: expected the terminal to send `ESC [ 5 7 4 4 2 ; 5 u + ESC [ 5 7 4 4 8 ; 5 u + ESC [ 5 7 4 4 8 ; 5 : 3 u + ESC [ 5 7 4 4 2 ; 1 : 3 u` or `ESC [ 5 7 4 4 2 ; 5 u + ESC [ 5 7 4 4 8 ; 5 : 1 u + ESC [ 5 7 4 4 8 ; 5 : 3 u + ESC [ 5 7 4 4 2 ; 1 : 3 u` or `ESC [ 5 7 4 4 2 ; 5 : 1 u + ESC [ 5 7 4 4 8 ; 5 u + ESC [ 5 7 4 4 8 ; 5 : 3 u + ESC [ 5 7 4 4 2 ; 1 : 3 u` or `ESC [ 5 7 4 4 2 ; 5 : 1 u + ESC [ 5 7 4 4 8 ; 5 : 1 u + ESC [ 5 7 4 4 8 ; 5 : 3 u + ESC [ 5 7 4 4 2 ; 1 : 3 u`; it sent `ESC [ 5 7 4 4 2 ; 5 u + ESC [ 5 7 4 4 8 ; 5 u + ESC [ 5 7 4 4 8 ; 1 : 3 u + ESC [ 5 7 4 4 2 ; 1 : 3 u`
- Test *hyper-left*: expected the terminal to send `ESC [ 5 7 4 4 5 ; 1 7 u`; it sent `ESC [ 5 7 4 4 5 u`
- Test *hyper-right*: expected the terminal to send `ESC [ 5 7 4 5 1 ; 1 7 u`; it sent `ESC [ 5 7 4 5 1 u`
- Test *meta-left*: expected the terminal to send `ESC [ 5 7 4 4 6 ; 3 3 u`; it sent nothing
- Test *meta-right*: expected the terminal to send `ESC [ 5 7 4 5 2 ; 3 3 u`; it sent nothing
- Test *iso-level3-shift*: expected the terminal to send `ESC [ 5 7 4 5 3 u`; it sent nothing
- Test *iso-level5-shift*: expected the terminal to send `ESC [ 5 7 4 5 4 u`; it sent nothing

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 16. Stimuli admitted: 55. Stimuli proven delivered: 55. Rows matched: 9.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-as-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-as-key` · status draft · tests `kitty-keyboard-protocol/keyboard/modifier-as-key#both-control-keys` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-left` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-right` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#control-left` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#control-right` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-left` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-right` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#super-left` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#super-right` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-left` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-left` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level3-shift` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level5-shift` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#scroll-lock` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T104647Z-1a1b`, primary cold run of a paired acquisition, recorded 2026-12-21T10:46:47Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment af27a68550df7d05c366750670ec0012031c41cf1aced021c4aad5f4b5bbbc24.
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#both-control-keys`: expected `(:INPUT  (:ONE-OF   (:BYTES 27 91 53 55 52 52 50 59 53 117 27 91 53 55 52 52 56 59 53 117 27 91    53 55 52 52 56 59 53 58 51 117 27 91 53 55 52 52 50 59 49 58 51 117)   (:BYTES 27 91 53 55 52 52 50 59 53 117 27 91 53 55 52 52 56 59 53 58 49 117    27 91 53 55 52 52 56 59 53 58 51 117 27 91 53 55 52 52 50 59 49 58 51 117)   (:BYTES 27 91 53 55 52 52 50 59 53 58 49 117 27 91 53 55 52 52 56 59 53 117    27 91 53 55 52 52 56 59 53 58 51 117 27 91 53 55 52 52 50 59 49 58 51 117)   (:BYTES 27 91 53 55 52 52 50 59 53 58 49 117 27 91 53 55 52 52 56 59 53 58 49    117 27 91 53 55 52 52 56 59 53 58 51 117 27 91 53 55 52 52 50 59 49 58 51    117)))`; input bytes `ESC [ 5 7 4 4 2 ; 5 u + ESC [ 5 7 4 4 8 ; 5 u + ESC [ 5 7 4 4 8 ; 1 : 3 u + ESC [ 5 7 4 4 2 ; 1 : 3 u (fail) [hex: 1B 5B 35 37 34 34 32 3B 35 75 1B 5B 35 37 34 34 38 3B 35 75 1B 5B 35 37 34 34 38 3B 31 3A 33 75 1B 5B 35 37 34 34 32 3B 31 3A 33 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 53 59 49 55 117))`; input bytes `ESC [ 5 7 4 4 5 u (fail) [hex: 1B 5B 35 37 34 34 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 49 59 49 55 117))`; input bytes `ESC [ 5 7 4 5 1 u (fail) [hex: 1B 5B 35 37 34 35 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 54 59 51 51 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 50 59 51 51 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level3-shift`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 51 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level5-shift`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 52 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-modifier-mask"></a>

## ✅ Combining Shift and Control in a key report

A key report can identify several held modifier keys together. The demo taps Control-Shift-I; it should identify lowercase i as 105 and the two held modifiers together as 6.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Combining Shift and Control in a key report on Alacritty in an isolated X11 window (test demo)](../media/df/dfa7336dfc377719de99c564f82b953ca175777112f8fb8b3b0b0fb909f24eb6.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-mask/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-mask` · status verified · tests `kitty-keyboard-protocol/keyboard/modifier-mask#scored` ✅, `kitty-keyboard-protocol/keyboard/modifier-mask#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T150250Z-2067`, single session with resets between cases, recorded 2026-12-19T15:02:50Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment acff8d35e4d0673e1dfcb88cbacdd85f606e4f06025d21ffebce59127fe0c6f6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-multi-pop"></a>

## ❌ Restoring several saved settings at once

A program can discard several temporary keyboard settings in one operation. The demo saves 1 and then 3, uses 9, and restores two levels at once; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring several saved settings at once on Alacritty in an isolated X11 window (test demo)](../media/9d/9d134742f2c216ff9e58af88bbddab46c2e6f7211b40c4e1261fc0bda7f905e7.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: expected an answer like `ESC [ ? 1 u`; it answered `ESC [ ? 0 u`
- Test *scored*: expected an answer like `ESC [ ? 1 u`; it answered `ESC [ ? 0 u`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/multi-pop/README.md)

<sub>`kitty-keyboard-protocol/keyboard/multi-pop` · status verified · tests `kitty-keyboard-protocol/keyboard/multi-pop#demo` ❌, `kitty-keyboard-protocol/keyboard/multi-pop#scored` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T204808Z-a572`, primary cold run of a paired acquisition, recorded 2026-11-16T20:48:08Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 9318f6762217a6a71c7bce79f7de0dd27cc0a6bb51305744ccbc4ad096dbdd1e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-nested-stack"></a>

## ❌ Restoring nested keyboard settings in order

Programs can save settings inside other temporary settings, like putting one bookmark inside another. The demo saves 1 and then 3, uses 9, and restores 3 followed by 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring nested keyboard settings in order on Alacritty in an isolated X11 window (test demo)](../media/e3/e31f2cb139a75083680b732d8022b7c01d9b342f07cf2d8016b9ceeab0b8729d.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: expected an answer like `ESC [ ? 1 u`; it answered `ESC [ ? 0 u`
- Test *scored*: expected an answer like `ESC [ ? 1 u`; it answered `ESC [ ? 0 u`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/nested-stack/README.md)

<sub>`kitty-keyboard-protocol/keyboard/nested-stack` · status verified · tests `kitty-keyboard-protocol/keyboard/nested-stack#demo` ❌, `kitty-keyboard-protocol/keyboard/nested-stack#scored` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T204807Z-bf79`, primary cold run of a paired acquisition, recorded 2026-11-16T20:48:07Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 9318f6762217a6a71c7bce79f7de0dd27cc0a6bb51305744ccbc4ad096dbdd1e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-or-flags"></a>

## ❌ Adding keyboard settings without clearing others

A program can enable additional keyboard features without losing those already enabled. The demo starts with feature 1 and adds features 2 and 8; the answer should contain their combined value, 11.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 1 u.

![Adding keyboard settings without clearing others on Alacritty in an isolated X11 window (test demo)](../media/b0/b090f9db07e50294b07eca08dd4802f9f5a5f5e147eb8a78e005d1e8e8071001.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: expected an answer like `ESC [ ? 1 u`; it answered `ESC [ ? 0 u`
- Test *scored*: expected an answer like `ESC [ ? 1 u`; it answered `ESC [ ? 0 u`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/or-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/or-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/or-flags#demo` ❌, `kitty-keyboard-protocol/keyboard/or-flags#scored` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T204834Z-5376`, primary cold run of a paired acquisition, recorded 2026-11-16T20:48:34Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 9318f6762217a6a71c7bce79f7de0dd27cc0a6bb51305744ccbc4ad096dbdd1e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-pop-default-one"></a>

## ❌ Restoring one saved keyboard setting

A program can restore its last saved keyboard settings. The demo saves setting 1, temporarily uses 8, and restores one saved setting without specifying a count; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring one saved keyboard setting on Alacritty in an isolated X11 window (test demo)](../media/55/5573a780bcc9775d6d261f421dc5b0f5bba1ede86facffbacd74a0b4aa4b1f96.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: expected an answer like `ESC [ ? 1 u`; it answered `ESC [ ? 0 u`
- Test *scored*: expected an answer like `ESC [ ? 1 u`; it answered `ESC [ ? 0 u`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/pop-default-one/README.md)

<sub>`kitty-keyboard-protocol/keyboard/pop-default-one` · status verified · tests `kitty-keyboard-protocol/keyboard/pop-default-one#demo` ❌, `kitty-keyboard-protocol/keyboard/pop-default-one#scored` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T204833Z-1cef`, primary cold run of a paired acquisition, recorded 2026-11-16T20:48:33Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 9318f6762217a6a71c7bce79f7de0dd27cc0a6bb51305744ccbc4ad096dbdd1e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-push-default-zero"></a>

## ❌ Saving settings with a temporary empty mask

A program can save the current keyboard settings and temporarily turn all extra features off. The demo saves setting 9, checks that the temporary setting is 0, then restores 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Saving settings with a temporary empty mask on Alacritty in an isolated X11 window (test demo)](../media/f5/f554ab630b12561cd4e8e868af298c27c696c49616771362e87cf89c811bea1f.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: expected an answer like `ESC [ ? 9 u`; it answered `ESC [ ? 0 u`
- Test *scored*: expected an answer like `ESC [ ? 9 u`; it answered `ESC [ ? 0 u`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/push-default-zero/README.md)

<sub>`kitty-keyboard-protocol/keyboard/push-default-zero` · status verified · tests `kitty-keyboard-protocol/keyboard/push-default-zero#demo` ❌, `kitty-keyboard-protocol/keyboard/push-default-zero#scored` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T204901Z-fb73`, primary cold run of a paired acquisition, recorded 2026-11-16T20:49:01Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 9318f6762217a6a71c7bce79f7de0dd27cc0a6bb51305744ccbc4ad096dbdd1e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-query-current-flags"></a>

## ❌ Reading the current keyboard settings

Programs can ask which keyboard features are enabled without changing them. The demo selects setting 9 and asks twice; the final answer should still contain 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Reading the current keyboard settings on Alacritty in an isolated X11 window (test demo)](../media/79/792d87918d092c213824b33b095f226596d6aaa2122dc3580789e5e1554dcf2e.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: expected an answer like `ESC [ ? 9 u`; it answered `ESC [ ? 0 u`
- Test *scored*: expected an answer like `ESC [ ? 9 u`; it answered `ESC [ ? 0 u`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/query-current-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/query-current-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/query-current-flags#demo` ❌, `kitty-keyboard-protocol/keyboard/query-current-flags#scored` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T204900Z-4d5d`, primary cold run of a paired acquisition, recorded 2026-11-16T20:49:00Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 9318f6762217a6a71c7bce79f7de0dd27cc0a6bb51305744ccbc4ad096dbdd1e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-release-event"></a>

## ✅ Reporting when Escape is released

A program can ask when a key is released, not just when it is pressed. The demo taps Escape; the expected bytes contain a press report followed by a release report whose event number is 3.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting when Escape is released on Alacritty in an isolated X11 window (test demo)](../media/7c/7c61a1dd1eecc1d7bccf8804d666d606e625c4c5d569bb85cd692290c701a45c.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/release-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/release-event` · status verified · tests `kitty-keyboard-protocol/keyboard/release-event#scored` ✅, `kitty-keyboard-protocol/keyboard/release-event#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T150250Z-2067`, single session with resets between cases, recorded 2026-12-19T15:02:50Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment acff8d35e4d0673e1dfcb88cbacdd85f606e4f06025d21ffebce59127fe0c6f6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-repeat-event"></a>

## ✅ Distinguishing a repeated key from its first press

Holding Escape sends a first press, then repeats, then a release. With event types enabled a program can tell them apart. The library cross-check encodes explicit events; it does not measure a physical hold.

**What you should see:** The Gesture line says to hold Escape once. The observed bytes start with ESC \[ 27 u (or an explicit first press), followed by one or more reports ending in :2u and a final :3u. The number of repeats can vary. On the repeat-off control there are none.

![Distinguishing a repeated key from its first press on Alacritty in an isolated X11 window (test demo)](../media/a4/a43dcf356ea48adda3b6c8f460a437462c09c28b4aea406dd493986e7aa84994.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/repeat-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/repeat-event` · status draft · tests `kitty-keyboard-protocol/keyboard/repeat-event#scored` ✅, `kitty-keyboard-protocol/keyboard/repeat-event#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T112548Z-5f06`, single cold capture, recorded 2026-12-19T11:25:48Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment fabb9f1e8484a3b21ebdd2f058fa72a5d107dca961f8da1565766ffbcd60a064.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-replace-flags"></a>

## ❌ Replacing keyboard settings

A program can replace its keyboard settings instead of adding to them. The demo tries several settings, including turning them all off, and finishes with setting 8; the answer should contain 8.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 8 u.

![Replacing keyboard settings on Alacritty in an isolated X11 window (test demo)](../media/f4/f43bcf09f22869aa05d6b1c3374ff99531f2b08b78ecdfc194cb158eb9922495.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: expected an answer like `ESC [ ? 3 1 u`; it answered `ESC [ ? 0 u`
- Test *scored*: expected an answer like `ESC [ ? 3 1 u`; it answered `ESC [ ? 0 u`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/replace-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/replace-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/replace-flags#demo` ❌, `kitty-keyboard-protocol/keyboard/replace-flags#scored` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T204954Z-1622`, primary cold run of a paired acquisition, recorded 2026-11-16T20:49:54Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 9318f6762217a6a71c7bce79f7de0dd27cc0a6bb51305744ccbc4ad096dbdd1e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-shifted-alternate-key"></a>

## ✅ How Shift changes a shortcut report

Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. Other terminals may omit the uppercase letter. The demo uses one key tap: Tap and release I while holding Ctrl and Shift.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

![How Shift changes a shortcut report on Alacritty in an isolated X11 window (test demo)](../media/6d/6db69adeae8a463d2fb629bcb49818aa72c71c1003282d9bbdcb7685fe769003.png)

Rows expected: 1. Stimuli admitted: 2. Stimuli proven delivered: 2. Rows matched: 1.

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/shifted-alternate-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/shifted-alternate-key` · status verified · tests `kitty-keyboard-protocol/keyboard/shifted-alternate-key#i` ✅, `kitty-keyboard-protocol/keyboard/shifted-alternate-key#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T145613Z-4548`, primary cold run of a paired acquisition, recorded 2026-11-27T14:56:13Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment efe65e7154dc41ccf57111e6b677790044f7a51987b18927cd64ad86c9397423.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-stack-underflow"></a>

## ❌ Resetting settings after popping past saved levels

Restoring more saved keyboard settings than exist should turn all extra features off. The demo saves one level, restores two, and tries once more; both final answers should contain 0.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 0 u.

![Resetting settings after popping past saved levels on Alacritty in an isolated X11 window (test demo)](../media/d8/d8b98a85f10011d94794cce95dff84abcd06fda4853f4bdb7737cfdd25a2bcff.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: expected an answer like `ESC [ ? 1 u`; it answered `ESC [ ? 0 u`
- Test *scored*: expected an answer like `ESC [ ? 1 u`; it answered `ESC [ ? 0 u`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/stack-underflow/README.md)

<sub>`kitty-keyboard-protocol/keyboard/stack-underflow` · status verified · tests `kitty-keyboard-protocol/keyboard/stack-underflow#demo` ❌, `kitty-keyboard-protocol/keyboard/stack-underflow#scored` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T204952Z-c339`, primary cold run of a paired acquisition, recorded 2026-11-16T20:49:52Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 9318f6762217a6a71c7bce79f7de0dd27cc0a6bb51305744ccbc4ad096dbdd1e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-super-hyper-meta-mask"></a>

## ❌ Separate bits for Super, Hyper and Meta

Super, Hyper and Meta each have their own modifier bit. Pressing them together combines those bits, and reporting all keys also identifies the modifier keys themselves. The demo shows one gesture: Tap A while holding Super.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![Separate bits for Super, Hyper and Meta on Alacritty in an isolated X11 window (test demo)](../media/fc/fc2f813905dff308694a3ba5b06703613f9ac210d4b1f224e5fbd1d362a19afd.png)

- Test *hyper*: Neither cold run matched the expected response.
- Test *meta*: Neither cold run matched the expected response.
- Test *super-and-hyper-and-meta*: Neither cold run matched the expected response.

**What went wrong**

- Test *hyper*: expected the terminal to send `ESC [ 5 7 4 5 1 ; 1 7 u + ESC [ 9 7 ; 1 7 u`; it sent `ESC [ 5 7 4 5 1 u + ESC [ 9 7 u`
- Test *meta*: expected the terminal to send `ESC [ 5 7 4 5 2 ; 3 3 u + ESC [ 9 7 ; 3 3 u`; it sent `ESC [ 9 7 u`
- Test *super-and-hyper-and-meta*: expected the terminal to send `ESC [ 5 7 4 4 4 ; 9 u + ESC [ 5 7 4 5 1 ; 2 5 u + ESC [ 5 7 4 5 2 ; 5 7 u + ESC [ 9 7 ; 5 7 u`; it sent `ESC [ 5 7 4 4 4 ; 9 u + ESC [ 5 7 4 5 1 ; 9 u + ESC [ 9 7 ; 9 u`

Rows expected: 4. Stimuli admitted: 11. Stimuli proven delivered: 11. Rows matched: 1.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/super-hyper-meta-mask/README.md)

<sub>`kitty-keyboard-protocol/keyboard/super-hyper-meta-mask` · status verified · tests `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super` ✅, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#hyper` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#meta` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super-and-hyper-and-meta` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T145613Z-4548`, primary cold run of a paired acquisition, recorded 2026-11-27T14:56:13Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment efe65e7154dc41ccf57111e6b677790044f7a51987b18927cd64ad86c9397423.
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#hyper`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 49 59 49 55 117 27 91 57 55 59 49 55 117))`; input bytes `ESC [ 5 7 4 5 1 u + ESC [ 9 7 u (fail) [hex: 1B 5B 35 37 34 35 31 75 1B 5B 39 37 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#meta`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 50 59 51 51 117 27 91 57 55 59 51 51 117))`; input bytes `ESC [ 9 7 u (fail) [hex: 1B 5B 39 37 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super-and-hyper-and-meta`: expected `(:INPUT  (:BYTES 27 91 53 55 52 52 52 59 57 117 27 91 53 55 52 53 49 59 50 53 117 27 91   53 55 52 53 50 59 53 55 117 27 91 57 55 59 53 55 117))`; input bytes `ESC [ 5 7 4 4 4 ; 9 u + ESC [ 5 7 4 5 1 ; 9 u + ESC [ 9 7 ; 9 u (fail) [hex: 1B 5B 35 37 34 34 34 3B 39 75 1B 5B 35 37 34 35 31 3B 39 75 1B 5B 39 37 3B 39 75] (gui)`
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
| kitty-keyboard-protocol | 40.5% (15/37) | 100% (37/37) | 37 | 15 | 22 | 0 | 0 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | 40.5% (15/37) | 100% (37/37) | 37 | 15 | 22 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-keyboard-protocol | 54.2% (13/24) | 100% (24/24) | 24 | 13 | 11 | 0 | 0 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | 54.2% (13/24) | 100% (24/24) | 24 | 13 | 11 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-22T232139Z-6bea`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-22T231951Z-470a`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-22T231641Z-8dac`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-21T104647Z-1a1b`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-20T083540Z-20e5`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-19T150250Z-2067`: single session with resets between cases · no level limit · 9 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-19T123359Z-6fad`: single session with resets between cases · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-19T112548Z-5f06`: single cold capture · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-27T145613Z-4548`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-27T145054Z-7a5c`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-27T143602Z-8147`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-27T100855Z-36c0`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-27T100328Z-c977`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-27T100100Z-ceb2`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-27T095837Z-3b8c`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-27T095532Z-96df`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-27T094959Z-684b`: primary cold run of a paired acquisition · no level limit · 3 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-27T094659Z-c9d6`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T204954Z-1622`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T204952Z-c339`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T204935Z-d65a`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T204901Z-fb73`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T204900Z-4d5d`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T204849Z-7db2`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T204846Z-350d`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T204834Z-5376`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T204833Z-1cef`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T204821Z-3fd7`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T204808Z-a572`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T204807Z-bf79`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T204759Z-065c`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T204757Z-de85`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T204734Z-d8d8`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T204713Z-697c`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T204710Z-205d`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T204705Z-db36`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T204618Z-c069`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T204615Z-5101`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.

</details>

### Known-gap ratchet

The ratchet compares recorded outcomes, not just terminal defects. An unobservable case can differ from its expected outcome because a prerequisite failed; a missing case was not in this selection. Neither is a measured change in terminal behaviour.

| test | expected | got |
|---|---|---|
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-1` | unobservable | pass |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-2` | fail | pass |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-4` | fail | pass |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f1` | unobservable | pass |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f10` | unobservable | pass |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f11` | unobservable | pass |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f12` | unobservable | pass |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f2` | unobservable | pass |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f4` | unobservable | pass |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f5` | unobservable | pass |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f6` | unobservable | pass |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f7` | unobservable | pass |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f8` | unobservable | pass |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f9` | unobservable | pass |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-1` | unobservable | fail |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-5` | unobservable | fail |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-separator` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#end` | unobservable | fail |
| `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#left` | fail | pass |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-left` | pass | fail |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-left` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play-pause` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#b` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#f` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#minus` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#equal` | pass | fail |
| `kitty-keyboard-protocol/keyboard/replace-flags#demo` | pass | fail |
| `kitty-keyboard-protocol/keyboard/stack-underflow#demo` | pass | fail |
| `kitty-keyboard-protocol/keyboard/stack-underflow#scored` | pass | fail |
| `kitty-keyboard-protocol/keyboard/push-default-zero#demo` | pass | fail |
| `kitty-keyboard-protocol/keyboard/query-current-flags#demo` | pass | fail |
| `kitty-keyboard-protocol/keyboard/replace-flags#scored` | pass | fail |
| `kitty-keyboard-protocol/keyboard/query-current-flags#scored` | pass | fail |
| `kitty-keyboard-protocol/keyboard/or-flags#demo` | pass | fail |
| `kitty-keyboard-protocol/keyboard/pop-default-one#demo` | pass | fail |
| `kitty-keyboard-protocol/keyboard/pop-default-one#scored` | pass | fail |
| `kitty-keyboard-protocol/keyboard/multi-pop#demo` | pass | fail |
| `kitty-keyboard-protocol/keyboard/nested-stack#demo` | pass | fail |
| `kitty-keyboard-protocol/keyboard/push-default-zero#scored` | pass | fail |
| `kitty-keyboard-protocol/keyboard/nested-stack#scored` | pass | fail |
| `kitty-keyboard-protocol/keyboard/or-flags#scored` | pass | fail |
| `kitty-keyboard-protocol/keyboard/independent-screen-stacks#demo` | pass | fail |
| `kitty-keyboard-protocol/keyboard/multi-pop#scored` | pass | fail |
| `kitty-keyboard-protocol/keyboard/independent-screen-stacks#scored` | pass | fail |
| `kitty-keyboard-protocol/keyboard/clear-selected-flags#demo` | pass | fail |
| `kitty-keyboard-protocol/keyboard/clear-selected-flags#scored` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#down` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#insert` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-down` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-up` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f3` | unobservable | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#a` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#apostrophe` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#backslash` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-left` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-right` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#c` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#comma` | fail | missing |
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
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#e` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#g` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#grave` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#h` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#i` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#j` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#k` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#l` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#m` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#n` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#o` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#p` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#period` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#q` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#r` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#s` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#semicolon` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#slash` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#t` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#u` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#v` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#w` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#x` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#y` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#z` | fail | missing |

Prerequisite-blocked: 0. These cases did not execute; they are neither passes nor measured terminal failures.
