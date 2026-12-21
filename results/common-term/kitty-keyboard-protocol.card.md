# How common-term in an isolated X11 window did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

common-term, a Common Lisp terminal, running on a private display with its built-in Terminus bitmap font, its own colour palette and its CPU renderer. Screenshots are its own output. common-term declares no standard, so every result here is a cross-check. Asked for its primary device attributes (DA1) it answers CSI ? 1 ; 2 c, which reads as a VT100 with the Advanced Video Option; asked for its secondary device attributes (DA2) it answers CSI &gt; 1 ; 10 ; 0 c, whose first parameter xterm's table reads as a VT220-class terminal. The two replies disagree; both are shown and neither is treated as a claim. Colours are scored as common-term draws them. When asked for its colours it reports different values (it draws dark red as aa0000 but reports 800000, and draws its default text colour as aaaaaa but reports ffffff); the reported values are recorded separately as a finding. The protocol roster does not cover the full DEC or ECMA suites. The separate ECMA-48 cross-check covers cursor-position reports only. The same person owns and maintains ttest and common-term.

The newest results counted 21 behaviours: 1 pass, 7 fail, 11 unsupported, 2 unobservable. 17 more were measured only in part and are not counted. Of the unobservable ones: 2 not checked yet.

<sub>Verification of the rules themselves: 24 verified; 14 draft.</sub>

