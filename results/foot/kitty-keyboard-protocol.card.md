# How foot on an isolated Wayland display did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

foot running in a private headless sway display, with an 80-column, 24-row text area and fixed DejaVu Sans Mono fonts. Keys and primary-selection paste are delivered through Wayland; screenshots show the text area without window borders.

The newest results counted 22 behaviours: 21 pass, 1 unobservable. 17 more were measured only in part and are not counted. Of the unobservable ones: 1 not checked yet.

<sub>Verification of the rules themselves: 24 verified; 15 draft.</sub>

<sub>ttest scorecard · terminal `foot` 1.28.0 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 22 of the 39 behaviours in [kitty comprehensive keyboard protocol (CSI u progressive enhancement)](../../library/README.md#kitty-keyboard-protocol). 17 more were measured only in part and are not counted.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Reporting a letter as a key rather than text](#kitty-keyboard-protocol-keyboard-all-keys-as-escape) | Instead of receiving a typed letter, a program can ask to receive the identity of the key. |
| ✅ pass | [Including a shifted shortcut identity](#kitty-keyboard-protocol-keyboard-alternate-key-identity) | A shortcut can have both an ordinary and a shifted identity. |
| ✅ pass | [Including the typed letter inside a key report](#kitty-keyboard-protocol-keyboard-associated-text) | A program can ask for both the key identity and the letter it would type in one report. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [A shortcut can report its US key position](#kitty-keyboard-protocol-keyboard-base-layout-alternate-key) | Changing the active layout changes which letter the key produces.<br>*The two runs did not measure every required step for this rule.* |
| ✅ pass | [Turning off selected keyboard settings](#kitty-keyboard-protocol-keyboard-clear-selected-flags) | A program can turn off selected keyboard features without disturbing the others. |
| ✅ pass | [Does the terminal answer the keyboard question first?](#kitty-keyboard-protocol-keyboard-detect-before-da1) | Two questions go out together. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Distinguishing shortcuts from typed text](#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords) | Disambiguation gives shortcuts and Escape explicit reports, so programs can distinguish them from characters with the same legacy bytes. |
| ✅ pass | [Telling Control-I apart from Tab](#kitty-keyboard-protocol-keyboard-disambiguated-control-i) | Control-I and Tab usually send the same character. |
| ✅ pass | [Telling Escape apart from the start of a command](#kitty-keyboard-protocol-keyboard-disambiguated-escape) | An Escape key can otherwise look like the beginning of a terminal command. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [When Enter, Tab and Backspace report releases](#kitty-keyboard-protocol-keyboard-editing-key-release-gated) | Turning on event reporting alone does not make the editing keys report releases.<br>*The two runs did not measure every required step for this rule.* |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Codes for keys that do not type text](#kitty-keyboard-protocol-keyboard-functional-key-codes) | With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key. |
| ✅ pass | [Keeping function-key endings distinct](#kitty-keyboard-protocol-keyboard-functional-key-table) | Not every key report ends in the letter u. |
| ✅ pass | [Keeping main and alternate screen settings separate](#kitty-keyboard-protocol-keyboard-independent-screen-stacks) | A full-screen program has its own saved keyboard settings, separate from the normal screen. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [The number pad can report its own keys](#kitty-keyboard-protocol-keyboard-keypad-distinct-identity) | The same number-pad key can type a number or act as navigation. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Traditional Enter, Escape and Tab bytes](#kitty-keyboard-protocol-keyboard-legacy-c0-keys) | Enter, Escape, Backspace, Tab and Space can send a single byte rather than a named key report. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Which bytes Control shortcuts send](#kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map) | Control changes selected letters, punctuation and digits into control bytes. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Arrow keys in application mode](#kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode) | Application cursor mode changes the bytes of plain arrow, Home and End keys, but not their modified forms.<br>*The two runs did not measure every required step for this rule.* |
| ✅ pass | [Keeping Enter usable with disambiguation](#kitty-keyboard-protocol-keyboard-legacy-enter-exception) | Making ambiguous shortcuts distinct should still let Enter submit a command. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Arrow keys in normal mode](#kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys) | Without enhanced key reporting, the arrow, Home and End keys send cursor commands.<br>*The two runs did not measure every required step for this rule.* |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Traditional editing-key reports](#kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys) | Insert, Delete, Page Up, Page Down and Menu identify themselves with a number and a tilde. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Traditional function-key reports](#kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12) | The twelve function keys send short legacy reports.<br>*The two runs did not measure every required step for this rule.* |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Typing with the keypad in legacy mode](#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence) | In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row.<br>*The test could not determine the expected bytes for keypad 5 from the terminfo capability kbeg.* |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Traditional shortcuts on printable keys](#kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix) | A modifier can turn a letter, digit or punctuation key into its shifted character, add an escape prefix, or send a control byte. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Caps Lock and Num Lock in key reports](#kitty-keyboard-protocol-keyboard-lock-modifier-bits) | An escape-code report can name the active locks. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [When a modifier reports itself](#kitty-keyboard-protocol-keyboard-modifier-as-key) | Tapping a modifier is normally silent. |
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
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [How Shift changes a shortcut report](#kitty-keyboard-protocol-keyboard-shifted-alternate-key) | Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I.<br>*The two runs did not measure every required step for this rule.* |
| ✅ pass | [Which keyboard settings survive when the history fills up?](#kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest) | Think of eight spaces for saved settings. |
| ✅ pass | [Resetting settings after popping past saved levels](#kitty-keyboard-protocol-keyboard-stack-underflow) | Restoring more saved keyboard settings than exist should turn all extra features off. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Separate bits for Super, Hyper and Meta](#kitty-keyboard-protocol-keyboard-super-hyper-meta-mask) | Super, Hyper and Meta each have their own modifier bit. |

<a id="kitty-keyboard-protocol-keyboard-all-keys-as-escape"></a>

## ✅ Reporting a letter as a key rather than text

Instead of receiving a typed letter, a program can ask to receive the identity of the key. The demo taps the A key without Shift; the expected report contains 97, the number for lowercase a.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting a letter as a key rather than text on foot on an isolated Wayland display (test demo)](../media/61/61d0cfab6f0049dd6640f13dfe445be54848e7f3fd7250b32aee6cb91b02693a.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/all-keys-as-escape/README.md)

<sub>`kitty-keyboard-protocol/keyboard/all-keys-as-escape` · status verified · tests `kitty-keyboard-protocol/keyboard/all-keys-as-escape#scored` ✅, `kitty-keyboard-protocol/keyboard/all-keys-as-escape#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T133856Z-4dfe`, primary cold run of a paired acquisition, recorded 2026-11-17T13:38:56Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 8662a9b05e7b9be52310de39384ee4c8e838df113cbc5e2ff5f17867100a2228.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-alternate-key-identity"></a>

## ✅ Including a shifted shortcut identity

A shortcut can have both an ordinary and a shifted identity. The demo taps Control-Shift-I using the US keyboard layout; the report keeps lowercase i as 105 and may also include uppercase I as 73.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The shifted identity may be absent; a redundant US base identity is also accepted.

![Including a shifted shortcut identity on foot on an isolated Wayland display (test demo)](../media/a9/a9f37023b996ce9c87b79aa9af6e3f6181ac574aa6bcb1e4af757e5d474a0038.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/alternate-key-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/alternate-key-identity` · status verified · tests `kitty-keyboard-protocol/keyboard/alternate-key-identity#scored` ✅, `kitty-keyboard-protocol/keyboard/alternate-key-identity#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T133856Z-4dfe`, primary cold run of a paired acquisition, recorded 2026-11-17T13:38:56Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 8662a9b05e7b9be52310de39384ee4c8e838df113cbc5e2ff5f17867100a2228.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-associated-text"></a>

## ✅ Including the typed letter inside a key report

A program can ask for both the key identity and the letter it would type in one report. The demo taps A without Shift; the expected report contains 97 twice, for the key and for lowercase a.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The observed report may spell out the default modifier as 1 between the two semicolons. ESC means the escape byte, and 0x0D means carriage return.

![Including the typed letter inside a key report on foot on an isolated Wayland display (test demo)](../media/0c/0c0d3e9fec642a33f62ecde3d8c1b328dcb32184134cfa7f316bc901b4c26214.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/associated-text/README.md)

<sub>`kitty-keyboard-protocol/keyboard/associated-text` · status verified · tests `kitty-keyboard-protocol/keyboard/associated-text#scored` ✅, `kitty-keyboard-protocol/keyboard/associated-text#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T133856Z-4dfe`, primary cold run of a paired acquisition, recorded 2026-11-17T13:38:56Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 8662a9b05e7b9be52310de39384ee4c8e838df113cbc5e2ff5f17867100a2228.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-base-layout-alternate-key"></a>

## ❔ A shortcut can report its US key position

Changing the active layout changes which letter the key produces. The demo holds Ctrl and taps the US Y position while German is active. The report gives both letters, even though Shift is not held.

**What you should see:** The first byte line shows Kitty's expected report: 122 names lowercase Z and 121 names lowercase Y. The empty slot between the two colons means there is no shifted letter. The second line shows what the terminal actually sent. ESC names the escape byte.

![A shortcut can report its US key position on foot on an isolated Wayland display (test demo)](../media/c3/c31f3b51338f416d6c16be807433e1e3909329c115e5cd90e527a9ef6131af4f.png)

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 1. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/base-layout-alternate-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/base-layout-alternate-key` · status verified · tests `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#y` ✅, `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T184005Z-5bf3`, primary cold run of a paired acquisition, recorded 2026-12-19T18:40:05Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 432eb9d0d24b66baaf7bf0c7c9dfa65ab30b416ace780d21ff1c8327c6e852b0.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-clear-selected-flags"></a>

## ✅ Turning off selected keyboard settings

A program can turn off selected keyboard features without disturbing the others. The demo enables all five features, then removes features 1 and 2; the remaining settings add up to 28.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 2 8 u.

![Turning off selected keyboard settings on foot on an isolated Wayland display (test demo)](../media/cc/cc35fdf6a210fce89997037b5909b580f97a6bd02a57a463b83b942d5ad6894d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/clear-selected-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/clear-selected-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/clear-selected-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/clear-selected-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T133856Z-4dfe`, primary cold run of a paired acquisition, recorded 2026-11-17T13:38:56Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 8662a9b05e7b9be52310de39384ee4c8e838df113cbc5e2ff5f17867100a2228.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-detect-before-da1"></a>

## ✅ Does the terminal answer the keyboard question first?

Two questions go out together. A terminal that understands the keyboard question should answer it before giving its identity. An identity alone means no keyboard answer was seen within the window.

**What you should see:** The demo shows the two questions in words and the actual reply bytes. Look for a number followed by u before the identity ending in c. Zero is a valid answer.

![Does the terminal answer the keyboard question first? on foot on an isolated Wayland display (test demo)](../media/4e/4ef6a98e2f2877a0a4d94cd445a151142c48b08fe30938bf3541692bfea0829d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/detect-before-da1/README.md)

<sub>`kitty-keyboard-protocol/keyboard/detect-before-da1` · status draft · tests `kitty-keyboard-protocol/keyboard/detect-before-da1#scored` ✅, `kitty-keyboard-protocol/keyboard/detect-before-da1#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T124024Z-b1e3`, single session with resets between cases, recorded 2026-12-19T12:40:24Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 785a86223298e076acb8b8caec9765253ece06755952528eb15d0902bde6ee8a.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords"></a>

## ❌ Distinguishing shortcuts from typed text

Disambiguation gives shortcuts and Escape explicit reports, so programs can distinguish them from characters with the same legacy bytes. Plain text and the default Enter, Tab and Backspace bytes stay unchanged. The demo uses one key tap: Tap Control+Space with disambiguation.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *semicolon*: expected the terminal to send `;`; it sent `ESC [ 2 7 ; 5 ; 5 9 ~`

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 8. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

**Other recorded cases** These cases come from separate runs. They do not contribute to the rule’s score or delivery counts.

| Case | Result | Capture | Target | Run |
|---|---|---|---|---|
| `escape` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T102723Z-6b4d` |
| `i` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T102723Z-6b4d` |
| `digit-3` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T102723Z-6b4d` |
| `space` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T102723Z-6b4d` |
| `enter` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T102723Z-6b4d` |
| `tab` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T102723Z-6b4d` |
| `backspace` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T102723Z-6b4d` |
| `demo` | ✅ pass | Two launches | kitty-keyboard-protocol | `2026-11-27T102723Z-6b4d` |

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#semicolon` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T084444Z-4fdc`, primary cold run of a paired acquisition, recorded 2026-12-20T08:44:44Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 49a45b274e96040229a44874cf70d546ff59d6852104c45421ace38d27f0787f.
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#semicolon`: expected `(:INPUT (:BYTES 59))`; input bytes `ESC [ 2 7 ; 5 ; 5 9 ~ (fail) [hex: 1B 5B 32 37 3B 35 3B 35 39 7E] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-control-i"></a>

## ✅ Telling Control-I apart from Tab

Control-I and Tab usually send the same character. The demo asks to tell them apart, then taps Control-I; the report should identify lowercase i as 105 and Control as 5.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Control-I apart from Tab on foot on an isolated Wayland display (test demo)](../media/97/974fe68c36789c6167507377004d2877230f95b09459496b248a6bf292addff1.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-control-i/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-control-i` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-control-i#scored` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-control-i#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T133856Z-4dfe`, primary cold run of a paired acquisition, recorded 2026-11-17T13:38:56Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 8662a9b05e7b9be52310de39384ee4c8e838df113cbc5e2ff5f17867100a2228.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-escape"></a>

## ✅ Telling Escape apart from the start of a command

An Escape key can otherwise look like the beginning of a terminal command. The demo requests an unmistakable key report and taps Escape; the report should contain 27 instead of sending a lone escape byte.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Escape apart from the start of a command on foot on an isolated Wayland display (test demo)](../media/50/50c1c07a5e650f78132626adf30a520c2f36efd82cb061340fc6c517c81553da.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-escape/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-escape` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-escape#scored` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-escape#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T133856Z-4dfe`, primary cold run of a paired acquisition, recorded 2026-11-17T13:38:56Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 8662a9b05e7b9be52310de39384ee4c8e838df113cbc5e2ff5f17867100a2228.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-editing-key-release-gated"></a>

## ❔ When Enter, Tab and Backspace report releases

Turning on event reporting alone does not make the editing keys report releases. They need both escape-code reporting for all keys and event reporting to send the extra release bytes. The demo uses one key tap: Tap and release Enter with both options on.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![When Enter, Tab and Backspace report releases on foot on an isolated Wayland display (test demo)](../media/76/76efc9c4ca7bcc3846cbcb4a3d7c02ca3d428224b4dc0f729ef3db83da3fceef.png)

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 3. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/editing-key-release-gated/README.md)

<sub>`kitty-keyboard-protocol/keyboard/editing-key-release-gated` · status verified · tests `kitty-keyboard-protocol/keyboard/editing-key-release-gated#enter` ✅, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#tab` ✅, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#backspace` ✅, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T102723Z-6b4d`, primary cold run of a paired acquisition, recorded 2026-11-27T10:27:23Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e2f0d80e34eff22e32081f8a7b5af707b4c98615c40c90c3131f82f536b10146.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-functional-key-codes"></a>

## ❌ Codes for keys that do not type text

With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key. The demo uses one key tap: Tap and release F6.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *media-play-pause*: expected the terminal to send `ESC [ 5 7 4 3 0 u`; it sent nothing

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 65. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

**Other recorded cases** These cases come from separate runs. They do not contribute to the rule’s score or delivery counts.

| Case | Result | Capture | Target | Run |
|---|---|---|---|---|
| `escape` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T141531Z-0e68` |
| `enter` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T141531Z-0e68` |
| `tab` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T141531Z-0e68` |
| `backspace` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T141531Z-0e68` |
| `insert` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T141531Z-0e68` |
| `delete` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T141531Z-0e68` |
| `page-up` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T141531Z-0e68` |
| `page-down` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T141531Z-0e68` |
| `up` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T141531Z-0e68` |
| `down` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T141531Z-0e68` |
| `right` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T141829Z-3c86` |
| `left` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T141829Z-3c86` |
| `home` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T141829Z-3c86` |
| `end` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T141829Z-3c86` |
| `f1` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T141829Z-3c86` |
| `f2` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T141829Z-3c86` |
| `f3` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T141829Z-3c86` |
| `f4` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T141829Z-3c86` |
| `f5` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T141829Z-3c86` |
| `f6` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T141829Z-3c86` |
| `f7` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T141829Z-3c86` |
| `f8` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T141829Z-3c86` |
| `f9` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T142120Z-3d11` |
| `f10` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T142120Z-3d11` |
| `f11` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T142120Z-3d11` |
| `f12` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T142120Z-3d11` |
| `f13` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T142120Z-3d11` |
| `f14` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T142120Z-3d11` |
| `f15` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T142120Z-3d11` |
| `f16` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T142120Z-3d11` |
| `f17` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T142120Z-3d11` |
| `f18` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T142120Z-3d11` |
| `f19` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T142120Z-3d11` |
| `f20` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T142120Z-3d11` |
| `f21` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T142408Z-5c6b` |
| `f22` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T142408Z-5c6b` |
| `f23` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T142408Z-5c6b` |
| `f24` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T142408Z-5c6b` |
| `media-reverse` | Input unconfirmed | Shared session | kitty-keyboard-protocol | `2026-12-19T124024Z-b1e3` |
| `demo` | ✅ pass | Two launches | kitty-keyboard-protocol | `2026-11-27T142408Z-5c6b` |

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-codes/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-codes` · status draft · tests `kitty-keyboard-protocol/keyboard/functional-key-codes#print-screen` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#pause` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#menu` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f25` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f26` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f27` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f28` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f29` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f30` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f31` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f32` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f33` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f34` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f35` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-pause` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play-pause` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-stop` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-fast-forward` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-rewind` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-next` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-previous` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-record` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#lower-volume` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#raise-volume` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#mute-volume` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T084444Z-4fdc`, primary cold run of a paired acquisition, recorded 2026-12-20T08:44:44Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 49a45b274e96040229a44874cf70d546ff59d6852104c45421ace38d27f0787f.
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play-pause`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 48 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-functional-key-table"></a>

## ✅ Keeping function-key endings distinct

Not every key report ends in the letter u. The demo taps F3 with unambiguous reporting enabled; its report should contain 13 and end with a tilde.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Keeping function-key endings distinct on foot on an isolated Wayland display (test demo)](../media/56/567c5ffb2f3665d97676db9b330af8a3bbb62f4758d414dd4c68f2f08971eaf1.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-table/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-table` · status verified · tests `kitty-keyboard-protocol/keyboard/functional-key-table#scored` ✅, `kitty-keyboard-protocol/keyboard/functional-key-table#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T133856Z-4dfe`, primary cold run of a paired acquisition, recorded 2026-11-17T13:38:56Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 8662a9b05e7b9be52310de39384ee4c8e838df113cbc5e2ff5f17867100a2228.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-independent-screen-stacks"></a>

## ✅ Keeping main and alternate screen settings separate

A full-screen program has its own saved keyboard settings, separate from the normal screen. The demo temporarily switches screens and changes both settings, then returns and restores the normal screen setting to 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Keeping main and alternate screen settings separate on foot on an isolated Wayland display (test demo)](../media/96/96fc366540542646ab1aed33458720f447d395c27f27f60743a8ac858d895db7.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/independent-screen-stacks/README.md)

<sub>`kitty-keyboard-protocol/keyboard/independent-screen-stacks` · status verified · tests `kitty-keyboard-protocol/keyboard/independent-screen-stacks#scored` ✅, `kitty-keyboard-protocol/keyboard/independent-screen-stacks#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T133856Z-4dfe`, primary cold run of a paired acquisition, recorded 2026-11-17T13:38:56Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 8662a9b05e7b9be52310de39384ee4c8e838df113cbc5e2ff5f17867100a2228.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-keypad-distinct-identity"></a>

## ❌ The number pad can report its own keys

The same number-pad key can type a number or act as navigation. Reporting every key as an escape code keeps the keypad identity distinct at either Num Lock setting. The demo shows one gesture: Tap keypad 1 with Num Lock off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![The number pad can report its own keys on foot on an isolated Wayland display (test demo)](../media/41/41a46992b5d79ef75a87ebea3038b181383ef2daa34d4051bb2e6ce14e1945a4.png)

**What went wrong**

- Test *kp-0*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 3 9 9 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 3 9 9 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-1*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 0 0 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 0 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-2*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 0 1 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 1 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-3*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 0 2 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 2 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-4*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 0 3 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 3 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-5*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 0 4 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 4 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-6*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 0 5 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 5 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-7*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 0 6 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 6 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-8*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 0 7 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 7 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-9*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 0 8 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 8 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-add*: expected the terminal to send `ESC [ 5 7 4 1 3 u`; it sent `ESC [ 4 3 u`
- Test *kp-decimal*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 0 9 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 9 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-divide*: expected the terminal to send `ESC [ 5 7 4 1 0 u`; it sent `ESC [ 4 7 u`
- Test *kp-enter*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 1 4 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 1 4 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-equal*: expected the terminal to send `ESC [ 5 7 4 1 5 u`; it sent `ESC [ 6 1 u`
- Test *kp-multiply*: expected the terminal to send `ESC [ 5 7 4 1 1 u`; it sent `ESC [ 4 2 u`
- Test *kp-separator*: expected the terminal to send `ESC [ 5 7 4 1 6 u`; it sent `ESC [ 4 4 u`
- Test *kp-subtract*: expected the terminal to send `ESC [ 5 7 4 1 2 u`; it sent `ESC [ 4 5 u`

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 18. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/keypad-distinct-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/keypad-distinct-identity` · status draft · tests `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#demo` ✅, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-0` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-1` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-2` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-3` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-4` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-5` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-6` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-7` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-8` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-9` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-add` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-decimal` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-divide` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-enter` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-equal` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-multiply` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-separator` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-subtract` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T225434Z-8c5f`, primary cold run of a paired acquisition, recorded 2026-12-22T22:54:34Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 5ab3828d41dc6d544547d641df944e9891134570208a2da460f2ac528cff13d6.
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-5`: An earlier tap had no pinned terminfo bytes. A later tap failed its own byte check.
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-0`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 51 57 57 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 3 9 9 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 33 39 39 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-1`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 48 48 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 0 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 30 30 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-2`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 48 49 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 1 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 30 31 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-3`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 48 50 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 2 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 30 32 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-4`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 48 51 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 3 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 30 33 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-5`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 48 52 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 4 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 30 34 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-6`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 48 53 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 5 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 30 35 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-7`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 48 54 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 6 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 30 36 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-8`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 48 55 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 7 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 30 37 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-9`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 48 56 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 8 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 30 38 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-add`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 51 117))`; input bytes `ESC [ 4 3 u (fail) [hex: 1B 5B 34 33 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-decimal`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 48 57 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 9 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 30 39 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-divide`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 48 117))`; input bytes `ESC [ 4 7 u (fail) [hex: 1B 5B 34 37 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-enter`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 49 52 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 1 4 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 31 34 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-equal`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 53 117))`; input bytes `ESC [ 6 1 u (fail) [hex: 1B 5B 36 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-multiply`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 49 117))`; input bytes `ESC [ 4 2 u (fail) [hex: 1B 5B 34 32 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-separator`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 54 117))`; input bytes `ESC [ 4 4 u (fail) [hex: 1B 5B 34 34 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-subtract`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 50 117))`; input bytes `ESC [ 4 5 u (fail) [hex: 1B 5B 34 35 75] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-c0-keys"></a>

## ❌ Traditional Enter, Escape and Tab bytes

Enter, Escape, Backspace, Tab and Space can send a single byte rather than a named key report. The modifier combinations have their own legacy meanings. The demo uses one key tap: Tap Shift+Tab.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional Enter, Escape and Tab bytes on foot on an isolated Wayland display (test demo)](../media/75/75c5a6daa5adb90cc7bb394d07cdb1c533a7acdd7db48b526a7be23493ea1d5e.png)

- Test *enter*: Neither cold run matched the expected response.
- Test *escape*: Neither cold run matched the expected response.
- Test *tab*: Neither cold run matched the expected response.

**What went wrong**

- Test *enter*: expected the terminal to send `0x0D`; it sent `ESC [ 2 7 ; 5 ; 1 3 ~`
- Test *escape*: expected the terminal to send `ESC`; it sent `ESC [ 2 7 ; 5 ; 2 7 ~`
- Test *tab*: expected the terminal to send `0x09`; it sent `ESC [ 2 7 ; 5 ; 9 ~`

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 5. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-c0-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-c0-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-c0-keys#enter` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#escape` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#backspace` ✅, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#tab` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#space` ✅, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T103133Z-e93d`, primary cold run of a paired acquisition, recorded 2026-11-27T10:31:33Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e2f0d80e34eff22e32081f8a7b5af707b4c98615c40c90c3131f82f536b10146.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#enter`: expected `(:INPUT (:BYTES 13))`; input bytes `ESC [ 2 7 ; 5 ; 1 3 ~ (fail) [hex: 1B 5B 32 37 3B 35 3B 31 33 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#escape`: expected `(:INPUT (:BYTES 27))`; input bytes `ESC [ 2 7 ; 5 ; 2 7 ~ (fail) [hex: 1B 5B 32 37 3B 35 3B 32 37 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#tab`: expected `(:INPUT (:BYTES 9))`; input bytes `ESC [ 2 7 ; 5 ; 9 ~ (fail) [hex: 1B 5B 32 37 3B 35 3B 39 7E] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map"></a>

## ❌ Which bytes Control shortcuts send

Control changes selected letters, punctuation and digits into control bytes. Some digits retain their printable byte. The demo uses one key tap: Tap Control+I.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *question-mark*: expected the terminal to send `ESC [ 4 7 ; 6 u`; it sent `ESC [ 2 7 ; 6 ; 6 3 ~`
- Test *underscore*: expected the terminal to send `ESC [ 4 5 ; 6 u`; it sent `0x1F`
- Test *tilde*: expected the terminal to send `ESC [ 9 6 ; 6 u`; it sent `0x1E`

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 46. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

**Other recorded cases** These cases come from separate runs. They do not contribute to the rule’s score or delivery counts.

| Case | Result | Capture | Target | Run |
|---|---|---|---|---|
| `digit-0` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103133Z-e93d` |
| `digit-1` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103133Z-e93d` |
| `digit-2` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103133Z-e93d` |
| `digit-3` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103133Z-e93d` |
| `digit-4` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103133Z-e93d` |
| `digit-5` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103133Z-e93d` |
| `digit-6` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103439Z-78be` |
| `digit-7` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103439Z-78be` |
| `digit-8` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103439Z-78be` |
| `digit-9` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103439Z-78be` |
| `at-sign` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103439Z-78be` |
| `caret` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103439Z-78be` |
| `a` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103439Z-78be` |
| `b` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103439Z-78be` |
| `c` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103439Z-78be` |
| `d` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103439Z-78be` |
| `e` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103439Z-78be` |
| `f` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103439Z-78be` |
| `g` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103728Z-0aa8` |
| `h` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103728Z-0aa8` |
| `i` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103728Z-0aa8` |
| `j` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103728Z-0aa8` |
| `k` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103728Z-0aa8` |
| `l` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103728Z-0aa8` |
| `m` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103728Z-0aa8` |
| `n` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103728Z-0aa8` |
| `o` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103728Z-0aa8` |
| `p` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103728Z-0aa8` |
| `q` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103728Z-0aa8` |
| `r` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T103728Z-0aa8` |
| `s` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T104016Z-fdb1` |
| `t` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T104016Z-fdb1` |
| `u` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T104016Z-fdb1` |
| `v` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T104016Z-fdb1` |
| `w` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T104016Z-fdb1` |
| `x` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T104016Z-fdb1` |
| `y` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T104016Z-fdb1` |
| `z` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T104016Z-fdb1` |
| `space` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T104016Z-fdb1` |
| `demo` | ✅ pass | Two launches | kitty-keyboard-protocol | `2026-11-27T104016Z-fdb1` |

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#slash` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#bracket-left` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#backslash` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#bracket-right` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#question-mark` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#underscore` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#tilde` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T084444Z-4fdc`, primary cold run of a paired acquisition, recorded 2026-12-20T08:44:44Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 49a45b274e96040229a44874cf70d546ff59d6852104c45421ace38d27f0787f.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#question-mark`: expected `(:INPUT (:BYTES 27 91 52 55 59 54 117))`; input bytes `ESC [ 2 7 ; 6 ; 6 3 ~ (fail) [hex: 1B 5B 32 37 3B 36 3B 36 33 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#underscore`: expected `(:INPUT (:BYTES 27 91 52 53 59 54 117))`; input bytes `0x1F (fail) [hex: 1F] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#tilde`: expected `(:INPUT (:BYTES 27 91 57 54 59 54 117))`; input bytes `0x1E (fail) [hex: 1E] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode"></a>

## ❔ Arrow keys in application mode

Application cursor mode changes the bytes of plain arrow, Home and End keys, but not their modified forms. The demo uses one key tap: Tap Up.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Arrow keys in application mode on foot on an isolated Wayland display (test demo)](../media/5f/5f81bd695f6089abc819afc95c37a54b009c78edf00f7524a8e21c13c333651c.png)

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 6. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

**Other recorded cases** These cases come from separate runs. They do not contribute to the rule’s score or delivery counts.

| Case | Result | Capture | Target | Run |
|---|---|---|---|---|
| `up` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T104016Z-fdb1` |
| `down` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T104016Z-fdb1` |

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#left` ✅, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#right` ✅, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#home` ✅, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#end` ✅, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T104317Z-bf9a`, primary cold run of a paired acquisition, recorded 2026-11-27T10:43:17Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e2f0d80e34eff22e32081f8a7b5af707b4c98615c40c90c3131f82f536b10146.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-enter-exception"></a>

## ✅ Keeping Enter usable with disambiguation

Making ambiguous shortcuts distinct should still let Enter submit a command. The demo taps Enter with that feature enabled; it should send the ordinary carriage-return byte, displayed as 0x0D.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Keeping Enter usable with disambiguation on foot on an isolated Wayland display (test demo)](../media/93/9309cc97de83c90d4d7b1cd06c6339f4abd1fc57dc3823e8caf3ad0fff66fc50.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-enter-exception/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-enter-exception` · status verified · tests `kitty-keyboard-protocol/keyboard/legacy-enter-exception#scored` ✅, `kitty-keyboard-protocol/keyboard/legacy-enter-exception#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T133856Z-4dfe`, primary cold run of a paired acquisition, recorded 2026-11-17T13:38:56Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 8662a9b05e7b9be52310de39384ee4c8e838df113cbc5e2ff5f17867100a2228.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys"></a>

## ❔ Arrow keys in normal mode

Without enhanced key reporting, the arrow, Home and End keys send cursor commands. A modifier adds a number to that command. The demo uses one key tap: Tap Up.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Arrow keys in normal mode on foot on an isolated Wayland display (test demo)](../media/74/7462211d95741c208ef073560f22cbfb6fe05e978dcbad81e7955f53b715a106.png)

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 6. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#demo` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#down` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#end` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#home` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#left` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#right` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#up` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T225434Z-8c5f`, primary cold run of a paired acquisition, recorded 2026-12-22T22:54:34Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 5ab3828d41dc6d544547d641df944e9891134570208a2da460f2ac528cff13d6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys"></a>

## ❌ Traditional editing-key reports

Insert, Delete, Page Up, Page Down and Menu identify themselves with a number and a tilde. A modifier adds a second number. The demo uses one key tap: Tap Insert.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *menu*: expected the terminal to send `ESC [ 1 ; 2 S`; it sent nothing

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 5. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

**Other recorded cases** These cases come from separate runs. They do not contribute to the rule’s score or delivery counts.

| Case | Result | Capture | Target | Run |
|---|---|---|---|---|
| `insert` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T104652Z-f7e4` |
| `delete` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T104652Z-f7e4` |
| `page-up` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T104652Z-f7e4` |
| `page-down` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T104652Z-f7e4` |
| `demo` | ✅ pass | Two launches | kitty-keyboard-protocol | `2026-11-27T104652Z-f7e4` |

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#menu` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T084444Z-4fdc`, primary cold run of a paired acquisition, recorded 2026-12-20T08:44:44Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 49a45b274e96040229a44874cf70d546ff59d6852104c45421ace38d27f0787f.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#menu`: expected `(:INPUT (:BYTES 27 91 49 59 50 83))`; input bytes `(empty capture) (fail) [hex: ] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12"></a>

## ❔ Traditional function-key reports

The twelve function keys send short legacy reports. Depending on the key, the report ends in a letter or a tilde. The demo uses one key tap: Tap F3.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

*No screenshot was captured for this behaviour in this run.*

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 12. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

**Other recorded cases** These cases come from separate runs. They do not contribute to the rule’s score or delivery counts.

| Case | Result | Capture | Target | Run |
|---|---|---|---|---|
| `f1` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-12-22T225434Z-8c5f` |
| `f3` | ❔ unobservable | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T104652Z-f7e4` |
| `f10` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-12-22T225434Z-8c5f` |
| `demo` | ✅ pass | Two launches | kitty-keyboard-protocol | `2026-11-27T105032Z-4194` |

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f11` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f12` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f2` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f4` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f5` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f6` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f7` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f8` ✅, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f9` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T230246Z-15f8`, primary cold run of a paired acquisition, recorded 2026-12-22T23:02:46Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 5ab3828d41dc6d544547d641df944e9891134570208a2da460f2ac528cff13d6.

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence"></a>

## ❔ Typing with the keypad in legacy mode

In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row. With Num Lock off it acts like the left arrow instead.

**What you should see:** The demo names the Num Lock-on gesture, shows 4 on the reference line, then shows what the terminal actually sent on the captured line.

![Typing with the keypad in legacy mode on foot on an isolated Wayland display (test demo)](../media/d6/d61dd4637a11e0e97b8637d59ba7cf536c579e3c1fe3a1e4977370ea965c7c1d.png)

**Why this could not be scored**

- Test *kp-5*: The test could not determine the expected bytes for keypad 5 from the terminfo capability kbeg.

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 18. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#demo` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-0` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-1` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-2` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-3` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-4` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-5` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-6` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-7` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-8` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-9` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-add` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-decimal` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-divide` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-enter` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-equal` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-multiply` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-separator` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-subtract` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T230246Z-15f8`, primary cold run of a paired acquisition, recorded 2026-12-22T23:02:46Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 5ab3828d41dc6d544547d641df944e9891134570208a2da460f2ac528cff13d6.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-5`: No pinned terminfo bytes for this key chord
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix"></a>

## ❌ Traditional shortcuts on printable keys

A modifier can turn a letter, digit or punctuation key into its shifted character, add an escape prefix, or send a control byte. Control and Shift together are checked as a contrast. The demo uses one key tap: Tap Shift+4.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *grave*: expected the terminal to send `````; it sent `0x00`
- Test *minus*: expected the terminal to send `-`; it sent nothing
- Test *equal*: expected the terminal to send `=`; it sent nothing
- Test *bracket-left*: expected the terminal to send `ESC [ 9 1 ; 6 u`; it sent `ESC`
- Test *bracket-right*: expected the terminal to send `ESC [ 9 3 ; 6 u`; it sent `0x1D`
- Test *backslash*: expected the terminal to send `ESC [ 9 2 ; 6 u`; it sent `0x1C`
- Test *semicolon*: expected the terminal to send `;`; it sent `ESC [ 2 7 ; 5 ; 5 9 ~`
- Test *apostrophe*: expected the terminal to send `'`; it sent `ESC [ 2 7 ; 5 ; 3 9 ~`
- Test *comma*: expected the terminal to send `,`; it sent `ESC [ 2 7 ; 5 ; 4 4 ~`
- Test *period*: expected the terminal to send `.`; it sent `ESC [ 2 7 ; 5 ; 4 6 ~`
- Test *slash*: expected the terminal to send `ESC [ 4 7 ; 6 u`; it sent `ESC [ 2 7 ; 6 ; 6 3 ~`

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 47. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

**Other recorded cases** These cases come from separate runs. They do not contribute to the rule’s score or delivery counts.

| Case | Result | Capture | Target | Run |
|---|---|---|---|---|
| `a` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105032Z-4194` |
| `b` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105032Z-4194` |
| `c` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105032Z-4194` |
| `d` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105032Z-4194` |
| `e` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105032Z-4194` |
| `f` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105032Z-4194` |
| `g` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105457Z-6581` |
| `h` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105457Z-6581` |
| `i` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105457Z-6581` |
| `j` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105457Z-6581` |
| `k` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105457Z-6581` |
| `l` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105457Z-6581` |
| `m` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105457Z-6581` |
| `n` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105457Z-6581` |
| `o` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105457Z-6581` |
| `p` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105457Z-6581` |
| `q` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105457Z-6581` |
| `r` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105457Z-6581` |
| `s` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105759Z-e557` |
| `t` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105759Z-e557` |
| `u` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105759Z-e557` |
| `v` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105759Z-e557` |
| `w` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105759Z-e557` |
| `x` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105759Z-e557` |
| `y` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105759Z-e557` |
| `z` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105759Z-e557` |
| `digit-0` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105759Z-e557` |
| `digit-1` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105759Z-e557` |
| `digit-2` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105759Z-e557` |
| `digit-3` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T105759Z-e557` |
| `digit-4` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T110105Z-f2b5` |
| `digit-5` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T110105Z-f2b5` |
| `digit-6` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T110105Z-f2b5` |
| `digit-7` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T110105Z-f2b5` |
| `digit-8` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T110105Z-f2b5` |
| `digit-9` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T110105Z-f2b5` |
| `demo` | ❌ fail | Two launches | kitty-keyboard-protocol | `2026-11-27T110105Z-f2b5` |

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#grave` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#minus` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#equal` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-left` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-right` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#backslash` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#semicolon` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#apostrophe` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#comma` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#period` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#slash` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T084444Z-4fdc`, primary cold run of a paired acquisition, recorded 2026-12-20T08:44:44Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 49a45b274e96040229a44874cf70d546ff59d6852104c45421ace38d27f0787f.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#grave`: expected `(:INPUT (:BYTES 96))`; input bytes `0x00 (fail) [hex: 00] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#minus`: expected `(:INPUT (:BYTES 45))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#equal`: expected `(:INPUT (:BYTES 61))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-left`: expected `(:INPUT (:BYTES 27 91 57 49 59 54 117))`; input bytes `ESC (fail) [hex: 1B] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-right`: expected `(:INPUT (:BYTES 27 91 57 51 59 54 117))`; input bytes `0x1D (fail) [hex: 1D] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#backslash`: expected `(:INPUT (:BYTES 27 91 57 50 59 54 117))`; input bytes `0x1C (fail) [hex: 1C] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#semicolon`: expected `(:INPUT (:BYTES 59))`; input bytes `ESC [ 2 7 ; 5 ; 5 9 ~ (fail) [hex: 1B 5B 32 37 3B 35 3B 35 39 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#apostrophe`: expected `(:INPUT (:BYTES 39))`; input bytes `ESC [ 2 7 ; 5 ; 3 9 ~ (fail) [hex: 1B 5B 32 37 3B 35 3B 33 39 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#comma`: expected `(:INPUT (:BYTES 44))`; input bytes `ESC [ 2 7 ; 5 ; 4 4 ~ (fail) [hex: 1B 5B 32 37 3B 35 3B 34 34 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#period`: expected `(:INPUT (:BYTES 46))`; input bytes `ESC [ 2 7 ; 5 ; 4 6 ~ (fail) [hex: 1B 5B 32 37 3B 35 3B 34 36 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#slash`: expected `(:INPUT (:BYTES 27 91 52 55 59 54 117))`; input bytes `ESC [ 2 7 ; 6 ; 6 3 ~ (fail) [hex: 1B 5B 32 37 3B 36 3B 36 33 7E] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-lock-modifier-bits"></a>

## ❌ Caps Lock and Num Lock in key reports

An escape-code report can name the active locks. A regular text key can still type ordinary text with a lock on. Turning the locks on and off also tests the lock keys themselves. The demo shows one gesture: Tap A with both locks off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *caps-lock*: expected the terminal to send `ESC [ 5 7 3 5 8 ; 6 5 u + ESC [ 9 7 ; 6 5 u + ESC [ 5 7 3 5 8 u`; it sent `ESC [ 5 7 3 5 8 u + ESC [ 9 7 ; 6 5 u + ESC [ 5 7 3 5 8 ; 6 5 u`
- Test *num-lock*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 9 7 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 9 7 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *caps-lock-and-num-lock*: expected the terminal to send `ESC [ 5 7 3 5 8 ; 6 5 u + ESC [ 5 7 3 6 0 ; 1 9 3 u + ESC [ 9 7 ; 1 9 3 u + ESC [ 5 7 3 6 0 ; 6 5 u + ESC [ 5 7 3 5 8 u`; it sent `ESC [ 5 7 3 5 8 u + ESC [ 5 7 3 6 0 ; 6 5 u + ESC [ 9 7 ; 1 9 3 u + ESC [ 5 7 3 6 0 ; 1 9 3 u + ESC [ 5 7 3 5 8 ; 6 5 u`

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 3. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

**Other recorded cases** These cases come from separate runs. They do not contribute to the rule’s score or delivery counts.

| Case | Result | Capture | Target | Run |
|---|---|---|---|---|
| `demo` | ✅ pass | Two launches | kitty-keyboard-protocol | `2026-11-27T143256Z-fe56` |

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/lock-modifier-bits/README.md)

<sub>`kitty-keyboard-protocol/keyboard/lock-modifier-bits` · status draft · tests `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock` ❌, `kitty-keyboard-protocol/keyboard/lock-modifier-bits#num-lock` ❌, `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock-and-num-lock` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T084444Z-4fdc`, primary cold run of a paired acquisition, recorded 2026-12-20T08:44:44Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 49a45b274e96040229a44874cf70d546ff59d6852104c45421ace38d27f0787f.
- Exact check for test `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock`: expected `(:INPUT  (:BYTES 27 91 53 55 51 53 56 59 54 53 117 27 91 57 55 59 54 53 117 27 91 53 55   51 53 56 117))`; input bytes `ESC [ 5 7 3 5 8 u + ESC [ 9 7 ; 6 5 u + ESC [ 5 7 3 5 8 ; 6 5 u (fail) [hex: 1B 5B 35 37 33 35 38 75 1B 5B 39 37 3B 36 35 75 1B 5B 35 37 33 35 38 3B 36 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/lock-modifier-bits#num-lock`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 57 55 59 49 50 57 117 27 91   53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 9 7 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 39 37 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock-and-num-lock`: expected `(:INPUT  (:BYTES 27 91 53 55 51 53 56 59 54 53 117 27 91 53 55 51 54 48 59 49 57 51 117   27 91 57 55 59 49 57 51 117 27 91 53 55 51 54 48 59 54 53 117 27 91 53 55 51   53 56 117))`; input bytes `ESC [ 5 7 3 5 8 u + ESC [ 5 7 3 6 0 ; 6 5 u + ESC [ 9 7 ; 1 9 3 u + ESC [ 5 7 3 6 0 ; 1 9 3 u + ESC [ 5 7 3 5 8 ; 6 5 u (fail) [hex: 1B 5B 35 37 33 35 38 75 1B 5B 35 37 33 36 30 3B 36 35 75 1B 5B 39 37 3B 31 39 33 75 1B 5B 35 37 33 36 30 3B 31 39 33 75 1B 5B 35 37 33 35 38 3B 36 35 75] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-modifier-as-key"></a>

## ❌ When a modifier reports itself

Tapping a modifier is normally silent. Asking for every key as an escape code can report the modifier itself, and enabling event types can report its release too. The demo shows one gesture: Tap and release left Shift.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *shift-right*: expected the terminal to send `ESC [ 5 7 4 4 7 ; 2 u`; it sent `ESC [ 5 7 4 4 7 u`
- Test *control-right*: expected the terminal to send `ESC [ 5 7 4 4 8 ; 5 u`; it sent `ESC [ 5 7 4 4 8 u`
- Test *alt-right*: expected the terminal to send `ESC [ 5 7 4 4 9 ; 3 u`; it sent `ESC [ 5 7 4 4 9 u`
- Test *super-right*: expected the terminal to send `ESC [ 5 7 4 5 0 ; 9 u`; it sent `ESC [ 5 7 4 5 0 u`
- Test *hyper-left*: expected the terminal to send `ESC [ 5 7 4 4 5 ; 1 7 u`; it sent `ESC [ 5 7 4 4 5 u`
- Test *hyper-right*: expected the terminal to send `ESC [ 5 7 4 5 1 ; 1 7 u`; it sent `ESC [ 5 7 4 5 1 u`
- Test *meta-left*: expected the terminal to send `ESC [ 5 7 4 4 6 ; 3 3 u`; it sent `ESC [ 5 7 4 4 6 u`
- Test *meta-right*: expected the terminal to send `ESC [ 5 7 4 5 2 ; 3 3 u`; it sent `ESC [ 5 7 4 5 2 u`

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 16. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

**Other recorded cases** These cases come from separate runs. They do not contribute to the rule’s score or delivery counts.

| Case | Result | Capture | Target | Run |
|---|---|---|---|---|
| `shift-left` | ✅ pass | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T143256Z-fe56` |
| `control-left` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T143256Z-fe56` |
| `alt-left` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T143256Z-fe56` |
| `super-left` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T143256Z-fe56` |
| `demo` | ✅ pass | Two launches | kitty-keyboard-protocol | `2026-11-27T143256Z-fe56` |

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-as-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-as-key` · status draft · tests `kitty-keyboard-protocol/keyboard/modifier-as-key#both-control-keys` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#control-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#super-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-left` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-left` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-right` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level3-shift` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level5-shift` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#scroll-lock` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T090630Z-c410`, primary cold run of a paired acquisition, recorded 2026-12-20T09:06:30Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 49a45b274e96040229a44874cf70d546ff59d6852104c45421ace38d27f0787f.
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 55 59 50 117))`; input bytes `ESC [ 5 7 4 4 7 u (fail) [hex: 1B 5B 35 37 34 34 37 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#control-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 56 59 53 117))`; input bytes `ESC [ 5 7 4 4 8 u (fail) [hex: 1B 5B 35 37 34 34 38 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 57 59 51 117))`; input bytes `ESC [ 5 7 4 4 9 u (fail) [hex: 1B 5B 35 37 34 34 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#super-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 48 59 57 117))`; input bytes `ESC [ 5 7 4 5 0 u (fail) [hex: 1B 5B 35 37 34 35 30 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 53 59 49 55 117))`; input bytes `ESC [ 5 7 4 4 5 u (fail) [hex: 1B 5B 35 37 34 34 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 49 59 49 55 117))`; input bytes `ESC [ 5 7 4 5 1 u (fail) [hex: 1B 5B 35 37 34 35 31 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-left`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 54 59 51 51 117))`; input bytes `ESC [ 5 7 4 4 6 u (fail) [hex: 1B 5B 35 37 34 34 36 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-right`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 50 59 51 51 117))`; input bytes `ESC [ 5 7 4 5 2 u (fail) [hex: 1B 5B 35 37 34 35 32 75] (gui)`

</details>

<a id="kitty-keyboard-protocol-keyboard-modifier-mask"></a>

## ✅ Combining Shift and Control in a key report

A key report can identify several held modifier keys together. The demo taps Control-Shift-I; it should identify lowercase i as 105 and the two held modifiers together as 6.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Combining Shift and Control in a key report on foot on an isolated Wayland display (test demo)](../media/9c/9c4ed7df256fc9eb74c91b46821ff1f283e4f20b60f180d3d017e1d47a3b9d8a.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-mask/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-mask` · status verified · tests `kitty-keyboard-protocol/keyboard/modifier-mask#scored` ✅, `kitty-keyboard-protocol/keyboard/modifier-mask#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T133856Z-4dfe`, primary cold run of a paired acquisition, recorded 2026-11-17T13:38:56Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 8662a9b05e7b9be52310de39384ee4c8e838df113cbc5e2ff5f17867100a2228.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-multi-pop"></a>

## ✅ Restoring several saved settings at once

A program can discard several temporary keyboard settings in one operation. The demo saves 1 and then 3, uses 9, and restores two levels at once; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring several saved settings at once on foot on an isolated Wayland display (test demo)](../media/e4/e4420e5e97dc77baac27a8ca949051b3894900172adc31012f4477619e5ba5d4.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/multi-pop/README.md)

<sub>`kitty-keyboard-protocol/keyboard/multi-pop` · status verified · tests `kitty-keyboard-protocol/keyboard/multi-pop#scored` ✅, `kitty-keyboard-protocol/keyboard/multi-pop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T133856Z-4dfe`, primary cold run of a paired acquisition, recorded 2026-11-17T13:38:56Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 8662a9b05e7b9be52310de39384ee4c8e838df113cbc5e2ff5f17867100a2228.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-nested-stack"></a>

## ✅ Restoring nested keyboard settings in order

Programs can save settings inside other temporary settings, like putting one bookmark inside another. The demo saves 1 and then 3, uses 9, and restores 3 followed by 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring nested keyboard settings in order on foot on an isolated Wayland display (test demo)](../media/0e/0e3eb5dae011ffaedb0531867421e8c6b3dd35778e7ebbdf547c95f4665dee0b.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/nested-stack/README.md)

<sub>`kitty-keyboard-protocol/keyboard/nested-stack` · status verified · tests `kitty-keyboard-protocol/keyboard/nested-stack#scored` ✅, `kitty-keyboard-protocol/keyboard/nested-stack#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T133856Z-4dfe`, primary cold run of a paired acquisition, recorded 2026-11-17T13:38:56Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 8662a9b05e7b9be52310de39384ee4c8e838df113cbc5e2ff5f17867100a2228.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-or-flags"></a>

## ✅ Adding keyboard settings without clearing others

A program can enable additional keyboard features without losing those already enabled. The demo starts with feature 1 and adds features 2 and 8; the answer should contain their combined value, 11.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 1 u.

![Adding keyboard settings without clearing others on foot on an isolated Wayland display (test demo)](../media/57/5739221468bc6ad85f646c4520427fa8a91528d666bfb5a5c95112f1b4c0aeef.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/or-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/or-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/or-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/or-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T133856Z-4dfe`, primary cold run of a paired acquisition, recorded 2026-11-17T13:38:56Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 8662a9b05e7b9be52310de39384ee4c8e838df113cbc5e2ff5f17867100a2228.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-pop-default-one"></a>

## ✅ Restoring one saved keyboard setting

A program can restore its last saved keyboard settings. The demo saves setting 1, temporarily uses 8, and restores one saved setting without specifying a count; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring one saved keyboard setting on foot on an isolated Wayland display (test demo)](../media/9f/9f0a6c52e2894542ae5ed5763c6b242c2015c511189b1a3b1f3ab2e670ea2ceb.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/pop-default-one/README.md)

<sub>`kitty-keyboard-protocol/keyboard/pop-default-one` · status verified · tests `kitty-keyboard-protocol/keyboard/pop-default-one#scored` ✅, `kitty-keyboard-protocol/keyboard/pop-default-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T133856Z-4dfe`, primary cold run of a paired acquisition, recorded 2026-11-17T13:38:56Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 8662a9b05e7b9be52310de39384ee4c8e838df113cbc5e2ff5f17867100a2228.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-push-default-zero"></a>

## ✅ Saving settings with a temporary empty mask

A program can save the current keyboard settings and temporarily turn all extra features off. The demo saves setting 9, checks that the temporary setting is 0, then restores 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Saving settings with a temporary empty mask on foot on an isolated Wayland display (test demo)](../media/01/0181c12dda8878b50cae18f490b544222f1a89f0e297db95fa9d1af6f996a218.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/push-default-zero/README.md)

<sub>`kitty-keyboard-protocol/keyboard/push-default-zero` · status verified · tests `kitty-keyboard-protocol/keyboard/push-default-zero#scored` ✅, `kitty-keyboard-protocol/keyboard/push-default-zero#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T133856Z-4dfe`, primary cold run of a paired acquisition, recorded 2026-11-17T13:38:56Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 8662a9b05e7b9be52310de39384ee4c8e838df113cbc5e2ff5f17867100a2228.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-query-current-flags"></a>

## ✅ Reading the current keyboard settings

Programs can ask which keyboard features are enabled without changing them. The demo selects setting 9 and asks twice; the final answer should still contain 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Reading the current keyboard settings on foot on an isolated Wayland display (test demo)](../media/04/043e273ff57d1848e626a3655791603c22a9cbd5eb0c2b5e5e69fe5d6019116d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/query-current-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/query-current-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/query-current-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/query-current-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T133856Z-4dfe`, primary cold run of a paired acquisition, recorded 2026-11-17T13:38:56Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 8662a9b05e7b9be52310de39384ee4c8e838df113cbc5e2ff5f17867100a2228.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-release-event"></a>

## ✅ Reporting when Escape is released

A program can ask when a key is released, not just when it is pressed. The demo taps Escape; the expected bytes contain a press report followed by a release report whose event number is 3.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting when Escape is released on foot on an isolated Wayland display (test demo)](../media/6e/6e4392837d2fecfe50633c775416c24945408bacaf7269463064ee6b28befb57.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/release-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/release-event` · status verified · tests `kitty-keyboard-protocol/keyboard/release-event#scored` ✅, `kitty-keyboard-protocol/keyboard/release-event#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T133856Z-4dfe`, primary cold run of a paired acquisition, recorded 2026-11-17T13:38:56Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 8662a9b05e7b9be52310de39384ee4c8e838df113cbc5e2ff5f17867100a2228.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-repeat-event"></a>

## ❔ Distinguishing a repeated key from its first press

Holding Escape sends a first press, then repeats, then a release. With event types enabled a program can tell them apart. The library cross-check encodes explicit events; it does not measure a physical hold.

**What you should see:** The Gesture line says to hold Escape once. The observed bytes start with ESC \[ 27 u (or an explicit first press), followed by one or more reports ending in :2u and a final :3u. The number of repeats can vary. On the repeat-off control there are none.

![Distinguishing a repeated key from its first press on foot on an isolated Wayland display (test demo)](../media/1a/1a0de2279b6e0fcc50cc949e6e2ceb2edb6dbfdc15de11724e4f513705a86534.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not confirm delivery of the input this check needs
- Test *demo*: the test could not confirm delivery of the input this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/repeat-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/repeat-event` · status draft · tests `kitty-keyboard-protocol/keyboard/repeat-event#scored` ❔, `kitty-keyboard-protocol/keyboard/repeat-event#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T125134Z-ff38`, single session with resets between cases, recorded 2026-12-19T12:51:34Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 1226a6dd514302c3bc34409a97181e1ead4540fcb17e9b685c910cbdc8e76cb5.
- Note from test `kitty-keyboard-protocol/keyboard/repeat-event#scored`: Controller action capability :ESCAPE-HOLD is unavailable
- Note from test `kitty-keyboard-protocol/keyboard/repeat-event#demo`: Controller action capability :ESCAPE-HOLD is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-replace-flags"></a>

## ✅ Replacing keyboard settings

A program can replace its keyboard settings instead of adding to them. The demo tries several settings, including turning them all off, and finishes with setting 8; the answer should contain 8.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 8 u.

![Replacing keyboard settings on foot on an isolated Wayland display (test demo)](../media/b2/b2bda7dec8d308773da3482bcf73345f562f565dbd2dc32fa044b3f1d7620436.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/replace-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/replace-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/replace-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/replace-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T133856Z-4dfe`, primary cold run of a paired acquisition, recorded 2026-11-17T13:38:56Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 8662a9b05e7b9be52310de39384ee4c8e838df113cbc5e2ff5f17867100a2228.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-shifted-alternate-key"></a>

## ❔ How Shift changes a shortcut report

Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. Other terminals may omit the uppercase letter. The demo uses one key tap: Tap and release I while holding Ctrl and Shift.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

![How Shift changes a shortcut report on foot on an isolated Wayland display (test demo)](../media/29/29c1186f31b9650b4213ff0dc941cf04dc8efa14aa250b32c11591f985b6d047.png)

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 1. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/shifted-alternate-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/shifted-alternate-key` · status verified · tests `kitty-keyboard-protocol/keyboard/shifted-alternate-key#i` ✅, `kitty-keyboard-protocol/keyboard/shifted-alternate-key#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T143256Z-fe56`, primary cold run of a paired acquisition, recorded 2026-11-27T14:32:56Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment e2f0d80e34eff22e32081f8a7b5af707b4c98615c40c90c3131f82f536b10146.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest"></a>

## ✅ Which keyboard settings survive when the history fills up?

Think of eight spaces for saved settings. Adding a ninth should keep the newest eight in order and forget the oldest. The test also checks ordinary restoration while there is still room.

**What you should see:** The demo labels the expected countdown. Each reply is checked on the way down from 9 to 2. The final line should show a zero instead of 1.

![Which keyboard settings survive when the history fills up? on foot on an isolated Wayland display (test demo)](../media/a3/a31f984ab7d1de219c47012666e07d11bd32a9651605141d008ce5c006022741.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest/README.md)

<sub>`kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest` · status draft · tests `kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest#scored` ✅, `kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T112232Z-9311`, primary cold run of a paired acquisition, recorded 2026-12-19T11:22:32Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 176ee2a807db556d06a48011ac50fdc3a53b55b0557a0c2d651bd935b3260a30.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-stack-underflow"></a>

## ✅ Resetting settings after popping past saved levels

Restoring more saved keyboard settings than exist should turn all extra features off. The demo saves one level, restores two, and tries once more; both final answers should contain 0.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 0 u.

![Resetting settings after popping past saved levels on foot on an isolated Wayland display (test demo)](../media/18/1844f17e36a881ca157179e1d49202ff9cc97912b718c25f3a840fcd0386ab99.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/stack-underflow/README.md)

<sub>`kitty-keyboard-protocol/keyboard/stack-underflow` · status verified · tests `kitty-keyboard-protocol/keyboard/stack-underflow#scored` ✅, `kitty-keyboard-protocol/keyboard/stack-underflow#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T133856Z-4dfe`, primary cold run of a paired acquisition, recorded 2026-11-17T13:38:56Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 8662a9b05e7b9be52310de39384ee4c8e838df113cbc5e2ff5f17867100a2228.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-super-hyper-meta-mask"></a>

## ❌ Separate bits for Super, Hyper and Meta

Super, Hyper and Meta each have their own modifier bit. Pressing them together combines those bits, and reporting all keys also identifies the modifier keys themselves. The demo shows one gesture: Tap A while holding Super.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *hyper*: expected the terminal to send `ESC [ 5 7 4 5 1 ; 1 7 u + ESC [ 9 7 ; 1 7 u`; it sent `ESC [ 5 7 4 5 1 u + ESC [ 9 7 u`
- Test *meta*: expected the terminal to send `ESC [ 5 7 4 5 2 ; 3 3 u + ESC [ 9 7 ; 3 3 u`; it sent `ESC [ 5 7 4 5 2 u + ESC [ 9 7 u`
- Test *super-and-hyper-and-meta*: expected the terminal to send `ESC [ 5 7 4 4 4 ; 9 u + ESC [ 5 7 4 5 1 ; 2 5 u + ESC [ 5 7 4 5 2 ; 5 7 u + ESC [ 9 7 ; 5 7 u`; it sent `ESC [ 5 7 4 4 4 ; 9 u + ESC [ 5 7 4 5 1 ; 9 u + ESC [ 5 7 4 5 2 ; 9 u + ESC [ 9 7 ; 9 u`

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 4. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

**Other recorded cases** These cases come from separate runs. They do not contribute to the rule’s score or delivery counts.

| Case | Result | Capture | Target | Run |
|---|---|---|---|---|
| `super` | ❌ fail | Two launches, incomplete measurement | kitty-keyboard-protocol | `2026-11-27T143256Z-fe56` |
| `demo` | ❌ fail | Two launches | kitty-keyboard-protocol | `2026-11-27T143256Z-fe56` |

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/super-hyper-meta-mask/README.md)

<sub>`kitty-keyboard-protocol/keyboard/super-hyper-meta-mask` · status verified · tests `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#hyper` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#meta` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super-and-hyper-and-meta` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T090630Z-c410`, primary cold run of a paired acquisition, recorded 2026-12-20T09:06:30Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 49a45b274e96040229a44874cf70d546ff59d6852104c45421ace38d27f0787f.
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#hyper`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 49 59 49 55 117 27 91 57 55 59 49 55 117))`; input bytes `ESC [ 5 7 4 5 1 u + ESC [ 9 7 u (fail) [hex: 1B 5B 35 37 34 35 31 75 1B 5B 39 37 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#meta`: expected `(:INPUT (:BYTES 27 91 53 55 52 53 50 59 51 51 117 27 91 57 55 59 51 51 117))`; input bytes `ESC [ 5 7 4 5 2 u + ESC [ 9 7 u (fail) [hex: 1B 5B 35 37 34 35 32 75 1B 5B 39 37 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super-and-hyper-and-meta`: expected `(:INPUT  (:BYTES 27 91 53 55 52 52 52 59 57 117 27 91 53 55 52 53 49 59 50 53 117 27 91   53 55 52 53 50 59 53 55 117 27 91 57 55 59 53 55 117))`; input bytes `ESC [ 5 7 4 4 4 ; 9 u + ESC [ 5 7 4 5 1 ; 9 u + ESC [ 5 7 4 5 2 ; 9 u + ESC [ 9 7 ; 9 u (fail) [hex: 1B 5B 35 37 34 34 34 3B 39 75 1B 5B 35 37 34 35 31 3B 39 75 1B 5B 35 37 34 35 32 3B 39 75 1B 5B 39 37 3B 39 75] (gui)`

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
| kitty-keyboard-protocol | 100% (21/21) | 95.5% (21/22) | 22 | 21 | 0 | 0 | 0 | 1 | 0 | 0 |
| kitty-keyboard-protocol (own) | 100% (21/21) | 95.5% (21/22) | 22 | 21 | 0 | 0 | 0 | 1 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-keyboard-protocol | 100% (19/19) | 100% (19/19) | 19 | 19 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | 100% (19/19) | 100% (19/19) | 19 | 19 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-22T230246Z-15f8`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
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
- Run `2026-12-22T225434Z-8c5f`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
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
- Run `2026-12-20T090630Z-c410`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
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
- Run `2026-12-20T084444Z-4fdc`: primary cold run of a paired acquisition · no level limit · 6 behaviours
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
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
- Run `2026-12-19T184005Z-5bf3`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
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
- Run `2026-12-19T125134Z-ff38`: single session with resets between cases · no level limit · 1 behaviour
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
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
- Run `2026-12-19T124024Z-b1e3`: single session with resets between cases · no level limit · 1 behaviour
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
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
- Run `2026-12-19T112232Z-9311`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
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
- Run `2026-11-27T143256Z-fe56`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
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
- Run `2026-11-27T104317Z-bf9a`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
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
- Run `2026-11-27T103133Z-e93d`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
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
- Run `2026-11-27T102723Z-6b4d`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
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
- Run `2026-11-17T133856Z-4dfe`: primary cold run of a paired acquisition · no level limit · 19 behaviours
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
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
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f11` | unobservable | pass |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f12` | unobservable | pass |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f2` | unobservable | pass |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f4` | unobservable | pass |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f5` | unobservable | pass |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f6` | unobservable | pass |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f7` | unobservable | pass |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f8` | unobservable | pass |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f9` | unobservable | pass |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#demo` | unobservable | pass |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-0` | fail | pass |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-1` | unobservable | pass |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-2` | fail | pass |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-3` | fail | pass |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-4` | fail | pass |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-6` | fail | pass |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-7` | fail | pass |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-8` | fail | pass |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-9` | fail | pass |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-enter` | unobservable | pass |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-multiply` | fail | pass |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#demo` | fail | pass |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-1` | unobservable | fail |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-5` | unobservable | fail |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-add` | unobservable | fail |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-divide` | unobservable | fail |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-enter` | unobservable | fail |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-equal` | pass | fail |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-multiply` | unobservable | fail |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-separator` | pass | fail |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-subtract` | unobservable | fail |
| `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#down` | fail | pass |
| `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#end` | unobservable | pass |
| `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#left` | fail | pass |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-right` | pass | fail |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#control-right` | pass | fail |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-right` | pass | fail |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#super-right` | pass | fail |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-left` | pass | fail |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-right` | pass | fail |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-left` | pass | fail |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-right` | pass | fail |
| `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#hyper` | pass | fail |
| `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#meta` | pass | fail |
| `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super-and-hyper-and-meta` | pass | fail |
| `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#semicolon` | pass | fail |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play-pause` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#question-mark` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#underscore` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#tilde` | pass | fail |
| `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#menu` | pass | fail |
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
| `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock` | unobservable | fail |
| `kitty-keyboard-protocol/keyboard/lock-modifier-bits#num-lock` | unobservable | fail |
| `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock-and-num-lock` | unobservable | fail |
| `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#y` | unobservable | pass |
| `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#demo` | unobservable | pass |
| `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#i` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#at-sign` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#caret` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-0` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-1` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-9` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#insert` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-down` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-up` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f1` | unobservable | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f10` | unobservable | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f3` | unobservable | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#a` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#b` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#c` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#d` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#demo` | fail | missing |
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
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#h` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#i` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#j` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#k` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#l` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#m` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#n` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#o` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#p` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#q` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#r` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#s` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#t` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#u` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#v` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#w` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#x` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#y` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#z` | fail | missing |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-left` | fail | missing |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#control-left` | fail | missing |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#super-left` | fail | missing |
| `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#demo` | fail | missing |
| `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super` | fail | missing |

Prerequisite-blocked: 0. These cases did not execute; they are neither passes nor measured terminal failures.
