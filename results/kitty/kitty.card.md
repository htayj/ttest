# How kitty in an isolated X11 window did against kitty terminal protocol extensions

kitty running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 30 behaviours: 28 pass, 1 fail, 1 unobservable. Of the unobservable ones: 1 not checked yet.

<sub>Verification of the rules themselves: 28 verified; 2 draft.</sub>

<sub>ttest scorecard · terminal `kitty` 0.50.0 · standard `kitty`</sub>

Scope: declared claim.

This card covers 30 of the 49 behaviours in [kitty terminal protocol extensions](../../library/README.md#kitty). The other 19 have not been run on kitty in an isolated X11 window for this card. The overview compares only this standard's own rules; this card covers all 2 of them.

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
| ✅ pass | [Keeping function-key endings distinct](#kitty-keyboard-protocol-keyboard-functional-key-table) | Not every key report ends in the letter u. |
| ✅ pass | [Keeping main and alternate screen settings separate](#kitty-keyboard-protocol-keyboard-independent-screen-stacks) | A full-screen program has its own saved keyboard settings, separate from the normal screen. |
| ✅ pass | [Keeping Enter usable with disambiguation](#kitty-keyboard-protocol-keyboard-legacy-enter-exception) | Making ambiguous shortcuts distinct should still let Enter submit a command. |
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

![Turning off bold without turning off faint on kitty in an isolated X11 window (test demo)](../media/3c/3cc312bcc62a7b863bf116bab781cfedcd8fdb137e945dea8064b002792061d9.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty/sgr/sgr-221-resets-only-bold/README.md)

<sub>`kitty/sgr/sgr-221-resets-only-bold` · status verified · tests `kitty/sgr/sgr-221-resets-only-bold#scored` ✅, `kitty/sgr/sgr-221-resets-only-bold#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Note from test `kitty/sgr/sgr-221-resets-only-bold#scored`: Readback: setting report (DECRQSS)
- Note from test `kitty/sgr/sgr-221-resets-only-bold#demo`: Readback: setting report (DECRQSS)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-sgr-sgr-222-resets-only-faint"></a>

## ✅ Turning off faint without turning off bold

Bold makes text heavier and faint makes it dimmer. A program can combine the two. This kitty extension lets it remove just faint while keeping bold, instead of removing both styles together.

**What you should see:** Row 5 shows a directly selected BOLD sample. Row 7 shows the same word after both styles were selected and only faint was removed. Both samples should look alike: heavy but not dim. Row 9 is a plain sample for comparison. The small coded reply near the bottom reports style state; it is not proof of the pixels.

![Turning off faint without turning off bold on kitty in an isolated X11 window (test demo)](../media/20/201ccd514b52cf5dd1ee079ce516eab08593f56e2ace879ddb133f6c20af5d2f.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty/sgr/sgr-222-resets-only-faint/README.md)

<sub>`kitty/sgr/sgr-222-resets-only-faint` · status verified · tests `kitty/sgr/sgr-222-resets-only-faint#scored` ✅, `kitty/sgr/sgr-222-resets-only-faint#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Note from test `kitty/sgr/sgr-222-resets-only-faint#scored`: Readback: setting report (DECRQSS)
- Note from test `kitty/sgr/sgr-222-resets-only-faint#demo`: Readback: setting report (DECRQSS)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-all-keys-as-escape"></a>

## ✅ Reporting a letter as a key rather than text

Instead of receiving a typed letter, a program can ask to receive the identity of the key. The demo taps the A key without Shift; the expected report contains 97, the number for lowercase a.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting a letter as a key rather than text on kitty in an isolated X11 window (test demo)](../media/d8/d82bc0fe83e560d1188513fafde511b30e2eede373138a6c7d72450a532d3d7c.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/all-keys-as-escape/README.md)

<sub>`kitty-keyboard-protocol/keyboard/all-keys-as-escape` · status verified · tests `kitty-keyboard-protocol/keyboard/all-keys-as-escape#scored` ✅, `kitty-keyboard-protocol/keyboard/all-keys-as-escape#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-alternate-key-identity"></a>

## ✅ Including a shifted shortcut identity

A shortcut can have both an ordinary and a shifted identity. The demo taps Control-Shift-I using the US keyboard layout; the report keeps lowercase i as 105 and may also include uppercase I as 73.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The shifted identity may be absent; a redundant US base identity is also accepted.

![Including a shifted shortcut identity on kitty in an isolated X11 window (test demo)](../media/ac/ac7acaffe6f6630ca6bdcecbdb3a4e0aba2fa14c4b6597b47a47b59db0ea4aa5.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/alternate-key-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/alternate-key-identity` · status verified · tests `kitty-keyboard-protocol/keyboard/alternate-key-identity#scored` ✅, `kitty-keyboard-protocol/keyboard/alternate-key-identity#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-associated-text"></a>

## ✅ Including the typed letter inside a key report

A program can ask for both the key identity and the letter it would type in one report. The demo taps A without Shift; the expected report contains 97 twice, for the key and for lowercase a.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The observed report may spell out the default modifier as 1 between the two semicolons. ESC means the escape byte, and 0x0D means carriage return.

![Including the typed letter inside a key report on kitty in an isolated X11 window (test demo)](../media/fd/fd4b2f676d2194f689a6d51bc69328ddd1f5529a34b9ad01dd49dc65e7c22981.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/associated-text/README.md)

<sub>`kitty-keyboard-protocol/keyboard/associated-text` · status verified · tests `kitty-keyboard-protocol/keyboard/associated-text#scored` ✅, `kitty-keyboard-protocol/keyboard/associated-text#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-clear-selected-flags"></a>

## ✅ Turning off selected keyboard settings

A program can turn off selected keyboard features without disturbing the others. The demo enables all five features, then removes features 1 and 2; the remaining settings add up to 28.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 2 8 u.

![Turning off selected keyboard settings on kitty in an isolated X11 window (test demo)](../media/04/04a095f445ee530b37e52f90a5df25db56975a78c67e42f686707bcee0865f03.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/clear-selected-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/clear-selected-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/clear-selected-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/clear-selected-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-control-i"></a>

## ✅ Telling Control-I apart from Tab

Control-I and Tab usually send the same character. The demo asks to tell them apart, then taps Control-I; the report should identify lowercase i as 105 and Control as 5.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Control-I apart from Tab on kitty in an isolated X11 window (test demo)](../media/7a/7aa80f6cfee6deeead91b36cb389cbcb22f272dfbc79b4d177a5ecfc6a67ef53.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-control-i/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-control-i` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-control-i#scored` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-control-i#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-escape"></a>

## ✅ Telling Escape apart from the start of a command

An Escape key can otherwise look like the beginning of a terminal command. The demo requests an unmistakable key report and taps Escape; the report should contain 27 instead of sending a lone escape byte.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Escape apart from the start of a command on kitty in an isolated X11 window (test demo)](../media/3f/3ff5daefcb0d58efbb1a3fb579b2c7b5f76e74ef1449dd0d3f8931d3bccbd666.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-escape/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-escape` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-escape#scored` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-escape#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-functional-key-table"></a>

## ✅ Keeping function-key endings distinct

Not every key report ends in the letter u. The demo taps F3 with unambiguous reporting enabled; its report should contain 13 and end with a tilde.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Keeping function-key endings distinct on kitty in an isolated X11 window (test demo)](../media/14/14328c2830e0f32eeb8577e2d72539abb9d5947c603a45f5cb8f55a49b0025fe.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-table/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-table` · status verified · tests `kitty-keyboard-protocol/keyboard/functional-key-table#scored` ✅, `kitty-keyboard-protocol/keyboard/functional-key-table#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-independent-screen-stacks"></a>

## ✅ Keeping main and alternate screen settings separate

A full-screen program has its own saved keyboard settings, separate from the normal screen. The demo temporarily switches screens and changes both settings, then returns and restores the normal screen setting to 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Keeping main and alternate screen settings separate on kitty in an isolated X11 window (test demo)](../media/32/3274f0b29cd38961fcc9f07be66e10c2e36a3b992c2a80535bb201397d223d88.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/independent-screen-stacks/README.md)

<sub>`kitty-keyboard-protocol/keyboard/independent-screen-stacks` · status verified · tests `kitty-keyboard-protocol/keyboard/independent-screen-stacks#scored` ✅, `kitty-keyboard-protocol/keyboard/independent-screen-stacks#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-enter-exception"></a>

## ✅ Keeping Enter usable with disambiguation

Making ambiguous shortcuts distinct should still let Enter submit a command. The demo taps Enter with that feature enabled; it should send the ordinary carriage-return byte, displayed as 0x0D.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Keeping Enter usable with disambiguation on kitty in an isolated X11 window (test demo)](../media/58/58a920c505c0605c04e5dabc35a1bb962b9a1b7c2e414aff51fd8e0a03641533.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-enter-exception/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-enter-exception` · status verified · tests `kitty-keyboard-protocol/keyboard/legacy-enter-exception#scored` ✅, `kitty-keyboard-protocol/keyboard/legacy-enter-exception#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-modifier-mask"></a>

## ✅ Combining Shift and Control in a key report

A key report can identify several held modifier keys together. The demo taps Control-Shift-I; it should identify lowercase i as 105 and the two held modifiers together as 6.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Combining Shift and Control in a key report on kitty in an isolated X11 window (test demo)](../media/2c/2ce8fdf111503d9a9b273a00d122f351217be6429ed7e95ddc99988def1a374f.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-mask/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-mask` · status verified · tests `kitty-keyboard-protocol/keyboard/modifier-mask#scored` ✅, `kitty-keyboard-protocol/keyboard/modifier-mask#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-multi-pop"></a>

## ✅ Restoring several saved settings at once

A program can discard several temporary keyboard settings in one operation. The demo saves 1 and then 3, uses 9, and restores two levels at once; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring several saved settings at once on kitty in an isolated X11 window (test demo)](../media/00/0048dc34b85880a4a5ac262fd080ee6260578ff2134058230872a66941699520.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/multi-pop/README.md)

<sub>`kitty-keyboard-protocol/keyboard/multi-pop` · status verified · tests `kitty-keyboard-protocol/keyboard/multi-pop#scored` ✅, `kitty-keyboard-protocol/keyboard/multi-pop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-nested-stack"></a>

## ✅ Restoring nested keyboard settings in order

Programs can save settings inside other temporary settings, like putting one bookmark inside another. The demo saves 1 and then 3, uses 9, and restores 3 followed by 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring nested keyboard settings in order on kitty in an isolated X11 window (test demo)](../media/a2/a223b44b774578089d1f1c3b0351ab2441c317f324695707b134790f3cf9f95c.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/nested-stack/README.md)

<sub>`kitty-keyboard-protocol/keyboard/nested-stack` · status verified · tests `kitty-keyboard-protocol/keyboard/nested-stack#scored` ✅, `kitty-keyboard-protocol/keyboard/nested-stack#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-or-flags"></a>

## ✅ Adding keyboard settings without clearing others

A program can enable additional keyboard features without losing those already enabled. The demo starts with feature 1 and adds features 2 and 8; the answer should contain their combined value, 11.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 1 u.

![Adding keyboard settings without clearing others on kitty in an isolated X11 window (test demo)](../media/57/5790e18af5cf04ab65f3323db2f27c7eae787fb91c9c503bdb0563ecea414331.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/or-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/or-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/or-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/or-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-pop-default-one"></a>

## ✅ Restoring one saved keyboard setting

A program can restore its last saved keyboard settings. The demo saves setting 1, temporarily uses 8, and restores one saved setting without specifying a count; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring one saved keyboard setting on kitty in an isolated X11 window (test demo)](../media/b7/b7e96b60082221289ff7678e47e6ac9946bfb3a76b84fee98c14d2b47711351b.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/pop-default-one/README.md)

<sub>`kitty-keyboard-protocol/keyboard/pop-default-one` · status verified · tests `kitty-keyboard-protocol/keyboard/pop-default-one#scored` ✅, `kitty-keyboard-protocol/keyboard/pop-default-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-push-default-zero"></a>

## ✅ Saving settings with a temporary empty mask

A program can save the current keyboard settings and temporarily turn all extra features off. The demo saves setting 9, checks that the temporary setting is 0, then restores 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Saving settings with a temporary empty mask on kitty in an isolated X11 window (test demo)](../media/f3/f30de16fee362bca1348faaa8a09af2c865a277bef31eb930800ee8c4f516ca4.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/push-default-zero/README.md)

<sub>`kitty-keyboard-protocol/keyboard/push-default-zero` · status verified · tests `kitty-keyboard-protocol/keyboard/push-default-zero#scored` ✅, `kitty-keyboard-protocol/keyboard/push-default-zero#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-query-current-flags"></a>

## ✅ Reading the current keyboard settings

Programs can ask which keyboard features are enabled without changing them. The demo selects setting 9 and asks twice; the final answer should still contain 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Reading the current keyboard settings on kitty in an isolated X11 window (test demo)](../media/44/4459d2ba4360e73bb2194453e631ba3c4b727a12479ec46a149b9d52f1373ca3.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/query-current-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/query-current-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/query-current-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/query-current-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-release-event"></a>

## ✅ Reporting when Escape is released

A program can ask when a key is released, not just when it is pressed. The demo taps Escape; the expected bytes contain a press report followed by a release report whose event number is 3.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting when Escape is released on kitty in an isolated X11 window (test demo)](../media/b8/b8b7d0013ef240163ba13200f2a34ec70b42ca5f9b0e73f3f324e4fcb851dd59.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/release-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/release-event` · status verified · tests `kitty-keyboard-protocol/keyboard/release-event#scored` ✅, `kitty-keyboard-protocol/keyboard/release-event#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-repeat-event"></a>

## ❔ Distinguishing a repeated key from its first press

Holding Escape sends a first press, then repeats, then a release. With event types enabled a program can tell them apart. The library cross-check encodes explicit events; it does not measure a physical hold.

**What you should see:** The Gesture line says to hold Escape once. The observed bytes start with ESC \[ 27 u (or an explicit first press), followed by one or more reports ending in :2u and a final :3u. The number of repeats can vary. On the repeat-off control there are none.

![Distinguishing a repeated key from its first press on kitty in an isolated X11 window (test demo)](../media/5c/5c7eae6f0b4c892300dc8fc81db4058e83b5580d00efd98e27fdb88d0f9e6f27.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not confirm delivery of the input this check needs
- Test *demo*: the test could not confirm delivery of the input this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/repeat-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/repeat-event` · status draft · tests `kitty-keyboard-protocol/keyboard/repeat-event#scored` ❔, `kitty-keyboard-protocol/keyboard/repeat-event#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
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

![Replacing keyboard settings on kitty in an isolated X11 window (test demo)](../media/18/186afeb0f975e7835eb9c5210fb17acf1a23fe009feb5687ca0402990b2582a8.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/replace-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/replace-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/replace-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/replace-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-stack-underflow"></a>

## ✅ Resetting settings after popping past saved levels

Restoring more saved keyboard settings than exist should turn all extra features off. The demo saves one level, restores two, and tries once more; both final answers should contain 0.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 0 u.

![Resetting settings after popping past saved levels on kitty in an isolated X11 window (test demo)](../media/75/7549b64c52c4314f07c66c1e34cd714ad207e0afffb1ae216bf9fe2a48aabaf1.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/stack-underflow/README.md)

<sub>`kitty-keyboard-protocol/keyboard/stack-underflow` · status verified · tests `kitty-keyboard-protocol/keyboard/stack-underflow#scored` ✅, `kitty-keyboard-protocol/keyboard/stack-underflow#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-opaque-rgb-placement"></a>

## ❌ Red, green and blue squares at the labelled positions

Programs can draw pictures at the text cursor. This page puts one solid red, one solid green and one solid blue square below matching labels, using small raw pictures rather than image files.

**What you should see:** In the final rgb-blocks picture, below RED, GREEN and BLUE are opaque red, green and blue squares, each exactly 16 pixels wide and 16 pixels high. Their top-left corners are at row 12, columns 10, 20 and 30 respectively. There should be no picture elsewhere. The line below the squares warns that replies alone do not prove they appeared. The scoring frames contain a light-and-dark freshness strip that is removed from the final picture. The earlier placement-checkpoint capture is preparation evidence; the squares may not have appeared yet.

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test scored)](../media/ff/ff3a762f30edba614c3b482ab04f8b6e95bd245f885ee0325f405c95785784d5.png)

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test scored)](../media/98/98f8f02481b370f70a1f5452e7e72dc21031836a749950cd896fc9754c24f9ef.png)

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test scored)](../media/dc/dcb65061ac5ff92fc364653bfa1d822eb061d63b1dcd705ca30d4d6c51503738.png)

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test scored)](../media/70/70650756d6e8773a73dc9bbc722eada4b01c7129fcec337fbb44a15d78c0ec0a.png)

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test demo)](../media/ff/ff3a762f30edba614c3b482ab04f8b6e95bd245f885ee0325f405c95785784d5.png)

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test demo)](../media/94/94021ce96e39503869c6659f6a428c18a1e05599502af41deac0f47519c3cbb8.png)

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test demo)](../media/37/375c4095cb4353cc370799cabbad82d2cf5841427f8e418aa9d61db2faae3076.png)

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test demo)](../media/70/70650756d6e8773a73dc9bbc722eada4b01c7129fcec337fbb44a15d78c0ec0a.png)

