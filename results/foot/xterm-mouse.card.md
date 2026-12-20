# How foot on an isolated Wayland display did against XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll)

foot running in a private headless sway display, with an 80-column, 24-row text area and fixed DejaVu Sans Mono fonts. Keys and primary-selection paste are delivered through Wayland; screenshots show the text area without window borders.

The newest results recorded outcomes for 13 behaviours: 11 pass, 2 fail.

<sub>Verification of the rules themselves: 9 verified; 4 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `foot` 1.28.0 · standard `xterm-mouse`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 13 behaviours in [XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll)](../../library/README.md#xterm-mouse).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Reporting a mouse press and release](#xterm-mouse-events-normal-reports-press-release) | The terminal is asked to report clicks, then the left button is pressed and released at column 4, row 2. |
| ❌ fail | [Finishing a mouse selection handshake](#xterm-mouse-events-highlight-handshake-completes) | The left button is held at column 4, row 2 over a line of text. |
| ✅ pass | [Reporting motion only while a button is held](#xterm-mouse-events-button-motion-requires-button) | A move without a button produces no input. |
| ✅ pass | [Reporting motion without a held button](#xterm-mouse-events-any-motion-reports-movement) | After positioning the pointer, the terminal is asked for all motion events. |
| ❌ fail | [Encoding a distant mouse column as UTF-8](#xterm-mouse-events-utf8-encodes-coordinates) | The window is widened to 120 columns. |
| ✅ pass | [Distinguishing mouse press from release](#xterm-mouse-events-sgr-encodes-press-release) | A left click at column 4, row 2 uses decimal coordinates. |
| ✅ pass | [Writing mouse coordinates as decimal numbers](#xterm-mouse-events-urxvt-encodes-coordinates) | A left click at column 4, row 2 produces decimal button values 32 for press and 35 for release, followed by the column and row. |
| ✅ pass | [Reporting mouse position in pixels](#xterm-mouse-events-sgr-pixel-uses-text-pixels) | The left button is clicked at pixel x=20, y=12 relative to the text area. |
| ✅ pass | [Reporting when the window loses and regains focus](#xterm-mouse-events-focus-reports-transitions) | With mouse tracking disabled and focus notifications enabled independently, moving focus away reports ESC \[ O and bringing it back reports ESC \[ I. |
| ✅ pass | [Turning mouse reporting on and off](#xterm-mouse-modes-mouse-tracking-modes-are-stored) | Programs such as editors, file managers and tmux ask the terminal to report mouse clicks and movement so the mouse can be used inside them. |
| ✅ pass | [Only one kind of mouse reporting at a time](#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | There are several kinds of mouse reporting: clicks only, clicks and dragging, or every movement. |
| ✅ pass | [Choosing how mouse reports are spelled](#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | Mouse reports can be spelled in several ways; the modern one (called SGR) works on any screen size, while older ones break on wide screens. |
| ✅ pass | [Asking to be told when the window gains or loses focus](#xterm-mouse-modes-focus-event-mode-is-stored) | A program can ask the terminal to tell it when the user switches to or away from the terminal window. |

<a id="xterm-mouse-events-normal-reports-press-release"></a>

## ✅ Reporting a mouse press and release

The terminal is asked to report clicks, then the left button is pressed and released at column 4, row 2. Two reports identify the press and release at that cell.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting a mouse press and release on foot on an isolated Wayland display (test demo)](../media/db/dba488c9541d6b04226c85304c99fbb113f2dc70dc5bfff119e91269372e35e5.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/normal-reports-press-release/README.md)

<sub>`xterm-mouse/events/normal-reports-press-release` · status verified · tests `xterm-mouse/events/normal-reports-press-release#scored` ✅, `xterm-mouse/events/normal-reports-press-release#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110308Z-7709`, single session with resets between cases, recorded 2026-12-19T11:03:08Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment cc8427e49ac9a924c1938f898eba4b2bc82837b891f3a45ee71159a35ca30b69.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-highlight-handshake-completes"></a>

## ❌ Finishing a mouse selection handshake

The left button is held at column 4, row 2 over a line of text. After its press report, the program supplies the allowed selection rows and starting point, then drags to column 6 before release. The final short selection report identifies column 6, row 2.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Finishing a mouse selection handshake on foot on an isolated Wayland display (test demo)](../media/7f/7f50ee07127bc3f2972f0d51c677c0f9b555c105b343db2250df3d44bd23b350.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ M 0x20 $ "`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ M 0x20 $ "`; it sent nothing

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/events/highlight-handshake-completes/README.md)

<sub>`xterm-mouse/events/highlight-handshake-completes` · status verified · tests `xterm-mouse/events/highlight-handshake-completes#scored` ❌, `xterm-mouse/events/highlight-handshake-completes#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T195749Z-44f1`, single cold capture, recorded 2026-12-19T19:57:49Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 432eb9d0d24b66baaf7bf0c7c9dfa65ab30b416ace780d21ff1c8327c6e852b0.
- Exact check for test `xterm-mouse/events/highlight-handshake-completes#scored`: expected `(:INPUT (:BYTES 27 91 77 32 36 34))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `xterm-mouse/events/highlight-handshake-completes#demo`: expected `(:INPUT (:BYTES 27 91 77 32 36 34))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-button-motion-requires-button"></a>

## ✅ Reporting motion only while a button is held

A move without a button produces no input. Holding the left button while moving one cell right produces a press, a motion report, and a release. The pointer is positioned before reporting is enabled.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting motion only while a button is held on foot on an isolated Wayland display (test demo)](../media/67/67b010d482fac9156921ac725cdbf3b77de41b3253767129f7c277a0a3b7fd92.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/button-motion-requires-button/README.md)

<sub>`xterm-mouse/events/button-motion-requires-button` · status verified · tests `xterm-mouse/events/button-motion-requires-button#scored` ✅, `xterm-mouse/events/button-motion-requires-button#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110308Z-7709`, single session with resets between cases, recorded 2026-12-19T11:03:08Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment cc8427e49ac9a924c1938f898eba4b2bc82837b891f3a45ee71159a35ca30b69.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-any-motion-reports-movement"></a>

## ✅ Reporting motion without a held button

After positioning the pointer, the terminal is asked for all motion events. Moving one cell right with no button held reports the new cell, column 5, row 2.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting motion without a held button on foot on an isolated Wayland display (test demo)](../media/d1/d1537de1eaae3ef77f4f48fec8acf5d5f6e6d4c1e0ed21e736e524c22c39dab3.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/any-motion-reports-movement/README.md)

<sub>`xterm-mouse/events/any-motion-reports-movement` · status verified · tests `xterm-mouse/events/any-motion-reports-movement#scored` ✅, `xterm-mouse/events/any-motion-reports-movement#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T195749Z-44f1`, single cold capture, recorded 2026-12-19T19:57:49Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 432eb9d0d24b66baaf7bf0c7c9dfa65ab30b416ace780d21ff1c8327c6e852b0.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-utf8-encodes-coordinates"></a>

## ❌ Encoding a distant mouse column as UTF-8

The window is widened to 120 columns. Clicking column 100, row 2 reports its column plus 32 as the two UTF-8 bytes 0xC2 0x84, for both press and release.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Encoding a distant mouse column as UTF-8 on foot on an isolated Wayland display (test demo)](../media/c7/c7b8d5183eeb918b2efa0a1b856936263c57873fdbae18b0661560a408d42a67.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ M 0x20 0xC2 0x84 " + ESC [ M # 0xC2 0x84 "`; it sent `ESC [ M 0x20 0x84 " + ESC [ M # 0x84 "`
- Test *demo*: expected the terminal to send `ESC [ M 0x20 0xC2 0x84 " + ESC [ M # 0xC2 0x84 "`; it sent `ESC [ M 0x20 0x84 " + ESC [ M # 0x84 "`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/events/utf8-encodes-coordinates/README.md)

<sub>`xterm-mouse/events/utf8-encodes-coordinates` · status verified · tests `xterm-mouse/events/utf8-encodes-coordinates#scored` ❌, `xterm-mouse/events/utf8-encodes-coordinates#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T195749Z-44f1`, single cold capture, recorded 2026-12-19T19:57:49Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 432eb9d0d24b66baaf7bf0c7c9dfa65ab30b416ace780d21ff1c8327c6e852b0.
- Exact check for test `xterm-mouse/events/utf8-encodes-coordinates#scored`: expected `(:INPUT (:BYTES 27 91 77 32 194 132 34 27 91 77 35 194 132 34))`; input bytes `ESC [ M 0x20 0x84 " + ESC [ M # 0x84 " (fail) [hex: 1B 5B 4D 20 84 22 1B 5B 4D 23 84 22] (gui)`
- Exact check for test `xterm-mouse/events/utf8-encodes-coordinates#demo`: expected `(:INPUT (:BYTES 27 91 77 32 194 132 34 27 91 77 35 194 132 34))`; input bytes `ESC [ M 0x20 0x84 " + ESC [ M # 0x84 " (fail) [hex: 1B 5B 4D 20 84 22 1B 5B 4D 23 84 22] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-sgr-encodes-press-release"></a>

## ✅ Distinguishing mouse press from release

A left click at column 4, row 2 uses decimal coordinates. The press ends with uppercase M and the release with lowercase m, both identifying the left button as zero.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Distinguishing mouse press from release on foot on an isolated Wayland display (test demo)](../media/41/41c54284ba3bcdad4cd65c102f72d5b578ef87592c1380d5eaac4d2e99067875.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/sgr-encodes-press-release/README.md)

<sub>`xterm-mouse/events/sgr-encodes-press-release` · status verified · tests `xterm-mouse/events/sgr-encodes-press-release#scored` ✅, `xterm-mouse/events/sgr-encodes-press-release#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110308Z-7709`, single session with resets between cases, recorded 2026-12-19T11:03:08Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment cc8427e49ac9a924c1938f898eba4b2bc82837b891f3a45ee71159a35ca30b69.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-urxvt-encodes-coordinates"></a>

## ✅ Writing mouse coordinates as decimal numbers

A left click at column 4, row 2 produces decimal button values 32 for press and 35 for release, followed by the column and row. This spelling originated in rxvt-unicode; xterm is an adoption cross-check.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Writing mouse coordinates as decimal numbers on foot on an isolated Wayland display (test demo)](../media/dd/dd26ba7d7f0479cfdf73703cc6f930b8a219b51f81fda32ce513593bd4147bae.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/urxvt-encodes-coordinates/README.md)

<sub>`xterm-mouse/events/urxvt-encodes-coordinates` · status verified · tests `xterm-mouse/events/urxvt-encodes-coordinates#scored` ✅, `xterm-mouse/events/urxvt-encodes-coordinates#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110308Z-7709`, single session with resets between cases, recorded 2026-12-19T11:03:08Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment cc8427e49ac9a924c1938f898eba4b2bc82837b891f3a45ee71159a35ca30b69.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-sgr-pixel-uses-text-pixels"></a>

## ✅ Reporting mouse position in pixels

The left button is clicked at pixel x=20, y=12 relative to the text area. The reports use one-based pixel coordinates 21 and 13, rather than character cell positions.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting mouse position in pixels on foot on an isolated Wayland display (test demo)](../media/c7/c796a762e432b520629fe10f98718ffac012500f9ca3b0fc0360a8046ef35607.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/sgr-pixel-uses-text-pixels/README.md)

<sub>`xterm-mouse/events/sgr-pixel-uses-text-pixels` · status verified · tests `xterm-mouse/events/sgr-pixel-uses-text-pixels#scored` ✅, `xterm-mouse/events/sgr-pixel-uses-text-pixels#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110308Z-7709`, single session with resets between cases, recorded 2026-12-19T11:03:08Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment cc8427e49ac9a924c1938f898eba4b2bc82837b891f3a45ee71159a35ca30b69.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-focus-reports-transitions"></a>

## ✅ Reporting when the window loses and regains focus

With mouse tracking disabled and focus notifications enabled independently, moving focus away reports ESC \[ O and bringing it back reports ESC \[ I.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting when the window loses and regains focus on foot on an isolated Wayland display (test demo)](../media/b7/b7c52651e0665627cc3ed992494291587576c43b470295d90b6ab030a42aa15f.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/focus-reports-transitions/README.md)

<sub>`xterm-mouse/events/focus-reports-transitions` · status verified · tests `xterm-mouse/events/focus-reports-transitions#demo` ✅, `xterm-mouse/events/focus-reports-transitions#scored` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T223410Z-c733`, primary cold run of a paired acquisition, recorded 2026-11-18T22:34:10Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 61bc66c005e4490dd858f79d968a8f4a1303b5830058c076308e475d24ad2b5c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-modes-mouse-tracking-modes-are-stored"></a>

## ✅ Turning mouse reporting on and off

Programs such as editors, file managers and tmux ask the terminal to report mouse clicks and movement so the mouse can be used inside them. They switch reporting on when they start and off when they exit; if the terminal does not keep track of the switch, clicks either never reach the program or keep arriving as garbage after it has gone.

**What you should see:** Mouse reporting of clicks (mode 1000) was switched on and the terminal was asked whether it is on. The line "Terminal answered:" must read "DECRQM says ?1000 is set (1)", like the line "Correct answer:" above it: the terminal's own report that the setting is on. "reset (2)" means the switch was ignored, "not recognised (0)" means the terminal has no such setting, and "(no answer)" means it cannot report settings at all.

![Turning mouse reporting on and off on foot on an isolated Wayland display (test demo)](../media/28/28509a28eb190a062f59f2bd240f8ed0f0b72361ef379ef3b9a1bfe6acba3f13.png)

*No screenshot was captured for this behaviour in this run.*

*No screenshot was captured for this behaviour in this run.*

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/modes/mouse-tracking-modes-are-stored/README.md)

<sub>`xterm-mouse/modes/mouse-tracking-modes-are-stored` · status Awaiting re-verification (recorded: verified) · tests `xterm-mouse/modes/mouse-tracking-modes-are-stored#demo` ✅, `xterm-mouse/modes/mouse-tracking-modes-are-stored#any-motion` ✅, `xterm-mouse/modes/mouse-tracking-modes-are-stored#button-motion` ✅, `xterm-mouse/modes/mouse-tracking-modes-are-stored#button-tracking` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T140048Z-8854`, primary cold run of a paired acquisition, recorded 2026-11-17T14:00:48Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 8662a9b05e7b9be52310de39384ee4c8e838df113cbc5e2ff5f17867100a2228.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-modes-mouse-protocols-are-mutually-exclusive"></a>

## ✅ Only one kind of mouse reporting at a time

There are several kinds of mouse reporting: clicks only, clicks and dragging, or every movement. A terminal uses one of them at a time, so switching on a new kind switches off the old one. A program that changes its mind about which kind it wants, or two programs in a row with different wishes, then get exactly what they asked for last.

**What you should see:** Reporting of clicks (setting 1000) was switched on, then reporting of clicks and dragging (setting 1002). The terminal was asked about both. For 1000 the line "Terminal answered:" must read "DECRQM says ?1000 is reset (2)" (switched off by the newer choice), and for 1002 "DECRQM says ?1002 is set (1)", each like the "Correct answer:" line above it. "set (1)" for 1000 means the terminal keeps both kinds on at once.

![Only one kind of mouse reporting at a time on foot on an isolated Wayland display (test demo)](../media/79/7958367c5abca25741a8ee4b40bc5b58b7f90f73a8e88a5f7c8b9bf38a666132.png)

*No screenshot was captured for this behaviour in this run.*

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/modes/mouse-protocols-are-mutually-exclusive/README.md)

<sub>`xterm-mouse/modes/mouse-protocols-are-mutually-exclusive` · status Awaiting re-verification (recorded: verified) · tests `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#demo` ✅, `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#motion-then-any` ✅, `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#button-then-motion` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T140120Z-0319`, primary cold run of a paired acquisition, recorded 2026-11-17T14:01:20Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 8662a9b05e7b9be52310de39384ee4c8e838df113cbc5e2ff5f17867100a2228.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-modes-mouse-encodings-are-mutually-exclusive"></a>

## ✅ Choosing how mouse reports are spelled

Mouse reports can be spelled in several ways; the modern one (called SGR) works on any screen size, while older ones break on wide screens. A program picks one spelling, and picking another replaces it, so the terminal never mixes two spellings that the program would misread.

**What you should see:** The modern spelling (setting 1006) was chosen and the terminal asked about it: the first "Terminal answered:" line must read "DECRQM says ?1006 is set (1)". Then another spelling (setting 1015) was chosen and the terminal asked about 1006 again: the second line must read "DECRQM says ?1006 is reset (2)". Each must match the "Correct answer:" line above it; "set (1)" on the second means the terminal keeps two spellings on at once.

![Choosing how mouse reports are spelled on foot on an isolated Wayland display (test demo)](../media/f2/f27e6476214a78fc0552a1192be4052d7a07c52543bde019fec05a4e38169756.png)

*No screenshot was captured for this behaviour in this run.*

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/modes/mouse-encodings-are-mutually-exclusive/README.md)

<sub>`xterm-mouse/modes/mouse-encodings-are-mutually-exclusive` · status Awaiting re-verification (recorded: verified) · tests `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#demo` ✅, `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#urxvt-replaces-sgr` ✅, `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#sgr-stored` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T140153Z-30db`, primary cold run of a paired acquisition, recorded 2026-11-17T14:01:53Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 8662a9b05e7b9be52310de39384ee4c8e838df113cbc5e2ff5f17867100a2228.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-modes-focus-event-mode-is-stored"></a>

## ✅ Asking to be told when the window gains or loses focus

A program can ask the terminal to tell it when the user switches to or away from the terminal window. Editors use this to reload files changed elsewhere, and to stop a blinking cursor while the window is in the background. The program switches the setting on when it starts and off when it exits.

**What you should see:** Focus reports (setting 1004) were switched on, then the terminal was asked whether they are on. The line "Terminal answered:" must read "DECRQM says ?1004 is set (1)", like the line "Correct answer:" above it. "reset (2)" means the switch was ignored, "not recognised (0)" that the terminal has no such setting.

![Asking to be told when the window gains or loses focus on foot on an isolated Wayland display (test demo)](../media/9d/9d7a1895d10e497396ccd8fcb0a56d0c0b5256f6a12598d38dc4e4b0854271f2.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/modes/focus-event-mode-is-stored/README.md)

<sub>`xterm-mouse/modes/focus-event-mode-is-stored` · status Awaiting re-verification (recorded: verified) · tests `xterm-mouse/modes/focus-event-mode-is-stored#demo` ✅, `xterm-mouse/modes/focus-event-mode-is-stored#stored` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T140214Z-8c94`, primary cold run of a paired acquisition, recorded 2026-11-17T14:02:14Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 8662a9b05e7b9be52310de39384ee4c8e838df113cbc5e2ff5f17867100a2228.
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
| xterm-mouse | 84.6% (11/13) | 100% (13/13) | 13 | 11 | 2 | 0 | 0 | 0 | 0 | 0 |
| xterm-mouse (own) | 84.6% (11/13) | 100% (13/13) | 13 | 11 | 2 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-mouse | — (7/9, n<10) | 100% (9/9) | 9 | 7 | 2 | 0 | 0 | 0 | 0 | 0 |
| xterm-mouse (own) | — (7/9, n<10) | 100% (9/9) | 9 | 7 | 2 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T195749Z-44f1`: single cold capture · no level limit · 3 behaviours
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
- Run `2026-12-19T110308Z-7709`: single session with resets between cases · no level limit · 5 behaviours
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
- Run `2026-11-18T223410Z-c733`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- Run `2026-11-18T223358Z-0e19`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- Run `2026-11-17T140214Z-8c94`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- Run `2026-11-17T140204Z-ae2f`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- Run `2026-11-17T140153Z-30db`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- Run `2026-11-17T140142Z-4d57`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- Run `2026-11-17T140131Z-8816`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- Run `2026-11-17T140120Z-0319`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- Run `2026-11-17T140110Z-f6b0`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- Run `2026-11-17T140059Z-0004`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- Run `2026-11-17T140048Z-8854`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- Run `2026-11-17T140038Z-9a32`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- Run `2026-11-17T140027Z-a4c1`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- Run `2026-11-17T140017Z-1d33`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
