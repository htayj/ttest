# kitty, the terminal

[About](#about) · [Behaviours](#behaviours) · [Results for 24 terminals](#results)

<a id="about"></a>

## About

This page brings together three parts of kitty’s protocol family. It tests key events, pictures drawn alongside text and separate controls for bold and faint text.

### History

Kovid Goyal developed kitty as a terminal emulator that uses the graphics processor to draw its screen. Version 0.4.0 introduced its graphics protocol in October 2017. The keyboard protocol followed in version 0.20.0 in April 2021.

### Why it matters

A file browser may want to show a thumbnail beside a name. An editor may want to bind Tab and Ctrl+I to different actions. Each needs a way to ask for information or display features beyond the original VT commands.

### In use today

Other emulators implement parts of these protocols independently. The separate results show which features work together. The tests here cover the extensions and leave general VT emulation to the DEC comparisons.

### References

- [kitty protocol extensions](https://sw.kovidgoyal.net/kitty/protocol-extensions/)
- [kitty change log](https://sw.kovidgoyal.net/kitty/changelog/)

<a id="behaviours"></a>

## Tested behaviours

The tests cover 49 behaviours. Captures come from passing runs. Illustrations show the expected screen or the messages exchanged.

<a id="from-kitty"></a>

<details><summary>From kitty extensions · 2 behaviours</summary>

- [Turning off bold without turning off faint](#b-kitty-sgr-sgr-221-resets-only-bold)
- [Turning off faint without turning off bold](#b-kitty-sgr-sgr-222-resets-only-faint)

<a id="b-kitty-sgr-sgr-221-resets-only-bold"></a>

#### [Turning off bold without turning off faint](../kitty/sgr/sgr-221-resets-only-bold/README.md)

Bold makes text heavier and faint makes it dimmer. A program can combine the two. This kitty extension lets it remove just bold while keeping faint, instead of removing both styles together.

**In practice.** A log viewer printing a bold error code inside a faint timestamp line turns off bold alone afterwards so the rest of the timestamp stays faint.

**Expected result.** Row 5 shows a directly selected FAINT sample. Row 7 shows the same word after both styles were selected and only bold was removed. Both samples should look alike: dim but not heavy. Row 9 is a plain sample for comparison. The small coded reply near the bottom reports style state; it is not proof of the pixels.

![Correct result for “Turning off bold without turning off faint”](../kitty/sgr/sgr-221-resets-only-bold/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-1.md#c-a3e32b61d19e)

<a id="b-kitty-sgr-sgr-222-resets-only-faint"></a>

#### [Turning off faint without turning off bold](../kitty/sgr/sgr-222-resets-only-faint/README.md)

Bold makes text heavier and faint makes it dimmer. A program can combine the two. This kitty extension lets it remove just faint while keeping bold, instead of removing both styles together.

**In practice.** Inside a bold section heading, a viewer dims a bracketed revision number and cancels only the faintness afterwards so the closing words stay bold.

**Expected result.** Row 5 shows a directly selected BOLD sample. Row 7 shows the same word after both styles were selected and only faint was removed. Both samples should look alike: heavy but not dim. Row 9 is a plain sample for comparison. The small coded reply near the bottom reports style state; it is not proof of the pixels.

![Correct result for “Turning off faint without turning off bold”](../kitty/sgr/sgr-222-resets-only-faint/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-1.md#c-2b1c4c0ab042)

</details>

<a id="from-kitty-keyboard-protocol"></a>

<details><summary>From kitty keyboard · 39 behaviours</summary>

- [Reporting a letter as a key rather than text](#b-kitty-keyboard-protocol-keyboard-all-keys-as-escape)
- [Including a shifted shortcut identity](#b-kitty-keyboard-protocol-keyboard-alternate-key-identity)
- [Including the typed letter inside a key report](#b-kitty-keyboard-protocol-keyboard-associated-text)
- [A shortcut can report its US key position](#b-kitty-keyboard-protocol-keyboard-base-layout-alternate-key)
- [Turning off selected keyboard settings](#b-kitty-keyboard-protocol-keyboard-clear-selected-flags)
- [Does the terminal answer the keyboard question first?](#b-kitty-keyboard-protocol-keyboard-detect-before-da1)
- [Distinguishing shortcuts from typed text](#b-kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords)
- [Telling Control-I apart from Tab](#b-kitty-keyboard-protocol-keyboard-disambiguated-control-i)
- [Telling Escape apart from the start of a command](#b-kitty-keyboard-protocol-keyboard-disambiguated-escape)
- [When Enter, Tab and Backspace report releases](#b-kitty-keyboard-protocol-keyboard-editing-key-release-gated)
- [Codes for keys that do not type text](#b-kitty-keyboard-protocol-keyboard-functional-key-codes)
- [Keeping function-key endings distinct](#b-kitty-keyboard-protocol-keyboard-functional-key-table)
- [Keeping main and alternate screen settings separate](#b-kitty-keyboard-protocol-keyboard-independent-screen-stacks)
- [The number pad can report its own keys](#b-kitty-keyboard-protocol-keyboard-keypad-distinct-identity)
- [Traditional Enter, Escape and Tab bytes](#b-kitty-keyboard-protocol-keyboard-legacy-c0-keys)
- [Which bytes Control shortcuts send](#b-kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map)
- [Arrow keys in application mode](#b-kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode)
- [Keeping Enter usable with disambiguation](#b-kitty-keyboard-protocol-keyboard-legacy-enter-exception)
- [Arrow keys in normal mode](#b-kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys)
- [Traditional editing-key reports](#b-kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys)
- [Traditional function-key reports](#b-kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12)
- [Typing with the keypad in legacy mode](#b-kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence)
- [Traditional shortcuts on printable keys](#b-kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix)
- [Caps Lock and Num Lock in key reports](#b-kitty-keyboard-protocol-keyboard-lock-modifier-bits)
- [When a modifier reports itself](#b-kitty-keyboard-protocol-keyboard-modifier-as-key)
- [Combining Shift and Control in a key report](#b-kitty-keyboard-protocol-keyboard-modifier-mask)
- [Restoring several saved settings at once](#b-kitty-keyboard-protocol-keyboard-multi-pop)
- [Restoring nested keyboard settings in order](#b-kitty-keyboard-protocol-keyboard-nested-stack)
- [Adding keyboard settings without clearing others](#b-kitty-keyboard-protocol-keyboard-or-flags)
- [Restoring one saved keyboard setting](#b-kitty-keyboard-protocol-keyboard-pop-default-one)
- [Saving settings with a temporary empty mask](#b-kitty-keyboard-protocol-keyboard-push-default-zero)
- [Reading the current keyboard settings](#b-kitty-keyboard-protocol-keyboard-query-current-flags)
- [Reporting when Escape is released](#b-kitty-keyboard-protocol-keyboard-release-event)
- [Distinguishing a repeated key from its first press](#b-kitty-keyboard-protocol-keyboard-repeat-event)
- [Replacing keyboard settings](#b-kitty-keyboard-protocol-keyboard-replace-flags)
- [How Shift changes a shortcut report](#b-kitty-keyboard-protocol-keyboard-shifted-alternate-key)
- [Which keyboard settings survive when the history fills up?](#b-kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest)
- [Resetting settings after popping past saved levels](#b-kitty-keyboard-protocol-keyboard-stack-underflow)
- [Separate bits for Super, Hyper and Meta](#b-kitty-keyboard-protocol-keyboard-super-hyper-meta-mask)

<a id="b-kitty-keyboard-protocol-keyboard-all-keys-as-escape"></a>

#### [Reporting a letter as a key rather than text](../kitty-keyboard-protocol/keyboard/all-keys-as-escape/README.md)

Instead of receiving a typed letter, a program can ask to receive the identity of the key. The demo taps the A key without Shift; the expected report contains 97, the number for lowercase a.

**In practice.** A game can use the same kind of key report for the arrow keys and for letters such as W, A, S and D.

**Expected result.** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Correct result for “Reporting a letter as a key rather than text”](../kitty-keyboard-protocol/keyboard/all-keys-as-escape/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-1.md#c-5e64513ed524)

<a id="b-kitty-keyboard-protocol-keyboard-alternate-key-identity"></a>

#### [Including a shifted shortcut identity](../kitty-keyboard-protocol/keyboard/alternate-key-identity/README.md)

A shortcut can have both an ordinary and a shifted identity. The demo taps Control-Shift-I using the US keyboard layout; the report keeps lowercase i as 105 and may also include uppercase I as 73.

**In practice.** Including both the unshifted and shifted letter codes in a Ctrl-Shift-I report lets an editor match a user shortcut written in either form.

**Expected result.** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The shifted identity may be absent; a redundant US base identity is also accepted.

![Correct result for “Including a shifted shortcut identity”](../kitty-keyboard-protocol/keyboard/alternate-key-identity/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-1.md#c-b005b2c0c357)

<a id="b-kitty-keyboard-protocol-keyboard-associated-text"></a>

#### [Including the typed letter inside a key report](../kitty-keyboard-protocol/keyboard/associated-text/README.md)

A program can ask for both the key identity and the letter it would type in one report. The demo taps A without Shift; the expected report contains 97 twice, for the key and for lowercase a.

**In practice.** Asking for typed text inside each key report lets an input box insert accented letters straight from the report while still spotting raw key shortcuts.

**Expected result.** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The observed report may spell out the default modifier as 1 between the two semicolons. ESC means the escape byte, and 0x0D means carriage return.

![Correct result for “Including the typed letter inside a key report”](../kitty-keyboard-protocol/keyboard/associated-text/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-1.md#c-102e037a899a)

<a id="b-kitty-keyboard-protocol-keyboard-base-layout-alternate-key"></a>

#### [A shortcut can report its US key position](../kitty-keyboard-protocol/keyboard/base-layout-alternate-key/README.md)

Changing the active layout changes which letter the key produces. The demo holds Ctrl and taps the US Y position while German is active. The report gives both letters, even though Shift is not held.

**In practice.** A shortcut defined by the position of a key on a US keyboard can stay under the same finger when you switch to a Cyrillic layout.

**Expected result.** The first byte line shows Kitty's expected report: 122 names lowercase Z and 121 names lowercase Y. The empty slot between the two colons means there is no shifted letter. The second line shows what the terminal actually sent. ESC names the escape byte.

![Correct result for “A shortcut can report its US key position”](../../results/media/db/db867be50ae54fcc3fee2781a6eee41f0621d23024b9436cf551e4211b4dc0a4.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-1.md#c-e4823daee5b5)

<a id="b-kitty-keyboard-protocol-keyboard-clear-selected-flags"></a>

#### [Turning off selected keyboard settings](../kitty-keyboard-protocol/keyboard/clear-selected-flags/README.md)

A program can turn off selected keyboard features without disturbing the others. The demo enables all five features, then removes features 1 and 2; the remaining settings add up to 28.

**In practice.** When leaving a drawing tool, a program turns off key-release reporting alone while keeping shortcut disambiguation switched on.

**Expected result.** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 2 8 u.

![Correct result for “Turning off selected keyboard settings”](../kitty-keyboard-protocol/keyboard/clear-selected-flags/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-1.md#c-a69b8482da6d)

<a id="b-kitty-keyboard-protocol-keyboard-detect-before-da1"></a>

#### [Does the terminal answer the keyboard question first?](../kitty-keyboard-protocol/keyboard/detect-before-da1/README.md)

Two questions go out together. A terminal that understands the keyboard question should answer it before giving its identity. An identity alone means no keyboard answer was seen within the window.

**In practice.** An editor can ask about keyboard support and then request a terminal identity. If only the identity comes back, it can keep using traditional key sequences.

**Expected result.** The demo shows the two questions in words and the actual reply bytes. Look for a number followed by u before the identity ending in c. Zero is a valid answer.

![Correct result for “Does the terminal answer the keyboard question first?”](../../results/media/70/7014556554ec4e9b4c9ca074efe66c6032a853c9daa9590509fa760da298893b.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-1.md#c-ae39a5a259e9)

<a id="b-kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords"></a>

#### [Distinguishing shortcuts from typed text](../kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords/README.md)

Disambiguation gives shortcuts and Escape explicit reports, so programs can distinguish them from characters with the same legacy bytes. Plain text and the default Enter, Tab and Backspace bytes stay unchanged. The demo uses one key tap: Tap Control+Space with disambiguation.

**In practice.** A shortcut recorder can capture Ctrl-Space and Ctrl-Shift combinations separately while letting ordinary letters pass straight into a text field.

**Expected result.** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Correct result for “Distinguishing shortcuts from typed text”](../../results/media/a2/a27399aea38d125f1883baca73f8352dec7137ee3299f5470a1b7b3ab7d64632.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 9 tests](kitty-terminal/_tests-1.md#c-c1a8b0122a2e)

<a id="b-kitty-keyboard-protocol-keyboard-disambiguated-control-i"></a>

#### [Telling Control-I apart from Tab](../kitty-keyboard-protocol/keyboard/disambiguated-control-i/README.md)

Control-I and Tab usually send the same character. The demo asks to tell them apart, then taps Control-I; the report should identify lowercase i as 105 and Control as 5.

**In practice.** With disambiguation on, an editor can bind Ctrl-I to jump forward in navigation history while keeping the Tab key free for indentation or completion.

**Expected result.** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Correct result for “Telling Control-I apart from Tab”](../kitty-keyboard-protocol/keyboard/disambiguated-control-i/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-1.md#c-1e14a19ecf64)

<a id="b-kitty-keyboard-protocol-keyboard-disambiguated-escape"></a>

#### [Telling Escape apart from the start of a command](../kitty-keyboard-protocol/keyboard/disambiguated-escape/README.md)

An Escape key can otherwise look like the beginning of a terminal command. The demo requests an unmistakable key report and taps Escape; the report should contain 27 instead of sending a lone escape byte.

**In practice.** A modal editor can leave insert mode as soon as you press Escape. It no longer has to wait to see whether the byte starts an arrow-key sequence.

**Expected result.** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Correct result for “Telling Escape apart from the start of a command”](../kitty-keyboard-protocol/keyboard/disambiguated-escape/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-1.md#c-d82b518a94fc)

<a id="b-kitty-keyboard-protocol-keyboard-editing-key-release-gated"></a>

#### [When Enter, Tab and Backspace report releases](../kitty-keyboard-protocol/keyboard/editing-key-release-gated/README.md)

Turning on event reporting alone does not make the editing keys report releases. They need both escape-code reporting for all keys and event reporting to send the extra release bytes. The demo uses one key tap: Tap and release Enter with both options on.

**In practice.** An editor that asks for release events can still read ordinary Tab and Enter bytes. To follow a held Backspace all the way to release, it has to request reports for every key as well.

**Expected result.** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Correct result for “When Enter, Tab and Backspace report releases”](../../results/media/30/30a2157f0096ef18a2fbd6fc60a12a3ace925b8792f230ce325b945cc36663d0.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 4 tests](kitty-terminal/_tests-1.md#c-2176a1e803e8)

<a id="b-kitty-keyboard-protocol-keyboard-functional-key-codes"></a>

#### [Codes for keys that do not type text](../kitty-keyboard-protocol/keyboard/functional-key-codes/README.md)

With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key. The demo uses one key tap: Tap and release F6.

**In practice.** In a music player, F6 can open the playlist and the Play key can start the selected track.

1. **Program sends** `ESC [ ? 1 l`. Use normal cursor keys
2. **Program sends** `ESC [ = 1 u`. Give ambiguous key presses distinct codes
3. **Person presses and releases** F6
4. **Terminal sends** `ESC [ 1 7 ~`. Kitty’s reference encoding

**Illustration.** ESC stands for the escape byte (0x1B). Spaces separate the bytes.

[Compare terminals on 66 tests](kitty-terminal/_tests-1.md#c-264845667920)

<a id="b-kitty-keyboard-protocol-keyboard-functional-key-table"></a>

#### [Keeping function-key endings distinct](../kitty-keyboard-protocol/keyboard/functional-key-table/README.md)

Not every key report ends in the letter u. The demo taps F3 with unambiguous reporting enabled; its report should contain 13 and end with a tilde.

**In practice.** Using a tilde ending for F3 reports keeps modified F3 presses distinct from cursor-position replies, which end with capital R.

**Expected result.** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Correct result for “Keeping function-key endings distinct”](../kitty-keyboard-protocol/keyboard/functional-key-table/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-1.md#c-e9dbec9e6239)

<a id="b-kitty-keyboard-protocol-keyboard-independent-screen-stacks"></a>

#### [Keeping main and alternate screen settings separate](../kitty-keyboard-protocol/keyboard/independent-screen-stacks/README.md)

A full-screen program has its own saved keyboard settings, separate from the normal screen. The demo temporarily switches screens and changes both settings, then returns and restores the normal screen setting to 1.

**In practice.** A shell can use simple key reports on the main screen while a game saves several combinations on the alternate screen. Restoring one set of choices leaves the other alone.

**Expected result.** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Correct result for “Keeping main and alternate screen settings separate”](../kitty-keyboard-protocol/keyboard/independent-screen-stacks/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-1.md#c-0a214c1273d3)

<a id="b-kitty-keyboard-protocol-keyboard-keypad-distinct-identity"></a>

#### [The number pad can report its own keys](../kitty-keyboard-protocol/keyboard/keypad-distinct-identity/README.md)

The same number-pad key can type a number or act as navigation. Reporting every key as an escape code keeps the keypad identity distinct at either Num Lock setting. The demo shows one gesture: Tap keypad 1 with Num Lock off.

**In practice.** In a 3D viewer, pressing 1 on the number pad can show the front view while 1 on the top row selects a tool.

1. **Program sends** `ESC [ ? 1 l`. Use normal cursor keys
2. **Program sends** `ESC [ = 8 u`. Send an escape code for every key
3. **Person presses** keypad 1
4. **Terminal sends** `ESC [ 5 7 4 2 4 u`. Kitty’s reference encoding

**Illustration.** ESC stands for the escape byte (0x1B). Spaces separate the bytes.

[Compare terminals on 19 tests](kitty-terminal/_tests-1.md#c-9773fa8901ca)

<a id="b-kitty-keyboard-protocol-keyboard-legacy-c0-keys"></a>

#### [Traditional Enter, Escape and Tab bytes](../kitty-keyboard-protocol/keyboard/legacy-c0-keys/README.md)

Enter, Escape, Backspace, Tab and Space can send a single byte rather than a named key report. The modifier combinations have their own legacy meanings. The demo uses one key tap: Tap Shift+Tab.

**In practice.** On an order form, Tab moves to the next field. Shift-Tab takes you back to correct a mistake.

1. **Program sends** `ESC [ ? 1 l`. Use normal cursor keys
2. **Program sends** `ESC [ = 0 u`. Turn off the kitty keyboard extensions
3. **Person presses and releases** Shift + Tab
4. **Terminal sends** `ESC [ Z`. Kitty’s reference encoding

**Illustration.** ESC stands for the escape byte (0x1B). Spaces separate the bytes.

[Compare terminals on 6 tests](kitty-terminal/_tests-1.md#c-0ce0b6a95479)

<a id="b-kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map"></a>

#### [Which bytes Control shortcuts send](../kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map/README.md)

Control changes selected letters, punctuation and digits into control bytes. Some digits retain their printable byte. The demo uses one key tap: Tap Control+I.

**In practice.** In a traditional terminal, Ctrl-I and Tab both send byte 9. Either key can complete a filename at the shell prompt.

1. **Program sends** `ESC [ ? 1 l`. Use normal cursor keys
2. **Program sends** `ESC [ = 0 u`. Turn off the kitty keyboard extensions
3. **Person presses and releases** Ctrl + I
4. **Terminal sends** `0x09`. Kitty’s reference encoding

**Illustration.** ESC stands for the escape byte (0x1B). Spaces separate the bytes.

[Compare terminals on 47 tests](kitty-terminal/_tests-1.md#c-e50e00bf52b0)

<a id="b-kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode"></a>

#### [Arrow keys in application mode](../kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode/README.md)

Application cursor mode changes the bytes of plain arrow, Home and End keys, but not their modified forms. The demo uses one key tap: Tap Up.

**In practice.** An older menu can recognise the familiar three-byte arrow sequences after it switches the cursor keys to application mode.

1. **Program sends** `ESC [ ? 1 h`. Switch the cursor keys to application mode
2. **Program sends** `ESC [ = 0 u`. Turn off the kitty keyboard extensions
3. **Person presses and releases** Up
4. **Terminal sends** `ESC O A`. Kitty’s reference encoding

**Illustration.** ESC stands for the escape byte (0x1B). Spaces separate the bytes.

[Compare terminals on 7 tests](kitty-terminal/_tests-1.md#c-1f6702a456d8)

<a id="b-kitty-keyboard-protocol-keyboard-legacy-enter-exception"></a>

#### [Keeping Enter usable with disambiguation](../kitty-keyboard-protocol/keyboard/legacy-enter-exception/README.md)

Making ambiguous shortcuts distinct should still let Enter submit a command. The demo taps Enter with that feature enabled; it should send the ordinary carriage-return byte, displayed as 0x0D.

**In practice.** Keeping plain Enter, Tab, and Backspace as single bytes under basic disambiguation lets you type a command and press Enter normally if an editor crashes before cleaning up.

**Expected result.** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Correct result for “Keeping Enter usable with disambiguation”](../kitty-keyboard-protocol/keyboard/legacy-enter-exception/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-1.md#c-3ef9ebb6056d)

<a id="b-kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys"></a>

#### [Arrow keys in normal mode](../kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys/README.md)

Without enhanced key reporting, the arrow, Home and End keys send cursor commands. A modifier adds a number to that command. The demo uses one key tap: Tap Up.

**In practice.** A command line can use Right to advance one letter and Ctrl-Right to skip a word, even with the newer key reports switched off.

**Expected result.** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Correct result for “Arrow keys in normal mode”](../../results/media/be/be15d8d77bf90d25ebce83fb9409e6c363814c76b57dfdf86c04584aee482639.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 7 tests](kitty-terminal/_tests-1.md#c-6c34f1f2b0c8)

<a id="b-kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys"></a>

#### [Traditional editing-key reports](../kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys/README.md)

Insert, Delete, Page Up, Page Down and Menu identify themselves with a number and a tilde. A modifier adds a second number. The demo uses one key tap: Tap Insert.

**In practice.** An editor can recognise Insert and switch between inserting new letters and typing over existing ones.

1. **Program sends** `ESC [ ? 1 l`. Use normal cursor keys
2. **Program sends** `ESC [ = 0 u`. Turn off the kitty keyboard extensions
3. **Person presses and releases** Insert
4. **Terminal sends** `ESC [ 2 ~`. Kitty’s reference encoding

**Illustration.** ESC stands for the escape byte (0x1B). Spaces separate the bytes.

[Compare terminals on 6 tests](kitty-terminal/_tests-1.md#c-14a047b54c75)

<a id="b-kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12"></a>

#### [Traditional function-key reports](../kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12/README.md)

The twelve function keys send short legacy reports. Depending on the key, the report ends in a letter or a tilde. The demo uses one key tap: Tap F3.

**In practice.** An older file manager can use F3 to view a file and F5 to copy it without first asking for special keyboard settings.

1. **Program sends** `ESC [ ? 1 l`. Use normal cursor keys
2. **Program sends** `ESC [ = 0 u`. Turn off the kitty keyboard extensions
3. **Person presses and releases** F3
4. **Terminal sends** `ESC O R`. Kitty’s reference encoding

**Illustration.** ESC stands for the escape byte (0x1B). Spaces separate the bytes.

[Compare terminals on 13 tests](kitty-terminal/_tests-1.md#c-5d9ba7ec43e2)

<a id="b-kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence"></a>

#### [Typing with the keypad in legacy mode](../kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence/README.md)

In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row. With Num Lock off it acts like the left arrow instead.

**In practice.** Typing figures on the number pad with Num Lock on in legacy mode produces the exact same digit characters as the number row at the top of the keyboard.

**Expected result.** The demo names the Num Lock-on gesture, shows 4 on the reference line, then shows what the terminal actually sent on the captured line.

![Correct result for “Typing with the keypad in legacy mode”](../../results/media/b4/b477c3cab589de4c768ab6365b9bb2575795db79c61a36c5ccc919c2481e5e82.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 19 tests](kitty-terminal/_tests-1.md#c-2abdcd84d905)

<a id="b-kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix"></a>

#### [Traditional shortcuts on printable keys](../kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix/README.md)

A modifier can turn a letter, digit or punctuation key into its shifted character, add an escape prefix, or send a control byte. Control and Shift together are checked as a contrast. The demo uses one key tap: Tap Shift+4.

**In practice.** On a US keyboard, Shift-4 types the dollar sign in $HOME. The shell gets the character directly.

1. **Program sends** `ESC [ ? 1 l`. Use normal cursor keys
2. **Program sends** `ESC [ = 0 u`. Turn off the kitty keyboard extensions
3. **Person presses and releases** Shift + 4
4. **Terminal sends** `$`. Kitty’s reference encoding

**Illustration.** ESC stands for the escape byte (0x1B). Spaces separate the bytes.

[Compare terminals on 48 tests](kitty-terminal/_tests-1.md#c-ce27ee79b631)

<a id="b-kitty-keyboard-protocol-keyboard-lock-modifier-bits"></a>

#### [Caps Lock and Num Lock in key reports](../kitty-keyboard-protocol/keyboard/lock-modifier-bits/README.md)

An escape-code report can name the active locks. A regular text key can still type ordinary text with a lock on. Turning the locks on and off also tests the lock keys themselves. The demo shows one gesture: Tap A with both locks off.

**In practice.** A password prompt can warn you that Caps Lock is on as soon as you type the first letter.

**Expected result.** When every key sends a report, 97 identifies the A key. The second number starts at one. Caps Lock adds 64 and Num Lock adds 128. With both locks off, the terminal leaves out the second number.

```
Locks       Report for A
Neither     ESC[97u
Caps Lock   ESC[97;65u
Num Lock    ESC[97;129u
Both        ESC[97;193u
```

**Illustration.** ESC stands for one escape byte. Each row shows just the A key. The test also checks what the terminal sends when you press the lock keys themselves.

[Compare terminals on 3 tests](kitty-terminal/_tests-1.md#c-ac304c9a40fb) · [Next 1 test](kitty-terminal/_tests-2.md#c-18b15cde0c65)

<a id="b-kitty-keyboard-protocol-keyboard-modifier-as-key"></a>

#### [When a modifier reports itself](../kitty-keyboard-protocol/keyboard/modifier-as-key/README.md)

Tapping a modifier is normally silent. Asking for every key as an escape code can report the modifier itself, and enabling event types can report its release too. The demo shows one gesture: Tap and release left Shift.

**In practice.** A push-to-talk program can open the microphone when you press Left Shift on its own and mute it when you release the key.

**Expected result.** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![Correct result for “When a modifier reports itself”](../../results/media/eb/eb50d62b9bc9939bf86d233fdfb49c6015c8d4c6f13d436c95c2ab7d62b42777.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 17 tests](kitty-terminal/_tests-2.md#c-aec12695613f)

<a id="b-kitty-keyboard-protocol-keyboard-modifier-mask"></a>

#### [Combining Shift and Control in a key report](../kitty-keyboard-protocol/keyboard/modifier-mask/README.md)

A key report can identify several held modifier keys together. The demo taps Control-Shift-I; it should identify lowercase i as 105 and the two held modifiers together as 6.

**In practice.** Combining held modifier bits into one number lets an editor bind Ctrl-Shift-I to an inspector panel while keeping Ctrl-I for another action.

**Expected result.** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Correct result for “Combining Shift and Control in a key report”](../kitty-keyboard-protocol/keyboard/modifier-mask/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-2.md#c-708bc7b9322f)

<a id="b-kitty-keyboard-protocol-keyboard-multi-pop"></a>

#### [Restoring several saved settings at once](../kitty-keyboard-protocol/keyboard/multi-pop/README.md)

A program can discard several temporary keyboard settings in one operation. The demo saves 1 and then 3, uses 9, and restores two levels at once; the answer should contain 1.

**In practice.** Closing two nested pop-up panels at once restores the underlying editor's keyboard settings in a single two-level pop command.

**Expected result.** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Correct result for “Restoring several saved settings at once”](../kitty-keyboard-protocol/keyboard/multi-pop/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-2.md#c-71601690668d)

<a id="b-kitty-keyboard-protocol-keyboard-nested-stack"></a>

#### [Restoring nested keyboard settings in order](../kitty-keyboard-protocol/keyboard/nested-stack/README.md)

Programs can save settings inside other temporary settings, like putting one bookmark inside another. The demo saves 1 and then 3, uses 9, and restores 3 followed by 1.

**In practice.** A file manager can open an editor that wants different key reports. Closing the editor restores the file manager’s shortcuts.

**Expected result.** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Correct result for “Restoring nested keyboard settings in order”](../kitty-keyboard-protocol/keyboard/nested-stack/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-2.md#c-7c4924b85a08)

<a id="b-kitty-keyboard-protocol-keyboard-or-flags"></a>

#### [Adding keyboard settings without clearing others](../kitty-keyboard-protocol/keyboard/or-flags/README.md)

A program can enable additional keyboard features without losing those already enabled. The demo starts with feature 1 and adds features 2 and 8; the answer should contain their combined value, 11.

**In practice.** An embedded key-shortcut recorder adds release reporting on top of the active settings without switching off features the surrounding application already enabled.

**Expected result.** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 1 u.

![Correct result for “Adding keyboard settings without clearing others”](../kitty-keyboard-protocol/keyboard/or-flags/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-2.md#c-382dbde5d647)

<a id="b-kitty-keyboard-protocol-keyboard-pop-default-one"></a>

#### [Restoring one saved keyboard setting](../kitty-keyboard-protocol/keyboard/pop-default-one/README.md)

A program can restore its last saved keyboard settings. The demo saves setting 1, temporarily uses 8, and restores one saved setting without specifying a count; the answer should contain 1.

**In practice.** An editor that saved the keyboard settings once can omit the count when it asks for them back.

**Expected result.** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 1 u.

![Correct result for “Restoring one saved keyboard setting”](../kitty-keyboard-protocol/keyboard/pop-default-one/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-2.md#c-9f20fd883028)

<a id="b-kitty-keyboard-protocol-keyboard-push-default-zero"></a>

#### [Saving settings with a temporary empty mask](../kitty-keyboard-protocol/keyboard/push-default-zero/README.md)

A program can save the current keyboard settings and temporarily turn all extra features off. The demo saves setting 9, checks that the temporary setting is 0, then restores 9.

**In practice.** An editor can give an older utility traditional key sequences for the duration of one command, then return to its own shortcuts.

**Expected result.** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Correct result for “Saving settings with a temporary empty mask”](../kitty-keyboard-protocol/keyboard/push-default-zero/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-2.md#c-67469439750d)

<a id="b-kitty-keyboard-protocol-keyboard-query-current-flags"></a>

#### [Reading the current keyboard settings](../kitty-keyboard-protocol/keyboard/query-current-flags/README.md)

Programs can ask which keyboard features are enabled without changing them. The demo selects setting 9 and asks twice; the final answer should still contain 9.

**In practice.** After asking for enhanced keyboard features, a library asks the terminal which settings are currently active to check what was accepted.

**Expected result.** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 9 u.

![Correct result for “Reading the current keyboard settings”](../kitty-keyboard-protocol/keyboard/query-current-flags/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-2.md#c-c92260f0e134)

<a id="b-kitty-keyboard-protocol-keyboard-release-event"></a>

#### [Reporting when Escape is released](../kitty-keyboard-protocol/keyboard/release-event/README.md)

A program can ask when a key is released, not just when it is pressed. The demo taps Escape; the expected bytes contain a press report followed by a release report whose event number is 3.

**In practice.** A game keeps a vehicle accelerating smoothly from the initial key-press report until the matching key-release report arrives.

**Expected result.** The Gesture line names the injected key action. Expected escaped bytes spells out the invisible input; Observed escaped bytes must show the captured input, not a PASS word. The two byte lines should match. ESC means the escape byte, and 0x0D means carriage return.

![Correct result for “Reporting when Escape is released”](../kitty-keyboard-protocol/keyboard/release-event/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-2.md#c-20eb7257f669)

<a id="b-kitty-keyboard-protocol-keyboard-repeat-event"></a>

#### [Distinguishing a repeated key from its first press](../kitty-keyboard-protocol/keyboard/repeat-event/README.md)

Holding Escape sends a first press, then repeats, then a release. With event types enabled a program can tell them apart. The library cross-check encodes explicit events; it does not measure a physical hold.

**In practice.** An editor can let a held arrow key move through a line while treating a long press on Undo as a single edit.

**Expected result.** The Gesture line says to hold Escape once. The observed bytes start with ESC \[ 27 u (or an explicit first press), followed by one or more reports ending in :2u and a final :3u. The number of repeats can vary. On the repeat-off control there are none.

![Correct result for “Distinguishing a repeated key from its first press”](../../results/media/aa/aa40ecf435bed57bc3357fb23339adfcdb6d7e51e647a96c287975c930cc5dcb.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-2.md#c-a7a1416c5d7c)

<a id="b-kitty-keyboard-protocol-keyboard-replace-flags"></a>

#### [Replacing keyboard settings](../kitty-keyboard-protocol/keyboard/replace-flags/README.md)

A program can replace its keyboard settings instead of adding to them. The demo tries several settings, including turning them all off, and finishes with setting 8; the answer should contain 8.

**In practice.** A program switching between a text-entry box and a game canvas replaces its active keyboard settings in one step without growing the saved stack.

**Expected result.** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 8 u.

![Correct result for “Replacing keyboard settings”](../kitty-keyboard-protocol/keyboard/replace-flags/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-2.md#c-fd3a1c92f337)

<a id="b-kitty-keyboard-protocol-keyboard-shifted-alternate-key"></a>

#### [How Shift changes a shortcut report](../kitty-keyboard-protocol/keyboard/shifted-alternate-key/README.md)

Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. Other terminals may omit the uppercase letter. The demo uses one key tap: Tap and release I while holding Ctrl and Shift.

**In practice.** Reporting both the unshifted and shifted characters when Ctrl and Shift are held lets shortcuts such as Ctrl-Shift-I or Ctrl-Plus match reliably across layouts.

**Expected result.** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

![Correct result for “How Shift changes a shortcut report”](../../results/media/38/38f719854e088c22b4b54c2a6078320ed6a472ec5f16f160065563418dce9de6.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-2.md#c-05944b5849f6)

<a id="b-kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest"></a>

#### [Which keyboard settings survive when the history fills up?](../kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest/README.md)

Think of eight spaces for saved settings. Adding a ninth should keep the newest eight in order and forget the oldest. The test also checks ordinary restoration while there is still room.

**In practice.** If a program keeps saving settings without restoring them, the most recent eight are still available. A caller several levels back may have to set its preferences again.

**Expected result.** The demo labels the expected countdown. Each reply is checked on the way down from 9 to 2. The final line should show a zero instead of 1.

![Correct result for “Which keyboard settings survive when the history fills up?”](../../results/media/3f/3f650eca3b0f0c84c811b68f47445e7879b1f5d3835aa135852ebb2a94193a98.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-2.md#c-c7a93a87e963)

<a id="b-kitty-keyboard-protocol-keyboard-stack-underflow"></a>

#### [Resetting settings after popping past saved levels](../kitty-keyboard-protocol/keyboard/stack-underflow/README.md)

Restoring more saved keyboard settings than exist should turn all extra features off. The demo saves one level, restores two, and tries once more; both final answers should contain 0.

**In practice.** A recovery script that pops far more levels than were saved leaves the keyboard cleanly reset to zero with all extra reporting turned off.

**Expected result.** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 0 u.

![Correct result for “Resetting settings after popping past saved levels”](../kitty-keyboard-protocol/keyboard/stack-underflow/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-2.md#c-d3d7c329df8b)

<a id="b-kitty-keyboard-protocol-keyboard-super-hyper-meta-mask"></a>

#### [Separate bits for Super, Hyper and Meta](../kitty-keyboard-protocol/keyboard/super-hyper-meta-mask/README.md)

Super, Hyper and Meta each have their own modifier bit. Pressing them together combines those bits, and reporting all keys also identifies the modifier keys themselves. The demo shows one gesture: Tap A while holding Super.

**In practice.** A shortcut editor can assign Super-T, Hyper-T and Meta-T to three different commands if the desktop passes the keys through.

**Expected result.** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![Correct result for “Separate bits for Super, Hyper and Meta”](../../results/media/d2/d2680b45fadfbd74f0165f5fa4dddc28b6c4d35616bade18f4a28019a6d69a18.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 5 tests](kitty-terminal/_tests-2.md#c-be3562e8dedc)

</details>

<a id="from-kitty-graphics-protocol"></a>

<details><summary>From kitty graphics · 8 behaviours</summary>

- [Red, green and blue squares on an otherwise blank screen](#b-kitty-graphics-protocol-graphics-opaque-rgb-placement)
- [Trying a tiny picture without keeping it](#b-kitty-graphics-protocol-graphics-query-rgb-replies)
- [Rejecting two conflicting picture identifiers](#b-kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix)
- [A trial picture is not saved for later display](#b-kitty-graphics-protocol-graphics-query-does-not-store)
- [Saving a picture without asking to show it](#b-kitty-graphics-protocol-graphics-transmission-acknowledged)
- [Acknowledging a request to show a saved red square](#b-kitty-graphics-protocol-graphics-placement-acknowledged)
- [Asking for a picture that was never saved](#b-kitty-graphics-protocol-graphics-missing-image-enoent)
- [Removing a saved picture so it cannot be shown again](#b-kitty-graphics-protocol-graphics-delete-frees-image)

<a id="b-kitty-graphics-protocol-graphics-opaque-rgb-placement"></a>

#### [Red, green and blue squares on an otherwise blank screen](../kitty-graphics-protocol/graphics/opaque-rgb-placement/README.md)

Programs can draw pictures at the text cursor. This test clears the screen, hides the cursor and puts one solid red, one solid green and one solid blue square in a row, using small raw pictures rather than image files. Nothing else is written on the screen, so the squares carry no labels there; the labelled illustration on this page shows where each one belongs. A reply from the terminal only confirms that it accepted a picture, so the squares themselves are checked.

**In practice.** A file browser can put a thumbnail beside each file name. Even a one-cell offset could make a picture appear beside the wrong file.

**Expected result.** Three solid squares, each 16 pixels across and 16 pixels high, start on row 12. Red starts in column 10, green in column 20 and blue in column 30. The rest of the screen stays blank.

```
        Column 10 Column 20 Column 30
        ↓         ↓         ↓
Row 12  Red       Green     Blue
```

**Illustration.** Each arrow marks the top left corner of a square. Only the squares appear on the terminal.

![Correct result for “Red, green and blue squares on an otherwise blank screen”](../../results/media/3b/3b0bbef841ff809b1af7c8099cfccda4773c9de7d70202c0431622817bab5977.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-2.md#c-8e0cc3f3e0e5)

<a id="b-kitty-graphics-protocol-graphics-query-rgb-replies"></a>

#### [Trying a tiny picture without keeping it](../kitty-graphics-protocol/graphics/query-rgb-replies/README.md)

A program can send one red dot as a trial picture. The terminal should report that it understood the dot without keeping an image. Here replies are explicitly enabled.

**In practice.** At startup, a file manager sends a tiny one-pixel trial image with the query action to check whether inline graphics work before falling back to block characters.

**Expected result.** The picture trial is invisible. Expected reply and Observed reply should both identify the trial image and end in OK. The terminal is also asked to identify itself after the trial so a missing graphics reply cannot leave the program waiting indefinitely.

![Correct result for “Trying a tiny picture without keeping it”](../kitty-graphics-protocol/graphics/query-rgb-replies/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-2.md#c-04963d68f4ee)

<a id="b-kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix"></a>

#### [Rejecting two conflicting picture identifiers](../kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix/README.md)

A picture request cannot name both an exact image and an image number. This trial deliberately supplies both and checks the standard error name, not the terminal-specific explanation.

**In practice.** If a picture request contains two conflicting identifiers, the error tells the viewer to correct the request before trying again.

**Expected result.** No picture should be drawn. Expected reply names EINVAL, and Observed reply should begin with the same identifier fields and EINVAL error name. Any explanation after the error name can differ or be absent.

![Correct result for “Rejecting two conflicting picture identifiers”](../kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-2.md#c-5bb32351f9d7)

<a id="b-kitty-graphics-protocol-graphics-query-does-not-store"></a>

#### [A trial picture is not saved for later display](../kitty-graphics-protocol/graphics/query-does-not-store/README.md)

Trying a picture is different from saving it. After a successful trial, this program asks to display that same image; the terminal should say that there is no saved image.

**In practice.** A thumbnail viewer can try out the protocol without leaving a test image in the terminal. It must upload the real picture before asking to show it.

**Expected result.** No picture should be drawn. The trial first receives OK. Expected reply then names ENOENT for the attempted display, and Observed reply should start with that same image, placement and error name.

![Correct result for “A trial picture is not saved for later display”](../kitty-graphics-protocol/graphics/query-does-not-store/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-2.md#c-c7996172f037)

<a id="b-kitty-graphics-protocol-graphics-transmission-acknowledged"></a>

#### [Saving a picture without asking to show it](../kitty-graphics-protocol/graphics/transmission-acknowledged/README.md)

Programs can upload a small picture now and display it later. This trial sends a two-by-two red picture using the save-only action and asks for an acknowledgement.

**In practice.** A slide viewer can upload the next picture in advance and wait for confirmation before changing slides.

**Expected result.** Only the text labels should be visible; this is a save-only request, not a display request. Expected reply and Observed reply should identify the saved image and end in OK. This reply check does not prove that a picture can be drawn.

![Correct result for “Saving a picture without asking to show it”](../kitty-graphics-protocol/graphics/transmission-acknowledged/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-2.md#c-6b3d5c90b553)

<a id="b-kitty-graphics-protocol-graphics-placement-acknowledged"></a>

#### [Acknowledging a request to show a saved red square](../kitty-graphics-protocol/graphics/placement-acknowledged/README.md)

After saving a two-by-two red picture, the program asks to put it at a labelled location. The reply should name both the picture and this particular placement.

**In practice.** A program can put the same status icon in four pane headers. The placement number tells it which copy each reply refers to.

**Expected result.** A tiny red square should sit at row 12, column 10, immediately below the location label. Expected reply and Observed reply should end in OK and name the same image and placement. The scored claim here is the reply, not the square appearance.

![Correct result for “Acknowledging a request to show a saved red square”](../kitty-graphics-protocol/graphics/placement-acknowledged/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-2.md#c-ff725e9d47af)

<a id="b-kitty-graphics-protocol-graphics-missing-image-enoent"></a>

#### [Asking for a picture that was never saved](../kitty-graphics-protocol/graphics/missing-image-enoent/README.md)

An application may accidentally request an image the terminal does not have. The terminal should report a missing image rather than pretend the display request succeeded.

**In practice.** If the terminal discarded an older cached thumbnail to free memory, a missing-image reply tells the file manager to upload those pixels again.

**Expected result.** No picture should be drawn. Expected reply names ENOENT for the requested picture and placement, and Observed reply should begin with those same identifiers and error name. The explanation after the colon is not prescribed.

![Correct result for “Asking for a picture that was never saved”](../kitty-graphics-protocol/graphics/missing-image-enoent/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-2.md#c-e6fb0c0f2aac)

<a id="b-kitty-graphics-protocol-graphics-delete-frees-image"></a>

#### [Removing a saved picture so it cannot be shown again](../kitty-graphics-protocol/graphics/delete-frees-image/README.md)

The program saves a red picture, then deletes its stored data, not just a visible placement. A later attempt to show it should report that the picture is missing.

**In practice.** After you scroll past a directory of large photographs, a file viewer deletes the stored images by ID so the terminal frees their pixel memory.

**Expected result.** No picture should remain or appear. The upload first receives OK. After deletion, Expected reply names ENOENT for the display attempt, and Observed reply should begin with the same identifiers and error name.

![Correct result for “Removing a saved picture so it cannot be shown again”](../kitty-graphics-protocol/graphics/delete-frees-image/exemplar.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](kitty-terminal/_tests-2.md#c-77b7ecc4fafc)

</details>

<a id="results"></a>

## Results

**[Compare individual tests](kitty-terminal/_tests-1.md)** · [All targets](../../README.md). Select a terminal for its results or a count to see those tests.

| Terminal | Passed / applicable | Failed | Unsupported | Inconclusive | Blocked |
|---|--:|--:|--:|--:|--:|
| [Alacritty](kitty-terminal/alacritty.md) | [203/343](kitty-terminal/alacritty.md) | [117](kitty-terminal/alacritty.md#tests-failed) | [16](kitty-terminal/alacritty.md#tests-unsupported) | [6](kitty-terminal/alacritty.md#tests-inconclusive) | [1](kitty-terminal/alacritty.md#tests-blocked) |
| [common-term (cross-check)](kitty-terminal/common-term.md) | [64/343](kitty-terminal/common-term.md) | [189](kitty-terminal/common-term.md#tests-failed) | [38](kitty-terminal/common-term.md#tests-unsupported) | [47](kitty-terminal/common-term.md#tests-inconclusive) | [5](kitty-terminal/common-term.md#tests-blocked) |
| [contour](kitty-terminal/contour.md) | [202/343](kitty-terminal/contour.md) | [137](kitty-terminal/contour.md#tests-failed) | 0 | [1](kitty-terminal/contour.md#tests-inconclusive) | [3](kitty-terminal/contour.md#tests-blocked) |
| [foot](kitty-terminal/foot.md) | [219/345](kitty-terminal/foot.md) | [107](kitty-terminal/foot.md#tests-failed) | [16](kitty-terminal/foot.md#tests-unsupported) | [2](kitty-terminal/foot.md#tests-inconclusive) | [1](kitty-terminal/foot.md#tests-blocked) |
| [Ghostty](kitty-terminal/ghostty.md) | [220/345](kitty-terminal/ghostty.md) | [120](kitty-terminal/ghostty.md#tests-failed) | 0 | [1](kitty-terminal/ghostty.md#tests-inconclusive) | [4](kitty-terminal/ghostty.md#tests-blocked) |
| [libghostty-vt (engine)](kitty-terminal/ghostty-vt.md) | [204/345](kitty-terminal/ghostty-vt.md) | [64](kitty-terminal/ghostty-vt.md#tests-failed) | [2](kitty-terminal/ghostty-vt.md#tests-unsupported) | [50](kitty-terminal/ghostty-vt.md#tests-inconclusive) | [25](kitty-terminal/ghostty-vt.md#tests-blocked) |
| [kitty](kitty-terminal/kitty.md) | [248/345](kitty-terminal/kitty.md) | [95](kitty-terminal/kitty.md#tests-failed) | 0 | 0 | [2](kitty-terminal/kitty.md#tests-blocked) |
| [rio](kitty-terminal/rio.md) | [242/345](kitty-terminal/rio.md) | [96](kitty-terminal/rio.md#tests-failed) | 0 | [6](kitty-terminal/rio.md#tests-inconclusive) | [1](kitty-terminal/rio.md#tests-blocked) |
| [st](kitty-terminal/st.md) | [88/343](kitty-terminal/st.md) | [202](kitty-terminal/st.md#tests-failed) | [38](kitty-terminal/st.md#tests-unsupported) | [14](kitty-terminal/st.md#tests-inconclusive) | [1](kitty-terminal/st.md#tests-blocked) |
| [VT100 (emulated)](kitty-terminal/terminal-simulator-vt100.md) | [50/343](kitty-terminal/terminal-simulator-vt100.md) | [131](kitty-terminal/terminal-simulator-vt100.md#tests-failed) | [38](kitty-terminal/terminal-simulator-vt100.md#tests-unsupported) | [26](kitty-terminal/terminal-simulator-vt100.md#tests-inconclusive) | [98](kitty-terminal/terminal-simulator-vt100.md#tests-blocked) |
| [tmux in xterm](kitty-terminal/tmux-in-xterm.md) | [109/343](kitty-terminal/tmux-in-xterm.md) | [193](kitty-terminal/tmux-in-xterm.md#tests-failed) | [38](kitty-terminal/tmux-in-xterm.md#tests-unsupported) | [2](kitty-terminal/tmux-in-xterm.md#tests-inconclusive) | [1](kitty-terminal/tmux-in-xterm.md#tests-blocked) |
| [rxvt-unicode](kitty-terminal/urxvt.md) | [102/343](kitty-terminal/urxvt.md) | [183](kitty-terminal/urxvt.md#tests-failed) | [38](kitty-terminal/urxvt.md#tests-unsupported) | [19](kitty-terminal/urxvt.md#tests-inconclusive) | [1](kitty-terminal/urxvt.md#tests-blocked) |
| [WezTerm](kitty-terminal/wezterm.md) | [111/343](kitty-terminal/wezterm.md) | [196](kitty-terminal/wezterm.md#tests-failed) | [34](kitty-terminal/wezterm.md#tests-unsupported) | [1](kitty-terminal/wezterm.md#tests-inconclusive) | [1](kitty-terminal/wezterm.md#tests-blocked) |
| [WezTerm (kitty keys)](kitty-terminal/wezterm-kitty-keyboard.md) | [96/343](kitty-terminal/wezterm-kitty-keyboard.md) | [234](kitty-terminal/wezterm-kitty-keyboard.md#tests-failed) | [12](kitty-terminal/wezterm-kitty-keyboard.md#tests-unsupported) | 0 | [1](kitty-terminal/wezterm-kitty-keyboard.md#tests-blocked) |
| [xterm](kitty-terminal/xterm.md) | [116/343](kitty-terminal/xterm.md) | [187](kitty-terminal/xterm.md#tests-failed) | [38](kitty-terminal/xterm.md#tests-unsupported) | [1](kitty-terminal/xterm.md#tests-inconclusive) | [1](kitty-terminal/xterm.md#tests-blocked) |
| [xterm VT102](kitty-terminal/xterm-102.md) | [116/343](kitty-terminal/xterm-102.md) | [187](kitty-terminal/xterm-102.md#tests-failed) | [38](kitty-terminal/xterm-102.md#tests-unsupported) | [1](kitty-terminal/xterm-102.md#tests-inconclusive) | [1](kitty-terminal/xterm-102.md#tests-blocked) |
| [xterm VT220](kitty-terminal/xterm-220.md) | [116/343](kitty-terminal/xterm-220.md) | [187](kitty-terminal/xterm-220.md#tests-failed) | [38](kitty-terminal/xterm-220.md#tests-unsupported) | [1](kitty-terminal/xterm-220.md#tests-inconclusive) | [1](kitty-terminal/xterm-220.md#tests-blocked) |
| [xterm VT220 (8-bit)](kitty-terminal/xterm-220-8bit.md) | [116/343](kitty-terminal/xterm-220-8bit.md) | [187](kitty-terminal/xterm-220-8bit.md#tests-failed) | [38](kitty-terminal/xterm-220-8bit.md#tests-unsupported) | [1](kitty-terminal/xterm-220-8bit.md#tests-inconclusive) | [1](kitty-terminal/xterm-220-8bit.md#tests-blocked) |
| [xterm VT220 (German)](kitty-terminal/xterm-220-nrcs.md) | [116/343](kitty-terminal/xterm-220-nrcs.md) | [187](kitty-terminal/xterm-220-nrcs.md#tests-failed) | [38](kitty-terminal/xterm-220-nrcs.md#tests-unsupported) | [1](kitty-terminal/xterm-220-nrcs.md#tests-inconclusive) | [1](kitty-terminal/xterm-220-nrcs.md#tests-blocked) |
| [xterm VT220 (UDK)](kitty-terminal/xterm-220-udk.md) | [78/343](kitty-terminal/xterm-220-udk.md) | [226](kitty-terminal/xterm-220-udk.md#tests-failed) | [38](kitty-terminal/xterm-220-udk.md#tests-unsupported) | 0 | [1](kitty-terminal/xterm-220-udk.md#tests-blocked) |
| [xterm VT320](kitty-terminal/xterm-320.md) | [116/343](kitty-terminal/xterm-320.md) | [187](kitty-terminal/xterm-320.md#tests-failed) | [38](kitty-terminal/xterm-320.md#tests-unsupported) | [1](kitty-terminal/xterm-320.md#tests-inconclusive) | [1](kitty-terminal/xterm-320.md#tests-blocked) |
| [xterm VT420](kitty-terminal/xterm-420.md) | [116/343](kitty-terminal/xterm-420.md) | [187](kitty-terminal/xterm-420.md#tests-failed) | [38](kitty-terminal/xterm-420.md#tests-unsupported) | [1](kitty-terminal/xterm-420.md#tests-inconclusive) | [1](kitty-terminal/xterm-420.md#tests-blocked) |
| [xterm VT520](kitty-terminal/xterm-520.md) | [116/343](kitty-terminal/xterm-520.md) | [187](kitty-terminal/xterm-520.md#tests-failed) | [38](kitty-terminal/xterm-520.md#tests-unsupported) | [1](kitty-terminal/xterm-520.md#tests-inconclusive) | [1](kitty-terminal/xterm-520.md#tests-blocked) |
| [xterm VT525](kitty-terminal/xterm-525.md) | [116/343](kitty-terminal/xterm-525.md) | [187](kitty-terminal/xterm-525.md#tests-failed) | [38](kitty-terminal/xterm-525.md#tests-unsupported) | [1](kitty-terminal/xterm-525.md#tests-inconclusive) | [1](kitty-terminal/xterm-525.md#tests-blocked) |

The total includes unsupported, blocked and inconclusive tests. Unsupported applies to the requested feature or report. A blocked test lacked a prerequisite, confirmed input or a usable run. An inconclusive test ran without enough evidence for a verdict. Tests that do not apply to a configuration are excluded.

<details><summary>Compare whole behaviours from direct runs</summary>

A behaviour can involve several tests. This table groups them by behaviour and shows runs made for this standard. The totals above also count identical tests that the same terminal ran for other standards.

Each row covers one behaviour in kitty, the terminal. The columns follow the order of the [overview](../../README.md). Select a mark to open the terminal’s scorecard at that behaviour, or the behaviour’s name to open its page in the [behaviour library](../README.md). Each result comes from that terminal’s own scorecard for this standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has no result on that behaviour scorecard. The last row, “gave a definite result”, shows how many applicable behaviours gave a definite result for each terminal.

| behaviour | [Alacritty](../../results/alacritty/kitty-terminal.card.md) | [common-term · cross-checks only](../../results/common-term/kitty-terminal.card.md) | [contour](../../results/contour/kitty-terminal.card.md) | [foot](../../results/foot/kitty-terminal.card.md) | [Ghostty](../../results/ghostty/kitty-terminal.card.md) | [libghostty-vt](../../results/ghostty-vt/kitty-terminal.card.md) | [kitty](../../results/kitty/kitty-terminal.card.md) | [rio](../../results/rio/kitty-terminal.card.md) | [st](../../results/st/kitty-terminal.card.md) | [VT100 (emulated)](../../results/terminal-simulator-vt100/kitty-terminal.card.md) | [tmux in xterm](../../results/tmux-in-xterm/kitty-terminal.card.md) | [rxvt-unicode](../../results/urxvt/kitty-terminal.card.md) | [WezTerm](../../results/wezterm/kitty-terminal.card.md) | [wezterm-kitty-keyboard](../../results/wezterm-kitty-keyboard/kitty-terminal.card.md) | [xterm](../../results/xterm/kitty-terminal.card.md) | [xterm VT102](../../results/xterm-102/kitty-terminal.card.md) | [xterm VT220](../../results/xterm-220/kitty-terminal.card.md) | [xterm VT220 (8-bit)](../../results/xterm-220-8bit/kitty-terminal.card.md) | [xterm VT220 (German)](../../results/xterm-220-nrcs/kitty-terminal.card.md) | [xterm VT220 (UDK)](../../results/xterm-220-udk/kitty-terminal.card.md) | [xterm VT320](../../results/xterm-320/kitty-terminal.card.md) | [xterm VT420](../../results/xterm-420/kitty-terminal.card.md) | [xterm VT520](../../results/xterm-520/kitty-terminal.card.md) | [xterm VT525](../../results/xterm-525/kitty-terminal.card.md) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [Turning off bold without turning off faint](../kitty/sgr/sgr-221-resets-only-bold/README.md) <sub>`kitty/sgr/sgr-221-resets-only-bold`</sub> | [❔ not checked yet](../../results/alacritty/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold) |  | [❌](../../results/contour/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/foot/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/ghostty/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/ghostty-vt/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❔ not checked yet](../../results/rio/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❔ not checked yet](../../results/st/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❔ not checked yet](../../results/terminal-simulator-vt100/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/tmux-in-xterm/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❔ not checked yet](../../results/urxvt/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/wezterm/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/wezterm-kitty-keyboard/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/xterm/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/xterm-102/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/xterm-220/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/xterm-220-8bit/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/xterm-220-nrcs/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/xterm-220-udk/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/xterm-320/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/xterm-420/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/xterm-520/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold) | [❌](../../results/xterm-525/kitty-terminal.card.md#kitty-sgr-sgr-221-resets-only-bold) |
| [Turning off faint without turning off bold](../kitty/sgr/sgr-222-resets-only-faint/README.md) <sub>`kitty/sgr/sgr-222-resets-only-faint`</sub> |  |  |  |  |  | [❌](../../results/ghostty-vt/kitty-terminal.card.md#kitty-sgr-sgr-222-resets-only-faint) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-sgr-sgr-222-resets-only-faint) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Reporting a letter as a key rather than text](../kitty-keyboard-protocol/keyboard/all-keys-as-escape/README.md) <sub>`kitty-keyboard-protocol/keyboard/all-keys-as-escape`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-all-keys-as-escape) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-all-keys-as-escape) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Including a shifted shortcut identity](../kitty-keyboard-protocol/keyboard/alternate-key-identity/README.md) <sub>`kitty-keyboard-protocol/keyboard/alternate-key-identity`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-alternate-key-identity) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-alternate-key-identity) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Including the typed letter inside a key report](../kitty-keyboard-protocol/keyboard/associated-text/README.md) <sub>`kitty-keyboard-protocol/keyboard/associated-text`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-associated-text) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-associated-text) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [A shortcut can report its US key position](../kitty-keyboard-protocol/keyboard/base-layout-alternate-key/README.md) <sub>`kitty-keyboard-protocol/keyboard/base-layout-alternate-key`</sub> |  |  |  |  |  | [❔ not every required step measured](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-base-layout-alternate-key) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-base-layout-alternate-key) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Turning off selected keyboard settings](../kitty-keyboard-protocol/keyboard/clear-selected-flags/README.md) <sub>`kitty-keyboard-protocol/keyboard/clear-selected-flags`</sub> | [❌](../../results/alacritty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-clear-selected-flags) |  | [✅](../../results/contour/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-clear-selected-flags) | [✅](../../results/foot/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-clear-selected-flags) | [✅](../../results/ghostty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-clear-selected-flags) | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-clear-selected-flags) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-clear-selected-flags) | [✅](../../results/rio/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-clear-selected-flags) | [🚫](../../results/st/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-clear-selected-flags) | [🚫](../../results/terminal-simulator-vt100/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-clear-selected-flags) | [🚫](../../results/tmux-in-xterm/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-clear-selected-flags) | [🚫](../../results/urxvt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-clear-selected-flags) | [🚫](../../results/wezterm/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-clear-selected-flags) | [✅](../../results/wezterm-kitty-keyboard/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-clear-selected-flags) | [🚫](../../results/xterm/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-clear-selected-flags) | [🚫](../../results/xterm-102/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-clear-selected-flags) | [🚫](../../results/xterm-220/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-clear-selected-flags) | [🚫](../../results/xterm-220-8bit/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-clear-selected-flags) | [🚫](../../results/xterm-220-nrcs/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-clear-selected-flags) | [🚫](../../results/xterm-220-udk/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-clear-selected-flags) | [🚫](../../results/xterm-320/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-clear-selected-flags) | [🚫](../../results/xterm-420/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-clear-selected-flags) | [🚫](../../results/xterm-520/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-clear-selected-flags) | [🚫](../../results/xterm-525/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-clear-selected-flags) |
| [Does the terminal answer the keyboard question first?](../kitty-keyboard-protocol/keyboard/detect-before-da1/README.md) <sub>`kitty-keyboard-protocol/keyboard/detect-before-da1`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-detect-before-da1) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-detect-before-da1) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Distinguishing shortcuts from typed text](../kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords/README.md) <sub>`kitty-keyboard-protocol/keyboard/disambiguated-ascii-chords`</sub> |  |  |  |  |  | [❔ not every required step measured](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Telling Control-I apart from Tab](../kitty-keyboard-protocol/keyboard/disambiguated-control-i/README.md) <sub>`kitty-keyboard-protocol/keyboard/disambiguated-control-i`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-disambiguated-control-i) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-disambiguated-control-i) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Telling Escape apart from the start of a command](../kitty-keyboard-protocol/keyboard/disambiguated-escape/README.md) <sub>`kitty-keyboard-protocol/keyboard/disambiguated-escape`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-disambiguated-escape) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-disambiguated-escape) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [When Enter, Tab and Backspace report releases](../kitty-keyboard-protocol/keyboard/editing-key-release-gated/README.md) <sub>`kitty-keyboard-protocol/keyboard/editing-key-release-gated`</sub> |  |  |  |  |  | [❔ not every required step measured](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-editing-key-release-gated) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-editing-key-release-gated) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Codes for keys that do not type text](../kitty-keyboard-protocol/keyboard/functional-key-codes/README.md) <sub>`kitty-keyboard-protocol/keyboard/functional-key-codes`</sub> |  |  |  |  |  | [❔ not every required step measured](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes) | [❌](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-functional-key-codes) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Keeping function-key endings distinct](../kitty-keyboard-protocol/keyboard/functional-key-table/README.md) <sub>`kitty-keyboard-protocol/keyboard/functional-key-table`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-functional-key-table) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-functional-key-table) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Keeping main and alternate screen settings separate](../kitty-keyboard-protocol/keyboard/independent-screen-stacks/README.md) <sub>`kitty-keyboard-protocol/keyboard/independent-screen-stacks`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-independent-screen-stacks) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-independent-screen-stacks) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [The number pad can report its own keys](../kitty-keyboard-protocol/keyboard/keypad-distinct-identity/README.md) <sub>`kitty-keyboard-protocol/keyboard/keypad-distinct-identity`</sub> |  |  |  |  |  | [❔ not every required step measured](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-keypad-distinct-identity) | [❌](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-keypad-distinct-identity) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Traditional Enter, Escape and Tab bytes](../kitty-keyboard-protocol/keyboard/legacy-c0-keys/README.md) <sub>`kitty-keyboard-protocol/keyboard/legacy-c0-keys`</sub> |  |  |  |  |  | [❔ not every required step measured](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-legacy-c0-keys) | [❌](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-legacy-c0-keys) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Which bytes Control shortcuts send](../kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map/README.md) <sub>`kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map`</sub> |  |  |  |  |  | [❔ not every required step measured](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map) | [❌](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Arrow keys in application mode](../kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode/README.md) <sub>`kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode`</sub> |  |  |  |  |  | [❔ not every required step measured](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode) | [❌](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Keeping Enter usable with disambiguation](../kitty-keyboard-protocol/keyboard/legacy-enter-exception/README.md) <sub>`kitty-keyboard-protocol/keyboard/legacy-enter-exception`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-legacy-enter-exception) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-legacy-enter-exception) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Arrow keys in normal mode](../kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys/README.md) <sub>`kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys`</sub> |  |  |  |  |  | [❔ not every required step measured](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys) | [❌](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Traditional editing-key reports](../kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys/README.md) <sub>`kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys`</sub> |  |  |  |  |  | [❔ not every required step measured](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys) | [❌](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Traditional function-key reports](../kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12/README.md) <sub>`kitty-keyboard-protocol/keyboard/legacy-functional-f1-f12`</sub> |  |  |  |  |  | [❔ not every required step measured](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12) | [❌](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Typing with the keypad in legacy mode](../kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence/README.md) <sub>`kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence`</sub> |  |  |  |  |  | [❔ not every required step measured](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Traditional shortcuts on printable keys](../kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix/README.md) <sub>`kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix`</sub> |  |  |  |  |  | [❔ not every required step measured](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix) | [❌](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Caps Lock and Num Lock in key reports](../kitty-keyboard-protocol/keyboard/lock-modifier-bits/README.md) <sub>`kitty-keyboard-protocol/keyboard/lock-modifier-bits`</sub> |  |  |  |  |  | [❔ not every required step measured](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-lock-modifier-bits) | [❌](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-lock-modifier-bits) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [When a modifier reports itself](../kitty-keyboard-protocol/keyboard/modifier-as-key/README.md) <sub>`kitty-keyboard-protocol/keyboard/modifier-as-key`</sub> |  |  |  |  |  | [❔ not every required step measured](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-modifier-as-key) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-modifier-as-key) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Combining Shift and Control in a key report](../kitty-keyboard-protocol/keyboard/modifier-mask/README.md) <sub>`kitty-keyboard-protocol/keyboard/modifier-mask`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-modifier-mask) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-modifier-mask) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Restoring several saved settings at once](../kitty-keyboard-protocol/keyboard/multi-pop/README.md) <sub>`kitty-keyboard-protocol/keyboard/multi-pop`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-multi-pop) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-multi-pop) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Restoring nested keyboard settings in order](../kitty-keyboard-protocol/keyboard/nested-stack/README.md) <sub>`kitty-keyboard-protocol/keyboard/nested-stack`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-nested-stack) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-nested-stack) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Adding keyboard settings without clearing others](../kitty-keyboard-protocol/keyboard/or-flags/README.md) <sub>`kitty-keyboard-protocol/keyboard/or-flags`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-or-flags) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-or-flags) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Restoring one saved keyboard setting](../kitty-keyboard-protocol/keyboard/pop-default-one/README.md) <sub>`kitty-keyboard-protocol/keyboard/pop-default-one`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-pop-default-one) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-pop-default-one) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Saving settings with a temporary empty mask](../kitty-keyboard-protocol/keyboard/push-default-zero/README.md) <sub>`kitty-keyboard-protocol/keyboard/push-default-zero`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-push-default-zero) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-push-default-zero) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Reading the current keyboard settings](../kitty-keyboard-protocol/keyboard/query-current-flags/README.md) <sub>`kitty-keyboard-protocol/keyboard/query-current-flags`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-query-current-flags) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-query-current-flags) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Reporting when Escape is released](../kitty-keyboard-protocol/keyboard/release-event/README.md) <sub>`kitty-keyboard-protocol/keyboard/release-event`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-release-event) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-release-event) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Distinguishing a repeated key from its first press](../kitty-keyboard-protocol/keyboard/repeat-event/README.md) <sub>`kitty-keyboard-protocol/keyboard/repeat-event`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-repeat-event) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-repeat-event) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Replacing keyboard settings](../kitty-keyboard-protocol/keyboard/replace-flags/README.md) <sub>`kitty-keyboard-protocol/keyboard/replace-flags`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-replace-flags) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-replace-flags) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [How Shift changes a shortcut report](../kitty-keyboard-protocol/keyboard/shifted-alternate-key/README.md) <sub>`kitty-keyboard-protocol/keyboard/shifted-alternate-key`</sub> |  |  |  |  |  | [❔ not every required step measured](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-shifted-alternate-key) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-shifted-alternate-key) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Which keyboard settings survive when the history fills up?](../kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest/README.md) <sub>`kitty-keyboard-protocol/keyboard/stack-full-evicts-oldest`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-stack-full-evicts-oldest) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Resetting settings after popping past saved levels](../kitty-keyboard-protocol/keyboard/stack-underflow/README.md) <sub>`kitty-keyboard-protocol/keyboard/stack-underflow`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-stack-underflow) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-stack-underflow) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Separate bits for Super, Hyper and Meta](../kitty-keyboard-protocol/keyboard/super-hyper-meta-mask/README.md) <sub>`kitty-keyboard-protocol/keyboard/super-hyper-meta-mask`</sub> |  |  |  |  |  | [❔ not every required step measured](../../results/ghostty-vt/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-super-hyper-meta-mask) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-keyboard-protocol-keyboard-super-hyper-meta-mask) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Red, green and blue squares on an otherwise blank screen](../kitty-graphics-protocol/graphics/opaque-rgb-placement/README.md) <sub>`kitty-graphics-protocol/graphics/opaque-rgb-placement`</sub> |  |  |  |  |  | [❔ cannot be checked here](../../results/ghostty-vt/kitty-terminal.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-graphics-protocol-graphics-opaque-rgb-placement) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Trying a tiny picture without keeping it](../kitty-graphics-protocol/graphics/query-rgb-replies/README.md) <sub>`kitty-graphics-protocol/graphics/query-rgb-replies`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-graphics-protocol-graphics-query-rgb-replies) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Rejecting two conflicting picture identifiers](../kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix/README.md) <sub>`kitty-graphics-protocol/graphics/conflicting-identifiers-error-prefix`</sub> | [🚫](../../results/alacritty/kitty-terminal.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/common-term/kitty-terminal.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [❌](../../results/contour/kitty-terminal.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/foot/kitty-terminal.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [✅](../../results/ghostty/kitty-terminal.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/ghostty-vt/kitty-terminal.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [✅](../../results/rio/kitty-terminal.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/st/kitty-terminal.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/terminal-simulator-vt100/kitty-terminal.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/tmux-in-xterm/kitty-terminal.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/urxvt/kitty-terminal.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/wezterm/kitty-terminal.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/wezterm-kitty-keyboard/kitty-terminal.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/xterm/kitty-terminal.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/xterm-102/kitty-terminal.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/xterm-220/kitty-terminal.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/xterm-220-8bit/kitty-terminal.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/xterm-220-nrcs/kitty-terminal.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/xterm-220-udk/kitty-terminal.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/xterm-320/kitty-terminal.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/xterm-420/kitty-terminal.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/xterm-520/kitty-terminal.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) | [🚫](../../results/xterm-525/kitty-terminal.card.md#kitty-graphics-protocol-graphics-conflicting-identifiers-error-prefix) |
| [A trial picture is not saved for later display](../kitty-graphics-protocol/graphics/query-does-not-store/README.md) <sub>`kitty-graphics-protocol/graphics/query-does-not-store`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-graphics-protocol-graphics-query-does-not-store) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-graphics-protocol-graphics-query-does-not-store) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Saving a picture without asking to show it](../kitty-graphics-protocol/graphics/transmission-acknowledged/README.md) <sub>`kitty-graphics-protocol/graphics/transmission-acknowledged`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-graphics-protocol-graphics-transmission-acknowledged) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Acknowledging a request to show a saved red square](../kitty-graphics-protocol/graphics/placement-acknowledged/README.md) <sub>`kitty-graphics-protocol/graphics/placement-acknowledged`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-graphics-protocol-graphics-placement-acknowledged) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Asking for a picture that was never saved](../kitty-graphics-protocol/graphics/missing-image-enoent/README.md) <sub>`kitty-graphics-protocol/graphics/missing-image-enoent`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-graphics-protocol-graphics-missing-image-enoent) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Removing a saved picture so it cannot be shown again](../kitty-graphics-protocol/graphics/delete-frees-image/README.md) <sub>`kitty-graphics-protocol/graphics/delete-frees-image`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/kitty-terminal.card.md#kitty-graphics-protocol-graphics-delete-frees-image) | [✅](../../results/kitty/kitty-terminal.card.md#kitty-graphics-protocol-graphics-delete-frees-image) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| gave a definite result | 2 of 49 | 1 of 49 | 3 of 49 | 3 of 49 | 3 of 49 | 31 of 49 | 49 of 49 | 2 of 49 | 2 of 49 | 2 of 49 | 3 of 49 | 2 of 49 | 3 of 49 | 3 of 49 | 3 of 49 | 3 of 49 | 3 of 49 | 3 of 49 | 3 of 49 | 3 of 49 | 3 of 49 | 3 of 49 | 3 of 49 | 3 of 49 |

See also: [overview](../../README.md) · [test coverage](../coverage.md)

</details>