**What went wrong**

- Test *scored*: the three squares were drawn exactly as placed: 0 of the 256 pixels of the red square, 0 of the green and 0 of the blue had the wrong colour, and 395 pixels changed elsewhere on the screen, which the test does not allow
- Test *demo*: the three squares were drawn exactly as placed: 0 of the 256 pixels of the red square, 0 of the green and 0 of the blue had the wrong colour, and 395 pixels changed elsewhere on the screen, which the test does not allow

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/opaque-rgb-placement/README.md)

<sub>`kitty-graphics-protocol/graphics/opaque-rgb-placement` · status draft · tests `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored` ❌, `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T022809Z-c51e`, primary cold run of a paired acquisition, recorded 2026-12-01T02:28:09Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f8b636303a457ab1696bf54fe943ba1363786484`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a8f6716f9029f8def8d56f393d04a8b06915502037133cc77f8c917bce93fd09.
- Note from test `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored`: Wrong pixels (red/green/blue): 0/0/0; changes outside blocks: 395
- Note from test `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo`: Wrong pixels (red/green/blue): 0/0/0; changes outside blocks: 395
- Exact check for test `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored`: expected `(:RGB-PLACEMENT :OPAQUE-RGB-16X16)`; observed `(:RGB-PLACEMENT :QUERY :OK :QUERY-ID 169764059 :REPLIES ("APC Gi=169764059;OK")  :CELL-SIZE (10 19) :EPOCH 2 :BACKGROUND (0 0 0 255) :REFERENCE  ("fb5352ed3753543336adde8a911f445b03e3603981695ab59d17d788cda5613f"   8154067870408336603)  :ACTUAL  ("b8ca40e3b3973fa338aeb9b9f04e3ffe243a8b27051255ac3606dc3eadccc243"   6950933902715669284)  :PRESENTATION-PIXELS  "876d9dcb3220fe73da4cbe5f730b006f5ae2697e0762a5dcd18409aedfcd9a1b"  :WRONG-PIXELS-PER-BLOCK (0 0 0) :OUTSIDE-CHANGES 395 :CHANGED-PIXELS 1163)`
- Exact check for test `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo`: expected `(:RGB-PLACEMENT :OPAQUE-RGB-16X16)`; observed `(:RGB-PLACEMENT :QUERY :OK :QUERY-ID 49164795 :REPLIES ("APC Gi=49164795;OK")  :CELL-SIZE (10 19) :EPOCH 2 :BACKGROUND (0 0 0 255) :REFERENCE  ("4c48e9ed6eb7af6157fa63a867d95c51a410627df7b89c43347a945801f6ca85"   12807617073461932539)  :ACTUAL  ("665e146ee8f2c268bc268eeae59a04327f4f17cb64e32f38b7810d5c7f83daf6"   11498812818547223697)  :PRESENTATION-PIXELS  "876d9dcb3220fe73da4cbe5f730b006f5ae2697e0762a5dcd18409aedfcd9a1b"  :WRONG-PIXELS-PER-BLOCK (0 0 0) :OUTSIDE-CHANGES 395 :CHANGED-PIXELS 1163)`
- Picture check for snapshot placement-checkpoint: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot rgb-blocks: visual-unconfirmed (The placement is scored against exact RGB rectangles, not against a stored picture.).
- Picture check for snapshot placement-checkpoint: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot rgb-blocks: visual-unconfirmed (The placement is scored against exact RGB rectangles, not against a stored picture.).

</details>

<a id="kitty-graphics-protocol-graphics-query-rgb-replies"></a>

## ✅ Trying a tiny picture without keeping it

A program can send one red dot as a trial picture. The terminal should report that it understood the dot without keeping an image. Here replies are explicitly enabled.

**What you should see:** The picture trial is invisible. Expected reply and Observed reply should both identify the trial image and end in OK. The terminal is also asked to identify itself after the trial so a missing graphics reply cannot leave the program waiting indefinitely.

![Trying a tiny picture without keeping it on kitty in an isolated X11 window (test demo)](../media/df/dfac640e75994df6c3a57a39ed880f74360a4de67f02d739ba2386652cdf37cf.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/query-rgb-replies/README.md)

<sub>`kitty-graphics-protocol/graphics/query-rgb-replies` · status verified · tests `kitty-graphics-protocol/graphics/query-rgb-replies#scored` ✅, `kitty-graphics-protocol/graphics/query-rgb-replies#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix"></a>

