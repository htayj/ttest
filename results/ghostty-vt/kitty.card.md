# How libghostty-vt, Ghostty's terminal library (no window) did against kitty terminal protocol extensions

The terminal-emulation library from the Ghostty project, driven directly by ttest with no window and no tty. It is not the Ghostty application, so these results say nothing about Ghostty itself. Its pictures are drawn by ttest from the library's screen contents, not screenshots.

The newest results recorded outcomes for 30 behaviours: 26 pass, 2 fail, 1 unsupported, 1 unobservable. Of the unobservable ones: 1 cannot be checked here.

<sub>Verification of the rules themselves: 28 verified; 2 draft.</sub>

<sub>ttest scorecard · terminal `ghostty-vt` 0.1.0-unstable-2026-08-06 · standard `kitty`</sub>

This card covers 30 of the 49 behaviours in [kitty terminal protocol extensions](../../library/README.md#kitty). The other 19 have not been run on libghostty-vt, Ghostty's terminal library (no window) for this card. The overview compares only this standard's own rules; this card covers all 2 of them.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Turning off bold without turning off faint](#kitty-sgr-sgr-221-resets-only-bold) | Bold makes text heavier and faint makes it dimmer. |
| ❌ fail | [Turning off faint without turning off bold](#kitty-sgr-sgr-222-resets-only-faint) | Bold makes text heavier and faint makes it dimmer. |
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
| ✅ pass | [Distinguishing a repeated key from its first press](#kitty-keyboard-protocol-keyboard-repeat-event) | Holding Escape sends a first press, then repeats, then a release. |
| ✅ pass | [Replacing keyboard settings](#kitty-keyboard-protocol-keyboard-replace-flags) | A program can replace its keyboard settings instead of adding to them. |
| ✅ pass | [Resetting settings after popping past saved levels](#kitty-keyboard-protocol-keyboard-stack-underflow) | Restoring more saved keyboard settings than exist should turn all extra features off. |
| – cannot be checked here | [Red, green and blue squares at the labelled positions](#kitty-graphics-protocol-graphics-opaque-rgb-placement) | Programs can draw pictures at the text cursor.<br>*This library does not render the terminal display.* |
| ✅ pass | [Trying a tiny picture without keeping it](#kitty-graphics-protocol-graphics-query-rgb-replies) | A program can send one red dot as a trial picture. |
| 🚫 unsupported | [Rejecting two conflicting picture identifiers](#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | A picture request cannot name both an exact image and an image number. |
| ✅ pass | [A trial picture is not saved for later display](#kitty-graphics-protocol-graphics-query-does-not-store) | Trying a picture is different from saving it. |
| ✅ pass | [Saving a picture without asking to show it](#kitty-graphics-protocol-graphics-transmission-acknowledged) | Programs can upload a small picture now and display it later. |
| ✅ pass | [Acknowledging a request to show a saved red square](#kitty-graphics-protocol-graphics-placement-acknowledged) | After saving a two-by-two red picture, the program asks to put it at a labelled location. |
| ✅ pass | [Asking for a picture that was never saved](#kitty-graphics-protocol-graphics-missing-image-enoent) | An application may accidentally request an image the terminal does not have. |
| ✅ pass | [Removing a saved picture so it cannot be shown again](#kitty-graphics-protocol-graphics-delete-frees-image) | The program saves a red picture, then deletes its stored data, not just a visible placement. |

<a id="kitty-sgr-sgr-221-resets-only-bold"></a>

## ❌ Turning off bold without turning off faint

Bold makes text heavier and faint makes it dimmer. A program can combine the two. This kitty extension lets it remove just bold while keeping faint, instead of removing both styles together.

**What you should see:** Row 5 shows a directly selected FAINT sample. Row 7 shows the same word after both styles were selected and only bold was removed. Both samples should look alike: dim but not heavy. Row 9 is a plain sample for comparison. The small coded reply near the bottom reports style state; it is not proof of the pixels.

![Turning off bold without turning off faint on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty/sgr/sgr-221-resets-only-bold--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 15, column 46
+--------------------------------------------------------------------------------+
|Turning off bold without turning off faint                                      |
|                                                                                |
|                                                                                |
|Directly selected faint:                                                        |
|FAINT SAMPLE                                                                    |
|Both styles, then remove only bold:                                             |
|FAINT SAMPLE                                                                    |
|                                                                                |
|PLAIN SAMPLE                                                                    |
|                                                                                |
|Rows 5 and 7 should match. Row 9 has neither intensity style.                   |
|                                                                                |
|Expected state: only SGR 2 (faint); reply is state, not appearance.             |
|                                                                                |
|Observed state: ESC P 1 $ r 0 ; 1 ; 2 m ESC \                                   |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *scored*: expected an answer like `ESC P … ESC \`; it answered `ESC P 1 $ r 0 ; 1 ; 2 m ESC \`
- Test *demo*: expected an answer like `ESC P … ESC \`; it answered `ESC P 1 $ r 0 ; 1 ; 2 m ESC \`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty/sgr/sgr-221-resets-only-bold/README.md)

<sub>`kitty/sgr/sgr-221-resets-only-bold` · status verified · tests `kitty/sgr/sgr-221-resets-only-bold#scored` ❌, `kitty/sgr/sgr-221-resets-only-bold#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Note from test `kitty/sgr/sgr-221-resets-only-bold#scored`: Readback: setting report (DECRQSS)
- Note from test `kitty/sgr/sgr-221-resets-only-bold#demo`: Readback: setting report (DECRQSS)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-sgr-sgr-222-resets-only-faint"></a>

## ❌ Turning off faint without turning off bold

Bold makes text heavier and faint makes it dimmer. A program can combine the two. This kitty extension lets it remove just faint while keeping bold, instead of removing both styles together.

**What you should see:** Row 5 shows a directly selected BOLD sample. Row 7 shows the same word after both styles were selected and only faint was removed. Both samples should look alike: heavy but not dim. Row 9 is a plain sample for comparison. The small coded reply near the bottom reports style state; it is not proof of the pixels.

![Turning off faint without turning off bold on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty/sgr/sgr-222-resets-only-faint--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 15, column 46
+--------------------------------------------------------------------------------+
|Turning off faint without turning off bold                                      |
|                                                                                |
|                                                                                |
|Directly selected bold:                                                         |
|BOLD SAMPLE                                                                     |
|Both styles, then remove only faint:                                            |
|BOLD SAMPLE                                                                     |
|                                                                                |
|PLAIN SAMPLE                                                                    |
|                                                                                |
|Rows 5 and 7 should match. Row 9 has neither intensity style.                   |
|                                                                                |
|Expected state: only SGR 1 (bold); reply is state, not appearance.              |
|                                                                                |
|Observed state: ESC P 1 $ r 0 ; 1 ; 2 m ESC \                                   |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *scored*: expected an answer like `ESC P … ESC \`; it answered `ESC P 1 $ r 0 ; 1 ; 2 m ESC \`
- Test *demo*: expected an answer like `ESC P … ESC \`; it answered `ESC P 1 $ r 0 ; 1 ; 2 m ESC \`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty/sgr/sgr-222-resets-only-faint/README.md)

<sub>`kitty/sgr/sgr-222-resets-only-faint` · status verified · tests `kitty/sgr/sgr-222-resets-only-faint#scored` ❌, `kitty/sgr/sgr-222-resets-only-faint#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Note from test `kitty/sgr/sgr-222-resets-only-faint#scored`: Readback: setting report (DECRQSS)
- Note from test `kitty/sgr/sgr-222-resets-only-faint#demo`: Readback: setting report (DECRQSS)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-all-keys-as-escape"></a>

## ✅ Reporting a letter as a key rather than text

Instead of receiving a typed letter, a program can ask to receive the identity of the key. The demo taps the A key without Shift; the expected report contains 97, the number for lowercase a.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting a letter as a key rather than text on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-keyboard-protocol/keyboard/all-keys-as-escape--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 36
+--------------------------------------------------------------------------------+
|Reporting a letter as a key rather than text                                    |
|                                                                                |
|Gesture: Tap A without modifiers                                                |
|                                                                                |
|Expected escaped bytes: ESC [ 9 7 u                                             |
|                                                                                |
|Observed escaped bytes: ESC [ 9 7 u                                             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/all-keys-as-escape/README.md)

<sub>`kitty-keyboard-protocol/keyboard/all-keys-as-escape` · status verified · tests `kitty-keyboard-protocol/keyboard/all-keys-as-escape#scored` ✅, `kitty-keyboard-protocol/keyboard/all-keys-as-escape#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-alternate-key-identity"></a>

## ✅ Including a shifted shortcut identity

A shortcut can have both an ordinary and a shifted identity. The demo taps Control-Shift-I using the US keyboard layout; the report keeps lowercase i as 105 and may also include uppercase I as 73.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The shifted identity may be absent; a redundant US base identity is also accepted.

![Including a shifted shortcut identity on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-keyboard-protocol/keyboard/alternate-key-identity--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 48
+--------------------------------------------------------------------------------+
|Including a shifted shortcut identity                                           |
|                                                                                |
|Gesture: Tap Control-Shift-I on the pinned US layout                            |
|                                                                                |
|Expected escaped bytes: ESC [ 1 0 5 : 7 3 ; 6 u (alternates optional)           |
|                                                                                |
|Observed escaped bytes: ESC [ 1 0 5 : 7 3 ; 6 u                                 |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/alternate-key-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/alternate-key-identity` · status verified · tests `kitty-keyboard-protocol/keyboard/alternate-key-identity#scored` ✅, `kitty-keyboard-protocol/keyboard/alternate-key-identity#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-associated-text"></a>

## ✅ Including the typed letter inside a key report

A program can ask for both the key identity and the letter it would type in one report. The demo taps A without Shift; the expected report contains 97 twice, for the key and for lowercase a.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The observed report may spell out the default modifier as 1 between the two semicolons. ESC means the escape byte, and 0x0D means carriage return.

![Including the typed letter inside a key report on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-keyboard-protocol/keyboard/associated-text--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 44
+--------------------------------------------------------------------------------+
|Including the typed letter inside a key report                                  |
|                                                                                |
|Gesture: Tap A without modifiers                                                |
|                                                                                |
|Expected escaped bytes: ESC [ 9 7 ; ; 9 7 u                                     |
|                                                                                |
|Observed escaped bytes: ESC [ 9 7 ; ; 9 7 u                                     |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/associated-text/README.md)

<sub>`kitty-keyboard-protocol/keyboard/associated-text` · status verified · tests `kitty-keyboard-protocol/keyboard/associated-text#scored` ✅, `kitty-keyboard-protocol/keyboard/associated-text#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-clear-selected-flags"></a>

## ✅ Turning off selected keyboard settings

A program can turn off selected keyboard features without disturbing the others. The demo enables all five features, then removes features 1 and 2; the remaining settings add up to 28.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 2 8 u.

![Turning off selected keyboard settings on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-keyboard-protocol/keyboard/clear-selected-flags--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 38
+--------------------------------------------------------------------------------+
|Turning off selected keyboard settings                                          |
|                                                                                |
|Gesture: Start with 31, then remove bits 1 and 2                                |
|                                                                                |
|Expected escaped bytes: ESC [ ? 2 8 u                                           |
|                                                                                |
|Observed escaped bytes: ESC [ ? 2 8 u                                           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/clear-selected-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/clear-selected-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/clear-selected-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/clear-selected-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-control-i"></a>

## ✅ Telling Control-I apart from Tab

Control-I and Tab usually send the same character. The demo asks to tell them apart, then taps Control-I; the report should identify lowercase i as 105 and Control as 5.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Control-I apart from Tab on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-keyboard-protocol/keyboard/disambiguated-control-i--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 42
+--------------------------------------------------------------------------------+
|Telling Control-I apart from Tab                                                |
|                                                                                |
|Gesture: Tap Control-I                                                          |
|                                                                                |
|Expected escaped bytes: ESC [ 1 0 5 ; 5 u                                       |
|                                                                                |
|Observed escaped bytes: ESC [ 1 0 5 ; 5 u                                       |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-control-i/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-control-i` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-control-i#scored` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-control-i#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-escape"></a>

## ✅ Telling Escape apart from the start of a command

An Escape key can otherwise look like the beginning of a terminal command. The demo requests an unmistakable key report and taps Escape; the report should contain 27 instead of sending a lone escape byte.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Escape apart from the start of a command on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-keyboard-protocol/keyboard/disambiguated-escape--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 36
+--------------------------------------------------------------------------------+
|Telling Escape apart from the start of a command                                |
|                                                                                |
|Gesture: Tap Escape                                                             |
|                                                                                |
|Expected escaped bytes: ESC [ 2 7 u                                             |
|                                                                                |
|Observed escaped bytes: ESC [ 2 7 u                                             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-escape/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-escape` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-escape#scored` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-escape#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-functional-key-table"></a>

## ✅ Keeping function-key endings distinct

Not every key report ends in the letter u. The demo taps F3 with unambiguous reporting enabled; its report should contain 13 and end with a tilde.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Keeping function-key endings distinct on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-keyboard-protocol/keyboard/functional-key-table--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 36
+--------------------------------------------------------------------------------+
|Keeping function-key endings distinct                                           |
|                                                                                |
|Gesture: Tap F3                                                                 |
|                                                                                |
|Expected escaped bytes: ESC [ 1 3 ~                                             |
|                                                                                |
|Observed escaped bytes: ESC [ 1 3 ~                                             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-table/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-table` · status verified · tests `kitty-keyboard-protocol/keyboard/functional-key-table#scored` ✅, `kitty-keyboard-protocol/keyboard/functional-key-table#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-independent-screen-stacks"></a>

## ✅ Keeping main and alternate screen settings separate

A full-screen program has its own saved keyboard settings, separate from the normal screen. The demo temporarily switches screens and changes both settings, then returns and restores the normal screen setting to 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Keeping main and alternate screen settings separate on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-keyboard-protocol/keyboard/independent-screen-stacks--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 36
+--------------------------------------------------------------------------------+
|Keeping main and alternate screen settings separate                             |
|                                                                                |
|Gesture: Save main 1, use main 9; save alternate 2, use 10; restore both        |
|                                                                                |
|Expected escaped bytes: ESC [ ? 1 u                                             |
|                                                                                |
|Observed escaped bytes: ESC [ ? 1 u                                             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/independent-screen-stacks/README.md)

<sub>`kitty-keyboard-protocol/keyboard/independent-screen-stacks` · status verified · tests `kitty-keyboard-protocol/keyboard/independent-screen-stacks#scored` ✅, `kitty-keyboard-protocol/keyboard/independent-screen-stacks#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-enter-exception"></a>

## ✅ Keeping Enter usable with disambiguation

Making ambiguous shortcuts distinct should still let Enter submit a command. The demo taps Enter with that feature enabled; it should send the ordinary carriage-return byte, displayed as 0x0D.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Keeping Enter usable with disambiguation on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-keyboard-protocol/keyboard/legacy-enter-exception--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 29
+--------------------------------------------------------------------------------+
|Keeping Enter usable with disambiguation                                        |
|                                                                                |
|Gesture: Tap Enter                                                              |
|                                                                                |
|Expected escaped bytes: 0x0D                                                    |
|                                                                                |
|Observed escaped bytes: 0x0D                                                    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-enter-exception/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-enter-exception` · status verified · tests `kitty-keyboard-protocol/keyboard/legacy-enter-exception#scored` ✅, `kitty-keyboard-protocol/keyboard/legacy-enter-exception#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-modifier-mask"></a>

## ✅ Combining Shift and Control in a key report

A key report can identify several held modifier keys together. The demo taps Control-Shift-I; it should identify lowercase i as 105 and the two held modifiers together as 6.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Combining Shift and Control in a key report on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-keyboard-protocol/keyboard/modifier-mask--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 42
+--------------------------------------------------------------------------------+
|Combining Shift and Control in a key report                                     |
|                                                                                |
|Gesture: Tap Control-Shift-I                                                    |
|                                                                                |
|Expected escaped bytes: ESC [ 1 0 5 ; 6 u                                       |
|                                                                                |
|Observed escaped bytes: ESC [ 1 0 5 ; 6 u                                       |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-mask/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-mask` · status verified · tests `kitty-keyboard-protocol/keyboard/modifier-mask#scored` ✅, `kitty-keyboard-protocol/keyboard/modifier-mask#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-multi-pop"></a>

## ✅ Restoring several saved settings at once

A program can discard several temporary keyboard settings in one operation. The demo saves 1 and then 3, uses 9, and restores two levels at once; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring several saved settings at once on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-keyboard-protocol/keyboard/multi-pop--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 36
+--------------------------------------------------------------------------------+
|Restoring several saved settings at once                                        |
|                                                                                |
|Gesture: Save 1 then 3; use 9; pop two levels back to 1                         |
|                                                                                |
|Expected escaped bytes: ESC [ ? 1 u                                             |
|                                                                                |
|Observed escaped bytes: ESC [ ? 1 u                                             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/multi-pop/README.md)

<sub>`kitty-keyboard-protocol/keyboard/multi-pop` · status verified · tests `kitty-keyboard-protocol/keyboard/multi-pop#scored` ✅, `kitty-keyboard-protocol/keyboard/multi-pop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-nested-stack"></a>

## ✅ Restoring nested keyboard settings in order

Programs can save settings inside other temporary settings, like putting one bookmark inside another. The demo saves 1 and then 3, uses 9, and restores 3 followed by 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring nested keyboard settings in order on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-keyboard-protocol/keyboard/nested-stack--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 36
+--------------------------------------------------------------------------------+
|Restoring nested keyboard settings in order                                     |
|                                                                                |
|Gesture: Save 1 then 3; use 9; pop back through 3 to 1                          |
|                                                                                |
|Expected escaped bytes: ESC [ ? 1 u                                             |
|                                                                                |
|Observed escaped bytes: ESC [ ? 1 u                                             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/nested-stack/README.md)

<sub>`kitty-keyboard-protocol/keyboard/nested-stack` · status verified · tests `kitty-keyboard-protocol/keyboard/nested-stack#scored` ✅, `kitty-keyboard-protocol/keyboard/nested-stack#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-or-flags"></a>

## ✅ Adding keyboard settings without clearing others

A program can enable additional keyboard features without losing those already enabled. The demo starts with feature 1 and adds features 2 and 8; the answer should contain their combined value, 11.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 1 u.

![Adding keyboard settings without clearing others on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-keyboard-protocol/keyboard/or-flags--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 38
+--------------------------------------------------------------------------------+
|Adding keyboard settings without clearing others                                |
|                                                                                |
|Gesture: Start with 1, then add bits 2 and 8                                    |
|                                                                                |
|Expected escaped bytes: ESC [ ? 1 1 u                                           |
|                                                                                |
|Observed escaped bytes: ESC [ ? 1 1 u                                           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/or-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/or-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/or-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/or-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-pop-default-one"></a>

## ✅ Restoring one saved keyboard setting

A program can restore its last saved keyboard settings. The demo saves setting 1, temporarily uses 8, and restores one saved setting without specifying a count; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring one saved keyboard setting on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-keyboard-protocol/keyboard/pop-default-one--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 36
+--------------------------------------------------------------------------------+
|Restoring one saved keyboard setting                                            |
|                                                                                |
|Gesture: Save 1, activate 8, then pop with no count                             |
|                                                                                |
|Expected escaped bytes: ESC [ ? 1 u                                             |
|                                                                                |
|Observed escaped bytes: ESC [ ? 1 u                                             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/pop-default-one/README.md)

<sub>`kitty-keyboard-protocol/keyboard/pop-default-one` · status verified · tests `kitty-keyboard-protocol/keyboard/pop-default-one#scored` ✅, `kitty-keyboard-protocol/keyboard/pop-default-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-push-default-zero"></a>

## ✅ Saving settings with a temporary empty mask

A program can save the current keyboard settings and temporarily turn all extra features off. The demo saves setting 9, checks that the temporary setting is 0, then restores 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Saving settings with a temporary empty mask on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-keyboard-protocol/keyboard/push-default-zero--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 36
+--------------------------------------------------------------------------------+
|Saving settings with a temporary empty mask                                     |
|                                                                                |
|Gesture: Save 9 with an omitted push value; check 0; pop back to 9              |
|                                                                                |
|Expected escaped bytes: ESC [ ? 9 u                                             |
|                                                                                |
|Observed escaped bytes: ESC [ ? 9 u                                             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/push-default-zero/README.md)

<sub>`kitty-keyboard-protocol/keyboard/push-default-zero` · status verified · tests `kitty-keyboard-protocol/keyboard/push-default-zero#scored` ✅, `kitty-keyboard-protocol/keyboard/push-default-zero#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-query-current-flags"></a>

## ✅ Reading the current keyboard settings

Programs can ask which keyboard features are enabled without changing them. The demo selects setting 9 and asks twice; the final answer should still contain 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Reading the current keyboard settings on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-keyboard-protocol/keyboard/query-current-flags--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 36
+--------------------------------------------------------------------------------+
|Reading the current keyboard settings                                           |
|                                                                                |
|Gesture: Set flags to 9, then ask twice for the current flags                   |
|                                                                                |
|Expected escaped bytes: ESC [ ? 9 u                                             |
|                                                                                |
|Observed escaped bytes: ESC [ ? 9 u                                             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/query-current-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/query-current-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/query-current-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/query-current-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-release-event"></a>

## ✅ Reporting when Escape is released

A program can ask when a key is released, not just when it is pressed. The demo taps Escape; the expected bytes contain a press report followed by a release report whose event number is 3.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting when Escape is released on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-keyboard-protocol/keyboard/release-event--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 58
+--------------------------------------------------------------------------------+
|Reporting when Escape is released                                               |
|                                                                                |
|Gesture: Tap Escape (press then release)                                        |
|                                                                                |
|Expected escaped bytes: ESC [ 2 7 u + ESC [ 2 7 ; 1 : 3 u                       |
|                                                                                |
|Observed escaped bytes: ESC [ 2 7 u + ESC [ 2 7 ; 1 : 3 u                       |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/release-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/release-event` · status verified · tests `kitty-keyboard-protocol/keyboard/release-event#scored` ✅, `kitty-keyboard-protocol/keyboard/release-event#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-repeat-event"></a>

## ✅ Distinguishing a repeated key from its first press

Holding Escape sends a first press, then repeats, then a release. With event types enabled a program can tell them apart. The library cross-check encodes explicit events; it does not measure a physical hold.

**What you should see:** The Gesture line says to hold Escape once. The observed bytes start with ESC \[ 27 u (or an explicit first press), followed by one or more reports ending in :2u and a final :3u. The number of repeats can vary. On the repeat-off control there are none.

![Distinguishing a repeated key from its first press on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-keyboard-protocol/keyboard/repeat-event--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 66
+--------------------------------------------------------------------------------+
|Distinguishing a repeated key from its first press                              |
|                                                                                |
|Gesture: Hold Escape, request one repeat, then release                          |
|                                                                                |
|Expected escaped bytes: ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 3 u               |
|                                                                                |
|Observed escaped bytes: ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 3 u               |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/repeat-event/README.md)

<sub>`kitty-keyboard-protocol/keyboard/repeat-event` · status draft · tests `kitty-keyboard-protocol/keyboard/repeat-event#scored` ✅, `kitty-keyboard-protocol/keyboard/repeat-event#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-replace-flags"></a>

## ✅ Replacing keyboard settings

A program can replace its keyboard settings instead of adding to them. The demo tries several settings, including turning them all off, and finishes with setting 8; the answer should contain 8.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 8 u.

![Replacing keyboard settings on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-keyboard-protocol/keyboard/replace-flags--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 36
+--------------------------------------------------------------------------------+
|Replacing keyboard settings                                                     |
|                                                                                |
|Gesture: Replace 31 with 1, 2, 4, 24, 0, then 8; check each answer              |
|                                                                                |
|Expected escaped bytes: ESC [ ? 8 u                                             |
|                                                                                |
|Observed escaped bytes: ESC [ ? 8 u                                             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/replace-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/replace-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/replace-flags#scored` ✅, `kitty-keyboard-protocol/keyboard/replace-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-stack-underflow"></a>

## ✅ Resetting settings after popping past saved levels

Restoring more saved keyboard settings than exist should turn all extra features off. The demo saves one level, restores two, and tries once more; both final answers should contain 0.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 0 u.

![Resetting settings after popping past saved levels on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-keyboard-protocol/keyboard/stack-underflow--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 36
+--------------------------------------------------------------------------------+
|Resetting settings after popping past saved levels                              |
|                                                                                |
|Gesture: Make one saved level, pop two, then pop the empty stack                |
|                                                                                |
|Expected escaped bytes: ESC [ ? 0 u                                             |
|                                                                                |
|Observed escaped bytes: ESC [ ? 0 u                                             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/stack-underflow/README.md)

<sub>`kitty-keyboard-protocol/keyboard/stack-underflow` · status verified · tests `kitty-keyboard-protocol/keyboard/stack-underflow#scored` ✅, `kitty-keyboard-protocol/keyboard/stack-underflow#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-opaque-rgb-placement"></a>

## – Red, green and blue squares at the labelled positions

Programs can draw pictures at the text cursor. This page puts one solid red, one solid green and one solid blue square below matching labels, using small raw pictures rather than image files.

**What you should see:** In the final rgb-blocks picture, below RED, GREEN and BLUE are opaque red, green and blue squares, each exactly 16 pixels wide and 16 pixels high. Their top-left corners are at row 12, columns 10, 20 and 30 respectively. There should be no picture elsewhere. The line below the squares warns that replies alone do not prove they appeared. The scoring frames contain a light-and-dark freshness strip that is removed from the final picture. The earlier placement-checkpoint capture is preparation evidence; the squares may not have appeared yet.

![Red, green and blue squares at the labelled positions on libghostty-vt, Ghostty's terminal library (no window) (test scored)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-graphics-protocol/graphics/opaque-rgb-placement--scored-placement-checkpoint.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

![Red, green and blue squares at the labelled positions on libghostty-vt, Ghostty's terminal library (no window) (test scored)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-graphics-protocol/graphics/opaque-rgb-placement--scored-rgb-blocks.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test scored)</summary>

```
24 rows x 80 columns; cursor at row 12, column 30
+--------------------------------------------------------------------------------+
|Red, green and blue squares at the labelled positions                           |
|                                                                                |
|Expected: opaque 16x16 pixel squares; no scaling or transparency.               |
|                                                                                |
|Red: row 12 col 10. Green: row 12 col 20. Blue: row 12 col 30.                  |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|         RED       GREEN     BLUE                                               |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

<details><summary>The screen as text (test scored)</summary>

```
24 rows x 80 columns; cursor at row 16, column 69
+--------------------------------------------------------------------------------+
|Red, green and blue squares at the labelled positions                           |
|                                                                                |
|Expected: opaque 16x16 pixel squares; no scaling or transparency.               |
|                                                                                |
|Red: row 12 col 10. Green: row 12 col 20. Blue: row 12 col 30.                  |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|         RED       GREEN     BLUE                                               |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|Replies confirm acceptance only; inspect all three coloured squares.            |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

![Red, green and blue squares at the labelled positions on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-graphics-protocol/graphics/opaque-rgb-placement--demo-placement-checkpoint.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

![Red, green and blue squares at the labelled positions on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-graphics-protocol/graphics/opaque-rgb-placement--demo-rgb-blocks.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 30
+--------------------------------------------------------------------------------+
|Red, green and blue squares at the labelled positions                           |
|                                                                                |
|Expected: opaque 16x16 pixel squares; no scaling or transparency.               |
|                                                                                |
|Red: row 12 col 10. Green: row 12 col 20. Blue: row 12 col 30.                  |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|         RED       GREEN     BLUE                                               |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 16, column 69
+--------------------------------------------------------------------------------+
|Red, green and blue squares at the labelled positions                           |
|                                                                                |
|Expected: opaque 16x16 pixel squares; no scaling or transparency.               |
|                                                                                |
|Red: row 12 col 10. Green: row 12 col 20. Blue: row 12 col 30.                  |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|         RED       GREEN     BLUE                                               |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|Replies confirm acceptance only; inspect all three coloured squares.            |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: This library does not render the terminal display.
- Test *demo*: This library does not render the terminal display.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/opaque-rgb-placement/README.md)

<sub>`kitty-graphics-protocol/graphics/opaque-rgb-placement` · status draft · tests `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored` incomparable, `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo` incomparable</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot placement-checkpoint: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot rgb-blocks: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot rgb-blocks: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot placement-checkpoint: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot rgb-blocks: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot rgb-blocks: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-query-rgb-replies"></a>

## ✅ Trying a tiny picture without keeping it

A program can send one red dot as a trial picture. The terminal should report that it understood the dot without keeping an image. Here replies are explicitly enabled.

**What you should see:** The picture trial is invisible. Expected reply and Observed reply should both identify the trial image and end in OK. The terminal is also asked to identify itself after the trial so a missing graphics reply cannot leave the program waiting indefinitely.

![Trying a tiny picture without keeping it on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-graphics-protocol/graphics/query-rgb-replies--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 50
+--------------------------------------------------------------------------------+
|Trying a tiny picture without keeping it                                        |
|                                                                                |
|Graphics command trial; replies enabled (q=0).                                  |
|                                                                                |
|Expected reply: ESC _ Gi=41101;OK ESC \                                         |
|                                                                                |
|Observed reply: ESC _ G i = 4 1 1 0 1 ; O K ESC \                               |
|                                                                                |
|                                                                                |
|                                                                                |
|         Expected: no picture should appear.                                    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/query-rgb-replies/README.md)

<sub>`kitty-graphics-protocol/graphics/query-rgb-replies` · status verified · tests `kitty-graphics-protocol/graphics/query-rgb-replies#scored` ✅, `kitty-graphics-protocol/graphics/query-rgb-replies#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix"></a>

## 🚫 Rejecting two conflicting picture identifiers

A picture request cannot name both an exact image and an image number. This trial deliberately supplies both and checks the standard error name, not the terminal-specific explanation.

**What you should see:** No picture should be drawn. Expected reply names EINVAL, and Observed reply should begin with the same identifier fields and EINVAL error name. Any explanation after the error name can differ or be absent.

![Rejecting two conflicting picture identifiers on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 28
+--------------------------------------------------------------------------------+
|Rejecting two conflicting picture identifiers                                   |
|                                                                                |
|Graphics command trial; replies enabled (q=0).                                  |
|                                                                                |
|Expected reply: ESC _ Gi=41102,I=42102;EINVAL [optional text] ESC \             |
|                                                                                |
|Observed reply: (no answer)                                                     |
|                                                                                |
|                                                                                |
|                                                                                |
|         Expected: no picture should appear.                                    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *scored*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix/README.md)

<sub>`kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix` · status verified · tests `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#scored` 🚫, `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Note from test `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#scored`: no reply before the sentinel
- Note from test `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-query-does-not-store"></a>

## ✅ A trial picture is not saved for later display

Trying a picture is different from saving it. After a successful trial, this program asks to display that same image; the terminal should say that there is no saved image.

**What you should see:** No picture should be drawn. The trial first receives OK. Expected reply then names ENOENT for the attempted display, and Observed reply should start with that same image, placement and error name.

![A trial picture is not saved for later display on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-graphics-protocol/graphics/query-does-not-store--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 8, column 31
+--------------------------------------------------------------------------------+
|A trial picture is not saved for later display                                  |
|                                                                                |
|Graphics command trial; replies enabled (q=0).                                  |
|                                                                                |
|Expected reply: ESC _ Gi=41103,p=43103;ENOENT:... ESC \                         |
|                                                                                |
|Observed reply: ESC _ G i = 4 1 1 0 3 , p = 4 3 1 0 3 ; E N O E N T : SP i m a g|
| e SP n o t SP f o u n d ESC \                                                  |
|                                                                                |
|                                                                                |
|         Expected: no picture should appear.                                    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/query-does-not-store/README.md)

<sub>`kitty-graphics-protocol/graphics/query-does-not-store` · status verified · tests `kitty-graphics-protocol/graphics/query-does-not-store#scored` ✅, `kitty-graphics-protocol/graphics/query-does-not-store#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-transmission-acknowledged"></a>

## ✅ Saving a picture without asking to show it

Programs can upload a small picture now and display it later. This trial sends a two-by-two red picture using the save-only action and asks for an acknowledgement.

**What you should see:** Only the text labels should be visible; this is a save-only request, not a display request. Expected reply and Observed reply should identify the saved image and end in OK. This reply check does not prove that a picture can be drawn.

![Saving a picture without asking to show it on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-graphics-protocol/graphics/transmission-acknowledged--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 50
+--------------------------------------------------------------------------------+
|Saving a picture without asking to show it                                      |
|                                                                                |
|Graphics command trial; replies enabled (q=0).                                  |
|                                                                                |
|Expected reply: ESC _ Gi=41104;OK ESC \                                         |
|                                                                                |
|Observed reply: ESC _ G i = 4 1 1 0 4 ; O K ESC \                               |
|                                                                                |
|                                                                                |
|                                                                                |
|         Expected: no picture should appear.                                    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/transmission-acknowledged/README.md)

<sub>`kitty-graphics-protocol/graphics/transmission-acknowledged` · status verified · tests `kitty-graphics-protocol/graphics/transmission-acknowledged#scored` ✅, `kitty-graphics-protocol/graphics/transmission-acknowledged#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-placement-acknowledged"></a>

## ✅ Acknowledging a request to show a saved red square

After saving a two-by-two red picture, the program asks to put it at a labelled location. The reply should name both the picture and this particular placement.

**What you should see:** A tiny red square should sit at row 12, column 10, immediately below the location label. Expected reply and Observed reply should end in OK and name the same image and placement. The scored claim here is the reply, not the square appearance.

![Acknowledging a request to show a saved red square on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-graphics-protocol/graphics/placement-acknowledged--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 66
+--------------------------------------------------------------------------------+
|Acknowledging a request to show a saved red square                              |
|                                                                                |
|Graphics command trial; replies enabled (q=0).                                  |
|                                                                                |
|Expected reply: ESC _ Gi=41105,p=43105;OK ESC \                                 |
|                                                                                |
|Observed reply: ESC _ G i = 4 1 1 0 5 , p = 4 3 1 0 5 ; O K ESC \               |
|                                                                                |
|                                                                                |
|                                                                                |
|         Expected square: row 12, column 10                                     |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/placement-acknowledged/README.md)

<sub>`kitty-graphics-protocol/graphics/placement-acknowledged` · status verified · tests `kitty-graphics-protocol/graphics/placement-acknowledged#scored` ✅, `kitty-graphics-protocol/graphics/placement-acknowledged#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-missing-image-enoent"></a>

## ✅ Asking for a picture that was never saved

An application may accidentally request an image the terminal does not have. The terminal should report a missing image rather than pretend the display request succeeded.

**What you should see:** No picture should be drawn. Expected reply names ENOENT for the requested picture and placement, and Observed reply should begin with those same identifiers and error name. The explanation after the colon is not prescribed.

![Asking for a picture that was never saved on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-graphics-protocol/graphics/missing-image-enoent--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 8, column 31
+--------------------------------------------------------------------------------+
|Asking for a picture that was never saved                                       |
|                                                                                |
|Graphics command trial; replies enabled (q=0).                                  |
|                                                                                |
|Expected reply: ESC _ Gi=41106,p=43106;ENOENT:... ESC \                         |
|                                                                                |
|Observed reply: ESC _ G i = 4 1 1 0 6 , p = 4 3 1 0 6 ; E N O E N T : SP i m a g|
| e SP n o t SP f o u n d ESC \                                                  |
|                                                                                |
|                                                                                |
|         Expected: no picture should appear.                                    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/missing-image-enoent/README.md)

<sub>`kitty-graphics-protocol/graphics/missing-image-enoent` · status verified · tests `kitty-graphics-protocol/graphics/missing-image-enoent#scored` ✅, `kitty-graphics-protocol/graphics/missing-image-enoent#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-delete-frees-image"></a>

## ✅ Removing a saved picture so it cannot be shown again

The program saves a red picture, then deletes its stored data, not just a visible placement. A later attempt to show it should report that the picture is missing.

**What you should see:** No picture should remain or appear. The upload first receives OK. After deletion, Expected reply names ENOENT for the display attempt, and Observed reply should begin with the same identifiers and error name.

![Removing a saved picture so it cannot be shown again on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203015Z-675e/run.lisp.evidence/kitty-graphics-protocol/graphics/delete-frees-image--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 8, column 31
+--------------------------------------------------------------------------------+
|Removing a saved picture so it cannot be shown again                            |
|                                                                                |
|Graphics command trial; replies enabled (q=0).                                  |
|                                                                                |
|Expected reply: ESC _ Gi=41107,p=43107;ENOENT:... ESC \                         |
|                                                                                |
|Observed reply: ESC _ G i = 4 1 1 0 7 , p = 4 3 1 0 7 ; E N O E N T : SP i m a g|
| e SP n o t SP f o u n d ESC \                                                  |
|                                                                                |
|                                                                                |
|         Expected: no picture should appear.                                    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/delete-frees-image/README.md)

<sub>`kitty-graphics-protocol/graphics/delete-frees-image` · status verified · tests `kitty-graphics-protocol/graphics/delete-frees-image#scored` ✅, `kitty-graphics-protocol/graphics/delete-frees-image#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203015Z-675e`, reference run, recorded 2026-11-20T20:30:15Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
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
| kitty | 89.7% (26/29) | 96.7% (29/30) | 30 | 26 | 2 | 0 | 1 | 1 | 0 | 0 |
| kitty (own) | — (0/2, n<10) | 100% (2/2) | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | 100% (20/20) | 100% (20/20) | 20 | 20 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty-graphics-protocol (own) | — (6/7, n<10) | 87.5% (7/8) | 8 | 6 | 0 | 0 | 1 | 1 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty | 89.3% (25/28) | 100% (28/28) | 28 | 25 | 2 | 0 | 1 | 0 | 0 | 0 |
| kitty (own) | — (0/2, n<10) | 100% (2/2) | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | 100% (19/19) | 100% (19/19) | 19 | 19 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty-graphics-protocol (own) | — (6/7, n<10) | 100% (7/7) | 7 | 6 | 0 | 0 | 1 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-11-20T203015Z-675e`: reference run · no level limit · 30 behaviours
- device attributes (DA1): `?62;22c`
- secondary device attributes (DA2): `>1;0;0c`
- version (XTVERSION): `libghostty`
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- ttest reads the screen contents straight from the terminal library, so screen-content checks need no report from the terminal.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.

</details>