<sub>ttest scorecard · terminal `common-term` 0-unstable-2026-11-24-8bfc651 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 21 of the 39 behaviours in [kitty comprehensive keyboard protocol (CSI u progressive enhancement)](../../library/README.md#kitty-keyboard-protocol). 17 more were measured only in part and are not counted. The remaining one has not been run on common-term in an isolated X11 window for this card.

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
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Arrow keys in normal mode](#kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys) | Without enhanced key reporting, the arrow, Home and End keys send cursor commands.<br>*The key was delivered, but the pinned terminfo entry provided no expected bytes for this chord.* |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Traditional editing-key reports](#kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys) | Insert, Delete, Page Up, Page Down and Menu identify themselves with a number and a tilde.<br>*The key was delivered, but the pinned terminfo entry provided no expected bytes for this chord.* |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Traditional function-key reports](#kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12) | The twelve function keys send short legacy reports.<br>*The key was delivered, but the pinned terminfo entry provided no expected bytes for this chord.* |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Typing with the keypad in legacy mode](#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence) | In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row. |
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
| ❔ not checked yet | [Reporting when Escape is released](#kitty-keyboard-protocol-keyboard-release-event) | A program can ask when a key is released, not just when it is pressed.<br>*This could not be checked.* |
| ❔ not checked yet | [Distinguishing a repeated key from its first press](#kitty-keyboard-protocol-keyboard-repeat-event) | Holding Escape sends a first press, then repeats, then a release.<br>*This could not be checked.* |
| 🚫 unsupported | [Replacing keyboard settings](#kitty-keyboard-protocol-keyboard-replace-flags) | A program can replace its keyboard settings instead of adding to them. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [How Shift changes a shortcut report](#kitty-keyboard-protocol-keyboard-shifted-alternate-key) | Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. |
| 🚫 unsupported | [Resetting settings after popping past saved levels](#kitty-keyboard-protocol-keyboard-stack-underflow) | Restoring more saved keyboard settings than exist should turn all extra features off. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Separate bits for Super, Hyper and Meta](#kitty-keyboard-protocol-keyboard-super-hyper-meta-mask) | Super, Hyper and Meta each have their own modifier bit. |

<a id="kitty-keyboard-protocol-keyboard-all-keys-as-escape"></a>

## ❌ Reporting a letter as a key rather than text

Instead of receiving a typed letter, a program can ask to receive the identity of the key. The demo taps the A key without Shift; the expected report contains 97, the number for lowercase a.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting a letter as a key rather than text on common-term in an isolated X11 window (test demo)](../media/a4/a47618960c020b0b5d62d563535ebd6192388f696914692c1d291184ac569fb7.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *demo*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/all-keys-as-escape/README.md)

<sub>`kitty-keyboard-protocol/keyboard/all-keys-as-escape` · status verified · tests `kitty-keyboard-protocol/keyboard/all-keys-as-escape#scored` ❌, `kitty-keyboard-protocol/keyboard/all-keys-as-escape#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T175320Z-1228`, primary cold run of a paired acquisition, recorded 2026-12-19T17:53:20Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Exact check for test `kitty-keyboard-protocol/keyboard/all-keys-as-escape#scored`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/all-keys-as-escape#demo`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-alternate-key-identity"></a>

## ❌ Including a shifted shortcut identity

A shortcut can have both an ordinary and a shifted identity. The demo taps Control-Shift-I using the US keyboard layout; the report keeps lowercase i as 105 and may also include uppercase I as 73.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The shifted identity may be absent; a redundant US base identity is also accepted.

![Including a shifted shortcut identity on common-term in an isolated X11 window (test demo)](../media/5c/5c257b1e270f42daf39448ba1a86c925df41912c6d9e890ddfa4a305597131b3.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 1 0 5 ; 6 u` or `ESC [ 1 0 5 : 7 3 ; 6 u` or `ESC [ 1 0 5 : 7 3 : 1 0 5 ; 6 u` or `ESC [ 1 0 5 : : 1 0 5 ; 6 u`; it sent `0x09`
- Test *demo*: expected the terminal to send `ESC [ 1 0 5 ; 6 u` or `ESC [ 1 0 5 : 7 3 ; 6 u` or `ESC [ 1 0 5 : 7 3 : 1 0 5 ; 6 u` or `ESC [ 1 0 5 : : 1 0 5 ; 6 u`; it sent `0x09`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/alternate-key-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/alternate-key-identity` · status verified · tests `kitty-keyboard-protocol/keyboard/alternate-key-identity#scored` ❌, `kitty-keyboard-protocol/keyboard/alternate-key-identity#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T175320Z-1228`, primary cold run of a paired acquisition, recorded 2026-12-19T17:53:20Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Exact check for test `kitty-keyboard-protocol/keyboard/alternate-key-identity#scored`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 49 48 53 59 54 117)   (:BYTES 27 91 49 48 53 58 55 51 59 54 117)   (:BYTES 27 91 49 48 53 58 55 51 58 49 48 53 59 54 117)   (:BYTES 27 91 49 48 53 58 58 49 48 53 59 54 117)))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/alternate-key-identity#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 49 48 53 59 54 117)   (:BYTES 27 91 49 48 53 58 55 51 59 54 117)   (:BYTES 27 91 49 48 53 58 55 51 58 49 48 53 59 54 117)   (:BYTES 27 91 49 48 53 58 58 49 48 53 59 54 117)))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-associated-text"></a>

## ❌ Including the typed letter inside a key report

A program can ask for both the key identity and the letter it would type in one report. The demo taps A without Shift; the expected report contains 97 twice, for the key and for lowercase a.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The observed report may spell out the default modifier as 1 between the two semicolons. ESC means the escape byte, and 0x0D means carriage return.

![Including the typed letter inside a key report on common-term in an isolated X11 window (test demo)](../media/15/15afb682ae98f43bda33c47b3901f348212dde23be44d1d5631b5bbf546bdc1e.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 9 7 ; ; 9 7 u` or `ESC [ 9 7 ; 1 ; 9 7 u`; it sent `a`
- Test *demo*: expected the terminal to send `ESC [ 9 7 ; ; 9 7 u` or `ESC [ 9 7 ; 1 ; 9 7 u`; it sent `a`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/associated-text/README.md)

<sub>`kitty-keyboard-protocol/keyboard/associated-text` · status verified · tests `kitty-keyboard-protocol/keyboard/associated-text#scored` ❌, `kitty-keyboard-protocol/keyboard/associated-text#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T175320Z-1228`, primary cold run of a paired acquisition, recorded 2026-12-19T17:53:20Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Exact check for test `kitty-keyboard-protocol/keyboard/associated-text#scored`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 57 55 59 59 57 55 117)   (:BYTES 27 91 57 55 59 49 59 57 55 117)))`; input bytes `a (fail) [hex: 61] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/associated-text#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 57 55 59 59 57 55 117)   (:BYTES 27 91 57 55 59 49 59 57 55 117)))`; input bytes `a (fail) [hex: 61] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-base-layout-alternate-key"></a>

## ❌ A shortcut can report its US key position

Changing the active layout changes which letter the key produces. The demo holds Ctrl and taps the US Y position while German is active. The report gives both letters, even though Shift is not held.

**What you should see:** The first byte line shows Kitty's expected report: 122 names lowercase Z and 121 names lowercase Y. The empty slot between the two colons means there is no shifted letter. The second line shows what the terminal actually sent. ESC names the escape byte.

![A shortcut can report its US key position on common-term in an isolated X11 window (test demo)](../media/43/43b4073d6059d125fdf2543238d065194fd5f5a77d8b911e9e8c949b3b6a2b47.png)

**What went wrong**

- Test *demo*: expected the terminal to send `ESC [ 1 2 2 : : 1 2 1 ; 5 u` or `ESC [ 1 2 2 ; 5 u`; it sent `0x19`

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 1. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

**Other recorded cases** These cases come from separate runs. They do not contribute to the rule’s score or delivery counts.

| Case | Result | Capture | Target | Run |
|---|---|---|---|---|
| `y` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-12-19T175320Z-1228` |

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/base-layout-alternate-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/base-layout-alternate-key` · status verified · tests `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T183952Z-6daf`, primary cold run of a paired acquisition, recorded 2026-12-19T18:39:52Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 25714279bdc81b7fd33cdcb53fa311b27befa6d2dbd38357e01902933b5276cc.
- Exact check for test `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 49 50 50 58 58 49 50 49 59 53 117)   (:BYTES 27 91 49 50 50 59 53 117)))`; input bytes `0x19 (fail) [hex: 19] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-clear-selected-flags"></a>

## 🚫 Turning off selected keyboard settings

A program can turn off selected keyboard features without disturbing the others. The demo enables all five features, then removes features 1 and 2; the remaining settings add up to 28.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 2 8 u.

![Turning off selected keyboard settings on common-term in an isolated X11 window (test demo)](../media/c0/c09c200aca86ab20f443c1a0d6fcdc9085a1d2e2c5fc3244f042a0c2b2193353.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/clear-selected-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/clear-selected-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/clear-selected-flags#scored` 🚫, `kitty-keyboard-protocol/keyboard/clear-selected-flags#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T033636Z-1701`, primary cold run of a paired acquisition, recorded 2026-11-25T03:36:36Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Note from test `kitty-keyboard-protocol/keyboard/clear-selected-flags#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/clear-selected-flags#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-detect-before-da1"></a>

## 🚫 Does the terminal answer the keyboard question first?

Two questions go out together. A terminal that understands the keyboard question should answer it before giving its identity. An identity alone means no keyboard answer was seen within the window.

**What you should see:** The demo shows the two questions in words and the actual reply bytes. Look for a number followed by u before the identity ending in c. Zero is a valid answer.

![Does the terminal answer the keyboard question first? on common-term in an isolated X11 window (test demo)](../media/61/61e6e2067385bf73b4957b6d5f79c6e6ec5c3a7ba76e5798c37f0b4fbc07b916.png)

**What went wrong**

- Test *scored*: no flags reply within the 100 ms post-DA1 window
- Test *demo*: no flags reply within the 100 ms post-DA1 window

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/detect-before-da1/README.md)

<sub>`kitty-keyboard-protocol/keyboard/detect-before-da1` · status draft · tests `kitty-keyboard-protocol/keyboard/detect-before-da1#scored` 🚫, `kitty-keyboard-protocol/keyboard/detect-before-da1#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T175320Z-1228`, primary cold run of a paired acquisition, recorded 2026-12-19T17:53:20Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Note from test `kitty-keyboard-protocol/keyboard/detect-before-da1#scored`: no flags reply within the 100 ms post-DA1 window
- Note from test `kitty-keyboard-protocol/keyboard/detect-before-da1#demo`: no flags reply within the 100 ms post-DA1 window
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords"></a>

## ❌ Distinguishing shortcuts from typed text

Disambiguation gives shortcuts and Escape explicit reports, so programs can distinguish them from characters with the same legacy bytes. Plain text and the default Enter, Tab and Backspace bytes stay unchanged. The demo uses one key tap: Tap Control+Space with disambiguation.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Distinguishing shortcuts from typed text on common-term in an isolated X11 window (test demo)](../media/7f/7f437331a32ba6948d9feba8acffc3acf467aace109e6f7f9e8fa26daedb7c7c.png)

**What went wrong**

- Test *escape*: expected the terminal to send `ESC [ 2 7 u`; it sent `ESC`
- Test *i*: expected the terminal to send `ESC [ 1 0 5 ; 3 u`; it sent `ESC i`
- Test *semicolon*: expected the terminal to send `;`; it sent `ESC`
- Test *digit-3*: expected the terminal to send `ESC`; it sent `0x13`
- Test *space*: expected the terminal to send `ESC [ 3 2 ; 5 u`; it sent `0x00`
- Test *demo*: expected the terminal to send `ESC [ 3 2 ; 5 u`; it sent `0x00`

**Why this could not be scored**

- Test *backspace*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 8. Stimuli admitted: 17. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#escape` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#i` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#semicolon` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#digit-3` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#space` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#enter` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#tab` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#backspace` ❔, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T175320Z-1228`, primary cold run of a paired acquisition, recorded 2026-12-19T17:53:20Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Note from test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#backspace`: No pinned terminfo bytes for this key chord
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#escape`: expected `(:INPUT (:BYTES 27 91 50 55 117))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#i`: expected `(:INPUT (:BYTES 27 91 49 48 53 59 51 117))`; input bytes `ESC i (fail) [hex: 1B 69] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#semicolon`: expected `(:INPUT (:BYTES 59))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#digit-3`: expected `(:INPUT (:BYTES 27))`; input bytes `0x13 (fail) [hex: 13] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#space`: expected `(:INPUT (:BYTES 27 91 51 50 59 53 117))`; input bytes `0x00 (fail) [hex: 00] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#demo`: expected `(:INPUT (:BYTES 27 91 51 50 59 53 117))`; input bytes `0x00 (fail) [hex: 00] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-control-i"></a>

## ❌ Telling Control-I apart from Tab

Control-I and Tab usually send the same character. The demo asks to tell them apart, then taps Control-I; the report should identify lowercase i as 105 and Control as 5.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Control-I apart from Tab on common-term in an isolated X11 window (test demo)](../media/12/12ed45d9c7da24d7ee679c0bf7e6fd8549f32f65d3a4361e44dd1dc152974fa1.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 1 0 5 ; 5 u`; it sent `0x09`
- Test *demo*: expected the terminal to send `ESC [ 1 0 5 ; 5 u`; it sent `0x09`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-control-i/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-control-i` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-control-i#scored` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-control-i#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T175320Z-1228`, primary cold run of a paired acquisition, recorded 2026-12-19T17:53:20Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-control-i#scored`: expected `(:INPUT (:BYTES 27 91 49 48 53 59 53 117))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-control-i#demo`: expected `(:INPUT (:BYTES 27 91 49 48 53 59 53 117))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-escape"></a>

## ❌ Telling Escape apart from the start of a command

An Escape key can otherwise look like the beginning of a terminal command. The demo requests an unmistakable key report and taps Escape; the report should contain 27 instead of sending a lone escape byte.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Escape apart from the start of a command on common-term in an isolated X11 window (test demo)](../media/8e/8e317cd626d6db9aa345f8d946cdda8387b4cfefad3cf36bb2eeab2cf8b5b60e.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 2 7 u`; it sent `ESC`
- Test *demo*: expected the terminal to send `ESC [ 2 7 u`; it sent `ESC`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-escape/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-escape` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-escape#scored` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-escape#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T175320Z-1228`, primary cold run of a paired acquisition, recorded 2026-12-19T17:53:20Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-escape#scored`: expected `(:INPUT (:BYTES 27 91 50 55 117))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-escape#demo`: expected `(:INPUT (:BYTES 27 91 50 55 117))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-editing-key-release-gated"></a>

## ❌ When Enter, Tab and Backspace report releases

Turning on event reporting alone does not make the editing keys report releases. They need both escape-code reporting for all keys and event reporting to send the extra release bytes. The demo uses one key tap: Tap and release Enter with both options on.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![When Enter, Tab and Backspace report releases on common-term in an isolated X11 window (test demo)](../media/e4/e4b4fad4ce0428c05961fcd4901ead0112650bbf61188d5681f022b1492b576f.png)

**What went wrong**

- Test *enter*: expected the terminal to send `ESC [ 1 3 u`; it sent `0x0D`
- Test *tab*: expected the terminal to send `ESC [ 9 u`; it sent `0x09`
- Test *demo*: expected the terminal to send `ESC [ 1 3 u + ESC [ 1 3 ; 1 : 3 u` or `ESC [ 1 3 ; 1 : 1 u + ESC [ 1 3 ; 1 : 3 u`; it sent `0x0D`

**Why this could not be scored**

- Test *backspace*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 3. Stimuli admitted: 5. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/editing-key-release-gated/README.md)

<sub>`kitty-keyboard-protocol/keyboard/editing-key-release-gated` · status verified · tests `kitty-keyboard-protocol/keyboard/editing-key-release-gated#enter` ❌, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#tab` ❌, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#backspace` ❔, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T175320Z-1228`, primary cold run of a paired acquisition, recorded 2026-12-19T17:53:20Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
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

![Codes for keys that do not type text on common-term in an isolated X11 window (test demo)](../media/b8/b8d7902a20424f39cde296e532aa51d4a5df3e0fd2734c69ff7d16a5258b8630.png)

**What went wrong**

- Test *escape*: expected the terminal to send `ESC [ 2 7 u`; it sent `ESC`
- Test *print-screen*: expected the terminal to send `ESC [ 5 7 3 6 1 u`; it sent nothing
- Test *pause*: expected the terminal to send `ESC [ 5 7 3 6 2 u`; it sent nothing
- Test *menu*: expected the terminal to send `ESC [ 5 7 3 6 3 u`; it sent nothing
- Test *f1*: expected the terminal to send `ESC [ P` or `ESC [ 1 1 ~`; it sent `ESC O P`
- Test *f2*: expected the terminal to send `ESC [ Q` or `ESC [ 1 2 ~`; it sent `ESC O Q`
- Test *f3*: expected the terminal to send `ESC [ 1 3 ~`; it sent `ESC O R`
- Test *f4*: expected the terminal to send `ESC [ S` or `ESC [ 1 4 ~`; it sent `ESC O S`
- Test *f13*: expected the terminal to send `ESC [ 5 7 3 7 6 u`; it sent nothing
- Test *f14*: expected the terminal to send `ESC [ 5 7 3 7 7 u`; it sent nothing
- Test *f15*: expected the terminal to send `ESC [ 5 7 3 7 8 u`; it sent nothing
- Test *f16*: expected the terminal to send `ESC [ 5 7 3 7 9 u`; it sent nothing
- Test *f17*: expected the terminal to send `ESC [ 5 7 3 8 0 u`; it sent nothing
- Test *f18*: expected the terminal to send `ESC [ 5 7 3 8 1 u`; it sent nothing
- Test *f19*: expected the terminal to send `ESC [ 5 7 3 8 2 u`; it sent nothing
- Test *f20*: expected the terminal to send `ESC [ 5 7 3 8 3 u`; it sent nothing
- Test *f21*: expected the terminal to send `ESC [ 5 7 3 8 4 u`; it sent nothing
- Test *f22*: expected the terminal to send `ESC [ 5 7 3 8 5 u`; it sent nothing
- Test *f23*: expected the terminal to send `ESC [ 5 7 3 8 6 u`; it sent nothing
- Test *f24*: expected the terminal to send `ESC [ 5 7 3 8 7 u`; it sent nothing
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
- Test *media-play*: expected the terminal to send `ESC [ 5 7 4 2 8 u`; it sent nothing
- Test *media-pause*: expected the terminal to send `ESC [ 5 7 4 2 9 u`; it sent nothing
- Test *media-play-pause*: expected the terminal to send `ESC [ 5 7 4 3 0 u`; it sent nothing
- Test *media-stop*: expected the terminal to send `ESC [ 5 7 4 3 2 u`; it sent nothing
- Test *media-fast-forward*: expected the terminal to send `ESC [ 5 7 4 3 3 u`; it sent nothing
- Test *media-rewind*: expected the terminal to send `ESC [ 5 7 4 3 4 u`; it sent nothing
- Test *media-track-next*: expected the terminal to send `ESC [ 5 7 4 3 5 u`; it sent nothing
- Test *media-track-previous*: expected the terminal to send `ESC [ 5 7 4 3 6 u`; it sent nothing
- Test *media-record*: expected the terminal to send `ESC [ 5 7 4 3 7 u`; it sent nothing
- Test *lower-volume*: expected the terminal to send `ESC [ 5 7 4 3 8 u`; it sent nothing
- Test *raise-volume*: expected the terminal to send `ESC [ 5 7 4 3 9 u`; it sent nothing
- Test *mute-volume*: expected the terminal to send `ESC [ 5 7 4 4 0 u`; it sent nothing

**Why this could not be scored**

- Test *backspace*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *media-reverse*: this could not be checked

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 65. Stimuli admitted: 64. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-codes/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-codes` · status draft · tests `kitty-keyboard-protocol/keyboard/functional-key-codes#escape` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#enter` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#tab` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#backspace` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#insert` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#delete` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#page-up` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#page-down` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#up` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#down` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#right` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#left` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#home` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#end` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#print-screen` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#pause` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#menu` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f1` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f2` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f3` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f4` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f5` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f6` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f7` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f8` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f9` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f10` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f11` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f12` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f13` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f14` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f15` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f16` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f17` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f18` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f19` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f20` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f21` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f22` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f23` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f24` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f25` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f26` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f27` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f28` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f29` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f30` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f31` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f32` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f33` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f34` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f35` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-pause` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play-pause` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-reverse` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-stop` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-fast-forward` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-rewind` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-next` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-previous` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-record` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#lower-volume` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#raise-volume` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#mute-volume` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T175722Z-98d9`, primary cold run of a paired acquisition, recorded 2026-12-19T17:57:22Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#backspace`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-reverse`: no admitted stimulus on this adapter for media-reverse: no X11 key designation
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#escape`: expected `(:INPUT (:BYTES 27 91 50 55 117))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#print-screen`: expected `(:INPUT (:BYTES 27 91 53 55 51 54 49 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#pause`: expected `(:INPUT (:BYTES 27 91 53 55 51 54 50 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#menu`: expected `(:INPUT (:BYTES 27 91 53 55 51 54 51 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f1`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 80) (:BYTES 27 91 49 49 126)))`; input bytes `ESC O P (fail) [hex: 1B 4F 50] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f2`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 81) (:BYTES 27 91 49 50 126)))`; input bytes `ESC O Q (fail) [hex: 1B 4F 51] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f3`: expected `(:INPUT (:BYTES 27 91 49 51 126))`; input bytes `ESC O R (fail) [hex: 1B 4F 52] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f4`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 83) (:BYTES 27 91 49 52 126)))`; input bytes `ESC O S (fail) [hex: 1B 4F 53] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f13`: expected `(:INPUT (:BYTES 27 91 53 55 51 55 54 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f14`: expected `(:INPUT (:BYTES 27 91 53 55 51 55 55 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f15`: expected `(:INPUT (:BYTES 27 91 53 55 51 55 56 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f16`: expected `(:INPUT (:BYTES 27 91 53 55 51 55 57 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f17`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 48 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f18`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 49 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f19`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 50 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f20`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 51 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f21`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 52 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f22`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 53 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f23`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 54 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#f24`: expected `(:INPUT (:BYTES 27 91 53 55 51 56 55 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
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
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play`: expected `(:INPUT (:BYTES 27 91 53 55 52 50 56 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-pause`: expected `(:INPUT (:BYTES 27 91 53 55 52 50 57 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play-pause`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 48 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-stop`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 50 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-fast-forward`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 51 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-rewind`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 52 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-next`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 53 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-previous`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 54 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-record`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 55 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#lower-volume`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 56 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#raise-volume`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 57 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#mute-volume`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 48 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-functional-key-table"></a>

## ❌ Keeping function-key endings distinct

Not every key report ends in the letter u. The demo taps F3 with unambiguous reporting enabled; its report should contain 13 and end with a tilde.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Keeping function-key endings distinct on common-term in an isolated X11 window (test demo)](../media/9a/9acb3b35725aa70ffd55549991811a6208d57530890a9217eb8ba00239387011.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 1 3 ~`; it sent `ESC O R`
- Test *demo*: expected the terminal to send `ESC [ 1 3 ~`; it sent `ESC O R`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-table/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-table` · status verified · tests `kitty-keyboard-protocol/keyboard/functional-key-table#scored` ❌, `kitty-keyboard-protocol/keyboard/functional-key-table#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T180652Z-9031`, primary cold run of a paired acquisition, recorded 2026-12-19T18:06:52Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-table#scored`: expected `(:INPUT (:BYTES 27 91 49 51 126))`; input bytes `ESC O R (fail) [hex: 1B 4F 52] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-table#demo`: expected `(:INPUT (:BYTES 27 91 49 51 126))`; input bytes `ESC O R (fail) [hex: 1B 4F 52] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-independent-screen-stacks"></a>

## 🚫 Keeping main and alternate screen settings separate

A full-screen program has its own saved keyboard settings, separate from the normal screen. The demo temporarily switches screens and changes both settings, then returns and restores the normal screen setting to 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Keeping main and alternate screen settings separate on common-term in an isolated X11 window (test demo)](../media/45/457b6bed1c880c239ae74278ea09409c4b57b81222a1a1e3183ef6e9f7df4d80.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/independent-screen-stacks/README.md)

<sub>`kitty-keyboard-protocol/keyboard/independent-screen-stacks` · status verified · tests `kitty-keyboard-protocol/keyboard/independent-screen-stacks#scored` 🚫, `kitty-keyboard-protocol/keyboard/independent-screen-stacks#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T033636Z-1701`, primary cold run of a paired acquisition, recorded 2026-11-25T03:36:36Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Note from test `kitty-keyboard-protocol/keyboard/independent-screen-stacks#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/independent-screen-stacks#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-keypad-distinct-identity"></a>

## ❌ The number pad can report its own keys

The same number-pad key can type a number or act as navigation. Reporting every key as an escape code keeps the keypad identity distinct at either Num Lock setting. The demo shows one gesture: Tap keypad 1 with Num Lock off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![The number pad can report its own keys on common-term in an isolated X11 window (test demo)](../media/94/9419abed5b25769ceed7aca8606deae11f4c7c9a67bd7ad4810432b5a700a6d2.png)

**What went wrong**

- Test *kp-divide*: expected the terminal to send `/`; it sent nothing
- Test *kp-multiply*: expected the terminal to send `*`; it sent nothing
- Test *kp-subtract*: expected the terminal to send `ESC [ 5 7 4 1 2 u`; it sent `-`
- Test *kp-add*: expected the terminal to send `+`; it sent nothing
- Test *kp-enter*: expected the terminal to send `ESC [ 5 7 4 1 4 u`; it sent `0x0D`
- Test *kp-equal*: expected the terminal to send `=`; it sent nothing
- Test *kp-separator*: expected the terminal to send `ESC [ 5 7 4 1 6 u`; it sent `,`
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

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 18. Stimuli admitted: 28. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/keypad-distinct-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/keypad-distinct-identity` · status draft · tests `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-0` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-1` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-2` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-3` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-4` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-5` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-6` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-7` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-8` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-9` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-decimal` ❔, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-divide` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-multiply` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-subtract` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-add` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-enter` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-equal` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-separator` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T180652Z-9031`, primary cold run of a paired acquisition, recorded 2026-12-19T18:06:52Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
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
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-divide`: expected `(:INPUT (:BYTES 47))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-multiply`: expected `(:INPUT (:BYTES 42))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-subtract`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 50 117))`; input bytes `- (fail) [hex: 2D] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-add`: expected `(:INPUT (:BYTES 43))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-enter`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 52 117))`; input bytes `0x0D (fail) [hex: 0D] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-equal`: expected `(:INPUT (:BYTES 61))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-separator`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 54 117))`; input bytes `, (fail) [hex: 2C] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#demo`: expected `(:INPUT (:BYTES 27 91 53 55 52 50 52 117))`; input bytes `1 (fail) [hex: 31] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-c0-keys"></a>

## ❌ Traditional Enter, Escape and Tab bytes

Enter, Escape, Backspace, Tab and Space can send a single byte rather than a named key report. The modifier combinations have their own legacy meanings. The demo uses one key tap: Tap Shift+Tab.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional Enter, Escape and Tab bytes on common-term in an isolated X11 window (test demo)](../media/ee/eef3e6df6ba8160ef06bf51e8275825c79bc8c2f2953be3d46b002046071dcd3.png)

**What went wrong**

- Test *tab*: expected the terminal to send `ESC [ Z`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ Z`; it sent nothing

**Why this could not be scored**

- Test *backspace*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 5. Stimuli admitted: 26. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-c0-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-c0-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-c0-keys#enter` ✅, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#escape` ✅, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#backspace` ❔, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#tab` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#space` ✅, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T180652Z-9031`, primary cold run of a paired acquisition, recorded 2026-12-19T18:06:52Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#backspace`: No pinned terminfo bytes for this key chord
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#tab`: expected `(:INPUT (:BYTES 27 91 90))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#demo`: expected `(:INPUT (:BYTES 27 91 90))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map"></a>

## ❌ Which bytes Control shortcuts send

Control changes selected letters, punctuation and digits into control bytes. Some digits retain their printable byte. The demo uses one key tap: Tap Control+I.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Which bytes Control shortcuts send on common-term in an isolated X11 window (test demo)](../media/6f/6f8469ed5ea6b2583141caf3f44f0e84a0cd3851db2e137d0661631809a6474f.png)

**What went wrong**

- Test *slash*: expected the terminal to send `0x1F`; it sent `0x0F`
- Test *digit-0*: expected the terminal to send `0`; it sent `0x10`
- Test *digit-1*: expected the terminal to send `1`; it sent `0x11`
- Test *digit-2*: expected the terminal to send `0x00`; it sent `0x12`
- Test *digit-3*: expected the terminal to send `ESC`; it sent `0x13`
- Test *digit-4*: expected the terminal to send `0x1C`; it sent `0x14`
- Test *digit-5*: expected the terminal to send `0x1D`; it sent `0x15`
- Test *digit-6*: expected the terminal to send `0x1E`; it sent `0x16`
- Test *digit-7*: expected the terminal to send `0x1F`; it sent `0x17`
- Test *digit-8*: expected the terminal to send `0x7F`; it sent `0x18`
- Test *digit-9*: expected the terminal to send `9`; it sent `0x19`
- Test *question-mark*: expected the terminal to send `ESC [ 4 7 ; 6 u`; it sent `0x7F`
- Test *at-sign*: expected the terminal to send `ESC [ 5 0 ; 6 u`; it sent `0x00`
- Test *caret*: expected the terminal to send `ESC [ 5 4 ; 6 u`; it sent `0x1E`
- Test *underscore*: expected the terminal to send `ESC [ 4 5 ; 6 u`; it sent `0x1F`
- Test *tilde*: expected the terminal to send `ESC [ 9 6 ; 6 u`; it sent `0x1E`

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 46. Stimuli admitted: 46. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#slash` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-0` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-1` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-2` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-3` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-4` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-5` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-6` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-7` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-8` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-9` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#bracket-left` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#backslash` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#bracket-right` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#question-mark` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#at-sign` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#caret` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#underscore` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#tilde` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#a` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#b` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#c` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#d` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#e` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#f` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#g` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#h` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#i` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#j` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#k` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#l` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#m` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#n` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#o` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#p` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#q` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#r` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#s` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#t` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#u` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#v` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#w` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#x` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#y` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#z` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#space` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T181059Z-0011`, primary cold run of a paired acquisition, recorded 2026-12-19T18:10:59Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#slash`: expected `(:INPUT (:BYTES 31))`; input bytes `0x0F (fail) [hex: 0F] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-0`: expected `(:INPUT (:BYTES 48))`; input bytes `0x10 (fail) [hex: 10] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-1`: expected `(:INPUT (:BYTES 49))`; input bytes `0x11 (fail) [hex: 11] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-2`: expected `(:INPUT (:BYTES 0))`; input bytes `0x12 (fail) [hex: 12] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-3`: expected `(:INPUT (:BYTES 27))`; input bytes `0x13 (fail) [hex: 13] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-4`: expected `(:INPUT (:BYTES 28))`; input bytes `0x14 (fail) [hex: 14] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-5`: expected `(:INPUT (:BYTES 29))`; input bytes `0x15 (fail) [hex: 15] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-6`: expected `(:INPUT (:BYTES 30))`; input bytes `0x16 (fail) [hex: 16] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-7`: expected `(:INPUT (:BYTES 31))`; input bytes `0x17 (fail) [hex: 17] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-8`: expected `(:INPUT (:BYTES 127))`; input bytes `0x18 (fail) [hex: 18] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-9`: expected `(:INPUT (:BYTES 57))`; input bytes `0x19 (fail) [hex: 19] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#question-mark`: expected `(:INPUT (:BYTES 27 91 52 55 59 54 117))`; input bytes `0x7F (fail) [hex: 7F] (gui)`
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

![Arrow keys in application mode on common-term in an isolated X11 window (test demo)](../media/c3/c3ae6b08d355b8c7e3647e88ee2016e925c74011c1216867b552900f5c4fa60e.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *up*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *down*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *left*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *right*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *home*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *end*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *demo*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 6. Stimuli admitted: 6. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#up` ❔, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#down` ❔, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#left` ❔, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#right` ❔, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#home` ❔, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#end` ❔, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T181743Z-f7e7`, primary cold run of a paired acquisition, recorded 2026-12-19T18:17:43Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#up`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#down`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#left`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#right`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#home`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#end`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#demo`: No pinned terminfo bytes for this key chord
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-enter-exception"></a>

## ✅ Keeping Enter usable with disambiguation

Making ambiguous shortcuts distinct should still let Enter submit a command. The demo taps Enter with that feature enabled; it should send the ordinary carriage-return byte, displayed as 0x0D.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Keeping Enter usable with disambiguation on common-term in an isolated X11 window (test demo)](../media/12/12112275620ac451889a294ae04e7a22295ad138dc64f1482022b4b5daa2392e.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-enter-exception/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-enter-exception` · status verified · tests `kitty-keyboard-protocol/keyboard/legacy-enter-exception#scored` ✅, `kitty-keyboard-protocol/keyboard/legacy-enter-exception#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T181743Z-f7e7`, primary cold run of a paired acquisition, recorded 2026-12-19T18:17:43Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys"></a>

## ❔ Arrow keys in normal mode

Without enhanced key reporting, the arrow, Home and End keys send cursor commands. A modifier adds a number to that command. The demo uses one key tap: Tap Up.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Arrow keys in normal mode on common-term in an isolated X11 window (test demo)](../media/ee/eeaae46b1e9e5f610f1e8477434ecf6e71a5c27ba8550359030d9fd5d087d68b.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *up*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *down*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *left*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *right*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *home*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *end*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *demo*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 6. Stimuli admitted: 6. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#up` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#down` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#left` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#right` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#home` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#end` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T181743Z-f7e7`, primary cold run of a paired acquisition, recorded 2026-12-19T18:17:43Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#up`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#down`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#left`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#right`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#home`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#end`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#demo`: No pinned terminfo bytes for this key chord
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys"></a>

## ❔ Traditional editing-key reports

Insert, Delete, Page Up, Page Down and Menu identify themselves with a number and a tilde. A modifier adds a second number. The demo uses one key tap: Tap Insert.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional editing-key reports on common-term in an isolated X11 window (test demo)](../media/5e/5ea5b1c03ffdf3fe4dc584116ba19345515fe465eb5ae2ef9844dc087a9adfc7.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *insert*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *delete*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *page-up*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *page-down*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *menu*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *demo*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 5. Stimuli admitted: 5. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#insert` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#delete` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-up` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-down` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#menu` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T181743Z-f7e7`, primary cold run of a paired acquisition, recorded 2026-12-19T18:17:43Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#insert`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#delete`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-up`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-down`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#menu`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#demo`: No pinned terminfo bytes for this key chord
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12"></a>

## ❔ Traditional function-key reports

The twelve function keys send short legacy reports. Depending on the key, the report ends in a letter or a tilde. The demo uses one key tap: Tap F3.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional function-key reports on common-term in an isolated X11 window (test demo)](../media/e9/e9804b8f7b86ad053e960e64d3ec5373467b5c60463c833533e7094dd2136d34.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *f1*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *f2*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *f3*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *f4*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *f5*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *f6*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *f7*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *f8*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *f9*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *f10*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *f11*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *f12*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord
- Test *demo*: the key was delivered, but the pinned terminfo entry provided no expected bytes for this chord

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 12. Stimuli admitted: 12. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f1` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f2` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f3` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f4` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f5` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f6` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f7` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f8` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f9` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f10` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f11` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f12` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T181743Z-f7e7`, primary cold run of a paired acquisition, recorded 2026-12-19T18:17:43Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f1`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f2`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f3`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f4`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f5`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f6`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f7`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f8`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f9`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f10`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f11`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f12`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#demo`: No pinned terminfo bytes for this key chord
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence"></a>

## ❌ Typing with the keypad in legacy mode

In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row. With Num Lock off it acts like the left arrow instead.

**What you should see:** The demo names the Num Lock-on gesture, shows 4 on the reference line, then shows what the terminal actually sent on the captured line.

![Typing with the keypad in legacy mode on common-term in an isolated X11 window (test demo)](../media/78/7822c8a979978c4b41e97a9106eeea73d90442244bb0c1b8e0a2b76217961cce.png)

**What went wrong**

- Test *kp-divide*: expected the terminal to send `/`; it sent nothing
- Test *kp-multiply*: expected the terminal to send `*`; it sent nothing
- Test *kp-add*: expected the terminal to send `+`; it sent nothing
- Test *kp-equal*: expected the terminal to send `=`; it sent nothing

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

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 18. Stimuli admitted: 31. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-0` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-1` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-2` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-3` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-4` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-5` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-6` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-7` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-8` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-9` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-decimal` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-divide` ❌, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-multiply` ❌, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-subtract` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-add` ❌, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-enter` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-equal` ❌, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-separator` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T182244Z-4e10`, primary cold run of a paired acquisition, recorded 2026-12-19T18:22:44Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-0`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-1`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-2`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-3`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-4`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-5`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-6`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-7`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-8`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-9`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-decimal`: No pinned terminfo bytes for this key chord
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-divide`: expected `(:INPUT (:BYTES 47))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-multiply`: expected `(:INPUT (:BYTES 42))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-add`: expected `(:INPUT (:BYTES 43))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-equal`: expected `(:INPUT (:BYTES 61))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix"></a>

## ❌ Traditional shortcuts on printable keys

A modifier can turn a letter, digit or punctuation key into its shifted character, add an escape prefix, or send a control byte. Control and Shift together are checked as a contrast. The demo uses one key tap: Tap Shift+4.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional shortcuts on printable keys on common-term in an isolated X11 window (test demo)](../media/d9/d96935af2343f2713d48ee1be75237084644b86f98a2e57e099bdfa6f4590f8a.png)

**What went wrong**

- Test *a*: expected the terminal to send `ESC [ 9 7 ; 6 u`; it sent `0x01`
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
- Test *q*: expected the terminal to send `ESC [ 1 1 3 ; 6 u`; it sent `0x11`
- Test *r*: expected the terminal to send `ESC [ 1 1 4 ; 6 u`; it sent `0x12`
- Test *s*: expected the terminal to send `ESC [ 1 1 5 ; 6 u`; it sent `0x13`
- Test *t*: expected the terminal to send `ESC [ 1 1 6 ; 6 u`; it sent `0x14`
- Test *u*: expected the terminal to send `ESC [ 1 1 7 ; 6 u`; it sent `0x15`
- Test *v*: expected the terminal to send `ESC [ 1 1 8 ; 6 u`; it sent `0x16`
- Test *w*: expected the terminal to send `ESC [ 1 1 9 ; 6 u`; it sent `0x17`
- Test *x*: expected the terminal to send `ESC [ 1 2 0 ; 6 u`; it sent `0x18`
- Test *y*: expected the terminal to send `ESC [ 1 2 1 ; 6 u`; it sent `0x19`
- Test *z*: expected the terminal to send `ESC [ 1 2 2 ; 6 u`; it sent `0x1A`
- Test *digit-0*: expected the terminal to send `0`; it sent `0x10`
- Test *digit-1*: expected the terminal to send `1`; it sent `0x11`
- Test *digit-2*: expected the terminal to send `0x00`; it sent `0x12`
- Test *digit-3*: expected the terminal to send `ESC`; it sent `0x13`
- Test *digit-4*: expected the terminal to send `0x1C`; it sent `0x14`
- Test *digit-5*: expected the terminal to send `0x1D`; it sent `0x15`
- Test *digit-6*: expected the terminal to send `0x1E`; it sent `0x16`
- Test *digit-7*: expected the terminal to send `0x1F`; it sent `0x17`
- Test *digit-8*: expected the terminal to send `0x7F`; it sent `0x18`
- Test *digit-9*: expected the terminal to send `9`; it sent `0x19`
- Test *grave*: expected the terminal to send `````; it sent `0x00`
- Test *minus*: expected the terminal to send `-`; it sent `0x0D`
- Test *equal*: expected the terminal to send `=`; it sent `0x1D`
- Test *bracket-left*: expected the terminal to send `ESC [ 9 1 ; 6 u`; it sent `ESC`
- Test *bracket-right*: expected the terminal to send `ESC [ 9 3 ; 6 u`; it sent `0x1D`
- Test *backslash*: expected the terminal to send `ESC [ 9 2 ; 6 u`; it sent `0x1C`
- Test *semicolon*: expected the terminal to send `;`; it sent `ESC`
- Test *apostrophe*: expected the terminal to send `'`; it sent `0x07`
- Test *comma*: expected the terminal to send `,`; it sent `0x0C`
- Test *period*: expected the terminal to send `.`; it sent `0x0E`
- Test *slash*: expected the terminal to send `0x1F`; it sent `0x0F`

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 47. Stimuli admitted: 228. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#a` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#b` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#c` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#d` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#e` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#f` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#g` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#h` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#i` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#j` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#k` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#l` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#m` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#n` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#o` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#p` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#q` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#r` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#s` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#t` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#u` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#v` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#w` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#x` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#y` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#z` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-0` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-1` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-2` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-3` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-4` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-5` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-6` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-7` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-8` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-9` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#grave` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#minus` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#equal` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-left` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-right` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#backslash` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#semicolon` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#apostrophe` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#comma` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#period` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#slash` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T182533Z-9d54`, primary cold run of a paired acquisition, recorded 2026-12-19T18:25:33Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#a`: expected `(:INPUT (:BYTES 27 91 57 55 59 54 117))`; input bytes `0x01 (fail) [hex: 01] (gui)`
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
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#q`: expected `(:INPUT (:BYTES 27 91 49 49 51 59 54 117))`; input bytes `0x11 (fail) [hex: 11] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#r`: expected `(:INPUT (:BYTES 27 91 49 49 52 59 54 117))`; input bytes `0x12 (fail) [hex: 12] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#s`: expected `(:INPUT (:BYTES 27 91 49 49 53 59 54 117))`; input bytes `0x13 (fail) [hex: 13] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#t`: expected `(:INPUT (:BYTES 27 91 49 49 54 59 54 117))`; input bytes `0x14 (fail) [hex: 14] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#u`: expected `(:INPUT (:BYTES 27 91 49 49 55 59 54 117))`; input bytes `0x15 (fail) [hex: 15] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#v`: expected `(:INPUT (:BYTES 27 91 49 49 56 59 54 117))`; input bytes `0x16 (fail) [hex: 16] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#w`: expected `(:INPUT (:BYTES 27 91 49 49 57 59 54 117))`; input bytes `0x17 (fail) [hex: 17] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#x`: expected `(:INPUT (:BYTES 27 91 49 50 48 59 54 117))`; input bytes `0x18 (fail) [hex: 18] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#y`: expected `(:INPUT (:BYTES 27 91 49 50 49 59 54 117))`; input bytes `0x19 (fail) [hex: 19] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#z`: expected `(:INPUT (:BYTES 27 91 49 50 50 59 54 117))`; input bytes `0x1A (fail) [hex: 1A] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-0`: expected `(:INPUT (:BYTES 48))`; input bytes `0x10 (fail) [hex: 10] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-1`: expected `(:INPUT (:BYTES 49))`; input bytes `0x11 (fail) [hex: 11] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-2`: expected `(:INPUT (:BYTES 0))`; input bytes `0x12 (fail) [hex: 12] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-3`: expected `(:INPUT (:BYTES 27))`; input bytes `0x13 (fail) [hex: 13] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-4`: expected `(:INPUT (:BYTES 28))`; input bytes `0x14 (fail) [hex: 14] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-5`: expected `(:INPUT (:BYTES 29))`; input bytes `0x15 (fail) [hex: 15] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-6`: expected `(:INPUT (:BYTES 30))`; input bytes `0x16 (fail) [hex: 16] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-7`: expected `(:INPUT (:BYTES 31))`; input bytes `0x17 (fail) [hex: 17] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-8`: expected `(:INPUT (:BYTES 127))`; input bytes `0x18 (fail) [hex: 18] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-9`: expected `(:INPUT (:BYTES 57))`; input bytes `0x19 (fail) [hex: 19] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#grave`: expected `(:INPUT (:BYTES 96))`; input bytes `0x00 (fail) [hex: 00] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#minus`: expected `(:INPUT (:BYTES 45))`; input bytes `0x0D (fail) [hex: 0D] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#equal`: expected `(:INPUT (:BYTES 61))`; input bytes `0x1D (fail) [hex: 1D] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-left`: expected `(:INPUT (:BYTES 27 91 57 49 59 54 117))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-right`: expected `(:INPUT (:BYTES 27 91 57 51 59 54 117))`; input bytes `0x1D (fail) [hex: 1D] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#backslash`: expected `(:INPUT (:BYTES 27 91 57 50 59 54 117))`; input bytes `0x1C (fail) [hex: 1C] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#semicolon`: expected `(:INPUT (:BYTES 59))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#apostrophe`: expected `(:INPUT (:BYTES 39))`; input bytes `0x07 (fail) [hex: 07] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#comma`: expected `(:INPUT (:BYTES 44))`; input bytes `0x0C (fail) [hex: 0C] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#period`: expected `(:INPUT (:BYTES 46))`; input bytes `0x0E (fail) [hex: 0E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#slash`: expected `(:INPUT (:BYTES 31))`; input bytes `0x0F (fail) [hex: 0F] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-lock-modifier-bits"></a>

## ❌ Caps Lock and Num Lock in key reports

An escape-code report can name the active locks. A regular text key can still type ordinary text with a lock on. Turning the locks on and off also tests the lock keys themselves. The demo shows one gesture: Tap A with both locks off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![Caps Lock and Num Lock in key reports on common-term in an isolated X11 window (test demo)](../media/dd/dd32cf8a321d73b33da9429a10ad6582ae35617cba290492064a5ffa7e2fc08b.png)

**What went wrong**

- Test *caps-lock*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *num-lock*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *caps-lock-and-num-lock*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *demo*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 3. Stimuli admitted: 9. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/lock-modifier-bits/README.md)

<sub>`kitty-keyboard-protocol/keyboard/lock-modifier-bits` · status draft · tests `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock` ❌, `kitty-keyboard-protocol/keyboard/lock-modifier-bits#num-lock` ❌, `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock-and-num-lock` ❌, `kitty-keyboard-protocol/keyboard/lock-modifier-bits#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T183404Z-a069`, primary cold run of a paired acquisition, recorded 2026-12-19T18:34:04Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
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

![When a modifier reports itself on common-term in an isolated X11 window (test demo)](../media/a6/a6aa6b3b053d330c8a9d2b9a2740a18119a66baca5c34084406a52d7e9ed5b92.png)

**What went wrong**

- Test *both-control-keys*: expected the terminal to send `ESC [ 5 7 4 4 2 ; 5 u + ESC [ 5 7 4 4 8 ; 5 u + ESC [ 5 7 4 4 8 ; 5 : 3 u + ESC [ 5 7 4 4 2 ; 1 : 3 u` or `ESC [ 5 7 4 4 2 ; 5 u + ESC [ 5 7 4 4 8 ; 5 : 1 u + ESC [ 5 7 4 4 8 ; 5 : 3 u + ESC [ 5 7 4 4 2 ; 1 : 3 u` or `ESC [ 5 7 4 4 2 ; 5 : 1 u + ESC [ 5 7 4 4 8 ; 5 u + ESC [ 5 7 4 4 8 ; 5 : 3 u + ESC [ 5 7 4 4 2 ; 1 : 3 u` or `ESC [ 5 7 4 4 2 ; 5 : 1 u + ESC [ 5 7 4 4 8 ; 5 : 1 u + ESC [ 5 7 4 4 8 ; 5 : 3 u + ESC [ 5 7 4 4 2 ; 1 : 3 u`; it sent nothing
- Test *shift-left*: expected the terminal to send `ESC [ 5 7 4 4 1 ; 2 u`; it sent nothing
- Test *shift-right*: expected the terminal to send `ESC [ 5 7 4 4 7 ; 2 u`; it sent nothing
- Test *control-left*: expected the terminal to send `ESC [ 5 7 4 4 2 ; 5 u`; it sent nothing
- Test *control-right*: expected the terminal to send `ESC [ 5 7 4 4 8 ; 5 u`; it sent nothing
- Test *alt-left*: expected the terminal to send `ESC [ 5 7 4 4 3 ; 3 u`; it sent nothing
- Test *alt-right*: expected the terminal to send `ESC [ 5 7 4 4 9 ; 3 u`; it sent nothing
- Test *super-left*: expected the terminal to send `ESC [ 5 7 4 4 4 ; 9 u`; it sent nothing
- Test *super-right*: expected the terminal to send `ESC [ 5 7 4 5 0 ; 9 u`; it sent nothing
- Test *hyper-left*: expected the terminal to send `ESC [ 5 7 4 4 5 ; 1 7 u`; it sent nothing
- Test *hyper-right*: expected the terminal to send `ESC [ 5 7 4 5 1 ; 1 7 u`; it sent nothing
- Test *meta-left*: expected the terminal to send `ESC [ 5 7 4 4 6 ; 3 3 u`; it sent nothing
- Test *meta-right*: expected the terminal to send `ESC [ 5 7 4 5 2 ; 3 3 u`; it sent nothing
- Test *iso-level3-shift*: expected the terminal to send `ESC [ 5 7 4 5 3 u`; it sent nothing
- Test *iso-level5-shift*: expected the terminal to send `ESC [ 5 7 4 5 4 u`; it sent nothing
- Test *scroll-lock*: expected the terminal to send `ESC [ 5 7 3 5 9 u`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ 5 7 4 4 1 ; 2 u + ESC [ 5 7 4 4 1 ; 1 : 3 u` or `ESC [ 5 7 4 4 1 ; 2 : 1 u + ESC [ 5 7 4 4 1 ; 1 : 3 u`; it sent nothing

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 16. Stimuli admitted: 46. Stimuli proven delivered: 2. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-as-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-as-key` · status draft · tests `kitty-keyboard-protocol/keyboard/modifier-as-key#both-control-keys` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-left` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#control-left` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#control-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-left` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#super-left` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#super-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-left` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-left` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level3-shift` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level5-shift` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#scroll-lock` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T183404Z-a069`, primary cold run of a paired acquisition, recorded 2026-12-19T18:34:04Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#both-control-keys`: expected `(:INPUT  (:ONE-OF   (:BYTES 27 91 53 55 52 52 50 59 53 117 27 91 53 55 52 52 56 59 53 117 27 91    53 55 52 52 56 59 53 58 51 117 27 91 53 55 52 52 50 59 49 58 51 117)   (:BYTES 27 91 53 55 52 52 50 59 53 117 27 91 53 55 52 52 56 59 53 58 49 117    27 91 53 55 52 52 56 59 53 58 51 117 27 91 53 55 52 52 50 59 49 58 51 117)   (:BYTES 27 91 53 55 52 52 50 59 53 58 49 117 27 91 53 55 52 52 56 59 53 117    27 91 53 55 52 52 56 59 53 58 51 117 27 91 53 55 52 52 50 59 49 58 51 117)   (:BYTES 27 91 53 55 52 52 50 59 53 58 49 117 27 91 53 55 52 52 56 59 53 58 49    117 27 91 53 55 52 52 56 59 53 58 51 117 27 91 53 55 52 52 50 59 49 58 51    117)))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 49 59 50 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 55 59 50 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#control-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 50 59 53 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#control-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 56 59 53 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 51 59 51 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 57 59 51 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#super-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 52 59 57 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#super-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 48 59 57 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 53 59 49 55 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 49 59 49 55 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 54 59 51 51 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 50 59 51 51 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level3-shift`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 51 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level5-shift`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 52 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#scroll-lock`: expected `(:INPUT (:BYTES 27 91 53 55 51 53 57 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#demo`: expected `(:INPUT  (:ONE-OF   (:BYTES 27 91 53 55 52 52 49 59 50 117 27 91 53 55 52 52 49 59 49 58 51 117)   (:BYTES 27 91 53 55 52 52 49 59 50 58 49 117 27 91 53 55 52 52 49 59 49 58 51    117)))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-modifier-mask"></a>

## ❌ Combining Shift and Control in a key report

A key report can identify several held modifier keys together. The demo taps Control-Shift-I; it should identify lowercase i as 105 and the two held modifiers together as 6.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Combining Shift and Control in a key report on common-term in an isolated X11 window (test demo)](../media/4c/4c07fabccc2e2485397f56787916c59a0787c27c458d1e99fa43b68ebbd14d2e.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 1 0 5 ; 6 u`; it sent `0x09`
- Test *demo*: expected the terminal to send `ESC [ 1 0 5 ; 6 u`; it sent `0x09`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-mask/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-mask` · status verified · tests `kitty-keyboard-protocol/keyboard/modifier-mask#scored` ❌, `kitty-keyboard-protocol/keyboard/modifier-mask#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T183404Z-a069`, primary cold run of a paired acquisition, recorded 2026-12-19T18:34:04Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-mask#scored`: expected `(:INPUT (:BYTES 27 91 49 48 53 59 54 117))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-mask#demo`: expected `(:INPUT (:BYTES 27 91 49 48 53 59 54 117))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-multi-pop"></a>

## 🚫 Restoring several saved settings at once

A program can discard several temporary keyboard settings in one operation. The demo saves 1 and then 3, uses 9, and restores two levels at once; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring several saved settings at once on common-term in an isolated X11 window (test demo)](../media/ac/ac9b4202e77e84329d1a3623e1cf49909c5e7e317d792287b4fef19219e9178c.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/multi-pop/README.md)

<sub>`kitty-keyboard-protocol/keyboard/multi-pop` · status verified · tests `kitty-keyboard-protocol/keyboard/multi-pop#scored` 🚫, `kitty-keyboard-protocol/keyboard/multi-pop#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T033636Z-1701`, primary cold run of a paired acquisition, recorded 2026-11-25T03:36:36Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Note from test `kitty-keyboard-protocol/keyboard/multi-pop#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/multi-pop#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-nested-stack"></a>

## 🚫 Restoring nested keyboard settings in order

Programs can save settings inside other temporary settings, like putting one bookmark inside another. The demo saves 1 and then 3, uses 9, and restores 3 followed by 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring nested keyboard settings in order on common-term in an isolated X11 window (test demo)](../media/5f/5f4ede47d4e1c403502c4c3505a6bd0d2bcf5a1ad0aae53308f2932ab2da9bdc.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/nested-stack/README.md)

<sub>`kitty-keyboard-protocol/keyboard/nested-stack` · status verified · tests `kitty-keyboard-protocol/keyboard/nested-stack#scored` 🚫, `kitty-keyboard-protocol/keyboard/nested-stack#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T033636Z-1701`, primary cold run of a paired acquisition, recorded 2026-11-25T03:36:36Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Note from test `kitty-keyboard-protocol/keyboard/nested-stack#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/nested-stack#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-or-flags"></a>

## 🚫 Adding keyboard settings without clearing others

A program can enable additional keyboard features without losing those already enabled. The demo starts with feature 1 and adds features 2 and 8; the answer should contain their combined value, 11.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 1 u.

![Adding keyboard settings without clearing others on common-term in an isolated X11 window (test demo)](../media/d7/d7dcbde350e7c361a55bb733feb1680824ad9fdb9661af9eaaa16fb72489543d.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/or-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/or-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/or-flags#scored` 🚫, `kitty-keyboard-protocol/keyboard/or-flags#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T033636Z-1701`, primary cold run of a paired acquisition, recorded 2026-11-25T03:36:36Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Note from test `kitty-keyboard-protocol/keyboard/or-flags#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/or-flags#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-pop-default-one"></a>

## 🚫 Restoring one saved keyboard setting

A program can restore its last saved keyboard settings. The demo saves setting 1, temporarily uses 8, and restores one saved setting without specifying a count; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring one saved keyboard setting on common-term in an isolated X11 window (test demo)](../media/9b/9b008dc95409ae07c6b39532b10562d1624613c93cee074937721926f0588d97.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/pop-default-one/README.md)

<sub>`kitty-keyboard-protocol/keyboard/pop-default-one` · status verified · tests `kitty-keyboard-protocol/keyboard/pop-default-one#scored` 🚫, `kitty-keyboard-protocol/keyboard/pop-default-one#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T033636Z-1701`, primary cold run of a paired acquisition, recorded 2026-11-25T03:36:36Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Note from test `kitty-keyboard-protocol/keyboard/pop-default-one#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/pop-default-one#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-push-default-zero"></a>

## 🚫 Saving settings with a temporary empty mask

A program can save the current keyboard settings and temporarily turn all extra features off. The demo saves setting 9, checks that the temporary setting is 0, then restores 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Saving settings with a temporary empty mask on common-term in an isolated X11 window (test demo)](../media/b6/b6fa97c4f9827f4c018f85045fe913fd4e98a6fd16f7bbcfe55c14840ab2a0b1.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/push-default-zero/README.md)

<sub>`kitty-keyboard-protocol/keyboard/push-default-zero` · status verified · tests `kitty-keyboard-protocol/keyboard/push-default-zero#scored` 🚫, `kitty-keyboard-protocol/keyboard/push-default-zero#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T033636Z-1701`, primary cold run of a paired acquisition, recorded 2026-11-25T03:36:36Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Note from test `kitty-keyboard-protocol/keyboard/push-default-zero#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/push-default-zero#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-query-current-flags"></a>

## 🚫 Reading the current keyboard settings

Programs can ask which keyboard features are enabled without changing them. The demo selects setting 9 and asks twice; the final answer should still contain 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Reading the current keyboard settings on common-term in an isolated X11 window (test demo)](../media/9c/9c609a00e8b3302d7b06e60a8783b2535b95253ab123c1967bd3cba290821d11.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/query-current-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/query-current-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/query-current-flags#scored` 🚫, `kitty-keyboard-protocol/keyboard/query-current-flags#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T033636Z-1701`, primary cold run of a paired acquisition, recorded 2026-11-25T03:36:36Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Note from test `kitty-keyboard-protocol/keyboard/query-current-flags#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/query-current-flags#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-release-event"></a>

## ❔ Reporting when Escape is released

A program can ask when a key is released, not just when it is pressed. The demo taps Escape; the expected bytes contain a press report followed by a release report whose event number is 3.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting when Escape is released on common-term in an isolated X11 window (test demo)](../media/d0/d0e2a8dd8e0f3b8298d849d1f7b0d79250978e14a88cce93633d7812a05f53c2.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: this could not be checked
- Test *demo*: this could not be checked

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/release-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/release-event` · status verified · tests `kitty-keyboard-protocol/keyboard/release-event#scored` ❔, `kitty-keyboard-protocol/keyboard/release-event#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T183404Z-a069`, primary cold run of a paired acquisition, recorded 2026-12-19T18:34:04Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Note from test `kitty-keyboard-protocol/keyboard/release-event#scored`: The owned window does not select core KeyRelease events
- Note from test `kitty-keyboard-protocol/keyboard/release-event#demo`: The owned window does not select core KeyRelease events
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-repeat-event"></a>

## ❔ Distinguishing a repeated key from its first press

Holding Escape sends a first press, then repeats, then a release. With event types enabled a program can tell them apart. The library cross-check encodes explicit events; it does not measure a physical hold.

**What you should see:** The Gesture line says to hold Escape once. The observed bytes start with ESC \[ 27 u (or an explicit first press), followed by one or more reports ending in :2u and a final :3u. The number of repeats can vary. On the repeat-off control there are none.

![Distinguishing a repeated key from its first press on common-term in an isolated X11 window (test demo)](../media/f9/f987dc5725a47b78b0968b553dc3262207c1825c74decec6feaf40e66f4c8e18.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: this could not be checked
- Test *demo*: this could not be checked

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/repeat-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/repeat-event` · status draft · tests `kitty-keyboard-protocol/keyboard/repeat-event#scored` ❔, `kitty-keyboard-protocol/keyboard/repeat-event#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T183404Z-a069`, primary cold run of a paired acquisition, recorded 2026-12-19T18:34:04Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Note from test `kitty-keyboard-protocol/keyboard/repeat-event#scored`: The owned window does not select core KeyRelease events
- Note from test `kitty-keyboard-protocol/keyboard/repeat-event#demo`: The owned window does not select core KeyRelease events
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-replace-flags"></a>

## 🚫 Replacing keyboard settings

A program can replace its keyboard settings instead of adding to them. The demo tries several settings, including turning them all off, and finishes with setting 8; the answer should contain 8.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 8 u.

![Replacing keyboard settings on common-term in an isolated X11 window (test demo)](../media/a4/a48b236bdeee938828a6d2d8e42ecbf724ec8969f1340543a1a9e090f8816757.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/replace-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/replace-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/replace-flags#scored` 🚫, `kitty-keyboard-protocol/keyboard/replace-flags#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T033636Z-1701`, primary cold run of a paired acquisition, recorded 2026-11-25T03:36:36Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Note from test `kitty-keyboard-protocol/keyboard/replace-flags#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/replace-flags#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-shifted-alternate-key"></a>

## ❌ How Shift changes a shortcut report

Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. Other terminals may omit the uppercase letter. The demo uses one key tap: Tap and release I while holding Ctrl and Shift.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

![How Shift changes a shortcut report on common-term in an isolated X11 window (test demo)](../media/db/db5e4b7cf4302bb5dd43a969d85cb34d92dcf2c1479a42049b52914d1c38e8ab.png)

**What went wrong**

- Test *i*: expected the terminal to send `ESC [ 1 0 5 : : 1 0 5 ; 5 u` or `ESC [ 1 0 5 ; 5 u`; it sent `0x09`
- Test *demo*: expected the terminal to send `ESC [ 1 0 5 : 7 3 : 1 0 5 ; 6 u` or `ESC [ 1 0 5 : 7 3 ; 6 u` or `ESC [ 1 0 5 : : 1 0 5 ; 6 u` or `ESC [ 1 0 5 ; 6 u`; it sent `0x09`

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 1. Stimuli admitted: 1. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/shifted-alternate-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/shifted-alternate-key` · status verified · tests `kitty-keyboard-protocol/keyboard/shifted-alternate-key#i` ❌, `kitty-keyboard-protocol/keyboard/shifted-alternate-key#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T183404Z-a069`, primary cold run of a paired acquisition, recorded 2026-12-19T18:34:04Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Exact check for test `kitty-keyboard-protocol/keyboard/shifted-alternate-key#i`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 49 48 53 58 58 49 48 53 59 53 117)   (:BYTES 27 91 49 48 53 59 53 117)))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/shifted-alternate-key#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 49 48 53 58 55 51 58 49 48 53 59 54 117)   (:BYTES 27 91 49 48 53 58 55 51 59 54 117)   (:BYTES 27 91 49 48 53 58 58 49 48 53 59 54 117)   (:BYTES 27 91 49 48 53 59 54 117)))`; input bytes `0x09 (fail) [hex: 09] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-stack-underflow"></a>

## 🚫 Resetting settings after popping past saved levels

Restoring more saved keyboard settings than exist should turn all extra features off. The demo saves one level, restores two, and tries once more; both final answers should contain 0.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 0 u.

![Resetting settings after popping past saved levels on common-term in an isolated X11 window (test demo)](../media/e0/e067c6f7771a3b3cdada13ed8f53e8166bc2efa7170470aff08de4ca20eae8e4.png)

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/stack-underflow/README.md)

<sub>`kitty-keyboard-protocol/keyboard/stack-underflow` · status verified · tests `kitty-keyboard-protocol/keyboard/stack-underflow#scored` 🚫, `kitty-keyboard-protocol/keyboard/stack-underflow#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T033636Z-1701`, primary cold run of a paired acquisition, recorded 2026-11-25T03:36:36Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Note from test `kitty-keyboard-protocol/keyboard/stack-underflow#scored`: no reply before the sentinel
- Note from test `kitty-keyboard-protocol/keyboard/stack-underflow#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-super-hyper-meta-mask"></a>

## ❌ Separate bits for Super, Hyper and Meta

Super, Hyper and Meta each have their own modifier bit. Pressing them together combines those bits, and reporting all keys also identifies the modifier keys themselves. The demo shows one gesture: Tap A while holding Super.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![Separate bits for Super, Hyper and Meta on common-term in an isolated X11 window (test demo)](../media/60/60b7c65eae4a30c3ef64637f0a7c3f3dd95ea53199aa304657cee1cfa006c8d2.png)

**What went wrong**

- Test *super*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *hyper*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *meta*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *super-and-hyper-and-meta*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *demo*: expected the terminal to send `ESC [ 5 7 4 4 4 ; 9 u + ESC [ 9 7 ; 9 u`; it sent `a`

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 4. Stimuli admitted: 4. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/super-hyper-meta-mask/README.md)

<sub>`kitty-keyboard-protocol/keyboard/super-hyper-meta-mask` · status verified · tests `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#hyper` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#meta` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super-and-hyper-and-meta` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T183404Z-a069`, primary cold run of a paired acquisition, recorded 2026-12-19T18:34:04Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#hyper`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#meta`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super-and-hyper-and-meta`: expected `(:INPUT (:BYTES 27 91 57 55 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#demo`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 52 59 57 117 27 91 57 55 59 57 117))`; input bytes `a (fail) [hex: 61] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **measured set** counts every behaviour whose rule can be scored: verified rules, rules still being verified, rules awaiting re-verification and drafts. A measurement records what the terminal did, not how recently the rule was checked. Results for a rule that is disputed or unsettled are shown but never scored. The **verified-only set** counts only the behaviours whose rule is verified today.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

The first row scores the behaviours measured in this cross-check. The (own) rows retain the counts but show no score or coverage percentage because the terminal declares no claim here.

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-keyboard-protocol | 5.3% (1/19) | 90.5% (19/21) | 21 | 1 | 7 | 0 | 11 | 2 | 0 | 0 |
| kitty-keyboard-protocol (own) | — | — | 21 | 1 | 7 | 0 | 11 | 2 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-keyboard-protocol | 5.6% (1/18) | 94.7% (18/19) | 19 | 1 | 7 | 0 | 10 | 1 | 0 | 0 |
| kitty-keyboard-protocol (own) | — | — | 19 | 1 | 7 | 0 | 10 | 1 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T183952Z-6daf`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `nerimux lispterm/nerimux-0.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level inferred from DA1 (not a declared claim): Level 1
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
- Run `2026-12-19T183404Z-a069`: primary cold run of a paired acquisition · no level limit · 7 behaviours
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `nerimux lispterm/nerimux-0.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level inferred from DA1 (not a declared claim): Level 1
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
- Run `2026-12-19T182533Z-9d54`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `nerimux lispterm/nerimux-0.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level inferred from DA1 (not a declared claim): Level 1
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
- Run `2026-12-19T182244Z-4e10`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `nerimux lispterm/nerimux-0.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level inferred from DA1 (not a declared claim): Level 1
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
- Run `2026-12-19T181743Z-f7e7`: primary cold run of a paired acquisition · no level limit · 5 behaviours
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `nerimux lispterm/nerimux-0.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level inferred from DA1 (not a declared claim): Level 1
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
- Run `2026-12-19T181059Z-0011`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `nerimux lispterm/nerimux-0.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level inferred from DA1 (not a declared claim): Level 1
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
- Run `2026-12-19T180652Z-9031`: primary cold run of a paired acquisition · no level limit · 3 behaviours
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `nerimux lispterm/nerimux-0.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level inferred from DA1 (not a declared claim): Level 1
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
- Run `2026-12-19T175722Z-98d9`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `nerimux lispterm/nerimux-0.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level inferred from DA1 (not a declared claim): Level 1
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
- Run `2026-12-19T175320Z-1228`: primary cold run of a paired acquisition · no level limit · 8 behaviours
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `nerimux lispterm/nerimux-0.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level inferred from DA1 (not a declared claim): Level 1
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
- Run `2026-11-25T033636Z-1701`: primary cold run of a paired acquisition · no level limit · 10 behaviours
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `nerimux lispterm/nerimux-0.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level inferred from DA1 (not a declared claim): Level 1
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
| `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#demo` | pass | fail |
| `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock` | pass | fail |
| `kitty-keyboard-protocol/keyboard/lock-modifier-bits#num-lock` | pass | fail |
| `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock-and-num-lock` | pass | fail |
| `kitty-keyboard-protocol/keyboard/lock-modifier-bits#demo` | pass | fail |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#both-control-keys` | pass | fail |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-left` | pass | fail |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-right` | pass | fail |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#control-left` | pass | fail |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#control-right` | pass | fail |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-left` | pass | fail |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-right` | pass | fail |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#super-left` | pass | fail |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#super-right` | pass | fail |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-left` | pass | fail |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-right` | pass | fail |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-left` | pass | fail |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-right` | pass | fail |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level3-shift` | pass | fail |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level5-shift` | pass | fail |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#scroll-lock` | pass | fail |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#demo` | pass | fail |
| `kitty-keyboard-protocol/keyboard/release-event#scored` | fail | unobservable |
| `kitty-keyboard-protocol/keyboard/release-event#demo` | fail | unobservable |
| `kitty-keyboard-protocol/keyboard/shifted-alternate-key#i` | pass | fail |
| `kitty-keyboard-protocol/keyboard/shifted-alternate-key#demo` | pass | fail |
| `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super` | pass | fail |
| `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#hyper` | pass | fail |
| `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#meta` | pass | fail |
| `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super-and-hyper-and-meta` | pass | fail |
| `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#demo` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#a` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#b` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#c` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#d` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#e` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#f` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#g` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#h` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#i` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#j` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#k` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#l` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#m` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#n` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#o` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#p` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#q` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#r` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#s` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#t` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#u` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#v` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#w` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#x` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#y` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#z` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-0` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-1` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-2` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-3` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-4` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-5` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-6` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-7` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-8` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-9` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#grave` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#minus` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#equal` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-left` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-right` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#backslash` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#semicolon` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#apostrophe` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#comma` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#period` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#slash` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-divide` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-multiply` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-add` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-equal` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#slash` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-0` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-1` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-2` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-3` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-4` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-5` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-6` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-7` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-8` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-9` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#question-mark` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#at-sign` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#caret` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#underscore` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#tilde` | pass | fail |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-divide` | pass | fail |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-multiply` | pass | fail |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-subtract` | pass | fail |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-add` | pass | fail |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-enter` | pass | fail |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-equal` | pass | fail |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-separator` | pass | fail |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#demo` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-c0-keys#tab` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-c0-keys#demo` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#escape` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#print-screen` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#pause` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#menu` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f1` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f2` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f3` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#f4` | pass | fail |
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
| `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#media-pause` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play-pause` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#media-stop` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#media-fast-forward` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#media-rewind` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-next` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-previous` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#media-record` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#lower-volume` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#raise-volume` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#mute-volume` | pass | fail |
| `kitty-keyboard-protocol/keyboard/detect-before-da1#scored` | pass | unsupported |
| `kitty-keyboard-protocol/keyboard/detect-before-da1#demo` | pass | unsupported |
| `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#escape` | pass | fail |
| `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#i` | pass | fail |
| `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#semicolon` | pass | fail |
| `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#digit-3` | pass | fail |
| `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#space` | pass | fail |
| `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#demo` | pass | fail |
| `kitty-keyboard-protocol/keyboard/editing-key-release-gated#enter` | pass | fail |
| `kitty-keyboard-protocol/keyboard/editing-key-release-gated#tab` | pass | fail |
| `kitty-keyboard-protocol/keyboard/editing-key-release-gated#demo` | pass | fail |

Prerequisite-blocked: 0. These cases did not execute; they are neither passes nor measured terminal failures.