## ✅ Rejecting two conflicting picture identifiers

A picture request cannot name both an exact image and an image number. This trial deliberately supplies both and checks the standard error name, not the terminal-specific explanation.

**What you should see:** No picture should be drawn. Expected reply names EINVAL, and Observed reply should begin with the same identifier fields and EINVAL error name. Any explanation after the error name can differ or be absent.

![Rejecting two conflicting picture identifiers on kitty in an isolated X11 window (test demo)](../media/f0/f08d758a9cbcf7994125af08cc50639359f8fa62d28129f37caae5ce8f40dc19.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix/README.md)

<sub>`kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix` · status verified · tests `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#scored` ✅, `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-query-does-not-store"></a>

## ✅ A trial picture is not saved for later display

Trying a picture is different from saving it. After a successful trial, this program asks to display that same image; the terminal should say that there is no saved image.

**What you should see:** No picture should be drawn. The trial first receives OK. Expected reply then names ENOENT for the attempted display, and Observed reply should start with that same image, placement and error name.

![A trial picture is not saved for later display on kitty in an isolated X11 window (test demo)](../media/a0/a0fe6675d711ba5bb15fd2c76691fb590adaa5b0597394f4487cb383bc794102.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/query-does-not-store/README.md)

<sub>`kitty-graphics-protocol/graphics/query-does-not-store` · status verified · tests `kitty-graphics-protocol/graphics/query-does-not-store#scored` ✅, `kitty-graphics-protocol/graphics/query-does-not-store#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-transmission-acknowledged"></a>

