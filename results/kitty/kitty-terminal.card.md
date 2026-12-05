# How kitty in an isolated X11 window did against kitty, the terminal

kitty running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results counted 35 behaviours: 29 pass, 6 fail. 3 more were measured only in part and are not counted.

<sub>Verification of the rules themselves: 28 verified; 10 draft.</sub>

<sub>ttest scorecard · terminal `kitty` 0.50.0 · standard `kitty-terminal`</sub>

Scope: declared claim.

This card covers 35 of the 49 behaviours in [kitty, the terminal](../../library/made-of.md#kitty-terminal). 3 more were measured only in part and are not counted. The remaining 11 have not been run on kitty in an isolated X11 window for this card. For 7 of those, the overview's score for this column† uses results this terminal recorded for other targets; see [how that score is put together](../../library/targets/kitty-terminal/kitty.md).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Turning off bold without turning off faint](#kitty-sgr-sgr-221-resets-only-bold) | Bold makes text heavier and faint makes it dimmer. |
| ✅ pass | [Turning off faint without turning off bold](#kitty-sgr-sgr-222-resets-only-faint) | Bold makes text heavier and faint makes it dimmer. |
| ✅ pass | [Reporting a letter as a key rather than text](#kitty-keyboard-protocol-keyboard-all-keys-as-escape) | Instead of receiving a typed letter, a program can ask to receive the identity of the key. |
| ✅ pass | [Including a shifted shortcut identity](#kitty-keyboard-protocol-keyboard-alternate-key-identity) | A shortcut can have both an ordinary and a shifted identity. |
| ✅ pass | [Including the typed letter inside a key report](#kitty-keyboard-protocol-keyboard-associated-text) | A program can ask for both the key identity and the letter it would type in one report. |
| ✅ pass | [Turning off selected keyboard settings](#kitty-keyboard-protocol-keyboard-clear-selected-flags) | A program can turn off selected keyboard features without disturbing the others. |
| ✅ pass | [Telling Control-I apart from Tab](#kitty-keyboard-protocol-keyboard-disambiguated-control-i) | Control-I and Tab usually send the same character. |
| ✅ pass | [Telling Escape apart from the start of a command](#kitty-keyboard-protocol-keyboard-disambiguated-escape) | An Escape key can otherwise look like the beginning of a terminal command. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Codes for keys that do not type text](#kitty-keyboard-protocol-keyboard-functional-key-codes) | With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key.<br>*The two runs did not measure every required step for this rule.* |
| ✅ pass | [Keeping function-key endings distinct](#kitty-keyboard-protocol-keyboard-functional-key-table) | Not every key report ends in the letter u. |
| ✅ pass | [Keeping main and alternate screen settings separate](#kitty-keyboard-protocol-keyboard-independent-screen-stacks) | A full-screen program has its own saved keyboard settings, separate from the normal screen. |
| ❌ fail | [The number pad can report its own keys](#kitty-keyboard-protocol-keyboard-keypad-distinct-identity) | The same number-pad key can type a number or act as navigation. |
| ❌ fail | [Arrow keys in application mode](#kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode) | Application cursor mode changes the bytes of plain arrow, Home and End keys, but not their modified forms. |
| ✅ pass | [Keeping Enter usable with disambiguation](#kitty-keyboard-protocol-keyboard-legacy-enter-exception) | Making ambiguous shortcuts distinct should still let Enter submit a command. |
| ❌ fail | [Arrow keys in normal mode](#kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys) | Without enhanced key reporting, the arrow, Home and End keys send cursor commands. |
| ❌ fail | [Traditional function-key reports](#kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12) | The twelve function keys send short legacy reports. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Typing with the keypad in legacy mode](#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence) | In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row.<br>*The two runs did not measure every required step for this rule.* |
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
| ✅ pass | [Distinguishing a repeated key from its first press](#kitty-keyboard-protocol-keyboard-repeat-event) | Holding Escape sends a first press, then repeats, then a release. |
| ✅ pass | [Replacing keyboard settings](#kitty-keyboard-protocol-keyboard-replace-flags) | A program can replace its keyboard settings instead of adding to them. |
| ✅ pass | [Resetting settings after popping past saved levels](#kitty-keyboard-protocol-keyboard-stack-underflow) | Restoring more saved keyboard settings than exist should turn all extra features off. |
| ❌ fail | [Red, green and blue squares at the labelled positions](#kitty-graphics-protocol-graphics-opaque-rgb-placement) | Programs can draw pictures at the text cursor. |
| ✅ pass | [Trying a tiny picture without keeping it](#kitty-graphics-protocol-graphics-query-rgb-replies) | A program can send one red dot as a trial picture. |
| ✅ pass | [Rejecting two conflicting picture identifiers](#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | A picture request cannot name both an exact image and an image number. |
| ✅ pass | [A trial picture is not saved for later display](#kitty-graphics-protocol-graphics-query-does-not-store) | Trying a picture is different from saving it. |
| ✅ pass | [Saving a picture without asking to show it](#kitty-graphics-protocol-graphics-transmission-acknowledged) | Programs can upload a small picture now and display it later. |
| ✅ pass | [Acknowledging a request to show a saved red square](#kitty-graphics-protocol-graphics-placement-acknowledged) | After saving a two-by-two red picture, the program asks to put it at a labelled location. |
| ✅ pass | [Asking for a picture that was never saved](#kitty-graphics-protocol-graphics-missing-image-enoent) | An application may accidentally request an image the terminal does not have. |
| ✅ pass | [Removing a saved picture so it cannot be shown again](#kitty-graphics-protocol-graphics-delete-frees-image) | The program saves a red picture, then deletes its stored data, not just a visible placement. |

<a id="kitty-sgr-sgr-221-resets-only-bold"></a>

## ✅ Turning off bold without turning off faint

Bold makes text heavier and faint makes it dimmer. A program can combine the two. This kitty extension lets it remove just bold while keeping faint, instead of removing both styles together.

**What you should see:** Row 5 shows a directly selected FAINT sample. Row 7 shows the same word after both styles were selected and only bold was removed. Both samples should look alike: dim but not heavy. Row 9 is a plain sample for comparison. The small coded reply near the bottom reports style state; it is not proof of the pixels.

![Turning off bold without turning off faint on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T143752Z-1993/run.lisp.evidence/2026-11-28T143752Z-1993/1/2/captures/kitty-sgr-sgr-221-resets-only-bold--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty/sgr/sgr-221-resets-only-bold/README.md)

<sub>`kitty/sgr/sgr-221-resets-only-bold` · status verified · tests `kitty/sgr/sgr-221-resets-only-bold#scored` ✅, `kitty/sgr/sgr-221-resets-only-bold#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T143752Z-1993`, primary cold run of a paired acquisition, recorded 2026-11-28T14:37:52Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Note from test `kitty/sgr/sgr-221-resets-only-bold#scored`: Readback: setting report (DECRQSS)
- Note from test `kitty/sgr/sgr-221-resets-only-bold#demo`: Readback: setting report (DECRQSS)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-sgr-sgr-222-resets-only-faint"></a>

## ✅ Turning off faint without turning off bold

Bold makes text heavier and faint makes it dimmer. A program can combine the two. This kitty extension lets it remove just faint while keeping bold, instead of removing both styles together.

**What you should see:** Row 5 shows a directly selected BOLD sample. Row 7 shows the same word after both styles were selected and only faint was removed. Both samples should look alike: heavy but not dim. Row 9 is a plain sample for comparison. The small coded reply near the bottom reports style state; it is not proof of the pixels.

![Turning off faint without turning off bold on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T143752Z-1993/run.lisp.evidence/2026-11-28T143752Z-1993/1/4/captures/kitty-sgr-sgr-222-resets-only-faint--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty/sgr/sgr-222-resets-only-faint/README.md)

<sub>`kitty/sgr/sgr-222-resets-only-faint` · status verified · tests `kitty/sgr/sgr-222-resets-only-faint#scored` ✅, `kitty/sgr/sgr-222-resets-only-faint#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T143752Z-1993`, primary cold run of a paired acquisition, recorded 2026-11-28T14:37:52Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Note from test `kitty/sgr/sgr-222-resets-only-faint#scored`: Readback: setting report (DECRQSS)
- Note from test `kitty/sgr/sgr-222-resets-only-faint#demo`: Readback: setting report (DECRQSS)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-all-keys-as-escape"></a>

## ✅ Reporting a letter as a key rather than text

Instead of receiving a typed letter, a program can ask to receive the identity of the key. The demo taps the A key without Shift; the expected report contains 97, the number for lowercase a.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting a letter as a key rather than text on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T143752Z-1993/run.lisp.evidence/2026-11-28T143752Z-1993/1/6/captures/kitty-keyboard-protocol-keyboard-all-keys-as-escape--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/all-keys-as-escape/README.md)

<sub>`kitty-keyboard-protocol/keyboard/all-keys-as-escape` · status verified · tests `kitty-keyboard-protocol/keyboard/all-keys-as-escape#scored` ✅, `kitty-keyboard-protocol/keyboard/all-keys-as-escape#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T143752Z-1993`, primary cold run of a paired acquisition, recorded 2026-11-28T14:37:52Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-alternate-key-identity"></a>

## ✅ Including a shifted shortcut identity

A shortcut can have both an ordinary and a shifted identity. The demo taps Control-Shift-I using the US keyboard layout; the report keeps lowercase i as 105 and may also include uppercase I as 73.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The shifted identity may be absent; a redundant US base identity is also accepted.

![Including a shifted shortcut identity on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T143752Z-1993/run.lisp.evidence/2026-11-28T143752Z-1993/1/8/captures/kitty-keyboard-protocol-keyboard-alternate-key-identity--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/alternate-key-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/alternate-key-identity` · status verified · tests `kitty-keyboard-protocol/keyboard/alternate-key-identity#scored` ✅, `kitty-keyboard-protocol/keyboard/alternate-key-identity#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T143752Z-1993`, primary cold run of a paired acquisition, recorded 2026-11-28T14:37:52Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-associated-text"></a>

## ✅ Including the typed letter inside a key report

A program can ask for both the key identity and the letter it would type in one report. The demo taps A without Shift; the expected report contains 97 twice, for the key and for lowercase a.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The observed report may spell out the default modifier as 1 between the two semicolons. ESC means the escape byte, and 0x0D means carriage return.

![Including the typed letter inside a key report on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T143752Z-1993/run.lisp.evidence/2026-11-28T143752Z-1993/1/10/captures/kitty-keyboard-protocol-keyboard-associated-text--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/associated-text/README.md)

<sub>`kitty-keyboard-protocol/keyboard/associated-text` · status verified · tests `kitty-keyboard-protocol/keyboard/associated-text#scored` ✅, `kitty-keyboard-protocol/keyboard/associated-text#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T143752Z-1993`, primary cold run of a paired acquisition, recorded 2026-11-28T14:37:52Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-clear-selected-flags"></a>

## ✅ Turning off selected keyboard settings

A program can turn off selected keyboard features without disturbing the others. The demo enables all five features, then removes features 1 and 2; the remaining settings add up to 28.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 2 8 u.

![Turning off selected keyboard settings on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T143752Z-1993/run.lisp.evidence/2026-11-28T143752Z-1993/1/12/captures/kitty-keyboard-protocol-keyboard-clear-selected-flags--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/clear-selected-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/clear-selected-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/clear-selected-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/clear-selected-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T143752Z-1993`, primary cold run of a paired acquisition, recorded 2026-11-28T14:37:52Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-control-i"></a>

## ✅ Telling Control-I apart from Tab

Control-I and Tab usually send the same character. The demo asks to tell them apart, then taps Control-I; the report should identify lowercase i as 105 and Control as 5.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Control-I apart from Tab on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T143752Z-1993/run.lisp.evidence/2026-11-28T143752Z-1993/1/14/captures/kitty-keyboard-protocol-keyboard-disambiguated-control-i--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-control-i/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-control-i` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-control-i#scored` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-control-i#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T143752Z-1993`, primary cold run of a paired acquisition, recorded 2026-11-28T14:37:52Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-escape"></a>

## ✅ Telling Escape apart from the start of a command

An Escape key can otherwise look like the beginning of a terminal command. The demo requests an unmistakable key report and taps Escape; the report should contain 27 instead of sending a lone escape byte.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Escape apart from the start of a command on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T143752Z-1993/run.lisp.evidence/2026-11-28T143752Z-1993/1/16/captures/kitty-keyboard-protocol-keyboard-disambiguated-escape--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-escape/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-escape` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-escape#scored` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-escape#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T143752Z-1993`, primary cold run of a paired acquisition, recorded 2026-11-28T14:37:52Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-functional-key-codes"></a>

## ❔ Codes for keys that do not type text

With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key. The demo uses one key tap: Tap and release F6.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

![Codes for keys that do not type text on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T143752Z-1993/run.lisp.evidence/2026-11-28T143752Z-1993/1/57/captures/kitty-keyboard-protocol-keyboard-functional-key-codes--demo.png)

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 65. Stimuli admitted: 40. Stimuli proven delivered: 40. Rows matched: 40.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-codes/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-codes` · status draft · tests `kitty-keyboard-protocol/keyboard/functional-key-codes#escape` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#enter` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#tab` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#backspace` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#insert` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#delete` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#page-up` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#page-down` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#up` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#down` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#right` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#left` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#home` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#end` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#print-screen` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#pause` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#menu` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f1` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f2` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f3` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f4` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f5` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f6` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f7` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f8` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f9` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f10` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f11` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f12` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-pause` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-stop` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-fast-forward` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-rewind` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-next` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-previous` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-record` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#lower-volume` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#raise-volume` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#mute-volume` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T143752Z-1993`, primary cold run of a paired acquisition, recorded 2026-11-28T14:37:52Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-functional-key-table"></a>

## ✅ Keeping function-key endings distinct

Not every key report ends in the letter u. The demo taps F3 with unambiguous reporting enabled; its report should contain 13 and end with a tilde.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Keeping function-key endings distinct on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T210817Z-1852/run.lisp.evidence/2026-11-28T210817Z-1852/1/2/captures/kitty-keyboard-protocol-keyboard-functional-key-table--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-table/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-table` · status verified · tests `kitty-keyboard-protocol/keyboard/functional-key-table#scored` ✅, `kitty-keyboard-protocol/keyboard/functional-key-table#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T210817Z-1852`, primary cold run of a paired acquisition, recorded 2026-11-28T21:08:17Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-independent-screen-stacks"></a>

## ✅ Keeping main and alternate screen settings separate

A full-screen program has its own saved keyboard settings, separate from the normal screen. The demo temporarily switches screens and changes both settings, then returns and restores the normal screen setting to 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Keeping main and alternate screen settings separate on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T210817Z-1852/run.lisp.evidence/2026-11-28T210817Z-1852/1/4/captures/kitty-keyboard-protocol-keyboard-independent-screen-stacks--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/independent-screen-stacks/README.md)

<sub>`kitty-keyboard-protocol/keyboard/independent-screen-stacks` · status verified · tests `kitty-keyboard-protocol/keyboard/independent-screen-stacks#scored` ✅, `kitty-keyboard-protocol/keyboard/independent-screen-stacks#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T210817Z-1852`, primary cold run of a paired acquisition, recorded 2026-11-28T21:08:17Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-keypad-distinct-identity"></a>

## ❌ The number pad can report its own keys

The same number-pad key can type a number or act as navigation. Reporting every key as an escape code keeps the keypad identity distinct at either Num Lock setting. The demo shows one gesture: Tap keypad 1 with Num Lock off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![The number pad can report its own keys on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T210817Z-1852/run.lisp.evidence/2026-11-28T210817Z-1852/1/22/captures/kitty-keyboard-protocol-keyboard-keypad-distinct-identity--demo.png)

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
- Test *kp-decimal*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 0 9 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 9 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-divide*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 1 0 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 1 0 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-multiply*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 1 1 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 1 1 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-subtract*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 1 2 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 1 2 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-add*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 1 3 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 1 3 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-enter*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 1 4 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 1 4 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`
- Test *kp-equal*: expected the terminal to send `ESC [ 5 7 3 6 0 ; 1 2 9 u + ESC [ 5 7 4 1 5 ; 1 2 9 u + ESC [ 5 7 3 6 0 u`; it sent `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 1 5 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u`

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 18. Stimuli admitted: 102. Stimuli proven delivered: 102. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/keypad-distinct-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/keypad-distinct-identity` · status draft · tests `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-0` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-1` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-2` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-3` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-4` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-5` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-6` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-7` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-8` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-9` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-decimal` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-divide` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-multiply` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-subtract` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-add` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-enter` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-equal` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T210817Z-1852`, primary cold run of a paired acquisition, recorded 2026-11-28T21:08:17Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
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
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-decimal`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 48 57 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 0 9 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 30 39 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-divide`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 49 48 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 1 0 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 31 30 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-multiply`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 49 49 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 1 1 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 31 31 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-subtract`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 49 50 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 1 2 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 31 32 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-add`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 49 51 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 1 3 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 31 33 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-enter`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 49 52 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 1 4 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 31 34 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-equal`: expected `(:INPUT  (:BYTES 27 91 53 55 51 54 48 59 49 50 57 117 27 91 53 55 52 49 53 59 49 50 57   117 27 91 53 55 51 54 48 117))`; input bytes `ESC [ 5 7 3 6 0 u + ESC [ 5 7 4 1 5 ; 1 2 9 u + ESC [ 5 7 3 6 0 ; 1 2 9 u (fail) [hex: 1B 5B 35 37 33 36 30 75 1B 5B 35 37 34 31 35 3B 31 32 39 75 1B 5B 35 37 33 36 30 3B 31 32 39 75] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode"></a>

## ❌ Arrow keys in application mode

Application cursor mode changes the bytes of plain arrow, Home and End keys, but not their modified forms. The demo uses one key tap: Tap Up.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Arrow keys in application mode on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T203114Z-dccc/run.lisp.evidence/2026-11-28T203114Z-dccc/1/7/captures/kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode--demo.png)

**What went wrong**

- Test *up*: expected the terminal to send `ESC [ 1 ; 6 A`; it sent nothing
- Test *down*: expected the terminal to send `ESC [ 1 ; 6 B`; it sent nothing
- Test *left*: expected the terminal to send `ESC [ 1 ; 6 D`; it sent nothing
- Test *right*: expected the terminal to send `ESC [ 1 ; 6 C`; it sent nothing
- Test *home*: expected the terminal to send `ESC [ 1 ; 6 H`; it sent nothing
- Test *end*: expected the terminal to send `ESC [ 1 ; 6 F`; it sent nothing

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 6. Stimuli admitted: 30. Stimuli proven delivered: 30. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#up` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#down` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#left` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#right` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#home` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#end` ❌, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T203114Z-dccc`, primary cold run of a paired acquisition, recorded 2026-11-28T20:31:14Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#up`: expected `(:INPUT (:BYTES 27 91 49 59 54 65))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#down`: expected `(:INPUT (:BYTES 27 91 49 59 54 66))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#left`: expected `(:INPUT (:BYTES 27 91 49 59 54 68))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#right`: expected `(:INPUT (:BYTES 27 91 49 59 54 67))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#home`: expected `(:INPUT (:BYTES 27 91 49 59 54 72))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#end`: expected `(:INPUT (:BYTES 27 91 49 59 54 70))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-enter-exception"></a>

## ✅ Keeping Enter usable with disambiguation

Making ambiguous shortcuts distinct should still let Enter submit a command. The demo taps Enter with that feature enabled; it should send the ordinary carriage-return byte, displayed as 0x0D.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Keeping Enter usable with disambiguation on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T203114Z-dccc/run.lisp.evidence/2026-11-28T203114Z-dccc/1/9/captures/kitty-keyboard-protocol-keyboard-legacy-enter-exception--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-enter-exception/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-enter-exception` · status verified · tests `kitty-keyboard-protocol/keyboard/legacy-enter-exception#scored` ✅, `kitty-keyboard-protocol/keyboard/legacy-enter-exception#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T203114Z-dccc`, primary cold run of a paired acquisition, recorded 2026-11-28T20:31:14Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys"></a>

## ❌ Arrow keys in normal mode

Without enhanced key reporting, the arrow, Home and End keys send cursor commands. A modifier adds a number to that command. The demo uses one key tap: Tap Up.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Arrow keys in normal mode on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T212255Z-d9e4/run.lisp.evidence/2026-11-28T212255Z-d9e4/1/7/captures/kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys--demo.png)

**What went wrong**

- Test *up*: expected the terminal to send `ESC [ 1 ; 6 A`; it sent nothing
- Test *down*: expected the terminal to send `ESC [ 1 ; 6 B`; it sent nothing
- Test *left*: expected the terminal to send `ESC [ 1 ; 6 D`; it sent nothing
- Test *right*: expected the terminal to send `ESC [ 1 ; 6 C`; it sent nothing
- Test *home*: expected the terminal to send `ESC [ 1 ; 6 H`; it sent nothing
- Test *end*: expected the terminal to send `ESC [ 1 ; 6 F`; it sent nothing

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 6. Stimuli admitted: 30. Stimuli proven delivered: 30. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#up` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#down` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#left` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#right` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#home` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#end` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T212255Z-d9e4`, primary cold run of a paired acquisition, recorded 2026-11-28T21:22:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#up`: expected `(:INPUT (:BYTES 27 91 49 59 54 65))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#down`: expected `(:INPUT (:BYTES 27 91 49 59 54 66))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#left`: expected `(:INPUT (:BYTES 27 91 49 59 54 68))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#right`: expected `(:INPUT (:BYTES 27 91 49 59 54 67))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#home`: expected `(:INPUT (:BYTES 27 91 49 59 54 72))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#end`: expected `(:INPUT (:BYTES 27 91 49 59 54 70))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12"></a>

## ❌ Traditional function-key reports

The twelve function keys send short legacy reports. Depending on the key, the report ends in a letter or a tilde. The demo uses one key tap: Tap F3.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional function-key reports on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T203114Z-dccc/run.lisp.evidence/2026-11-28T203114Z-dccc/1/22/captures/kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12--demo.png)

**What went wrong**

- Test *f1*: expected the terminal to send `ESC [ 1 ; 6 P`; it sent nothing
- Test *f3*: expected the terminal to send `ESC [ 1 3 ; 6 ~`; it sent nothing
- Test *f5*: expected the terminal to send `ESC [ 1 5 ; 6 ~`; it sent nothing
- Test *f6*: expected the terminal to send `ESC [ 1 7 ; 6 ~`; it sent nothing
- Test *f7*: expected the terminal to send `ESC [ 1 8 ; 6 ~`; it sent nothing
- Test *f8*: expected the terminal to send `ESC [ 1 9 ; 6 ~`; it sent nothing
- Test *f10*: expected the terminal to send `ESC [ 2 1 ; 6 ~`; it sent nothing
- Test *f11*: expected the terminal to send `ESC [ 2 3 ; 6 ~`; it sent nothing

**Why this could not be scored**

- Test *f2*: the test could not confirm delivery of the input this check needs
- Test *f4*: the test could not confirm delivery of the input this check needs
- Test *f9*: the test could not confirm delivery of the input this check needs
- Test *f12*: the test could not confirm delivery of the input this check needs

The two runs did not measure every required step for this rule, but both recorded the same failure at a step they did measure. One failing step is enough to fail the rule, so it counts as a fail.

Rows expected: 12. Stimuli admitted: 66. Stimuli proven delivered: 62. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f1` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f2` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f3` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f4` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f5` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f6` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f7` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f8` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f9` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f10` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f11` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f12` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T203114Z-dccc`, primary cold run of a paired acquisition, recorded 2026-11-28T20:31:14Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f2`: No passive delivery proof for the focused terminal
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f4`: No passive delivery proof for the focused terminal
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f9`: No passive delivery proof for the focused terminal
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f12`: No passive delivery proof for the focused terminal
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f1`: expected `(:INPUT (:BYTES 27 91 49 59 54 80))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f3`: expected `(:INPUT (:BYTES 27 91 49 51 59 54 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f5`: expected `(:INPUT (:BYTES 27 91 49 53 59 54 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f6`: expected `(:INPUT (:BYTES 27 91 49 55 59 54 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f7`: expected `(:INPUT (:BYTES 27 91 49 56 59 54 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f8`: expected `(:INPUT (:BYTES 27 91 49 57 59 54 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f10`: expected `(:INPUT (:BYTES 27 91 50 49 59 54 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f11`: expected `(:INPUT (:BYTES 27 91 50 51 59 54 126))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence"></a>

## ❔ Typing with the keypad in legacy mode

In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row. With Num Lock off it acts like the left arrow instead.

**What you should see:** The demo names the Num Lock-on gesture, shows 4 on the reference line, then shows what the terminal actually sent on the captured line.

![Typing with the keypad in legacy mode on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T203114Z-dccc/run.lisp.evidence/2026-11-28T203114Z-dccc/1/40/captures/kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence--demo.png)

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 18. Stimuli admitted: 67. Stimuli proven delivered: 67. Rows matched: 17.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-0` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-1` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-2` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-3` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-4` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-5` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-6` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-7` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-8` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-9` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-decimal` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-divide` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-multiply` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-subtract` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-add` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-enter` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-equal` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T203114Z-dccc`, primary cold run of a paired acquisition, recorded 2026-11-28T20:31:14Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-lock-modifier-bits"></a>

## ❌ Caps Lock and Num Lock in key reports

An escape-code report can name the active locks. A regular text key can still type ordinary text with a lock on. Turning the locks on and off also tests the lock keys themselves. The demo shows one gesture: Tap A with both locks off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![Caps Lock and Num Lock in key reports on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T212255Z-d9e4/run.lisp.evidence/2026-11-28T212255Z-d9e4/1/11/captures/kitty-keyboard-protocol-keyboard-lock-modifier-bits--demo.png)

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

- Run `2026-11-28T212255Z-d9e4`, primary cold run of a paired acquisition, recorded 2026-11-28T21:22:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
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

![When a modifier reports itself on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T204638Z-a71a/run.lisp.evidence/2026-11-28T204638Z-a71a/1/15/captures/kitty-keyboard-protocol-keyboard-modifier-as-key--demo.png)

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 16. Stimuli admitted: 53. Stimuli proven delivered: 53. Rows matched: 14.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-as-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-as-key` · status draft · tests `kitty-keyboard-protocol/keyboard/modifier-as-key#both-control-keys` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-left` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-right` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#control-left` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#control-right` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-left` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-right` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#super-left` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#super-right` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-right` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-right` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level3-shift` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level5-shift` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#scroll-lock` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T204638Z-a71a`, primary cold run of a paired acquisition, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-modifier-mask"></a>

## ✅ Combining Shift and Control in a key report

A key report can identify several held modifier keys together. The demo taps Control-Shift-I; it should identify lowercase i as 105 and the two held modifiers together as 6.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Combining Shift and Control in a key report on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T204638Z-a71a/run.lisp.evidence/2026-11-28T204638Z-a71a/1/17/captures/kitty-keyboard-protocol-keyboard-modifier-mask--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-mask/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-mask` · status verified · tests `kitty-keyboard-protocol/keyboard/modifier-mask#scored` ✅, `kitty-keyboard-protocol/keyboard/modifier-mask#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T204638Z-a71a`, primary cold run of a paired acquisition, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-multi-pop"></a>

## ✅ Restoring several saved settings at once

A program can discard several temporary keyboard settings in one operation. The demo saves 1 and then 3, uses 9, and restores two levels at once; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring several saved settings at once on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T204638Z-a71a/run.lisp.evidence/2026-11-28T204638Z-a71a/1/19/captures/kitty-keyboard-protocol-keyboard-multi-pop--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/multi-pop/README.md)

<sub>`kitty-keyboard-protocol/keyboard/multi-pop` · status verified · tests `kitty-keyboard-protocol/keyboard/multi-pop#scored` ✅, `kitty-keyboard-protocol/keyboard/multi-pop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T204638Z-a71a`, primary cold run of a paired acquisition, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-nested-stack"></a>

## ✅ Restoring nested keyboard settings in order

Programs can save settings inside other temporary settings, like putting one bookmark inside another. The demo saves 1 and then 3, uses 9, and restores 3 followed by 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring nested keyboard settings in order on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T204638Z-a71a/run.lisp.evidence/2026-11-28T204638Z-a71a/1/21/captures/kitty-keyboard-protocol-keyboard-nested-stack--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/nested-stack/README.md)

<sub>`kitty-keyboard-protocol/keyboard/nested-stack` · status verified · tests `kitty-keyboard-protocol/keyboard/nested-stack#scored` ✅, `kitty-keyboard-protocol/keyboard/nested-stack#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T204638Z-a71a`, primary cold run of a paired acquisition, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-or-flags"></a>

## ✅ Adding keyboard settings without clearing others

A program can enable additional keyboard features without losing those already enabled. The demo starts with feature 1 and adds features 2 and 8; the answer should contain their combined value, 11.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 1 u.

![Adding keyboard settings without clearing others on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T204638Z-a71a/run.lisp.evidence/2026-11-28T204638Z-a71a/1/23/captures/kitty-keyboard-protocol-keyboard-or-flags--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/or-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/or-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/or-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/or-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T204638Z-a71a`, primary cold run of a paired acquisition, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-pop-default-one"></a>

## ✅ Restoring one saved keyboard setting

A program can restore its last saved keyboard settings. The demo saves setting 1, temporarily uses 8, and restores one saved setting without specifying a count; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring one saved keyboard setting on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T204638Z-a71a/run.lisp.evidence/2026-11-28T204638Z-a71a/1/25/captures/kitty-keyboard-protocol-keyboard-pop-default-one--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/pop-default-one/README.md)

<sub>`kitty-keyboard-protocol/keyboard/pop-default-one` · status verified · tests `kitty-keyboard-protocol/keyboard/pop-default-one#scored` ✅, `kitty-keyboard-protocol/keyboard/pop-default-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T204638Z-a71a`, primary cold run of a paired acquisition, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-push-default-zero"></a>

## ✅ Saving settings with a temporary empty mask

A program can save the current keyboard settings and temporarily turn all extra features off. The demo saves setting 9, checks that the temporary setting is 0, then restores 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Saving settings with a temporary empty mask on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T204638Z-a71a/run.lisp.evidence/2026-11-28T204638Z-a71a/1/27/captures/kitty-keyboard-protocol-keyboard-push-default-zero--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/push-default-zero/README.md)

<sub>`kitty-keyboard-protocol/keyboard/push-default-zero` · status verified · tests `kitty-keyboard-protocol/keyboard/push-default-zero#scored` ✅, `kitty-keyboard-protocol/keyboard/push-default-zero#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T204638Z-a71a`, primary cold run of a paired acquisition, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-query-current-flags"></a>

## ✅ Reading the current keyboard settings

Programs can ask which keyboard features are enabled without changing them. The demo selects setting 9 and asks twice; the final answer should still contain 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Reading the current keyboard settings on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T204638Z-a71a/run.lisp.evidence/2026-11-28T204638Z-a71a/1/29/captures/kitty-keyboard-protocol-keyboard-query-current-flags--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/query-current-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/query-current-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/query-current-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/query-current-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T204638Z-a71a`, primary cold run of a paired acquisition, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-release-event"></a>

## ✅ Reporting when Escape is released

A program can ask when a key is released, not just when it is pressed. The demo taps Escape; the expected bytes contain a press report followed by a release report whose event number is 3.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting when Escape is released on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T204638Z-a71a/run.lisp.evidence/2026-11-28T204638Z-a71a/1/31/captures/kitty-keyboard-protocol-keyboard-release-event--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/release-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/release-event` · status verified · tests `kitty-keyboard-protocol/keyboard/release-event#scored` ✅, `kitty-keyboard-protocol/keyboard/release-event#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T204638Z-a71a`, primary cold run of a paired acquisition, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-repeat-event"></a>

## ✅ Distinguishing a repeated key from its first press

Holding Escape sends a first press, then repeats, then a release. With event types enabled a program can tell them apart. The library cross-check encodes explicit events; it does not measure a physical hold.

**What you should see:** The Gesture line says to hold Escape once. The observed bytes start with ESC \[ 27 u (or an explicit first press), followed by one or more reports ending in :2u and a final :3u. The number of repeats can vary. On the repeat-off control there are none.

![Distinguishing a repeated key from its first press on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T204638Z-a71a/run.lisp.evidence/2026-11-28T204638Z-a71a/1/33/captures/kitty-keyboard-protocol-keyboard-repeat-event--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/repeat-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/repeat-event` · status draft · tests `kitty-keyboard-protocol/keyboard/repeat-event#scored` ✅, `kitty-keyboard-protocol/keyboard/repeat-event#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T204638Z-a71a`, primary cold run of a paired acquisition, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-replace-flags"></a>

## ✅ Replacing keyboard settings

A program can replace its keyboard settings instead of adding to them. The demo tries several settings, including turning them all off, and finishes with setting 8; the answer should contain 8.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 8 u.

![Replacing keyboard settings on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T204638Z-a71a/run.lisp.evidence/2026-11-28T204638Z-a71a/1/35/captures/kitty-keyboard-protocol-keyboard-replace-flags--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/replace-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/replace-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/replace-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/replace-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T204638Z-a71a`, primary cold run of a paired acquisition, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-stack-underflow"></a>

## ✅ Resetting settings after popping past saved levels

Restoring more saved keyboard settings than exist should turn all extra features off. The demo saves one level, restores two, and tries once more; both final answers should contain 0.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 0 u.

![Resetting settings after popping past saved levels on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T204638Z-a71a/run.lisp.evidence/2026-11-28T204638Z-a71a/1/37/captures/kitty-keyboard-protocol-keyboard-stack-underflow--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/stack-underflow/README.md)

<sub>`kitty-keyboard-protocol/keyboard/stack-underflow` · status verified · tests `kitty-keyboard-protocol/keyboard/stack-underflow#scored` ✅, `kitty-keyboard-protocol/keyboard/stack-underflow#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T204638Z-a71a`, primary cold run of a paired acquisition, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-opaque-rgb-placement"></a>

## ❌ Red, green and blue squares at the labelled positions

Programs can draw pictures at the text cursor. This page puts one solid red, one solid green and one solid blue square below matching labels, using small raw pictures rather than image files.

**What you should see:** In the final rgb-blocks picture, below RED, GREEN and BLUE are opaque red, green and blue squares, each exactly 16 pixels wide and 16 pixels high. Their top-left corners are at row 12, columns 10, 20 and 30 respectively. There should be no picture elsewhere. The line below the squares warns that replies alone do not prove they appeared. The scoring frames contain a light-and-dark freshness strip that is removed from the final picture. The earlier placement-checkpoint capture is preparation evidence; the squares may not have appeared yet.

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test scored)](pairs/2026-12-01T022855Z-45e8/run.lisp.evidence/2026-12-01T022855Z-45e8/1/1/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--scored-placement-checkpoint.png)

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test scored)](pairs/2026-12-01T022855Z-45e8/run.lisp.evidence/2026-12-01T022855Z-45e8/1/1/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--scored-rgb-reference.png)

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test scored)](pairs/2026-12-01T022855Z-45e8/run.lisp.evidence/2026-12-01T022855Z-45e8/1/1/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--scored-rgb-proof.png)

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test scored)](pairs/2026-12-01T022855Z-45e8/run.lisp.evidence/2026-12-01T022855Z-45e8/1/1/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--scored-rgb-blocks.png)

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test demo)](pairs/2026-12-01T022855Z-45e8/run.lisp.evidence/2026-12-01T022855Z-45e8/1/2/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--demo-placement-checkpoint.png)

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test demo)](pairs/2026-12-01T022855Z-45e8/run.lisp.evidence/2026-12-01T022855Z-45e8/1/2/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--demo-rgb-reference.png)

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test demo)](pairs/2026-12-01T022855Z-45e8/run.lisp.evidence/2026-12-01T022855Z-45e8/1/2/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--demo-rgb-proof.png)

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test demo)](pairs/2026-12-01T022855Z-45e8/run.lisp.evidence/2026-12-01T022855Z-45e8/1/2/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--demo-rgb-blocks.png)

**What went wrong**

- Test *scored*: the three squares were not drawn exactly as placed: 0 of the 256 pixels of the red square, 0 of the green and 0 of the blue had the wrong colour, and 395 pixels changed elsewhere on the screen
- Test *demo*: the three squares were not drawn exactly as placed: 0 of the 256 pixels of the red square, 0 of the green and 0 of the blue had the wrong colour, and 395 pixels changed elsewhere on the screen

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/opaque-rgb-placement/README.md)

<sub>`kitty-graphics-protocol/graphics/opaque-rgb-placement` · status draft · tests `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored` ❌, `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T022855Z-45e8`, primary cold run of a paired acquisition, recorded 2026-12-01T02:28:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f8b636303a457ab1696bf54fe943ba1363786484`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a8f6716f9029f8def8d56f393d04a8b06915502037133cc77f8c917bce93fd09.
- Note from test `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored`: Wrong pixels (red/green/blue): 0/0/0; changes outside blocks: 395
- Note from test `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo`: Wrong pixels (red/green/blue): 0/0/0; changes outside blocks: 395
- Exact check for test `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored`: expected `(:RGB-PLACEMENT :OPAQUE-RGB-16X16)`; observed `(:RGB-PLACEMENT :QUERY :OK :QUERY-ID 170797164 :REPLIES ("APC Gi=170797164;OK")  :CELL-SIZE (10 19) :EPOCH 2 :BACKGROUND (0 0 0 255) :REFERENCE  ("6710e5e02a11f9021665427e00ba9d40b5b6609b7867e3571a3232e32a687501"   14262812431979718764)  :ACTUAL  ("18e82764b9be3553753f8ad990b295f405d3891f2f15c29a9ea3abef77f7f2d5"   2853058009528945386)  :PRESENTATION-PIXELS  "876d9dcb3220fe73da4cbe5f730b006f5ae2697e0762a5dcd18409aedfcd9a1b"  :WRONG-PIXELS-PER-BLOCK (0 0 0) :OUTSIDE-CHANGES 395 :CHANGED-PIXELS 1163)`
- Exact check for test `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo`: expected `(:RGB-PLACEMENT :OPAQUE-RGB-16X16)`; observed `(:RGB-PLACEMENT :QUERY :OK :QUERY-ID 251069950 :REPLIES ("APC Gi=251069950;OK")  :CELL-SIZE (10 19) :EPOCH 2 :BACKGROUND (0 0 0 255) :REFERENCE  ("1b1057c7db2743677009275bc37c8f4dd05c4e3330cd9f004656152040d147e2"   10508102171821999614)  :ACTUAL  ("be24fcc50fe5bf143dd2f886cef8fbe3b3a2f03bf859c4ca28162016fbeb9f66"   12411828422660515765)  :PRESENTATION-PIXELS  "876d9dcb3220fe73da4cbe5f730b006f5ae2697e0762a5dcd18409aedfcd9a1b"  :WRONG-PIXELS-PER-BLOCK (0 0 0) :OUTSIDE-CHANGES 395 :CHANGED-PIXELS 1163)`
- Picture check for snapshot placement-checkpoint: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot rgb-blocks: visual-unconfirmed (The placement is scored against exact RGB rectangles, not against a stored picture.).
- Picture check for snapshot placement-checkpoint: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot rgb-blocks: visual-unconfirmed (The placement is scored against exact RGB rectangles, not against a stored picture.).

</details>

<a id="kitty-graphics-protocol-graphics-query-rgb-replies"></a>

## ✅ Trying a tiny picture without keeping it

A program can send one red dot as a trial picture. The terminal should report that it understood the dot without keeping an image. Here replies are explicitly enabled.

**What you should see:** The picture trial is invisible. Expected reply and Observed reply should both identify the trial image and end in OK. The terminal is also asked to identify itself after the trial so a missing graphics reply cannot leave the program waiting indefinitely.

![Trying a tiny picture without keeping it on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T204638Z-a71a/run.lisp.evidence/2026-11-28T204638Z-a71a/1/41/captures/kitty-graphics-protocol-graphics-query-rgb-replies--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/query-rgb-replies/README.md)

<sub>`kitty-graphics-protocol/graphics/query-rgb-replies` · status verified · tests `kitty-graphics-protocol/graphics/query-rgb-replies#scored` ✅, `kitty-graphics-protocol/graphics/query-rgb-replies#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T204638Z-a71a`, primary cold run of a paired acquisition, recorded 2026-11-28T20:46:38Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix"></a>

## ✅ Rejecting two conflicting picture identifiers

A picture request cannot name both an exact image and an image number. This trial deliberately supplies both and checks the standard error name, not the terminal-specific explanation.

**What you should see:** No picture should be drawn. Expected reply names EINVAL, and Observed reply should begin with the same identifier fields and EINVAL error name. Any explanation after the error name can differ or be absent.

![Rejecting two conflicting picture identifiers on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T205528Z-ea79/run.lisp.evidence/2026-11-28T205528Z-ea79/1/2/captures/kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix/README.md)

<sub>`kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix` · status verified · tests `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#scored` ✅, `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T205528Z-ea79`, primary cold run of a paired acquisition, recorded 2026-11-28T20:55:28Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-query-does-not-store"></a>

## ✅ A trial picture is not saved for later display

Trying a picture is different from saving it. After a successful trial, this program asks to display that same image; the terminal should say that there is no saved image.

**What you should see:** No picture should be drawn. The trial first receives OK. Expected reply then names ENOENT for the attempted display, and Observed reply should start with that same image, placement and error name.

![A trial picture is not saved for later display on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T205528Z-ea79/run.lisp.evidence/2026-11-28T205528Z-ea79/1/4/captures/kitty-graphics-protocol-graphics-query-does-not-store--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/query-does-not-store/README.md)

<sub>`kitty-graphics-protocol/graphics/query-does-not-store` · status verified · tests `kitty-graphics-protocol/graphics/query-does-not-store#scored` ✅, `kitty-graphics-protocol/graphics/query-does-not-store#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T205528Z-ea79`, primary cold run of a paired acquisition, recorded 2026-11-28T20:55:28Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-transmission-acknowledged"></a>

## ✅ Saving a picture without asking to show it

Programs can upload a small picture now and display it later. This trial sends a two-by-two red picture using the save-only action and asks for an acknowledgement.

**What you should see:** Only the text labels should be visible; this is a save-only request, not a display request. Expected reply and Observed reply should identify the saved image and end in OK. This reply check does not prove that a picture can be drawn.

![Saving a picture without asking to show it on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T205528Z-ea79/run.lisp.evidence/2026-11-28T205528Z-ea79/1/6/captures/kitty-graphics-protocol-graphics-transmission-acknowledged--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/transmission-acknowledged/README.md)

<sub>`kitty-graphics-protocol/graphics/transmission-acknowledged` · status verified · tests `kitty-graphics-protocol/graphics/transmission-acknowledged#scored` ✅, `kitty-graphics-protocol/graphics/transmission-acknowledged#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T205528Z-ea79`, primary cold run of a paired acquisition, recorded 2026-11-28T20:55:28Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-placement-acknowledged"></a>

## ✅ Acknowledging a request to show a saved red square

After saving a two-by-two red picture, the program asks to put it at a labelled location. The reply should name both the picture and this particular placement.

**What you should see:** A tiny red square should sit at row 12, column 10, immediately below the location label. Expected reply and Observed reply should end in OK and name the same image and placement. The scored claim here is the reply, not the square appearance.

![Acknowledging a request to show a saved red square on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T205528Z-ea79/run.lisp.evidence/2026-11-28T205528Z-ea79/1/8/captures/kitty-graphics-protocol-graphics-placement-acknowledged--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/placement-acknowledged/README.md)

<sub>`kitty-graphics-protocol/graphics/placement-acknowledged` · status verified · tests `kitty-graphics-protocol/graphics/placement-acknowledged#scored` ✅, `kitty-graphics-protocol/graphics/placement-acknowledged#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T205528Z-ea79`, primary cold run of a paired acquisition, recorded 2026-11-28T20:55:28Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-missing-image-enoent"></a>

## ✅ Asking for a picture that was never saved

An application may accidentally request an image the terminal does not have. The terminal should report a missing image rather than pretend the display request succeeded.

**What you should see:** No picture should be drawn. Expected reply names ENOENT for the requested picture and placement, and Observed reply should begin with those same identifiers and error name. The explanation after the colon is not prescribed.

![Asking for a picture that was never saved on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T205528Z-ea79/run.lisp.evidence/2026-11-28T205528Z-ea79/1/10/captures/kitty-graphics-protocol-graphics-missing-image-enoent--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/missing-image-enoent/README.md)

<sub>`kitty-graphics-protocol/graphics/missing-image-enoent` · status verified · tests `kitty-graphics-protocol/graphics/missing-image-enoent#scored` ✅, `kitty-graphics-protocol/graphics/missing-image-enoent#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T205528Z-ea79`, primary cold run of a paired acquisition, recorded 2026-11-28T20:55:28Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 32f675dcb736e56cb5b3b3bf068d9ec4d82a077b501af931472784c90be607fe.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-delete-frees-image"></a>

## ✅ Removing a saved picture so it cannot be shown again

The program saves a red picture, then deletes its stored data, not just a visible placement. A later attempt to show it should report that the picture is missing.

**What you should see:** No picture should remain or appear. The upload first receives OK. After deletion, Expected reply names ENOENT for the display attempt, and Observed reply should begin with the same identifiers and error name.

![Removing a saved picture so it cannot be shown again on kitty in an isolated X11 window (test demo)](pairs/2026-11-28T205528Z-ea79/run.lisp.evidence/2026-11-28T205528Z-ea79/1/12/captures/kitty-graphics-protocol-graphics-delete-frees-image--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/delete-frees-image/README.md)

<sub>`kitty-graphics-protocol/graphics/delete-frees-image` · status verified · tests `kitty-graphics-protocol/graphics/delete-frees-image#scored` ✅, `kitty-graphics-protocol/graphics/delete-frees-image#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T205528Z-ea79`, primary cold run of a paired acquisition, recorded 2026-11-28T20:55:28Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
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
| kitty-terminal | 82.9% (29/35) | 100% (35/35) | 35 | 29 | 6 | 0 | 0 | 0 | 0 | 0 |
| kitty-terminal (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | 80% (20/25) | 100% (25/25) | 25 | 20 | 5 | 0 | 0 | 0 | 0 | 0 |
| kitty-graphics-protocol (own) | — (7/8, n<10) | 100% (8/8) | 8 | 7 | 1 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-terminal | 100% (28/28) | 100% (28/28) | 28 | 28 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty-terminal (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | 100% (19/19) | 100% (19/19) | 19 | 19 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty-graphics-protocol (own) | — (7/7, n<10) | 100% (7/7) | 7 | 7 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-12-01T022855Z-45e8`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- Run `2026-11-28T212255Z-d9e4`: primary cold run of a paired acquisition · no level limit · 2 behaviours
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
- Run `2026-11-28T210817Z-1852`: primary cold run of a paired acquisition · no level limit · 3 behaviours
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
- Run `2026-11-28T205528Z-ea79`: primary cold run of a paired acquisition · no level limit · 6 behaviours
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
- Run `2026-11-28T204638Z-a71a`: primary cold run of a paired acquisition · no level limit · 13 behaviours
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
- Run `2026-11-28T203114Z-dccc`: primary cold run of a paired acquisition · no level limit · 4 behaviours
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
- Run `2026-11-28T143752Z-1993`: primary cold run of a paired acquisition · no level limit · 9 behaviours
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
