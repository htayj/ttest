# How WezTerm with the kitty keyboard protocol turned on did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

The same WezTerm program as the default WezTerm subject, on a private display with a fixed font and a fresh configuration, except that its configuration turns on enable\_kitty\_keyboard. WezTerm leaves that protocol off unless asked, so this subject shows what WezTerm does when it is enabled. Results here are never merged with the default WezTerm subject.

The newest results recorded outcomes for 2 behaviours: 2 pass.

<sub>ttest scorecard · terminal `wezterm-kitty-keyboard` 0-unstable-2026-11-08 · standard `kitty-keyboard-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [A shortcut can report its US key position](#kitty-keyboard-protocol-keyboard-base-layout-alternate-key) | Changing the active layout changes which letter the key produces. |
| ❌ fail | [Distinguishing shortcuts from typed text](#kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords) | Disambiguation gives shortcuts and Escape explicit reports, so programs can distinguish them from characters with the same legacy bytes. |
| ❌ fail | [When Enter, Tab and Backspace report releases](#kitty-keyboard-protocol-keyboard-editing-key-release-gated) | Turning on event reporting alone does not make the editing keys report releases. |
| ❌ fail | [Codes for keys that do not type text](#kitty-keyboard-protocol-keyboard-functional-key-codes) | With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key. |
| ❌ fail | [The number pad can report its own keys](#kitty-keyboard-protocol-keyboard-keypad-distinct-identity) | The same number-pad key can type a number or act as navigation. |
| ❌ fail | [Traditional Enter, Escape and Tab bytes](#kitty-keyboard-protocol-keyboard-legacy-c0-keys) | Enter, Escape, Backspace, Tab and Space can send a single byte rather than a named key report. |
| ❌ fail | [Which bytes Control shortcuts send](#kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map) | Control changes selected letters, punctuation and digits into control bytes. |
| ❌ fail | [Arrow keys in application mode](#kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode) | Application cursor mode changes the bytes of plain arrow, Home and End keys, but not their modified forms. |
| ❌ fail | [Arrow keys in normal mode](#kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys) | Without enhanced key reporting, the arrow, Home and End keys send cursor commands. |
| ❌ fail | [Traditional editing-key reports](#kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys) | Insert, Delete, Page Up, Page Down and Menu identify themselves with a number and a tilde. |
| ❌ fail | [Traditional function-key reports](#kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12) | The twelve function keys send short legacy reports. |
| ❔ unobservable | [Typing with the keypad in legacy mode](#kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence) | In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row. |
| ❌ fail | [Traditional shortcuts on printable keys](#kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix) | A modifier can turn a letter, digit or punctuation key into its shifted character, add an escape prefix, or send a control byte. |
| ❌ fail | [Caps Lock and Num Lock in key reports](#kitty-keyboard-protocol-keyboard-lock-modifier-bits) | An escape-code report can name the active locks. |
| ❌ fail | [When a modifier reports itself](#kitty-keyboard-protocol-keyboard-modifier-as-key) | Tapping a modifier is normally silent. |
| ✅ pass | [How Shift changes a shortcut report](#kitty-keyboard-protocol-keyboard-shifted-alternate-key) | Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. |
| ❌ fail | [Separate bits for Super, Hyper and Meta](#kitty-keyboard-protocol-keyboard-super-hyper-meta-mask) | Super, Hyper and Meta each have their own modifier bit. |

<a id="kitty-keyboard-protocol-keyboard-base-layout-alternate-key"></a>

## ✅ A shortcut can report its US key position

Changing the active layout changes which letter the key produces. The demo holds Ctrl and taps the US Y position while German is active. The report gives both letters, even though Shift is not held.

**What you should see:** The first byte line shows Kitty's expected report: 122 names lowercase Z and 121 names lowercase Y. The empty slot between the two colons means there is no shifted letter. The second line shows what the terminal actually sent. ESC names the escape byte.

![A shortcut can report its US key position on WezTerm with the kitty keyboard protocol turned on (test demo)](pairs/2026-11-27T145755Z-8554/run.lisp.evidence/2026-11-27T145755Z-8554/1/2/captures/kitty-keyboard-protocol-keyboard-base-layout-alternate-key--demo.png)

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

<a id="kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords"></a>

## ❌ Distinguishing shortcuts from typed text

Disambiguation gives shortcuts and Escape explicit reports, so programs can distinguish them from characters with the same legacy bytes. Plain text and the default Enter, Tab and Backspace bytes stay unchanged. The demo uses one key tap: Tap Control+Space with disambiguation.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Distinguishing shortcuts from typed text on WezTerm with the kitty keyboard protocol turned on (test demo)](pairs/2026-11-27T110257Z-5724/run.lisp.evidence/2026-11-27T110257Z-5724/1/9/captures/kitty-keyboard-protocol-keyboard-disambiguated-ascii-chords--demo.png)

- Test *escape*: Neither cold run matched the expected response.
- Test *i*: Neither cold run matched the expected response.
- Test *digit-3*: Neither cold run matched the expected response.
- Test *space*: Neither cold run matched the expected response.

**What went wrong**

- Test *escape*: expected the terminal to send `ESC [ 2 7 u`; it sent `ESC [ 2 7 ; 1 u`
- Test *i*: expected the terminal to send `ESC 0x09`; it sent `ESC ESC 0x09`
- Test *digit-3*: expected the terminal to send `ESC ESC`; it sent `ESC ESC ESC`
- Test *space*: expected the terminal to send `0x00`; it sent `ESC [ 3 2 ; 5 u`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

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

<a id="kitty-keyboard-protocol-keyboard-editing-key-release-gated"></a>

## ❌ When Enter, Tab and Backspace report releases

Turning on event reporting alone does not make the editing keys report releases. They need both escape-code reporting for all keys and event reporting to send the extra release bytes. The demo uses one key tap: Tap and release Enter with both options on.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![When Enter, Tab and Backspace report releases on WezTerm with the kitty keyboard protocol turned on (test demo)](pairs/2026-11-27T110630Z-a82a/run.lisp.evidence/2026-11-27T110630Z-a82a/1/1/captures/kitty-keyboard-protocol-keyboard-editing-key-release-gated--demo.png)

- Test *demo*: Neither cold run matched the expected response.

**What went wrong**

- Test *demo*: expected the terminal to send `ESC [ 1 3 u + ESC [ 1 3 ; 1 : 3 u` or `ESC [ 1 3 ; 1 : 1 u + ESC [ 1 3 ; 1 : 3 u`; it sent `ESC [ 1 3 ; 1 u + ESC [ 1 3 ; 1 : 3 u`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 3. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/editing-key-release-gated/README.md)

<sub>`kitty-keyboard-protocol/keyboard/editing-key-release-gated` · status verified · tests `kitty-keyboard-protocol/keyboard/editing-key-release-gated#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T110630Z-a82a`, primary cold run of a paired acquisition, recorded 2026-11-27T11:06:30Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Exact check for test `kitty-keyboard-protocol/keyboard/editing-key-release-gated#demo`: expected `(:INPUT  (:ONE-OF (:BYTES 27 91 49 51 117 27 91 49 51 59 49 58 51 117)   (:BYTES 27 91 49 51 59 49 58 49 117 27 91 49 51 59 49 58 51 117)))`; input bytes `ESC [ 1 3 ; 1 u + ESC [ 1 3 ; 1 : 3 u (fail) [hex: 1B 5B 31 33 3B 31 75 1B 5B 31 33 3B 31 3A 33 75] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-functional-key-codes"></a>

## ❌ Codes for keys that do not type text

With ambiguous key encodings turned off, the terminal sends the defined code for each function, navigation, editing or media key. The demo uses one key tap: Tap and release F6.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

![Codes for keys that do not type text on WezTerm with the kitty keyboard protocol turned on (test demo)](pairs/2026-11-27T150526Z-18f9/run.lisp.evidence/2026-11-27T150526Z-18f9/1/7/captures/kitty-keyboard-protocol-keyboard-functional-key-codes--demo.png)

- Test *media-track-next*: Neither cold run matched the expected response.
- Test *media-track-previous*: Neither cold run matched the expected response.
- Test *media-record*: Neither cold run matched the expected response.
- Test *lower-volume*: Neither cold run matched the expected response.
- Test *raise-volume*: Neither cold run matched the expected response.
- Test *mute-volume*: Neither cold run matched the expected response.
- Test *demo*: Neither cold run matched the expected response.

**What went wrong**

- Test *media-track-next*: expected the terminal to send `ESC [ 5 7 4 3 5 u`; it sent nothing
- Test *media-track-previous*: expected the terminal to send `ESC [ 5 7 4 3 6 u`; it sent nothing
- Test *media-record*: expected the terminal to send `ESC [ 5 7 4 3 7 u`; it sent nothing
- Test *lower-volume*: expected the terminal to send `ESC [ 5 7 4 3 8 u`; it sent nothing
- Test *raise-volume*: expected the terminal to send `ESC [ 5 7 4 3 9 u`; it sent nothing
- Test *mute-volume*: expected the terminal to send `ESC [ 5 7 4 4 0 u`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ 1 7 ~`; it sent `ESC [ 1 7 ; 1 ~`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 65. Stimuli admitted: 6. Stimuli proven delivered: 6. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/functional-key-codes/README.md)

<sub>`kitty-keyboard-protocol/keyboard/functional-key-codes` · status draft · tests `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-next` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-previous` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#media-record` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#lower-volume` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#raise-volume` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#mute-volume` ❌, `kitty-keyboard-protocol/keyboard/functional-key-codes#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T150526Z-18f9`, primary cold run of a paired acquisition, recorded 2026-11-27T15:05:26Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-next`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 53 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-track-previous`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 54 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#media-record`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 55 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#lower-volume`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 56 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#raise-volume`: expected `(:INPUT (:BYTES 27 91 53 55 52 51 57 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#mute-volume`: expected `(:INPUT (:BYTES 27 91 53 55 52 52 48 117))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/functional-key-codes#demo`: expected `(:INPUT (:BYTES 27 91 49 55 126))`; input bytes `ESC [ 1 7 ; 1 ~ (fail) [hex: 1B 5B 31 37 3B 31 7E] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-keypad-distinct-identity"></a>

## ❌ The number pad can report its own keys

The same number-pad key can type a number or act as navigation. Reporting every key as an escape code keeps the keypad identity distinct at either Num Lock setting. The demo shows one gesture: Tap keypad 1 with Num Lock off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![The number pad can report its own keys on WezTerm with the kitty keyboard protocol turned on (test demo)](pairs/2026-11-27T151041Z-07db/run.lisp.evidence/2026-11-27T151041Z-07db/1/1/captures/kitty-keyboard-protocol-keyboard-keypad-distinct-identity--demo.png)

- Test *demo*: Neither cold run matched the expected response.

**What went wrong**

- Test *demo*: expected the terminal to send `ESC [ 5 7 4 2 4 u`; it sent `ESC [ 5 7 4 2 4 ; 1 u`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 18. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/keypad-distinct-identity/README.md)

<sub>`kitty-keyboard-protocol/keyboard/keypad-distinct-identity` · status draft · tests `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T151041Z-07db`, primary cold run of a paired acquisition, recorded 2026-11-27T15:10:41Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Exact check for test `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#demo`: expected `(:INPUT (:BYTES 27 91 53 55 52 50 52 117))`; input bytes `ESC [ 5 7 4 2 4 ; 1 u (fail) [hex: 1B 5B 35 37 34 32 34 3B 31 75] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-c0-keys"></a>

## ❌ Traditional Enter, Escape and Tab bytes

Enter, Escape, Backspace, Tab and Space can send a single byte rather than a named key report. The modifier combinations have their own legacy meanings. The demo uses one key tap: Tap Shift+Tab.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional Enter, Escape and Tab bytes on WezTerm with the kitty keyboard protocol turned on (test demo)](pairs/2026-11-27T110630Z-a82a/run.lisp.evidence/2026-11-27T110630Z-a82a/1/7/captures/kitty-keyboard-protocol-keyboard-legacy-c0-keys--demo.png)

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

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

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

![Which bytes Control shortcuts send on WezTerm with the kitty keyboard protocol turned on (test demo)](pairs/2026-11-27T112036Z-ae19/run.lisp.evidence/2026-11-27T112036Z-ae19/1/6/captures/kitty-keyboard-protocol-keyboard-legacy-ctrl-ascii-map--demo.png)

- Test *space*: Neither cold run matched the expected response.

**What went wrong**

- Test *space*: expected the terminal to send `0x00`; it sent `ESC [ 3 2 ; 5 u`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 46. Stimuli admitted: 5. Stimuli proven delivered: 5. Rows matched: 4.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#w` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#x` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#y` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#z` ✅, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#space` ❌, `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T112036Z-ae19`, primary cold run of a paired acquisition, recorded 2026-11-27T11:20:36Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#space`: expected `(:INPUT (:BYTES 0))`; input bytes `ESC [ 3 2 ; 5 u (fail) [hex: 1B 5B 33 32 3B 35 75] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode"></a>

## ❌ Arrow keys in application mode

Application cursor mode changes the bytes of plain arrow, Home and End keys, but not their modified forms. The demo uses one key tap: Tap Up.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Arrow keys in application mode on WezTerm with the kitty keyboard protocol turned on (test demo)](pairs/2026-11-27T112326Z-ebbf/run.lisp.evidence/2026-11-27T112326Z-ebbf/1/1/captures/kitty-keyboard-protocol-keyboard-legacy-cursor-key-mode--demo.png)

- Test *demo*: Neither cold run matched the expected response.

**What went wrong**

- Test *demo*: expected the terminal to send `ESC O A`; it sent `ESC [ 1 ; 1 A`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 6. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T112326Z-ebbf`, primary cold run of a paired acquisition, recorded 2026-11-27T11:23:26Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#demo`: expected `(:INPUT (:BYTES 27 79 65))`; input bytes `ESC [ 1 ; 1 A (fail) [hex: 1B 5B 31 3B 31 41] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys"></a>

## ❌ Arrow keys in normal mode

Without enhanced key reporting, the arrow, Home and End keys send cursor commands. A modifier adds a number to that command. The demo uses one key tap: Tap Up.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Arrow keys in normal mode on WezTerm with the kitty keyboard protocol turned on (test demo)](pairs/2026-11-27T112326Z-ebbf/run.lisp.evidence/2026-11-27T112326Z-ebbf/1/8/captures/kitty-keyboard-protocol-keyboard-legacy-functional-cursor-keys--demo.png)

- Test *up*: Neither cold run matched the expected response.
- Test *down*: Neither cold run matched the expected response.
- Test *left*: Neither cold run matched the expected response.
- Test *right*: Neither cold run matched the expected response.
- Test *home*: Neither cold run matched the expected response.
- Test *end*: This terminal's own key description (terminfo) has no entry for this chord, so there were no expected bytes to compare.
- Test *demo*: Neither cold run matched the expected response.

**What went wrong**

- Test *up*: expected the terminal to send `ESC [ A`; it sent `ESC [ 1 ; 1 A`
- Test *down*: expected the terminal to send `0x0A`; it sent `ESC [ 1 ; 1 B`
- Test *left*: expected the terminal to send `0x08`; it sent `ESC [ 1 ; 1 D`
- Test *right*: expected the terminal to send `ESC [ C`; it sent `ESC [ 1 ; 1 C`
- Test *home*: expected the terminal to send `ESC [ H` or `ESC [ 7 ~`; it sent `ESC [ 1 ; 1 H`
- Test *demo*: expected the terminal to send `ESC [ A`; it sent `ESC [ 1 ; 1 A`

**Why this could not be scored**

- Test *end*: the test could not confirm delivery of the input this check needs

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 6. Stimuli admitted: 6. Stimuli proven delivered: 6. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#up` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#down` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#left` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#right` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#home` ❌, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#end` ❔, `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T112326Z-ebbf`, primary cold run of a paired acquisition, recorded 2026-11-27T11:23:26Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Note from test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#end`: No pinned terminfo bytes for this key chord
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#up`: expected `(:INPUT (:BYTES 27 91 65))`; input bytes `ESC [ 1 ; 1 A (fail) [hex: 1B 5B 31 3B 31 41] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#down`: expected `(:INPUT (:BYTES 10))`; input bytes `ESC [ 1 ; 1 B (fail) [hex: 1B 5B 31 3B 31 42] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#left`: expected `(:INPUT (:BYTES 8))`; input bytes `ESC [ 1 ; 1 D (fail) [hex: 1B 5B 31 3B 31 44] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#right`: expected `(:INPUT (:BYTES 27 91 67))`; input bytes `ESC [ 1 ; 1 C (fail) [hex: 1B 5B 31 3B 31 43] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#home`: expected `(:INPUT (:ONE-OF (:BYTES 27 91 72) (:BYTES 27 91 55 126)))`; input bytes `ESC [ 1 ; 1 H (fail) [hex: 1B 5B 31 3B 31 48] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-functional-cursor-keys#demo`: expected `(:INPUT (:BYTES 27 91 65))`; input bytes `ESC [ 1 ; 1 A (fail) [hex: 1B 5B 31 3B 31 41] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys"></a>

## ❌ Traditional editing-key reports

Insert, Delete, Page Up, Page Down and Menu identify themselves with a number and a tilde. A modifier adds a second number. The demo uses one key tap: Tap Insert.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional editing-key reports on WezTerm with the kitty keyboard protocol turned on (test demo)](pairs/2026-11-27T112619Z-9944/run.lisp.evidence/2026-11-27T112619Z-9944/1/2/captures/kitty-keyboard-protocol-keyboard-legacy-functional-editing-keys--demo.png)

- Test *menu*: Neither cold run matched the expected response.
- Test *demo*: Neither cold run matched the expected response.

**What went wrong**

- Test *menu*: expected the terminal to send `ESC [ 1 ; 2 S`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ 2 ~`; it sent `ESC [ 2 ; 1 ~`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 5. Stimuli admitted: 1. Stimuli proven delivered: 1. Rows matched: 0.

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

![Traditional function-key reports on WezTerm with the kitty keyboard protocol turned on (test demo)](pairs/2026-11-27T112911Z-538a/run.lisp.evidence/2026-11-27T112911Z-538a/1/3/captures/kitty-keyboard-protocol-keyboard-legacy-functional-f1-f12--demo.png)

- Test *f11*: Neither cold run matched the expected response.
- Test *f12*: Neither cold run matched the expected response.
- Test *demo*: Neither cold run matched the expected response.

**What went wrong**

- Test *f11*: expected the terminal to send `ESC [ 2 3 ~`; it sent `ESC [ 2 3 ; 1 ~`
- Test *f12*: expected the terminal to send `ESC [ 2 4 ~`; it sent `ESC [ 2 4 ; 1 ~`
- Test *demo*: expected the terminal to send `ESC O R`; it sent `ESC [ 1 3 ; 1 ~`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 12. Stimuli admitted: 2. Stimuli proven delivered: 2. Rows matched: 0.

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

## ❔ Typing with the keypad in legacy mode

In legacy mode, keypad 4 with Num Lock on should type the same character as the 4 on the top row. With Num Lock off it acts like the left arrow instead.

**What you should see:** The demo names the Num Lock-on gesture, shows 4 on the reference line, then shows what the terminal actually sent on the captured line.

![Typing with the keypad in legacy mode on WezTerm with the kitty keyboard protocol turned on (test demo)](pairs/2026-11-27T151323Z-cb92/run.lisp.evidence/2026-11-27T151323Z-cb92/1/7/captures/kitty-keyboard-protocol-keyboard-legacy-keypad-equivalence--demo.png)

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 18. Stimuli admitted: 24. Stimuli proven delivered: 24. Rows matched: 6.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-divide` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-multiply` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-subtract` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-add` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-enter` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-equal` ✅, `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T151323Z-cb92`, primary cold run of a paired acquisition, recorded 2026-11-27T15:13:23Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix"></a>

## ❌ Traditional shortcuts on printable keys

A modifier can turn a letter, digit or punctuation key into its shifted character, add an escape prefix, or send a control byte. Control and Shift together are checked as a contrast. The demo uses one key tap: Tap Shift+4.

**What you should see:** The gesture is shown above two byte lines. The reference line gives Kitty's bytes and the captured line gives the actual bytes sent to the program. ESC names the escape byte; 0x-prefixed numbers are single bytes that cannot be printed as ordinary text.

![Traditional shortcuts on printable keys on WezTerm with the kitty keyboard protocol turned on (test demo)](pairs/2026-11-27T114540Z-cf21/run.lisp.evidence/2026-11-27T114540Z-cf21/1/3/captures/kitty-keyboard-protocol-keyboard-legacy-text-modifier-matrix--demo.png)

- Test *period*: Neither cold run matched the expected response.
- Test *slash*: Neither cold run matched the expected response.

**What went wrong**

- Test *period*: expected the terminal to send `ESC .`; it sent `ESC ESC .`
- Test *slash*: expected the terminal to send `ESC 0x1F`; it sent `ESC ESC 0x1F`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 47. Stimuli admitted: 10. Stimuli proven delivered: 10. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix/README.md)

<sub>`kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix` · status draft · tests `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#period` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#slash` ❌, `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T114540Z-cf21`, primary cold run of a paired acquisition, recorded 2026-11-27T11:45:40Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `57a3047647b684b1bea7e24c7fd7c645c4951ec7`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#period`: expected `(:INPUT (:BYTES 27 46))`; input bytes `ESC ESC . (fail) [hex: 1B 1B 2E] (gui)`
- Exact check for test `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#slash`: expected `(:INPUT (:BYTES 27 31))`; input bytes `ESC ESC 0x1F (fail) [hex: 1B 1B 1F] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-lock-modifier-bits"></a>

## ❌ Caps Lock and Num Lock in key reports

An escape-code report can name the active locks. A regular text key can still type ordinary text with a lock on. Turning the locks on and off also tests the lock keys themselves. The demo shows one gesture: Tap A with both locks off.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![Caps Lock and Num Lock in key reports on WezTerm with the kitty keyboard protocol turned on (test demo)](pairs/2026-11-27T151323Z-cb92/run.lisp.evidence/2026-11-27T151323Z-cb92/1/11/captures/kitty-keyboard-protocol-keyboard-lock-modifier-bits--demo.png)

- Test *caps-lock*: Neither cold run matched the expected response.
- Test *num-lock*: Neither cold run matched the expected response.
- Test *caps-lock-and-num-lock*: Neither cold run matched the expected response.
- Test *demo*: Neither cold run matched the expected response.

**What went wrong**

- Test *caps-lock*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *num-lock*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *caps-lock-and-num-lock*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`
- Test *demo*: expected the terminal to send `ESC [ 9 7 u`; it sent `a`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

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

![When a modifier reports itself on WezTerm with the kitty keyboard protocol turned on (test demo)](pairs/2026-11-27T151856Z-92d9/run.lisp.evidence/2026-11-27T151856Z-92d9/1/1/captures/kitty-keyboard-protocol-keyboard-modifier-as-key--demo.png)

- Test *demo*: Neither cold run matched the expected response.

**What went wrong**

- Test *demo*: expected the terminal to send `ESC [ 5 7 4 4 1 ; 2 u + ESC [ 5 7 4 4 1 ; 1 : 3 u` or `ESC [ 5 7 4 4 1 ; 2 : 1 u + ESC [ 5 7 4 4 1 ; 1 : 3 u`; it sent `ESC [ 5 7 4 4 1 ; 1 u + ESC [ 5 7 4 4 1 ; 2 : 3 u`

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

Rows expected: 16. Stimuli admitted: 0. Stimuli proven delivered: 0. Rows matched: 0.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/modifier-as-key/README.md)

<sub>`kitty-keyboard-protocol/keyboard/modifier-as-key` · status draft · tests `kitty-keyboard-protocol/keyboard/modifier-as-key#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-27T151856Z-92d9`, primary cold run of a paired acquisition, recorded 2026-11-27T15:18:56Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7fdfd41d6be087a88335f893a1797185a0e30a4b70cae9aabd6da029e8963082.
- Exact check for test `kitty-keyboard-protocol/keyboard/modifier-as-key#demo`: expected `(:INPUT  (:ONE-OF   (:BYTES 27 91 53 55 52 52 49 59 50 117 27 91 53 55 52 52 49 59 49 58 51 117)   (:BYTES 27 91 53 55 52 52 49 59 50 58 49 117 27 91 53 55 52 52 49 59 49 58 51    117)))`; input bytes `ESC [ 5 7 4 4 1 ; 1 u + ESC [ 5 7 4 4 1 ; 2 : 3 u (fail) [hex: 1B 5B 35 37 34 34 31 3B 31 75 1B 5B 35 37 34 34 31 3B 32 3A 33 75] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-keyboard-protocol-keyboard-shifted-alternate-key"></a>

## ✅ How Shift changes a shortcut report

Kitty reports both lowercase i and uppercase I for Ctrl+Shift+I, but only lowercase i for Ctrl+I. Other terminals may omit the uppercase letter. The demo uses one key tap: Tap and release I while holding Ctrl and Shift.

**What you should see:** The gesture is shown above two byte lines. The reference line lists the bytes expected from Kitty, and the captured line lists the bytes the terminal sent. ESC names the escape byte.

![How Shift changes a shortcut report on WezTerm with the kitty keyboard protocol turned on (test demo)](pairs/2026-11-27T151856Z-92d9/run.lisp.evidence/2026-11-27T151856Z-92d9/1/3/captures/kitty-keyboard-protocol-keyboard-shifted-alternate-key--demo.png)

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

<a id="kitty-keyboard-protocol-keyboard-super-hyper-meta-mask"></a>

## ❌ Separate bits for Super, Hyper and Meta

Super, Hyper and Meta each have their own modifier bit. Pressing them together combines those bits, and reporting all keys also identifies the modifier keys themselves. The demo shows one gesture: Tap A while holding Super.

**What you should see:** The gesture is followed by two byte lines. The reference line shows the bytes expected from Kitty. The captured line shows what the terminal actually sent. ESC names the escape byte.

![Separate bits for Super, Hyper and Meta on WezTerm with the kitty keyboard protocol turned on (test demo)](pairs/2026-11-27T151856Z-92d9/run.lisp.evidence/2026-11-27T151856Z-92d9/1/8/captures/kitty-keyboard-protocol-keyboard-super-hyper-meta-mask--demo.png)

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

The two runs did not measure every required step for this rule. The case results are shown, but this selection does not count toward either whole-rule score.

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

The **headline set** counts only behaviours whose sources have been checked and verified; the **provisional set** also counts behaviours still being verified, so it is less certain. Neither set counts behaviours awaiting re-verification.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

### Headline set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-keyboard-protocol | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-keyboard-protocol | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-11-27T151856Z-92d9`: primary cold run of a paired acquisition · no level limit · 3 behaviours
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
- Run `2026-11-27T151323Z-cb92`: primary cold run of a paired acquisition · no level limit · 2 behaviours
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
- Run `2026-11-27T150526Z-18f9`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- Run `2026-11-27T114540Z-cf21`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- Run `2026-11-27T112326Z-ebbf`: primary cold run of a paired acquisition · no level limit · 2 behaviours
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
- Run `2026-11-27T110630Z-a82a`: primary cold run of a paired acquisition · no level limit · 2 behaviours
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
- Run `2026-11-27T110257Z-5724`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
| `kitty-keyboard-protocol/keyboard/modifier-as-key#scroll-lock` | fail | missing |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-left` | fail | missing |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#alt-right` | fail | missing |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#both-control-keys` | fail | missing |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#control-left` | fail | missing |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#control-right` | fail | missing |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#hyper-right` | fail | missing |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level3-shift` | fail | missing |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#iso-level5-shift` | fail | missing |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#meta-right` | fail | missing |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-left` | fail | missing |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#shift-right` | fail | missing |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#super-left` | fail | missing |
| `kitty-keyboard-protocol/keyboard/modifier-as-key#super-right` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-0` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-1` | unobservable | missing |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-2` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-3` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-4` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-5` | unobservable | missing |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-6` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-7` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-8` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-9` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-keypad-equivalence#kp-decimal` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-0` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-1` | unobservable | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-2` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-3` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-4` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-5` | unobservable | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-6` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-7` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-8` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-9` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-add` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-decimal` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-divide` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-enter` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-equal` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-multiply` | fail | missing |
| `kitty-keyboard-protocol/keyboard/keypad-distinct-identity#kp-subtract` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#delete` | fail | missing |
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
| `kitty-keyboard-protocol/keyboard/functional-key-codes#media-fast-forward` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#media-pause` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#media-play` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#media-rewind` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#media-stop` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#menu` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#page-down` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#page-up` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#pause` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#print-screen` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#right` | fail | missing |
| `kitty-keyboard-protocol/keyboard/functional-key-codes#up` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#a` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#apostrophe` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#b` | fail | missing |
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
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#f` | fail | missing |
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
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#q` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#r` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#s` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#semicolon` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#t` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#u` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#v` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#w` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#x` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#y` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-text-modifier-matrix#z` | fail | missing |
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
| `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#delete` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#insert` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-down` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-functional-editing-keys#page-up` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#down` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#end` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#home` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#left` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#right` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-cursor-key-mode#up` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#at-sign` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#caret` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#digit-0` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#question-mark` | fail | missing |
| `kitty-keyboard-protocol/keyboard/legacy-ctrl-ascii-map#tilde` | fail | missing |
| `kitty-keyboard-protocol/keyboard/editing-key-release-gated#backspace` | fail | missing |
| `kitty-keyboard-protocol/keyboard/editing-key-release-gated#enter` | fail | missing |
| `kitty-keyboard-protocol/keyboard/editing-key-release-gated#tab` | fail | missing |

Prerequisite-blocked: 0. These cases did not execute; they are neither passes nor measured terminal failures.