## ✅ Saving a picture without asking to show it

Programs can upload a small picture now and display it later. This trial sends a two-by-two red picture using the save-only action and asks for an acknowledgement.

**What you should see:** Only the text labels should be visible; this is a save-only request, not a display request. Expected reply and Observed reply should identify the saved image and end in OK. This reply check does not prove that a picture can be drawn.

![Saving a picture without asking to show it on kitty in an isolated X11 window (test demo)](../media/2c/2c594cb88484cc8bd98db654340b61eff44dcf4079607012c511bf2afc781b49.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/transmission-acknowledged/README.md)

<sub>`kitty-graphics-protocol/graphics/transmission-acknowledged` · status verified · tests `kitty-graphics-protocol/graphics/transmission-acknowledged#scored` ✅, `kitty-graphics-protocol/graphics/transmission-acknowledged#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-placement-acknowledged"></a>

## ✅ Acknowledging a request to show a saved red square

After saving a two-by-two red picture, the program asks to put it at a labelled location. The reply should name both the picture and this particular placement.

**What you should see:** A tiny red square should sit at row 12, column 10, immediately below the location label. Expected reply and Observed reply should end in OK and name the same image and placement. The scored claim here is the reply, not the square appearance.

![Acknowledging a request to show a saved red square on kitty in an isolated X11 window (test demo)](../media/d5/d5dc883f91e9cb36df89ac25bf1d608e90bcb36716d7caaae3e4042db2df9130.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/placement-acknowledged/README.md)

<sub>`kitty-graphics-protocol/graphics/placement-acknowledged` · status verified · tests `kitty-graphics-protocol/graphics/placement-acknowledged#scored` ✅, `kitty-graphics-protocol/graphics/placement-acknowledged#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-missing-image-enoent"></a>

