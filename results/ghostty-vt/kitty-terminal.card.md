# How libghostty-vt, Ghostty's terminal library (no window) did against kitty, the terminal

The terminal-emulation library from the Ghostty project, driven directly by ttest with no window and no tty. It is not the Ghostty application, so these results say nothing about Ghostty itself. Its pictures are drawn by ttest from the library's screen contents, not screenshots.

The newest results counted 32 behaviours: 28 pass, 2 fail, 1 unsupported, 1 unobservable. 17 more were measured only in part and are not counted. Of the unobservable ones: 1 cannot be checked here.

<sub>Verification of the rules themselves: 33 verified; 16 draft.</sub>

<sub>ttest scorecard · terminal `ghostty-vt` 0.1.0-unstable-2026-08-06 · standard `kitty-terminal`</sub>

This card covers 32 of the 49 behaviours in [kitty, the terminal](../../library/made-of.md#kitty-terminal). 17 more were measured only in part and are not counted.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Turning off bold without turning off faint](#kitty-sgr-sgr-221-resets-only-bold) | Bold makes text heavier and faint makes it dimmer. |
| ❌ fail | [Turning off faint without turning off bold](#kitty-sgr-sgr-222-resets-only-faint) | Bold makes text heavier and faint makes it dimmer. |
| ✅ pass | [Reporting a letter as a key rather than text](#kitty-keyboard-protocol-keyboard-all-keys-as-escape) | Instead of receiving a typed letter, a program can ask to receive the identity of the key. |
| ✅ pass | [Including a shifted shortcut identity](#kitty-keyboard-protocol-keyboard-alternate-key-identity) | A shortcut can have both an ordinary and a shifted identity. |
| ✅ pass | [Including the typed letter inside a key report](#kitty-keyboard-protocol-keyboard-associated-text) | A program can ask for both the key identity and the letter it would type in one report. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [A shortcut can report its US key position](#kitty-keyboard-protocol-keyboard-base-layout-alternate-key) | Changing the active layout changes which letter the key produces.<br>*The two runs did not measure every required step for this rule.* |
| ✅ pass | [Turning off selected keyboard settings](#kitty-keyboard-protocol-keyboard-clear-selected-flags) | A program can turn off selected keyboard features without disturbing the others. |
| ✅ pass | [Does the terminal answer the keyboard question first?](#kitty-keyboard-protocol-keyboard-detect-before-da1) | Two questions go out together. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Distinguishing shortcuts from typed text](#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords) | Disambiguation gives shortcuts and Escape explicit reports, so programs can distinguish them from characters with the same legacy bytes. |
| ✅ pass | [Telling Control-I apart from Tab](#kitty-keyboard-protocol-keyboard-disambiguated-control-i) | Control-I and Tab usually send the same character. |
| ✅ pass | [Telling Escape apart from the start of a command](#kitty-keyboard-protocol-keyboard-disambiguated-escape) | An Escape key can otherwise look like the beginning of a terminal command. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [When Enter, Tab and Backspace report releases](#kitty-keyboard-protocol-keyboard-editing-key-release-gated) | Turning on event reporting alone does not make the editing keys report releases.<br>*The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.* |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Codes for keys that do not type text](#kitty-keyboard-protocol-keyboard-functional-key-codes) | With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key. |
| ✅ pass | [Keeping function-key endings distinct](#kitty-keyboard-protocol-keyboard-functional-key-table) | Not every key report ends in the letter u. |
| ✅ pass | [Keeping main and alternate screen settings separate](#kitty-keyboard-protocol-keyboard-independent-screen-stacks) | A full-screen program has its own saved keyboard settings, separate from the normal screen. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [The number pad can report its own keys](#kitty-keyboard-protocol-keyboard-keypad-distinct-identity) | The same number-pad key can type a number or act as navigation. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Traditional Enter, Escape and Tab bytes](#kitty-keyboard-protocol-keyboard-legacy-c0-keys) | Enter, Escape, Backspace, Tab and Space can send a single byte rather than a named key report. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Which bytes Control shortcuts send](#kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map) | Control changes selected letters, punctuation and digits into control bytes. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Arrow keys in application mode](#kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode) | Application cursor mode changes the bytes of plain arrow, Home and End keys, but not their modified forms.<br>*The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.* |
| ✅ pass | [Keeping Enter usable with disambiguation](#kitty-keyboard-protocol-keyboard-legacy-enter-exception) | Making ambiguous shortcuts distinct should still let Enter submit a command. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Arrow keys in normal mode](#kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys) | Without enhanced key reporting, the arrow, Home and End keys send cursor commands.<br>*The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.* |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Traditional editing-key reports](#kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys) | Insert, Delete, Page Up, Page Down and Menu identify themselves with a number and a tilde.<br>*The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.* |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Traditional function-key reports](#kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12) | The twelve function keys send short legacy reports.<br>*The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.* |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Typing with the keypad in legacy mode](#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence) | In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row.<br>*The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.* |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Traditional shortcuts on printable keys](#kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix) | A modifier can turn a letter, digit or punctuation key into its shifted character, add an escape prefix, or send a control byte. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Caps Lock and Num Lock in key reports](#kitty-keyboard-protocol-keyboard-lock-modifier-bits) | An escape-code report can name the active locks.<br>*The two runs did not measure every required step for this rule.* |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [When a modifier reports itself](#kitty-keyboard-protocol-keyboard-modifier-as-key) | Tapping a modifier is normally silent. |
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
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [How Shift changes a shortcut report](#kitty-keyboard-protocol-keyboard-shifted-alternate-key) | Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I.<br>*The two runs did not measure every required step for this rule.* |
| ✅ pass | [Which keyboard settings survive when the history fills up?](#kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest) | Think of eight spaces for saved settings. |
| ✅ pass | [Resetting settings after popping past saved levels](#kitty-keyboard-protocol-keyboard-stack-underflow) | Restoring more saved keyboard settings than exist should turn all extra features off. |
| ❌ fail<sub> · not counted: the runs did not measure every required step</sub> | [Separate bits for Super, Hyper and Meta](#kitty-keyboard-protocol-keyboard-super-hyper-meta-mask) | Super, Hyper and Meta each have their own modifier bit. |
| – cannot be checked here | [Red, green and blue squares on an otherwise blank screen](#kitty-graphics-protocol-graphics-opaque-rgb-placement) | Programs can draw pictures at the text cursor.<br>*This library does not render the terminal display.* |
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

![Turning off bold without turning off faint on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/ea/eae9e7b5ef9ce6568a1496e3bb9faee4fbb6dc913e95c0aa6fa6deb735ef7180.svg)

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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Note from test `kitty/sgr/sgr-221-resets-only-bold#scored`: Readback: setting report (DECRQSS)
- Note from test `kitty/sgr/sgr-221-resets-only-bold#demo`: Readback: setting report (DECRQSS)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-sgr-sgr-222-resets-only-faint"></a>

## ❌ Turning off faint without turning off bold

Bold makes text heavier and faint makes it dimmer. A program can combine the two. This kitty extension lets it remove just faint while keeping bold, instead of removing both styles together.

**What you should see:** Row 5 shows a directly selected BOLD sample. Row 7 shows the same word after both styles were selected and only faint was removed. Both samples should look alike: heavy but not dim. Row 9 is a plain sample for comparison. The small coded reply near the bottom reports style state; it is not proof of the pixels.

![Turning off faint without turning off bold on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/de/dec710d25407c3f2ff9cc0d5abe870e88af04b2c100ac7e104281f9525319280.svg)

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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Note from test `kitty/sgr/sgr-222-resets-only-faint#scored`: Readback: setting report (DECRQSS)
- Note from test `kitty/sgr/sgr-222-resets-only-faint#demo`: Readback: setting report (DECRQSS)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-all-keys-as-escape"></a>

## ✅ Reporting a letter as a key rather than text

Instead of receiving a typed letter, a program can ask to receive the identity of the key. The demo taps the A key without Shift; the expected report contains 97, the number for lowercase a.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting a letter as a key rather than text on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/64/64358b03f6d45d79e8aefb9d9f36be95c79bc38178b5e65033ed88213f2e3d37.svg)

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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-alternate-key-identity"></a>

## ✅ Including a shifted shortcut identity

A shortcut can have both an ordinary and a shifted identity. The demo taps Control-Shift-I using the US keyboard layout; the report keeps lowercase i as 105 and may also include uppercase I as 73.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The shifted identity may be absent; a redundant US base identity is also accepted.

![Including a shifted shortcut identity on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/f7/f75477a7be6f2dc1daeb4b135ae547ffa92b03f9951e9206b1f8028350513633.svg)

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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-associated-text"></a>

## ✅ Including the typed letter inside a key report

A program can ask for both the key identity and the letter it would type in one report. The demo taps A without Shift; the expected report contains 97 twice, for the key and for lowercase a.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The observed report may spell out the default modifier as 1 between the two semicolons. ESC means the escape byte, and 0x0D means carriage return.

![Including the typed letter inside a key report on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/d8/d8ff70d4121b742adf92b22cc4c7e048e36bde504b3087efb7854e834cf6e1c2.svg)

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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-base-layout-alternate-key"></a>

## ❔ A shortcut can report its US key position

Changing the active layout changes which letter the key produces. The demo holds Ctrl and taps the US Y position while German is active. The report gives both letters, even though Shift is not held.

**What you should see:** The first byte line shows Kitty's expected report: 122 names lowercase Z and 121 names lowercase Y. The empty slot between the two colons means there is no shifted letter. The second line shows what the terminal actually sent. ESC names the escape byte.

![A shortcut can report its US key position on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/ed/ed70bc6ab3b25fffc111b88098c1a7b9587ac2ec88bfb385aff35c7bce0a957d.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 44
+--------------------------------------------------------------------------------+
|A shortcut can report its US key position                                       |
|                                                                                |
|Gesture: Ctrl and the US Y position, with German active                         |
|                                                                                |
|Kitty reference bytes: ESC [ 1 2 2 : : 1 2 1 ; 5 u                              |
|                                                                                |
|Captured bytes: ESC [ 1 2 2 : : 1 2 1 ; 5 u                                     |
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

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 1. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/base-layout-alternate-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/base-layout-alternate-key` · status verified · tests `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#y` ✅, `kitty-keyboard-protocol/keyboard/base-layout-alternate-key#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-clear-selected-flags"></a>

## ✅ Turning off selected keyboard settings

A program can turn off selected keyboard features without disturbing the others. The demo enables all five features, then removes features 1 and 2; the remaining settings add up to 28.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 2 8 u.

![Turning off selected keyboard settings on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/84/843416ec08e7d7f258078f35aa055273e80e5d9280aa94e57840170382174f82.svg)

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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-detect-before-da1"></a>

## ✅ Does the terminal answer the keyboard question first?

Two questions go out together. A terminal that understands the keyboard question should answer it before giving its identity. An identity alone means no keyboard answer was seen within the window.

**What you should see:** The demo shows the two questions in words and the actual reply bytes. Look for a number followed by u before the identity ending in c. Zero is a valid answer.

![Does the terminal answer the keyboard question first? on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/d0/d0dc8a0b10566f92f58baa889c5cbb4baca4271e6a72d1e82508aaf56663a803.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 5, column 47
+--------------------------------------------------------------------------------+
|Keyboard flags first, device identity second                                    |
|                                                                                |
|Expected: flags ending in u, identity ending in c; then 100 ms quiet            |
|                                                                                |
|Reply bytes: ESC [ ? 0 u + ESC [ ? 6 2 ; 2 2 c                                  |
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
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/detect-before-da1/README.md)

<sub>`kitty-keyboard-protocol/keyboard/detect-before-da1` · status draft · tests `kitty-keyboard-protocol/keyboard/detect-before-da1#scored` ✅, `kitty-keyboard-protocol/keyboard/detect-before-da1#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords"></a>

## ❌ Distinguishing shortcuts from typed text

Disambiguation gives shortcuts and Escape explicit reports, so programs can distinguish them from characters with the same legacy bytes. Plain text and the default Enter, Tab and Backspace bytes stay unchanged. The demo uses one key tap: Tap Control+Space with disambiguation.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Distinguishing shortcuts from typed text on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/67/6752e42a6af453f7979e0bb94765f2fb6e398714fad6b61eb55ba72d14a745a5.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 32
+--------------------------------------------------------------------------------+
|Distinguishing shortcuts from typed text                                        |
|                                                                                |
|Gesture: Tap Control+Space with disambiguation                                  |
|                                                                                |
|Kitty reference bytes: ESC [ 3 2 ; 5 u                                          |
|                                                                                |
|Captured bytes: ESC [ 3 2 ; 5 u                                                 |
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

**What went wrong**

- Test *i*: expected the terminal to send `0x09`; it sent `ESC [ 1 0 5 ; 5 u`
- Test *semicolon*: expected the terminal to send `;`; it sent `ESC [ 5 9 ; 5 u`

**Why this could not be scored**

- Test *backspace*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 8. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords/README.md)

<sub>`kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords` · status verified · tests `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#escape` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#i` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#semicolon` ❌, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#digit-3` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#space` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#enter` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#tab` ✅, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#backspace` ❔, `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Note from test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#backspace`: No pinned terminfo bytes for this key chord
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#i`: expected `(:INPUT (:BYTES 9))`; input bytes `ESC [ 1 0 5 ; 5 u (fail) [hex: 1B 5B 31 30 35 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords#semicolon`: expected `(:INPUT (:BYTES 59))`; input bytes `ESC [ 5 9 ; 5 u (fail) [hex: 1B 5B 35 39 3B 35 75] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-control-i"></a>

## ✅ Telling Control-I apart from Tab

Control-I and Tab usually send the same character. The demo asks to tell them apart, then taps Control-I; the report should identify lowercase i as 105 and Control as 5.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Control-I apart from Tab on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/39/396f20acd9c555aeabecb6b62e8c0603e10aa3cc99b15d3db8c24854727f8f7d.svg)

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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-disambiguated-escape"></a>

## ✅ Telling Escape apart from the start of a command

An Escape key can otherwise look like the beginning of a terminal command. The demo requests an unmistakable key report and taps Escape; the report should contain 27 instead of sending a lone escape byte.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Telling Escape apart from the start of a command on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/14/145e6fa509819d61ee44be6a0a98876f31c201f66faf697b48c092815d4bb2ca.svg)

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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-editing-key-release-gated"></a>

## ❔ When Enter, Tab and Backspace report releases

Turning on event reporting alone does not make the editing keys report releases. They need both escape-code reporting for all keys and event reporting to send the extra release bytes. The demo uses one key tap: Tap and release Enter with both options on.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![When Enter, Tab and Backspace report releases on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/42/4234ddabc7f56d54feea5b7e130c36d4e4f791bcdcb0d5039918b4414da4dd70.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 50
+--------------------------------------------------------------------------------+
|When Enter, Tab and Backspace report releases                                   |
|                                                                                |
|Gesture: Tap and release Enter with both options on                             |
|                                                                                |
|Kitty reference bytes: ESC [ 1 3 u ESC [ 1 3 ; 1 : 3 u                          |
|                                                                                |
|Captured bytes: ESC [ 1 3 u + ESC [ 1 3 ; 1 : 3 u                               |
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

**Why this could not be scored**

- Test *backspace*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 3. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/editing-key-release-gated/README.md)

<sub>`kitty-keyboard-protocol/keyboard/editing-key-release-gated` · status verified · tests `kitty-keyboard-protocol/keyboard/editing-key-release-gated#enter` ✅, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#tab` ✅, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#backspace` ❔, `kitty-keyboard-protocol/keyboard/editing-key-release-gated#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Note from test `kitty-keyboard-protocol/keyboard/editing-key-release-gated#backspace`: No pinned terminfo bytes for this key chord
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-functional-key-codes"></a>

## ❌ Codes for keys that do not type text

With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key. The demo uses one key tap: Tap and release F6.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

![Codes for keys that do not type text on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/5c/5cc253bb246bd49d3ad4d14eeecc03b7ef835d043cb91ead1ef908b0e4dbe44a.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 28
+--------------------------------------------------------------------------------+
|Codes for keys that do not type text                                            |
|                                                                                |
|Gesture: Tap and release F6                                                     |
|                                                                                |
|Kitty reference bytes: ESC [ 1 7 ~                                              |
|                                                                                |
|Captured bytes: ESC [ 1 7 ~                                                     |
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

**What went wrong**

- Test *menu*: expected the terminal to send `ESC [ 5 7 3 6 3 u`; it sent nothing
- Test *media-play-pause*: expected the terminal to send `ESC [ 5 7 4 3 0 u`; it sent nothing
- Test *media-stop*: expected the terminal to send `ESC [ 5 7 4 3 2 u`; it sent nothing
- Test *media-track-next*: expected the terminal to send `ESC [ 5 7 4 3 5 u`; it sent nothing
- Test *media-track-previous*: expected the terminal to send `ESC [ 5 7 4 3 6 u`; it sent nothing
- Test *lower-volume*: expected the terminal to send `ESC [ 5 7 4 3 8 u`; it sent nothing
- Test *raise-volume*: expected the terminal to send `ESC [ 5 7 4 3 9 u`; it sent nothing
- Test *mute-volume*: expected the terminal to send `ESC [ 5 7 4 4 0 u`; it sent nothing

**Why this could not be scored**

- Test *backspace*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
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
- Test *media-reverse*: this could not be checked
- Test *media-fast-forward*: this could not be checked
- Test *media-rewind*: this could not be checked
- Test *media-record*: this could not be checked

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 65. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-codes/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-codes` · status draft · tests `kitty-keyboard-protocol/keyboard/functional-key-codes#escape` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#enter` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#tab` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#backspace` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#insert` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#delete` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#page-up` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#page-down` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#up` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#down` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#right` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#left` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#home` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#end` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#print-screen` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#pause` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#menu` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#f1` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f2` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f3` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f4` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f5` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f6` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f7` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f8` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f9` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f10` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f11` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f12` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f13` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f14` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f15` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f16` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f17` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f18` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f19` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f20` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f21` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f22` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f23` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f24` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f25` ✅, `kitty-keyboard-protocol/keyboard/functional-key-codes#f26` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f27` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f28` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f29` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f30` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f31` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f32` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f33` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f34` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#f35` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-pause` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play-pause` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-reverse` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-stop` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-fast-forward` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-rewind` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-next` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-previous` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-record` ❔, `kitty-keyboard-protocol/keyboard/functional-key-codes#lower-volume` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#raise-volume` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#mute-volume` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#backspace`: No pinned terminfo bytes for this key chord
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f26`: No GhosttyKey for f26 in the pinned libghostty-vt header (22d13172)
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f27`: No GhosttyKey for f27 in the pinned libghostty-vt header (22d13172)
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f28`: No GhosttyKey for f28 in the pinned libghostty-vt header (22d13172)
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f29`: No GhosttyKey for f29 in the pinned libghostty-vt header (22d13172)
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f30`: No GhosttyKey for f30 in the pinned libghostty-vt header (22d13172)
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f31`: No GhosttyKey for f31 in the pinned libghostty-vt header (22d13172)
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f32`: No GhosttyKey for f32 in the pinned libghostty-vt header (22d13172)
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f33`: No GhosttyKey for f33 in the pinned libghostty-vt header (22d13172)
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f34`: No GhosttyKey for f34 in the pinned libghostty-vt header (22d13172)
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#f35`: No GhosttyKey for f35 in the pinned libghostty-vt header (22d13172)
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play`: No GhosttyKey for media-play in the pinned libghostty-vt header (22d13172)
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-pause`: No GhosttyKey for media-pause in the pinned libghostty-vt header (22d13172)
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-reverse`: No GhosttyKey for media-reverse in the pinned libghostty-vt header (22d13172)
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-fast-forward`: No GhosttyKey for media-fast-forward in the pinned libghostty-vt header (22d13172)
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-rewind`: No GhosttyKey for media-rewind in the pinned libghostty-vt header (22d13172)
- Note from test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-record`: No GhosttyKey for media-record in the pinned libghostty-vt header (22d13172)
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#menu`: expected `(:INPUT (:BYTES 27 91 53 55 51 54 51 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play-pause`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 48 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-stop`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 50 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-next`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 53 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-previous`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 54 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#lower-volume`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 56 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#raise-volume`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 57 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#mute-volume`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 48 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-functional-key-table"></a>

## ✅ Keeping function-key endings distinct

Not every key report ends in the letter u. The demo taps F3 with unambiguous reporting enabled; its report should contain 13 and end with a tilde.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Keeping function-key endings distinct on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/d5/d5f658767a97f58de7fa43fad2bce222b4396424a1bda75d45cde5f3703f9a02.svg)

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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-independent-screen-stacks"></a>

## ✅ Keeping main and alternate screen settings separate

A full-screen program has its own saved keyboard settings, separate from the normal screen. The demo temporarily switches screens and changes both settings, then returns and restores the normal screen setting to 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Keeping main and alternate screen settings separate on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/25/25bbf0d5b9e0c6f090fde05f40a7d7f114dc11cba3de0ac513f91d66f84fe073.svg)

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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-keypad-distinct-identity"></a>

## ❌ The number pad can report its own keys

The same number-pad key can type a number or act as navigation. Reporting every key as an escape code keeps the keypad identity distinct at either Num Lock setting. The demo shows one gesture: Tap keypad 1 with Num Lock off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![The number pad can report its own keys on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/14/149dcec9ca0680dbbe57cfc3ad8bf615193b4c7c482f5341f1b4f397c5c9760e.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 41
+--------------------------------------------------------------------------------+
|The number pad can report its own keys                                          |
|                                                                                |
|Gesture: Tap keypad 1 with Num Lock off                                         |
|                                                                                |
|Kitty reference bytes: ESC [ 5 7 4 2 4 u                                        |
|                                                                                |
|Captured bytes: ESC [ 5 7 4 0 0 u (fail)                                        |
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

**What went wrong**

- Test *kp-0*: expected the terminal to send `ESC [ 5 7 4 2 5 u`; it sent `0`
- Test *kp-1*: expected the terminal to send `ESC [ 5 7 4 2 4 u`; it sent `1`
- Test *kp-2*: expected the terminal to send `ESC [ 5 7 4 2 0 u`; it sent `2`
- Test *kp-3*: expected the terminal to send `ESC [ 5 7 4 2 2 u`; it sent `3`
- Test *kp-4*: expected the terminal to send `ESC [ 5 7 4 1 7 u`; it sent `4`
- Test *kp-5*: expected the terminal to send `ESC [ E` or `ESC [ 5 7 4 2 7 ~`; it sent `5`
- Test *kp-6*: expected the terminal to send `ESC [ 5 7 4 1 8 u`; it sent `6`
- Test *kp-7*: expected the terminal to send `ESC [ 5 7 4 2 3 u`; it sent `7`
- Test *kp-8*: expected the terminal to send `ESC [ 5 7 4 1 9 u`; it sent `8`
- Test *kp-9*: expected the terminal to send `ESC [ 5 7 4 2 1 u`; it sent `9`
- Test *kp-decimal*: expected the terminal to send `ESC [ 5 7 4 2 6 u`; it sent `.`
- Test *demo*: expected the terminal to send `ESC [ 5 7 4 2 4 u`; it sent `ESC [ 5 7 4 0 0 u`

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 18. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/keypad-distinct-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/keypad-distinct-identity` · status draft · tests `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-0` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-1` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-2` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-3` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-4` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-5` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-6` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-7` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-8` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-9` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-decimal` ❌, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-divide` ✅, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-multiply` ✅, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-subtract` ✅, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-add` ✅, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-enter` ✅, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-equal` ✅, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-separator` ✅, `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-0`: An earlier tap had no pinned terminfo bytes. A later tap failed its own byte check.
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-1`: An earlier tap had no pinned terminfo bytes. A later tap failed its own byte check.
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-2`: An earlier tap had no pinned terminfo bytes. A later tap failed its own byte check.
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-3`: An earlier tap had no pinned terminfo bytes. A later tap failed its own byte check.
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-4`: An earlier tap had no pinned terminfo bytes. A later tap failed its own byte check.
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-5`: An earlier tap had no pinned terminfo bytes. A later tap failed its own byte check.
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-6`: An earlier tap had no pinned terminfo bytes. A later tap failed its own byte check.
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-7`: An earlier tap had no pinned terminfo bytes. A later tap failed its own byte check.
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-8`: An earlier tap had no pinned terminfo bytes. A later tap failed its own byte check.
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-9`: An earlier tap had no pinned terminfo bytes. A later tap failed its own byte check.
- Note from test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-decimal`: An earlier tap had no pinned terminfo bytes. A later tap failed its own byte check.
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-0`: expected `(:INPUT (:BYTES 27 91 53 55 52 50 53 117))`; input bytes `0 (fail) [hex: 30] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-1`: expected `(:INPUT (:BYTES 27 91 53 55 52 50 52 117))`; input bytes `1 (fail) [hex: 31] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-2`: expected `(:INPUT (:BYTES 27 91 53 55 52 50 48 117))`; input bytes `2 (fail) [hex: 32] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-3`: expected `(:INPUT (:BYTES 27 91 53 55 52 50 50 117))`; input bytes `3 (fail) [hex: 33] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-4`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 55 117))`; input bytes `4 (fail) [hex: 34] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-5`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 69) (:BYTES 27 91 53 55 52 50 55 126)))`; input bytes `5 (fail) [hex: 35] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-6`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 56 117))`; input bytes `6 (fail) [hex: 36] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-7`: expected `(:INPUT (:BYTES 27 91 53 55 52 50 51 117))`; input bytes `7 (fail) [hex: 37] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-8`: expected `(:INPUT (:BYTES 27 91 53 55 52 49 57 117))`; input bytes `8 (fail) [hex: 38] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-9`: expected `(:INPUT (:BYTES 27 91 53 55 52 50 49 117))`; input bytes `9 (fail) [hex: 39] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-decimal`: expected `(:INPUT (:BYTES 27 91 53 55 52 50 54 117))`; input bytes `. (fail) [hex: 2E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#demo`: expected `(:INPUT (:BYTES 27 91 53 55 52 50 52 117))`; input bytes `ESC [ 5 7 4 0 0 u (fail) [hex: 1B 5B 35 37 34 30 30 75] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-c0-keys"></a>

## ❌ Traditional Enter, Escape and Tab bytes

Enter, Escape, Backspace, Tab and Space can send a single byte rather than a named key report. The modifier combinations have their own legacy meanings. The demo uses one key tap: Tap Shift+Tab.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional Enter, Escape and Tab bytes on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/78/78aac35e63303cb40bbfeeaa3f546145de41c7e88d7ef6fafd436eb13a9e5d07.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 24
+--------------------------------------------------------------------------------+
|Traditional Enter, Escape and Tab bytes                                         |
|                                                                                |
|Gesture: Tap Shift+Tab                                                          |
|                                                                                |
|Kitty reference bytes: ESC [ Z                                                  |
|                                                                                |
|Captured bytes: ESC [ Z                                                         |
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

**What went wrong**

- Test *enter*: expected the terminal to send `0x0D`; it sent `ESC [ 2 7 ; 5 ; 1 3 ~`
- Test *escape*: expected the terminal to send `ESC`; it sent `ESC [ 2 7 ; 5 ; 2 7 ~`
- Test *tab*: expected the terminal to send `0x09`; it sent `ESC [ 2 7 ; 5 ; 9 ~`

**Why this could not be scored**

- Test *backspace*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 5. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-c0-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-c0-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-c0-keys#enter` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#escape` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#backspace` ❔, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#tab` ❌, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#space` ✅, `kitty-keyboard-protocol/keyboard/legacy-c0-keys#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#backspace`: No pinned terminfo bytes for this key chord
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#enter`: expected `(:INPUT (:BYTES 13))`; input bytes `ESC [ 2 7 ; 5 ; 1 3 ~ (fail) [hex: 1B 5B 32 37 3B 35 3B 31 33 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#escape`: expected `(:INPUT (:BYTES 27))`; input bytes `ESC [ 2 7 ; 5 ; 2 7 ~ (fail) [hex: 1B 5B 32 37 3B 35 3B 32 37 7E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-c0-keys#tab`: expected `(:INPUT (:BYTES 9))`; input bytes `ESC [ 2 7 ; 5 ; 9 ~ (fail) [hex: 1B 5B 32 37 3B 35 3B 39 7E] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map"></a>

## ❌ Which bytes Control shortcuts send

Control changes selected letters, punctuation and digits into control bytes. Some digits retain their printable byte. The demo uses one key tap: Tap Control+I.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Which bytes Control shortcuts send on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/1f/1f7b9d336774d4973a62d6ab9c36ad4d00e813875bcb798fbe8232c3ac1ec233.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 41
+--------------------------------------------------------------------------------+
|Which bytes Control shortcuts send                                              |
|                                                                                |
|Gesture: Tap Control+I                                                          |
|                                                                                |
|Kitty reference bytes: 0x09                                                     |
|                                                                                |
|Captured bytes: ESC [ 1 0 5 ; 5 u (fail)                                        |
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

**What went wrong**

- Test *bracket-left*: expected the terminal to send `ESC`; it sent `ESC [ 9 1 ; 5 u`
- Test *question-mark*: expected the terminal to send `ESC [ 4 7 ; 6 u`; it sent `0x7F`
- Test *at-sign*: expected the terminal to send `ESC [ 5 0 ; 6 u`; it sent `ESC [ 6 4 ; 5 u`
- Test *caret*: expected the terminal to send `ESC [ 5 4 ; 6 u`; it sent `0x1E`
- Test *underscore*: expected the terminal to send `ESC [ 4 5 ; 6 u`; it sent `0x1F`
- Test *tilde*: expected the terminal to send `ESC [ 9 6 ; 6 u`; it sent `0x1E`
- Test *i*: expected the terminal to send `0x09`; it sent `ESC [ 1 0 5 ; 5 u`
- Test *m*: expected the terminal to send `0x0D`; it sent `ESC [ 1 0 9 ; 5 u`
- Test *demo*: expected the terminal to send `0x09`; it sent `ESC [ 1 0 5 ; 5 u`

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 46. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#slash` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-0` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-1` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-2` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-3` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-4` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-5` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-6` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-7` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-8` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-9` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#bracket-left` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#backslash` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#bracket-right` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#question-mark` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#at-sign` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#caret` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#underscore` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#tilde` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#a` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#b` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#c` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#d` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#e` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#f` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#g` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#h` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#i` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#j` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#k` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#l` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#m` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#n` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#o` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#p` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#q` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#r` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#s` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#t` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#u` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#v` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#w` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#x` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#y` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#z` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#space` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#bracket-left`: expected `(:INPUT (:BYTES 27))`; input bytes `ESC [ 9 1 ; 5 u (fail) [hex: 1B 5B 39 31 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#question-mark`: expected `(:INPUT (:BYTES 27 91 52 55 59 54 117))`; input bytes `0x7F (fail) [hex: 7F] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#at-sign`: expected `(:INPUT (:BYTES 27 91 53 48 59 54 117))`; input bytes `ESC [ 6 4 ; 5 u (fail) [hex: 1B 5B 36 34 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#caret`: expected `(:INPUT (:BYTES 27 91 53 52 59 54 117))`; input bytes `0x1E (fail) [hex: 1E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#underscore`: expected `(:INPUT (:BYTES 27 91 52 53 59 54 117))`; input bytes `0x1F (fail) [hex: 1F] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#tilde`: expected `(:INPUT (:BYTES 27 91 57 54 59 54 117))`; input bytes `0x1E (fail) [hex: 1E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#i`: expected `(:INPUT (:BYTES 9))`; input bytes `ESC [ 1 0 5 ; 5 u (fail) [hex: 1B 5B 31 30 35 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#m`: expected `(:INPUT (:BYTES 13))`; input bytes `ESC [ 1 0 9 ; 5 u (fail) [hex: 1B 5B 31 30 39 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#demo`: expected `(:INPUT (:BYTES 9))`; input bytes `ESC [ 1 0 5 ; 5 u (fail) [hex: 1B 5B 31 30 35 3B 35 75] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode"></a>

## ❔ Arrow keys in application mode

Application cursor mode changes the bytes of plain arrow, Home and End keys, but not their modified forms. The demo uses one key tap: Tap Up.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Arrow keys in application mode on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/6d/6d444f8fc3b01fe5f7b38a7bdfbad5d3c24adb0ff559f9a7c39f7e934cd8a729.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 80
+--------------------------------------------------------------------------------+
|Arrow keys in application mode                                                  |
|                                                                                |
|Gesture: Tap Up                                                                 |
|                                                                                |
|Kitty reference bytes: ESC O A                                                  |
|                                                                                |
|Captured bytes: (input unavailable: No pinned terminfo bytes for this key chord)|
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

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *up*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *down*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *left*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *right*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *home*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *end*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *demo*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 6. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#up` ❔, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#down` ❔, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#left` ❔, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#right` ❔, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#home` ❔, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#end` ❔, `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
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

![Keeping Enter usable with disambiguation on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/54/54173bd280e188672c618b5ecca618149168f4824218a034290ae35e74f02421.svg)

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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys"></a>

## ❔ Arrow keys in normal mode

Without enhanced key reporting, the arrow, Home and End keys send cursor commands. A modifier adds a number to that command. The demo uses one key tap: Tap Up.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Arrow keys in normal mode on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/0e/0e71ad9c95a18b6e55f1f3bb13425d10db7ece9a03853e418227949bed2f495c.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 80
+--------------------------------------------------------------------------------+
|Arrow keys in normal mode                                                       |
|                                                                                |
|Gesture: Tap Up                                                                 |
|                                                                                |
|Kitty reference bytes: ESC [ A                                                  |
|                                                                                |
|Captured bytes: (input unavailable: No pinned terminfo bytes for this key chord)|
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

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *up*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *down*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *left*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *right*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *home*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *end*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *demo*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 6. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#up` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#down` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#left` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#right` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#home` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#end` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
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

![Traditional editing-key reports on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/7a/7aacc2d4c0b5ac2fdb91e7b85574e083d7a8964d2db6231323dc54a0eaf15c60.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 80
+--------------------------------------------------------------------------------+
|Traditional editing-key reports                                                 |
|                                                                                |
|Gesture: Tap Insert                                                             |
|                                                                                |
|Kitty reference bytes: ESC [ 2 ~                                                |
|                                                                                |
|Captured bytes: (input unavailable: No pinned terminfo bytes for this key chord)|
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

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *insert*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *delete*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *page-up*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *page-down*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *menu*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *demo*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 5. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#insert` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#delete` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-up` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-down` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#menu` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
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

![Traditional function-key reports on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/40/406e56d8258ff3a9c60237772236ddaf6029a13e96640e32b31f0162fc94e72d.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 80
+--------------------------------------------------------------------------------+
|Traditional function-key reports                                                |
|                                                                                |
|Gesture: Tap F3                                                                 |
|                                                                                |
|Kitty reference bytes: ESC O R                                                  |
|                                                                                |
|Captured bytes: (input unavailable: No pinned terminfo bytes for this key chord)|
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

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *f1*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *f2*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *f3*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *f4*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *f5*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *f6*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *f7*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *f8*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *f9*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *f10*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *f11*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *f12*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *demo*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 12. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f1` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f2` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f3` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f4` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f5` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f6` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f7` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f8` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f9` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f10` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f11` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#f12` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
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

## ❔ Typing with the keypad in legacy mode

In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row. With Num Lock off it acts like the left arrow instead.

**What you should see:** The demo names the Num Lock-on gesture, shows 4 on the reference line, then shows what the terminal actually sent on the captured line.

![Typing with the keypad in legacy mode on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/f4/f4910d80649f442f6a362f6b8eb767f66000df4288172e5753fab4bd38f253cb.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 18
+--------------------------------------------------------------------------------+
|Typing a digit on the keypad                                                    |
|                                                                                |
|Gesture: Tap keypad 4 with Num Lock on                                          |
|                                                                                |
|Kitty reference bytes: 4                                                        |
|                                                                                |
|Captured bytes: 4                                                               |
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

**Why this could not be scored**

- Test *kp-0*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *kp-1*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *kp-2*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *kp-3*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *kp-4*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *kp-5*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *kp-6*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *kp-7*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *kp-8*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *kp-9*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.
- Test *kp-decimal*: The test calls libghostty-vt directly. There is no child terminal with a TERM setting to supply a terminfo entry.

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 18. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-0` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-1` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-2` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-3` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-4` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-5` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-6` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-7` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-8` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-9` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-decimal` ❔, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-divide` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-multiply` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-subtract` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-add` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-enter` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-equal` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-separator` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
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
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix"></a>

## ❌ Traditional shortcuts on printable keys

A modifier can turn a letter, digit or punctuation key into its shifted character, add an escape prefix, or send a control byte. Control and Shift together are checked as a contrast. The demo uses one key tap: Tap Shift+4.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional shortcuts on printable keys on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/bc/bccdda68db03de48dc60fbf95e102bc14a34a6c73ece4a44e4695b47dddd7a14.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 18
+--------------------------------------------------------------------------------+
|Traditional shortcuts on printable keys                                         |
|                                                                                |
|Gesture: Tap Shift+4                                                            |
|                                                                                |
|Kitty reference bytes: $                                                        |
|                                                                                |
|Captured bytes: $                                                               |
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

**What went wrong**

- Test *i*: expected the terminal to send `0x09`; it sent `ESC [ 1 0 5 ; 5 u`
- Test *m*: expected the terminal to send `0x0D`; it sent `ESC [ 1 0 9 ; 5 u`
- Test *digit-0*: expected the terminal to send `ESC [ 4 8 ; 6 u`; it sent `ESC [ 4 1 ; 5 u`
- Test *digit-1*: expected the terminal to send `ESC [ 4 9 ; 6 u`; it sent `ESC [ 3 3 ; 5 u`
- Test *digit-2*: expected the terminal to send `ESC [ 5 0 ; 6 u`; it sent `ESC [ 6 4 ; 5 u`
- Test *digit-3*: expected the terminal to send `ESC [ 5 1 ; 6 u`; it sent `ESC [ 3 5 ; 5 u`
- Test *digit-4*: expected the terminal to send `ESC [ 5 2 ; 6 u`; it sent `ESC [ 3 6 ; 5 u`
- Test *digit-5*: expected the terminal to send `ESC [ 5 3 ; 6 u`; it sent `ESC [ 3 7 ; 5 u`
- Test *digit-6*: expected the terminal to send `ESC [ 5 4 ; 6 u`; it sent `0x1E`
- Test *digit-7*: expected the terminal to send `ESC [ 5 5 ; 6 u`; it sent `ESC [ 3 8 ; 5 u`
- Test *digit-8*: expected the terminal to send `ESC [ 5 6 ; 6 u`; it sent `ESC [ 4 2 ; 5 u`
- Test *digit-9*: expected the terminal to send `ESC [ 5 7 ; 6 u`; it sent `ESC [ 4 0 ; 5 u`
- Test *grave*: expected the terminal to send `````; it sent `ESC [ 9 6 ; 5 u`
- Test *minus*: expected the terminal to send `-`; it sent `ESC [ 4 5 ; 5 u`
- Test *equal*: expected the terminal to send `=`; it sent `ESC [ 6 1 ; 5 u`
- Test *bracket-left*: expected the terminal to send `ESC`; it sent `ESC [ 9 1 ; 5 u`
- Test *bracket-right*: expected the terminal to send `ESC [ 9 3 ; 6 u`; it sent `ESC [ 1 2 5 ; 5 u`
- Test *backslash*: expected the terminal to send `ESC [ 9 2 ; 6 u`; it sent `ESC [ 1 2 4 ; 5 u`
- Test *semicolon*: expected the terminal to send `;`; it sent `ESC [ 5 9 ; 5 u`
- Test *apostrophe*: expected the terminal to send `'`; it sent `ESC [ 3 9 ; 5 u`
- Test *comma*: expected the terminal to send `,`; it sent `ESC [ 4 4 ; 5 u`
- Test *period*: expected the terminal to send `.`; it sent `ESC [ 4 6 ; 5 u`
- Test *slash*: expected the terminal to send `ESC [ 4 7 ; 6 u`; it sent `0x7F`

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 47. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#a` ✅, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#b` ✅, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#c` ✅, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#d` ✅, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#e` ✅, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#f` ✅, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#g` ✅, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#h` ✅, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#i` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#j` ✅, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#k` ✅, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#l` ✅, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#m` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#n` ✅, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#o` ✅, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#p` ✅, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#q` ✅, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#r` ✅, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#s` ✅, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#t` ✅, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#u` ✅, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#v` ✅, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#w` ✅, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#x` ✅, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#y` ✅, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#z` ✅, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-0` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-1` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-2` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-3` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-4` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-5` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-6` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-7` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-8` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-9` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#grave` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#minus` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#equal` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-left` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-right` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#backslash` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#semicolon` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#apostrophe` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#comma` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#period` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#slash` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#i`: expected `(:INPUT (:BYTES 9))`; input bytes `ESC [ 1 0 5 ; 5 u (fail) [hex: 1B 5B 31 30 35 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#m`: expected `(:INPUT (:BYTES 13))`; input bytes `ESC [ 1 0 9 ; 5 u (fail) [hex: 1B 5B 31 30 39 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-0`: expected `(:INPUT (:BYTES 27 91 52 56 59 54 117))`; input bytes `ESC [ 4 1 ; 5 u (fail) [hex: 1B 5B 34 31 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-1`: expected `(:INPUT (:BYTES 27 91 52 57 59 54 117))`; input bytes `ESC [ 3 3 ; 5 u (fail) [hex: 1B 5B 33 33 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-2`: expected `(:INPUT (:BYTES 27 91 53 48 59 54 117))`; input bytes `ESC [ 6 4 ; 5 u (fail) [hex: 1B 5B 36 34 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-3`: expected `(:INPUT (:BYTES 27 91 53 49 59 54 117))`; input bytes `ESC [ 3 5 ; 5 u (fail) [hex: 1B 5B 33 35 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-4`: expected `(:INPUT (:BYTES 27 91 53 50 59 54 117))`; input bytes `ESC [ 3 6 ; 5 u (fail) [hex: 1B 5B 33 36 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-5`: expected `(:INPUT (:BYTES 27 91 53 51 59 54 117))`; input bytes `ESC [ 3 7 ; 5 u (fail) [hex: 1B 5B 33 37 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-6`: expected `(:INPUT (:BYTES 27 91 53 52 59 54 117))`; input bytes `0x1E (fail) [hex: 1E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-7`: expected `(:INPUT (:BYTES 27 91 53 53 59 54 117))`; input bytes `ESC [ 3 8 ; 5 u (fail) [hex: 1B 5B 33 38 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-8`: expected `(:INPUT (:BYTES 27 91 53 54 59 54 117))`; input bytes `ESC [ 4 2 ; 5 u (fail) [hex: 1B 5B 34 32 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#digit-9`: expected `(:INPUT (:BYTES 27 91 53 55 59 54 117))`; input bytes `ESC [ 4 0 ; 5 u (fail) [hex: 1B 5B 34 30 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#grave`: expected `(:INPUT (:BYTES 96))`; input bytes `ESC [ 9 6 ; 5 u (fail) [hex: 1B 5B 39 36 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#minus`: expected `(:INPUT (:BYTES 45))`; input bytes `ESC [ 4 5 ; 5 u (fail) [hex: 1B 5B 34 35 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#equal`: expected `(:INPUT (:BYTES 61))`; input bytes `ESC [ 6 1 ; 5 u (fail) [hex: 1B 5B 36 31 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-left`: expected `(:INPUT (:BYTES 27))`; input bytes `ESC [ 9 1 ; 5 u (fail) [hex: 1B 5B 39 31 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#bracket-right`: expected `(:INPUT (:BYTES 27 91 57 51 59 54 117))`; input bytes `ESC [ 1 2 5 ; 5 u (fail) [hex: 1B 5B 31 32 35 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#backslash`: expected `(:INPUT (:BYTES 27 91 57 50 59 54 117))`; input bytes `ESC [ 1 2 4 ; 5 u (fail) [hex: 1B 5B 31 32 34 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#semicolon`: expected `(:INPUT (:BYTES 59))`; input bytes `ESC [ 5 9 ; 5 u (fail) [hex: 1B 5B 35 39 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#apostrophe`: expected `(:INPUT (:BYTES 39))`; input bytes `ESC [ 3 9 ; 5 u (fail) [hex: 1B 5B 33 39 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#comma`: expected `(:INPUT (:BYTES 44))`; input bytes `ESC [ 4 4 ; 5 u (fail) [hex: 1B 5B 34 34 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#period`: expected `(:INPUT (:BYTES 46))`; input bytes `ESC [ 4 6 ; 5 u (fail) [hex: 1B 5B 34 36 3B 35 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#slash`: expected `(:INPUT (:BYTES 27 91 52 55 59 54 117))`; input bytes `0x7F (fail) [hex: 7F] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-lock-modifier-bits"></a>

## ❔ Caps Lock and Num Lock in key reports

An escape-code report can name the active locks. A regular text key can still type ordinary text with a lock on. Turning the locks on and off also tests the lock keys themselves. The demo shows one gesture: Tap A with both locks off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![Caps Lock and Num Lock in key reports on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/20/20870a4ca8eb50e6d16f1f3a953bcf0bafa15b1a6a5837c414660a1fa9b572ab.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 28
+--------------------------------------------------------------------------------+
|Caps Lock and Num Lock in key reports                                           |
|                                                                                |
|Gesture: Tap A with both locks off                                              |
|                                                                                |
|Kitty reference bytes: ESC [ 9 7 u                                              |
|                                                                                |
|Captured bytes: ESC [ 9 7 u                                                     |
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

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 3. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/lock-modifier-bits/README.md)

<sub>`kitty-keyboard-protocol/keyboard/lock-modifier-bits` · status draft · tests `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock` ✅, `kitty-keyboard-protocol/keyboard/lock-modifier-bits#num-lock` ✅, `kitty-keyboard-protocol/keyboard/lock-modifier-bits#caps-lock-and-num-lock` ✅, `kitty-keyboard-protocol/keyboard/lock-modifier-bits#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-modifier-as-key"></a>

## ❌ When a modifier reports itself

Tapping a modifier is normally silent. Asking for every key as an escape code can report the modifier itself, and enabling event types can report its release too. The demo shows one gesture: Tap and release left Shift.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![When a modifier reports itself on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/01/018d49e43930fa558dfb8ade4ecc077e3f832cc31286e80c2bf8ec70164e9e7f.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 66
+--------------------------------------------------------------------------------+
|When a modifier reports itself                                                  |
|                                                                                |
|Gesture: Tap and release left Shift                                             |
|                                                                                |
|Kitty reference bytes: ESC [ 5 7 4 4 1 ; 2 u ESC [ 5 7 4 4 1 ; 1 : 3 u          |
|                                                                                |
|Captured bytes: ESC [ 5 7 4 4 1 ; 2 u + ESC [ 5 7 4 4 1 ; 1 : 3 u               |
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

**What went wrong**

- Test *both-control-keys*: expected the terminal to send `ESC [ 5 7 4 4 2 ; 5 u + ESC [ 5 7 4 4 8 ; 5 u + ESC [ 5 7 4 4 8 ; 5 : 3 u + ESC [ 5 7 4 4 2 ; 1 : 3 u` or `ESC [ 5 7 4 4 2 ; 5 u + ESC [ 5 7 4 4 8 ; 5 : 1 u + ESC [ 5 7 4 4 8 ; 5 : 3 u + ESC [ 5 7 4 4 2 ; 1 : 3 u` or `ESC [ 5 7 4 4 2 ; 5 : 1 u + ESC [ 5 7 4 4 8 ; 5 u + ESC [ 5 7 4 4 8 ; 5 : 3 u + ESC [ 5 7 4 4 2 ; 1 : 3 u` or `ESC [ 5 7 4 4 2 ; 5 : 1 u + ESC [ 5 7 4 4 8 ; 5 : 1 u + ESC [ 5 7 4 4 8 ; 5 : 3 u + ESC [ 5 7 4 4 2 ; 1 : 3 u`; it sent `ESC [ 5 7 4 4 8 ; 5 u + ESC [ 5 7 4 4 8 ; 5 : 3 u`

**Why this could not be scored**

- Test *hyper-left*: this could not be checked
- Test *hyper-right*: this could not be checked
- Test *meta-left*: this could not be checked
- Test *meta-right*: this could not be checked
- Test *iso-level3-shift*: this could not be checked
- Test *iso-level5-shift*: this could not be checked

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 16. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-as-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-as-key` · status draft · tests `kitty-keyboard-protocol/keyboard/modifier-as-key#both-control-keys` ❌, `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-left` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-right` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#control-left` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#control-right` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-left` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-right` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#super-left` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#super-right` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-left` ❔, `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-right` ❔, `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-left` ❔, `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-right` ❔, `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level3-shift` ❔, `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level5-shift` ❔, `kitty-keyboard-protocol/keyboard/modifier-as-key#scroll-lock` ✅, `kitty-keyboard-protocol/keyboard/modifier-as-key#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Note from test `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-left`: No GhosttyKey for hyper-left in the pinned libghostty-vt header (22d13172)
- Note from test `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-right`: The pinned libghostty-vt key API (22d13172) takes layout, keymap and repeat from its caller; no hyper-meta fixture is defined on the library route
- Note from test `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-left`: No GhosttyKey for meta-left in the pinned libghostty-vt header (22d13172)
- Note from test `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-right`: The pinned libghostty-vt key API (22d13172) takes layout, keymap and repeat from its caller; no hyper-meta fixture is defined on the library route
- Note from test `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level3-shift`: No GhosttyKey for iso-level3-shift in the pinned libghostty-vt header (22d13172)
- Note from test `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level5-shift`: No GhosttyKey for iso-level5-shift in the pinned libghostty-vt header (22d13172)
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#both-control-keys`: expected `(:INPUT  (:ONE-OF   (:BYTES 27 91 53 55 52 52 50 59 53 117 27 91 53 55 52 52 56 59 53 117 27 91    53 55 52 52 56 59 53 58 51 117 27 91 53 55 52 52 50 59 49 58 51 117)   (:BYTES 27 91 53 55 52 52 50 59 53 117 27 91 53 55 52 52 56 59 53 58 49 117    27 91 53 55 52 52 56 59 53 58 51 117 27 91 53 55 52 52 50 59 49 58 51 117)   (:BYTES 27 91 53 55 52 52 50 59 53 58 49 117 27 91 53 55 52 52 56 59 53 117    27 91 53 55 52 52 56 59 53 58 51 117 27 91 53 55 52 52 50 59 49 58 51 117)   (:BYTES 27 91 53 55 52 52 50 59 53 58 49 117 27 91 53 55 52 52 56 59 53 58 49    117 27 91 53 55 52 52 56 59 53 58 51 117 27 91 53 55 52 52 50 59 49 58 51    117)))`; input bytes `ESC [ 5 7 4 4 8 ; 5 u + ESC [ 5 7 4 4 8 ; 5 : 3 u (fail) [hex: 1B 5B 35 37 34 34 38 3B 35 75 1B 5B 35 37 34 34 38 3B 35 3A 33 75] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-modifier-mask"></a>

## ✅ Combining Shift and Control in a key report

A key report can identify several held modifier keys together. The demo taps Control-Shift-I; it should identify lowercase i as 105 and the two held modifiers together as 6.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Combining Shift and Control in a key report on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/f1/f1252f73b7f77c1653d4590a6f61c859876123b531f98e1c924e8308a341098d.svg)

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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-multi-pop"></a>

## ✅ Restoring several saved settings at once

A program can discard several temporary keyboard settings in one operation. The demo saves 1 and then 3, uses 9, and restores two levels at once; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring several saved settings at once on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/d7/d790ca40728a8d3acdb0a3094dbc5b10db97d6852a72dcc84e3ff3ff86fb236a.svg)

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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-nested-stack"></a>

## ✅ Restoring nested keyboard settings in order

Programs can save settings inside other temporary settings, like putting one bookmark inside another. The demo saves 1 and then 3, uses 9, and restores 3 followed by 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring nested keyboard settings in order on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/5b/5b7334fe76a93068af890533d0e2e2c8818fc44c7a360500c761662173f1448f.svg)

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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-or-flags"></a>

## ✅ Adding keyboard settings without clearing others

A program can enable additional keyboard features without losing those already enabled. The demo starts with feature 1 and adds features 2 and 8; the answer should contain their combined value, 11.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 1 u.

![Adding keyboard settings without clearing others on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/0e/0eabc165cf0e170ba184d12832e8291b26eed810db87a9659ca5fec2cec961a3.svg)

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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-pop-default-one"></a>

## ✅ Restoring one saved keyboard setting

A program can restore its last saved keyboard settings. The demo saves setting 1, temporarily uses 8, and restores one saved setting without specifying a count; the answer should contain 1.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Restoring one saved keyboard setting on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/42/423243d9f14d5a25916e5b4e9a76b06b934a70f4b3c643ecc9466dda477b3c11.svg)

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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-push-default-zero"></a>

## ✅ Saving settings with a temporary empty mask

A program can save the current keyboard settings and temporarily turn all extra features off. The demo saves setting 9, checks that the temporary setting is 0, then restores 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Saving settings with a temporary empty mask on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/e9/e9472aa67c75e8bf9d63ffbd95ae3f94e81ac87010827935e7a4fec6319a28f6.svg)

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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-query-current-flags"></a>

## ✅ Reading the current keyboard settings

Programs can ask which keyboard features are enabled without changing them. The demo selects setting 9 and asks twice; the final answer should still contain 9.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Reading the current keyboard settings on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/ec/ec8ee7c6f0ae6eaaeae3be58ee42fd8eeb6065f881644b57410b8485d06843e9.svg)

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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-release-event"></a>

## ✅ Reporting when Escape is released

A program can ask when a key is released, not just when it is pressed. The demo taps Escape; the expected bytes contain a press report followed by a release report whose event number is 3.

**What you should see:** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Reporting when Escape is released on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/3e/3e31b6266e16e46a40e8885b495c12c239577675c5742428724bffdf157fefad.svg)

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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-repeat-event"></a>

## ✅ Distinguishing a repeated key from its first press

Holding Escape sends a first press, then repeats, then a release. With event types enabled a program can tell them apart. The library cross-check encodes explicit events; it does not measure a physical hold.

**What you should see:** The Gesture line says to hold Escape once. The observed bytes start with ESC \[ 27 u (or an explicit first press), followed by one or more reports ending in :2u and a final :3u. The number of repeats can vary. On the repeat-off control there are none.

![Distinguishing a repeated key from its first press on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/00/008fff86001d364bc8f1b8408c4a2fe3cf1999a564d684a6e99f06a750846b4f.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 80
+--------------------------------------------------------------------------------+
|Distinguishing a repeated key from its first press                              |
|                                                                                |
|Gesture: Hold Escape once, then release                                         |
|                                                                                |
|Expected escaped bytes: ESC [ 27 u, then repeats (:2u), then release (:3u)      |
|                                                                                |
|Observed escaped bytes: ESC [ 2 7 u + ESC [ 2 7 ; 1 : 2 u + ESC [ 2 7 ; 1 : 3 u |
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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-replace-flags"></a>

## ✅ Replacing keyboard settings

A program can replace its keyboard settings instead of adding to them. The demo tries several settings, including turning them all off, and finishes with setting 8; the answer should contain 8.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 8 u.

![Replacing keyboard settings on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/b4/b4c70087504c86237d20b75492a2816ddf7bff461e77a9260dfb37cc575e66bb.svg)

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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-shifted-alternate-key"></a>

## ❔ How Shift changes a shortcut report

Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. Other terminals may omit the uppercase letter. The demo uses one key tap: Tap and release I while holding Ctrl and Shift.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

![How Shift changes a shortcut report on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/78/78bd2e40238d388b3f4e7cd7855907e6694ba5914352fdab90d3c0e0cd2f2aa2.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 40
+--------------------------------------------------------------------------------+
|How Shift changes a shortcut report                                             |
|                                                                                |
|Gesture: Tap and release I while holding Ctrl and Shift                         |
|                                                                                |
|Kitty reference bytes: ESC [ 1 0 5 : 7 3 ; 6 u                                  |
|                                                                                |
|Captured bytes: ESC [ 1 0 5 : 7 3 ; 6 u                                         |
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

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 1. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/shifted-alternate-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/shifted-alternate-key` · status verified · tests `kitty-keyboard-protocol/keyboard/shifted-alternate-key#i` ✅, `kitty-keyboard-protocol/keyboard/shifted-alternate-key#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest"></a>

## ✅ Which keyboard settings survive when the history fills up?

Think of eight spaces for saved settings. Adding a ninth should keep the newest eight in order and forget the oldest. The test also checks ordinary restoration while there is still room.

**What you should see:** The demo labels the expected countdown. Each reply is checked on the way down from 9 to 2. The final line should show a zero instead of 1.

![Which keyboard settings survive when the history fills up? on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/05/05e3f2ccd89fe448c13e287ced6f6b9804eb2e0afa7d7f6afb3940f068a5f5a6.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 5, column 25
+--------------------------------------------------------------------------------+
|Nine keyboard settings in eight spaces                                          |
|                                                                                |
|Expected on restore: 9 8 7 6 5 4 3 2 then 0 (not 1)                             |
|                                                                                |
|Final reply: ESC [ ? 0 u                                                        |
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
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest/README.md)

<sub>`kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest` · status draft · tests `kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest#scored` ✅, `kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-stack-underflow"></a>

## ✅ Resetting settings after popping past saved levels

Restoring more saved keyboard settings than exist should turn all extra features off. The demo saves one level, restores two, and tries once more; both final answers should contain 0.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 0 u.

![Resetting settings after popping past saved levels on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/0f/0f96972669a22a6d5c3f2c60ac11133677f8a4a95a143b4ef12ef1d1bb4186fb.svg)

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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-super-hyper-meta-mask"></a>

## ❌ Separate bits for Super, Hyper and Meta

Super, Hyper and Meta each have their own modifier bit. Pressing them together combines those bits, and reporting all keys also identifies the modifier keys themselves. The demo shows one gesture: Tap A while holding Super.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![Separate bits for Super, Hyper and Meta on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/72/728bfe1846dbfb57fbf57680921624a80f912c98e5caaea64310ee39ac508312.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 39
+--------------------------------------------------------------------------------+
|Separate bits for Super, Hyper and Meta                                         |
|                                                                                |
|Gesture: Tap A while holding Super                                              |
|                                                                                |
|Kitty reference bytes: ESC [ 5 7 4 4 4 ; 9 u ESC [ 9 7 ; 9 u                    |
|                                                                                |
|Captured bytes: ESC [ 9 7 ; 9 u (fail)                                          |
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

**What went wrong**

- Test *super*: expected the terminal to send `ESC [ 5 7 4 4 4 ; 9 u + ESC [ 9 7 ; 9 u`; it sent `ESC [ 9 7 ; 9 u`
- Test *demo*: expected the terminal to send `ESC [ 5 7 4 4 4 ; 9 u + ESC [ 9 7 ; 9 u`; it sent `ESC [ 9 7 ; 9 u`

**Why this could not be scored**

- Test *hyper*: this could not be checked
- Test *meta*: this could not be checked
- Test *super-and-hyper-and-meta*: this could not be checked

The selected records do not establish every required step for this rule. You can see the case results below, but this selection does not count toward either whole-rule score.

Rows expected: 4. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/super-hyper-meta-mask/README.md)

<sub>`kitty-keyboard-protocol/keyboard/super-hyper-meta-mask` · status verified · tests `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super` ❌, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#hyper` ❔, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#meta` ❔, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super-and-hyper-and-meta` ❔, `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Note from test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#hyper`: The pinned libghostty-vt key API (22d13172) takes layout, keymap and repeat from its caller; no hyper-meta fixture is defined on the library route
- Note from test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#meta`: The pinned libghostty-vt key API (22d13172) takes layout, keymap and repeat from its caller; no hyper-meta fixture is defined on the library route
- Note from test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super-and-hyper-and-meta`: The pinned libghostty-vt key API (22d13172) takes layout, keymap and repeat from its caller; no hyper-meta fixture is defined on the library route
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#super`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 52 59 57 117 27 91 57 55 59 57 117))`; input bytes `ESC [ 9 7 ; 9 u (fail) [hex: 1B 5B 39 37 3B 39 75] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/super-hyper-meta-mask#demo`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 52 59 57 117 27 91 57 55 59 57 117))`; input bytes `ESC [ 9 7 ; 9 u (fail) [hex: 1B 5B 39 37 3B 39 75] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-opaque-rgb-placement"></a>

## – Red, green and blue squares on an otherwise blank screen

Programs can draw pictures at the text cursor. This test clears the screen, hides the cursor and puts one solid red, one solid green and one solid blue square in a row, using small raw pictures rather than image files. Nothing else is written on the screen, so the squares carry no labels there; the labelled illustration on this page shows where each one belongs. A reply from the terminal only confirms that it accepted a picture, so the squares themselves are checked.

**What you should see:** In the final rgb-blocks picture the screen is blank apart from three opaque squares, each exactly 16 pixels wide and 16 pixels high, with no scaling or transparency: red with its top-left corner at row 12, column 10; green at row 12, column 20; blue at row 12, column 30. There is no text, no cursor and no picture anywhere else, and any other pixel that changes fails the test. The scoring frames contain a light-and-dark freshness strip on row 18 that is removed from the final picture. The earlier placement-checkpoint capture is preparation evidence; the squares may not have appeared yet.

![Red, green and blue squares on an otherwise blank screen on libghostty-vt, Ghostty's terminal library (no window) (test scored)](../media/f8/f88fd97caa59aadf2011b9d2612cedabf22faf830bb82528e71316ec85ce3c12.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test scored)</summary>

```
24 rows x 80 columns; cursor at row 12, column 30
+--------------------------------------------------------------------------------+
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

![Red, green and blue squares on an otherwise blank screen on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/f8/f88fd97caa59aadf2011b9d2612cedabf22faf830bb82528e71316ec85ce3c12.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 30
+--------------------------------------------------------------------------------+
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

- Test *scored*: This library does not render the terminal display.
- Test *demo*: This library does not render the terminal display.

**Illustration, not scored:** drawn by ttest, not captured from the terminal. It labels the cell where the top-left corner of each 16 by 16 pixel square belongs; the test itself writes no labels on the terminal's screen.

```
        col 10    col 20    col 30
        v         v         v
row 12  RED       GREEN     BLUE

Every other cell stays blank: no text, no cursor.
```

[Compare with the original](../../library/kitty-graphics-protocol/graphics/opaque-rgb-placement/README.md)

<sub>`kitty-graphics-protocol/graphics/opaque-rgb-placement` · status draft · tests `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored` –, `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo` –</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Note from test `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored`: This library does not render the terminal display.
- Note from test `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo`: This library does not render the terminal display.
- Picture check for snapshot placement-checkpoint: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot placement-checkpoint: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-query-rgb-replies"></a>

## ✅ Trying a tiny picture without keeping it

A program can send one red dot as a trial picture. The terminal should report that it understood the dot without keeping an image. Here replies are explicitly enabled.

**What you should see:** The picture trial is invisible. Expected reply and Observed reply should both identify the trial image and end in OK. The terminal is also asked to identify itself after the trial so a missing graphics reply cannot leave the program waiting indefinitely.

![Trying a tiny picture without keeping it on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/f8/f8e0beda064e8069552c745063daa1c2e24a3a67680f8398f5c8775fb346862a.svg)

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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix"></a>

## 🚫 Rejecting two conflicting picture identifiers

A picture request cannot name both an exact image and an image number. This trial deliberately supplies both and checks the standard error name, not the terminal-specific explanation.

**What you should see:** No picture should be drawn. Expected reply names EINVAL, and Observed reply should begin with the same identifier fields and EINVAL error name. Any explanation after the error name can differ or be absent.

![Rejecting two conflicting picture identifiers on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/45/4535d61785a0269658757140c8c42062cccc2edc3412b258c923e5228b8cdd59.svg)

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

- Test *scored*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix/README.md)

<sub>`kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix` · status verified · tests `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#scored` 🚫, `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Note from test `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#scored`: no reply before the sentinel
- Note from test `kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-query-does-not-store"></a>

## ✅ A trial picture is not saved for later display

Trying a picture is different from saving it. After a successful trial, this program asks to display that same image; the terminal should say that there is no saved image.

**What you should see:** No picture should be drawn. The trial first receives OK. Expected reply then names ENOENT for the attempted display, and Observed reply should start with that same image, placement and error name.

![A trial picture is not saved for later display on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/84/8423afa65767e659b307d19bc706ec578d4c27155cf6612071ba60100e43af1a.svg)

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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-transmission-acknowledged"></a>

## ✅ Saving a picture without asking to show it

Programs can upload a small picture now and display it later. This trial sends a two-by-two red picture using the save-only action and asks for an acknowledgement.

**What you should see:** Only the text labels should be visible; this is a save-only request, not a display request. Expected reply and Observed reply should identify the saved image and end in OK. This reply check does not prove that a picture can be drawn.

![Saving a picture without asking to show it on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/e9/e9dae180be24dae0343ca0de160e485cb6371675dd3d364b59c41847ecde0396.svg)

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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-placement-acknowledged"></a>

## ✅ Acknowledging a request to show a saved red square

After saving a two-by-two red picture, the program asks to put it at a labelled location. The reply should name both the picture and this particular placement.

**What you should see:** A tiny red square should sit at row 12, column 10, immediately below the location label. Expected reply and Observed reply should end in OK and name the same image and placement. The scored claim here is the reply, not the square appearance.

![Acknowledging a request to show a saved red square on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/0c/0c3f2ff45550b9cffbe3bfa2d8d61486597a3e8fd869ea5ae6686efcc82a7dc6.svg)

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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-missing-image-enoent"></a>

## ✅ Asking for a picture that was never saved

An application may accidentally request an image the terminal does not have. The terminal should report a missing image rather than pretend the display request succeeded.

**What you should see:** No picture should be drawn. Expected reply names ENOENT for the requested picture and placement, and Observed reply should begin with those same identifiers and error name. The explanation after the colon is not prescribed.

![Asking for a picture that was never saved on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/5d/5d2efd14c469f044f4c228037c9bbaaa800daace1d714230695651adbf36cb8a.svg)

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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-graphics-protocol-graphics-delete-frees-image"></a>

## ✅ Removing a saved picture so it cannot be shown again

The program saves a red picture, then deletes its stored data, not just a visible placement. A later attempt to show it should report that the picture is missing.

**What you should see:** No picture should remain or appear. The upload first receives OK. After deletion, Expected reply names ENOENT for the display attempt, and Observed reply should begin with the same identifiers and error name.

![Removing a saved picture so it cannot be shown again on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/35/35267b3dd12cf80b14848417e21581c5be2822810f6e863a55687bf2b8ad16fc.svg)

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

- Run `2026-12-22T221503Z-f9dd`, reference run, recorded 2026-12-22T22:15:03Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fc6ecd4595d405e8f40ad6a30c4f34871d7721b4`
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
| kitty-terminal | 90.3% (28/31) | 96.9% (31/32) | 32 | 28 | 2 | 0 | 1 | 1 | 0 | 0 |
| kitty-terminal (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty (own) | — (0/2, n<10) | 100% (2/2) | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | 100% (22/22) | 100% (22/22) | 22 | 22 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty-graphics-protocol (own) | — (6/7, n<10) | 87.5% (7/8) | 8 | 6 | 0 | 0 | 1 | 1 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-terminal | 89.3% (25/28) | 100% (28/28) | 28 | 25 | 2 | 0 | 1 | 0 | 0 | 0 |
| kitty-terminal (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty (own) | — (0/2, n<10) | 100% (2/2) | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | 100% (19/19) | 100% (19/19) | 19 | 19 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty-graphics-protocol (own) | — (6/7, n<10) | 100% (7/7) | 7 | 6 | 0 | 0 | 1 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-22T221503Z-f9dd`: reference run · no level limit · 49 behaviours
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