## ✅ Asking for a picture that was never saved

An application may accidentally request an image the terminal does not have. The terminal should report a missing image rather than pretend the display request succeeded.

**What you should see:** No picture should be drawn. Expected reply names ENOENT for the requested picture and placement, and Observed reply should begin with those same identifiers and error name. The explanation after the colon is not prescribed.

![Asking for a picture that was never saved on kitty in an isolated X11 window (test demo)](../media/4f/4ffe9a32fe32d552bd5ca3cc301cb3eb6ceb90de6874eeacef04222d4dd9ed4a.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/missing-image-enoent/README.md)

<sub>`kitty-graphics-protocol/graphics/missing-image-enoent` · status verified · tests `kitty-graphics-protocol/graphics/missing-image-enoent#scored` ✅, `kitty-graphics-protocol/graphics/missing-image-enoent#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-delete-frees-image"></a>

## ✅ Removing a saved picture so it cannot be shown again

The program saves a red picture, then deletes its stored data, not just a visible placement. A later attempt to show it should report that the picture is missing.

**What you should see:** No picture should remain or appear. The upload first receives OK. After deletion, Expected reply names ENOENT for the display attempt, and Observed reply should begin with the same identifiers and error name.

![Removing a saved picture so it cannot be shown again on kitty in an isolated X11 window (test demo)](../media/bf/bfd443acab6b3a075380c9cf86711690dd2382a58a4a94db75813e72616eb982.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/delete-frees-image/README.md)

<sub>`kitty-graphics-protocol/graphics/delete-frees-image` · status verified · tests `kitty-graphics-protocol/graphics/delete-frees-image#scored` ✅, `kitty-graphics-protocol/graphics/delete-frees-image#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T214055Z-a7e5`, primary cold run of a paired acquisition, recorded 2026-11-20T21:40:55Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f2d25777e1af09fce3fd594eeea17f43527c5a3ca7b781e9aaae3436c2f0c98.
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
| kitty | 96.6% (28/29) | 96.7% (29/30) | 30 | 28 | 1 | 0 | 0 | 1 | 0 | 0 |
| kitty (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | 100% (19/19) | 95% (19/20) | 20 | 19 | 0 | 0 | 0 | 1 | 0 | 0 |
| kitty-graphics-protocol (own) | — (7/8, n<10) | 100% (8/8) | 8 | 7 | 1 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty | 100% (28/28) | 100% (28/28) | 28 | 28 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | 100% (19/19) | 100% (19/19) | 19 | 19 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty-graphics-protocol (own) | — (7/7, n<10) | 100% (7/7) | 7 | 7 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-12-01T022809Z-c51e`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- Run `2026-11-20T214055Z-a7e5`: primary cold run of a paired acquisition · no level limit · 29 behaviours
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
| `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored` | pass | fail |
| `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo` | pass | fail |

Prerequisite-blocked: 0. These cases did not execute; they are neither passes nor measured terminal failures.
