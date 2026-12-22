# How Genuine VT100 firmware (emulated) did against XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll)

terminal-simulator running DEC's original VT100 firmware on an emulated VT100 board, a base VT100 without the Advanced Video Option. It is an emulator, not the physical terminal, and its picture comes through a CRT effect, so it is slightly curved and glows. ttest uses it only as the original to compare with, never scores it as a product.

The newest results recorded outcomes for 13 behaviours: 8 fail, 5 unobservable. Of the unobservable ones: 5 not checked yet.

<sub>Verification of the rules themselves: 9 verified; 4 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `terminal-simulator-vt100` 0-unstable-2024-03-03 · standard `xterm-mouse`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 13 behaviours in [XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll)](../../library/README.md#xterm-mouse).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Reporting a mouse press and release](#xterm-mouse-events-normal-reports-press-release) | The terminal is asked to report clicks, then the left button is pressed and released at column 4, row 2. |
| ❌ fail | [Finishing a mouse selection handshake](#xterm-mouse-events-highlight-handshake-completes) | The left button is held at column 4, row 2 over a line of text. |
| ❌ fail | [Reporting motion only while a button is held](#xterm-mouse-events-button-motion-requires-button) | A move without a button produces no input. |
| ❌ fail | [Reporting motion without a held button](#xterm-mouse-events-any-motion-reports-movement) | After positioning the pointer, the terminal is asked for all motion events. |
| ❔ not checked yet | [Encoding a distant mouse column as UTF-8](#xterm-mouse-events-utf8-encodes-coordinates) | The window is widened to 120 columns.<br>*The test could not confirm delivery of the input this check needs.* |
| ❌ fail | [Distinguishing mouse press from release](#xterm-mouse-events-sgr-encodes-press-release) | A left click at column 4, row 2 uses decimal coordinates. |
| ❌ fail | [Writing mouse coordinates as decimal numbers](#xterm-mouse-events-urxvt-encodes-coordinates) | A left click at column 4, row 2 produces decimal button values 32 for press and 35 for release, followed by the column and row. |
| ❌ fail | [Reporting mouse position in pixels](#xterm-mouse-events-sgr-pixel-uses-text-pixels) | The left button is clicked at pixel x=20, y=12 relative to the text area. |
| ❌ fail | [Reporting when the window loses and regains focus](#xterm-mouse-events-focus-reports-transitions) | With mouse tracking disabled and focus notifications enabled independently, moving focus away reports ESC \[ O and bringing it back reports ESC \[ I. |
| ❔ not checked yet | [Turning mouse reporting on and off](#xterm-mouse-modes-mouse-tracking-modes-are-stored) | Programs such as editors, file managers and tmux ask the terminal to report mouse clicks and movement so the mouse can be used inside them.<br>*The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.* |
| ❔ not checked yet | [Only one kind of mouse reporting at a time](#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | There are several kinds of mouse reporting: clicks only, clicks and dragging, or every movement.<br>*The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.* |
| ❔ not checked yet | [Choosing how mouse reports are spelled](#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | Mouse reports can be spelled in several ways; the modern one (called SGR) works on any screen size, while older ones break on wide screens.<br>*The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.* |
| ❔ not checked yet | [Asking to be told when the window gains or loses focus](#xterm-mouse-modes-focus-event-mode-is-stored) | A program can ask the terminal to tell it when the user switches to or away from the terminal window.<br>*The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.* |

<a id="xterm-mouse-events-normal-reports-press-release"></a>

## ❌ Reporting a mouse press and release

The terminal is asked to report clicks, then the left button is pressed and released at column 4, row 2. Two reports identify the press and release at that cell.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting a mouse press and release on Genuine VT100 firmware (emulated) (test demo)](../media/66/664c984e70d6ec601c2cbb829430a8b686821f8460744c867db3bce5144f8a73.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ M 0x20 $ " + ESC [ M # $ "`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ M 0x20 $ " + ESC [ M # $ "`; it sent nothing

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/events/normal-reports-press-release/README.md)

<sub>`xterm-mouse/events/normal-reports-press-release` · status verified · tests `xterm-mouse/events/normal-reports-press-release#scored` ❌, `xterm-mouse/events/normal-reports-press-release#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153325Z-6e03`, single session with resets between cases, recorded 2026-12-19T15:33:25Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 98615140ab857296d4289a26eef123822bde7737f00c9deae1b8503e4c6998a1.
- Exact check for test `xterm-mouse/events/normal-reports-press-release#scored`: expected `(:INPUT (:BYTES 27 91 77 32 36 34 27 91 77 35 36 34))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `xterm-mouse/events/normal-reports-press-release#demo`: expected `(:INPUT (:BYTES 27 91 77 32 36 34 27 91 77 35 36 34))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-highlight-handshake-completes"></a>

## ❌ Finishing a mouse selection handshake

The left button is held at column 4, row 2 over a line of text. After its press report, the program supplies the allowed selection rows and starting point, then drags to column 6 before release. The final short selection report identifies column 6, row 2.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Finishing a mouse selection handshake on Genuine VT100 firmware (emulated) (test demo)](../media/68/68556aa7b7402b17aba46de1c8e62825a1e540abcebc7b10f56741a286ebec95.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ M 0x20 $ "`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ M 0x20 $ "`; it sent nothing

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/events/highlight-handshake-completes/README.md)

<sub>`xterm-mouse/events/highlight-handshake-completes` · status verified · tests `xterm-mouse/events/highlight-handshake-completes#scored` ❌, `xterm-mouse/events/highlight-handshake-completes#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T002258Z-b734`, single cold capture, recorded 2026-12-20T00:22:58Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.
- Exact check for test `xterm-mouse/events/highlight-handshake-completes#scored`: expected `(:INPUT (:BYTES 27 91 77 32 36 34))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `xterm-mouse/events/highlight-handshake-completes#demo`: expected `(:INPUT (:BYTES 27 91 77 32 36 34))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-button-motion-requires-button"></a>

## ❌ Reporting motion only while a button is held

A move without a button produces no input. Holding the left button while moving one cell right produces a press, a motion report, and a release. The pointer is positioned before reporting is enabled.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting motion only while a button is held on Genuine VT100 firmware (emulated) (test demo)](../media/a1/a1d1e716b32e46147464153abc4186b49a7900b6305395385da613f66133f9e9.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ M 0x20 % " + ESC [ M @ & " + ESC [ M # & "`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ M 0x20 % " + ESC [ M @ & " + ESC [ M # & "`; it sent nothing

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/events/button-motion-requires-button/README.md)

<sub>`xterm-mouse/events/button-motion-requires-button` · status verified · tests `xterm-mouse/events/button-motion-requires-button#scored` ❌, `xterm-mouse/events/button-motion-requires-button#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153325Z-6e03`, single session with resets between cases, recorded 2026-12-19T15:33:25Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 98615140ab857296d4289a26eef123822bde7737f00c9deae1b8503e4c6998a1.
- Exact check for test `xterm-mouse/events/button-motion-requires-button#scored`: expected `(:INPUT (:BYTES 27 91 77 32 37 34 27 91 77 64 38 34 27 91 77 35 38 34))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `xterm-mouse/events/button-motion-requires-button#demo`: expected `(:INPUT (:BYTES 27 91 77 32 37 34 27 91 77 64 38 34 27 91 77 35 38 34))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-any-motion-reports-movement"></a>

## ❌ Reporting motion without a held button

After positioning the pointer, the terminal is asked for all motion events. Moving one cell right with no button held reports the new cell, column 5, row 2.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting motion without a held button on Genuine VT100 firmware (emulated) (test demo)](../media/ac/ac2c29562fa2f42c610a313eddb27ff37b83b2db5af1c37448990b587d71d2c2.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ M C % "`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ M C % "`; it sent nothing

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/events/any-motion-reports-movement/README.md)

<sub>`xterm-mouse/events/any-motion-reports-movement` · status verified · tests `xterm-mouse/events/any-motion-reports-movement#scored` ❌, `xterm-mouse/events/any-motion-reports-movement#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T002258Z-b734`, single cold capture, recorded 2026-12-20T00:22:58Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.
- Exact check for test `xterm-mouse/events/any-motion-reports-movement#scored`: expected `(:INPUT (:BYTES 27 91 77 67 37 34))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `xterm-mouse/events/any-motion-reports-movement#demo`: expected `(:INPUT (:BYTES 27 91 77 67 37 34))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-utf8-encodes-coordinates"></a>

## ❔ Encoding a distant mouse column as UTF-8

The window is widened to 120 columns. Clicking column 100, row 2 reports its column plus 32 as the two UTF-8 bytes 0xC2 0x84, for both press and release.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Encoding a distant mouse column as UTF-8 on Genuine VT100 firmware (emulated) (test demo)](../media/54/545413c15198d0db27978061fa30b56d69922b6a26ae9ed16562a72377752e73.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not confirm delivery of the input this check needs
- Test *demo*: the test could not confirm delivery of the input this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/events/utf8-encodes-coordinates/README.md)

<sub>`xterm-mouse/events/utf8-encodes-coordinates` · status verified · tests `xterm-mouse/events/utf8-encodes-coordinates#scored` ❔, `xterm-mouse/events/utf8-encodes-coordinates#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T002258Z-b734`, single cold capture, recorded 2026-12-20T00:22:58Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.
- Note from test `xterm-mouse/events/utf8-encodes-coordinates#scored`: Controller action capability :RESIZE is unavailable
- Note from test `xterm-mouse/events/utf8-encodes-coordinates#demo`: Controller action capability :RESIZE is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-sgr-encodes-press-release"></a>

## ❌ Distinguishing mouse press from release

A left click at column 4, row 2 uses decimal coordinates. The press ends with uppercase M and the release with lowercase m, both identifying the left button as zero.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Distinguishing mouse press from release on Genuine VT100 firmware (emulated) (test demo)](../media/e7/e7f2fdda4bce22fcf846881f15e99dfc37fd26cd7e1afb3d1d7c2008313e4baf.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ < 0 ; 4 ; 2 M + ESC [ < 0 ; 4 ; 2 m`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ < 0 ; 4 ; 2 M + ESC [ < 0 ; 4 ; 2 m`; it sent nothing

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/events/sgr-encodes-press-release/README.md)

<sub>`xterm-mouse/events/sgr-encodes-press-release` · status verified · tests `xterm-mouse/events/sgr-encodes-press-release#scored` ❌, `xterm-mouse/events/sgr-encodes-press-release#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153325Z-6e03`, single session with resets between cases, recorded 2026-12-19T15:33:25Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 98615140ab857296d4289a26eef123822bde7737f00c9deae1b8503e4c6998a1.
- Exact check for test `xterm-mouse/events/sgr-encodes-press-release#scored`: expected `(:INPUT (:BYTES 27 91 60 48 59 52 59 50 77 27 91 60 48 59 52 59 50 109))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `xterm-mouse/events/sgr-encodes-press-release#demo`: expected `(:INPUT (:BYTES 27 91 60 48 59 52 59 50 77 27 91 60 48 59 52 59 50 109))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-urxvt-encodes-coordinates"></a>

## ❌ Writing mouse coordinates as decimal numbers

A left click at column 4, row 2 produces decimal button values 32 for press and 35 for release, followed by the column and row. This spelling originated in rxvt-unicode; xterm is an adoption cross-check.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Writing mouse coordinates as decimal numbers on Genuine VT100 firmware (emulated) (test demo)](../media/ff/ffac8def23caacfd888f2fedf2e946c40caf6366e408f351b2072c59da1726a2.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 3 2 ; 4 ; 2 M + ESC [ 3 5 ; 4 ; 2 M`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ 3 2 ; 4 ; 2 M + ESC [ 3 5 ; 4 ; 2 M`; it sent nothing

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/events/urxvt-encodes-coordinates/README.md)

<sub>`xterm-mouse/events/urxvt-encodes-coordinates` · status verified · tests `xterm-mouse/events/urxvt-encodes-coordinates#scored` ❌, `xterm-mouse/events/urxvt-encodes-coordinates#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153325Z-6e03`, single session with resets between cases, recorded 2026-12-19T15:33:25Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 98615140ab857296d4289a26eef123822bde7737f00c9deae1b8503e4c6998a1.
- Exact check for test `xterm-mouse/events/urxvt-encodes-coordinates#scored`: expected `(:INPUT (:BYTES 27 91 51 50 59 52 59 50 77 27 91 51 53 59 52 59 50 77))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `xterm-mouse/events/urxvt-encodes-coordinates#demo`: expected `(:INPUT (:BYTES 27 91 51 50 59 52 59 50 77 27 91 51 53 59 52 59 50 77))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-sgr-pixel-uses-text-pixels"></a>

## ❌ Reporting mouse position in pixels

The left button is clicked at pixel x=20, y=12 relative to the text area. The reports use one-based pixel coordinates 21 and 13, rather than character cell positions.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting mouse position in pixels on Genuine VT100 firmware (emulated) (test demo)](../media/08/08ff7d41f5384363ed857b071b850da839fddb7b0c2c1ba2ef1c990a77b5ee52.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ < 0 ; 2 1 ; 1 3 M + ESC [ < 0 ; 2 1 ; 1 3 m`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ < 0 ; 2 1 ; 1 3 M + ESC [ < 0 ; 2 1 ; 1 3 m`; it sent nothing

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/events/sgr-pixel-uses-text-pixels/README.md)

<sub>`xterm-mouse/events/sgr-pixel-uses-text-pixels` · status verified · tests `xterm-mouse/events/sgr-pixel-uses-text-pixels#scored` ❌, `xterm-mouse/events/sgr-pixel-uses-text-pixels#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153325Z-6e03`, single session with resets between cases, recorded 2026-12-19T15:33:25Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 98615140ab857296d4289a26eef123822bde7737f00c9deae1b8503e4c6998a1.
- Exact check for test `xterm-mouse/events/sgr-pixel-uses-text-pixels#scored`: expected `(:INPUT  (:BYTES 27 91 60 48 59 50 49 59 49 51 77 27 91 60 48 59 50 49 59 49 51 109))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `xterm-mouse/events/sgr-pixel-uses-text-pixels#demo`: expected `(:INPUT  (:BYTES 27 91 60 48 59 50 49 59 49 51 77 27 91 60 48 59 50 49 59 49 51 109))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-focus-reports-transitions"></a>

## ❌ Reporting when the window loses and regains focus

With mouse tracking disabled and focus notifications enabled independently, moving focus away reports ESC \[ O and bringing it back reports ESC \[ I.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting when the window loses and regains focus on Genuine VT100 firmware (emulated) (test demo)](../media/e8/e806d1f4e5ecadbde90b8035e6a82aa2dc07911662153809ac7ffcb29c3d92ab.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ O`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ O`; it sent nothing

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/events/focus-reports-transitions/README.md)

<sub>`xterm-mouse/events/focus-reports-transitions` · status verified · tests `xterm-mouse/events/focus-reports-transitions#scored` ❌, `xterm-mouse/events/focus-reports-transitions#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153325Z-6e03`, single session with resets between cases, recorded 2026-12-19T15:33:25Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 98615140ab857296d4289a26eef123822bde7737f00c9deae1b8503e4c6998a1.
- Exact check for test `xterm-mouse/events/focus-reports-transitions#scored`: expected `(:INPUT (:BYTES 27 91 79))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `xterm-mouse/events/focus-reports-transitions#demo`: expected `(:INPUT (:BYTES 27 91 79))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-modes-mouse-tracking-modes-are-stored"></a>

## ❔ Turning mouse reporting on and off

Programs such as editors, file managers and tmux ask the terminal to report mouse clicks and movement so the mouse can be used inside them. They switch reporting on when they start and off when they exit; if the terminal does not keep track of the switch, clicks either never reach the program or keep arriving as garbage after it has gone.

**What you should see:** Mouse reporting of clicks (mode 1000) was switched on and the terminal was asked whether it is on. The line "Terminal answered:" must read "DECRQM says ?1000 is set (1)", like the line "Correct answer:" above it: the terminal's own report that the setting is on. "reset (2)" means the switch was ignored, "not recognised (0)" means the terminal has no such setting, and "(no answer)" means it cannot report settings at all.

![Turning mouse reporting on and off on Genuine VT100 firmware (emulated) (test demo)](../media/fd/fd0ff5b1532d16f228aa2cf30d5b2c56168210c991d6b791c045870c6841f878.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *button-tracking*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.
- Test *button-motion*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.
- Test *any-motion*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/modes/mouse-tracking-modes-are-stored/README.md)

<sub>`xterm-mouse/modes/mouse-tracking-modes-are-stored` · status Awaiting re-verification (recorded: verified) · tests `xterm-mouse/modes/mouse-tracking-modes-are-stored#button-tracking` ❔, `xterm-mouse/modes/mouse-tracking-modes-are-stored#button-motion` ❔, `xterm-mouse/modes/mouse-tracking-modes-are-stored#any-motion` ❔, `xterm-mouse/modes/mouse-tracking-modes-are-stored#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143613Z-77e8`, single session with resets between cases, recorded 2026-12-19T14:36:13Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `xterm-mouse/modes/mouse-tracking-modes-are-stored#button-tracking`: DECRQM not answered
- Note from test `xterm-mouse/modes/mouse-tracking-modes-are-stored#button-motion`: DECRQM not answered
- Note from test `xterm-mouse/modes/mouse-tracking-modes-are-stored#any-motion`: DECRQM not answered
- Note from test `xterm-mouse/modes/mouse-tracking-modes-are-stored#demo`: DECRQM not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-modes-mouse-protocols-are-mutually-exclusive"></a>

## ❔ Only one kind of mouse reporting at a time

There are several kinds of mouse reporting: clicks only, clicks and dragging, or every movement. A terminal uses one of them at a time, so switching on a new kind switches off the old one. A program that changes its mind about which kind it wants, or two programs in a row with different wishes, then get exactly what they asked for last.

**What you should see:** Reporting of clicks (setting 1000) was switched on, then reporting of clicks and dragging (setting 1002). The terminal was asked about both. For 1000 the line "Terminal answered:" must read "DECRQM says ?1000 is reset (2)" (switched off by the newer choice), and for 1002 "DECRQM says ?1002 is set (1)", each like the "Correct answer:" line above it. "set (1)" for 1000 means the terminal keeps both kinds on at once.

![Only one kind of mouse reporting at a time on Genuine VT100 firmware (emulated) (test demo)](../media/a9/a99d8158c0232836f2feeef7a96c7e92346c96e68410b476f6ad31bd3b39be85.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *button-then-motion*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.
- Test *motion-then-any*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/modes/mouse-protocols-are-mutually-exclusive/README.md)

<sub>`xterm-mouse/modes/mouse-protocols-are-mutually-exclusive` · status Awaiting re-verification (recorded: verified) · tests `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#button-then-motion` ❔, `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#motion-then-any` ❔, `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143613Z-77e8`, single session with resets between cases, recorded 2026-12-19T14:36:13Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#button-then-motion`: DECRQM not answered
- Note from test `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#motion-then-any`: DECRQM not answered
- Note from test `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#demo`: DECRQM not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-modes-mouse-encodings-are-mutually-exclusive"></a>

## ❔ Choosing how mouse reports are spelled

Mouse reports can be spelled in several ways; the modern one (called SGR) works on any screen size, while older ones break on wide screens. A program picks one spelling, and picking another replaces it, so the terminal never mixes two spellings that the program would misread.

**What you should see:** The modern spelling (setting 1006) was chosen and the terminal asked about it: the first "Terminal answered:" line must read "DECRQM says ?1006 is set (1)". Then another spelling (setting 1015) was chosen and the terminal asked about 1006 again: the second line must read "DECRQM says ?1006 is reset (2)". Each must match the "Correct answer:" line above it; "set (1)" on the second means the terminal keeps two spellings on at once.

![Choosing how mouse reports are spelled on Genuine VT100 firmware (emulated) (test demo)](../media/0d/0dd8feaab7904ab8219f0409b5a5e4272d6a8efd13b21e1cb9dd9b61d0a1bcea.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *sgr-stored*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.
- Test *urxvt-replaces-sgr*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/modes/mouse-encodings-are-mutually-exclusive/README.md)

<sub>`xterm-mouse/modes/mouse-encodings-are-mutually-exclusive` · status Awaiting re-verification (recorded: verified) · tests `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#sgr-stored` ❔, `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#urxvt-replaces-sgr` ❔, `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143613Z-77e8`, single session with resets between cases, recorded 2026-12-19T14:36:13Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#sgr-stored`: DECRQM not answered
- Note from test `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#urxvt-replaces-sgr`: DECRQM not answered
- Note from test `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#demo`: DECRQM not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-modes-focus-event-mode-is-stored"></a>

## ❔ Asking to be told when the window gains or loses focus

A program can ask the terminal to tell it when the user switches to or away from the terminal window. Editors use this to reload files changed elsewhere, and to stop a blinking cursor while the window is in the background. The program switches the setting on when it starts and off when it exits.

**What you should see:** Focus reports (setting 1004) were switched on, then the terminal was asked whether they are on. The line "Terminal answered:" must read "DECRQM says ?1004 is set (1)", like the line "Correct answer:" above it. "reset (2)" means the switch was ignored, "not recognised (0)" that the terminal has no such setting.

![Asking to be told when the window gains or loses focus on Genuine VT100 firmware (emulated) (test demo)](../media/b1/b1beff259491edb5aa817393a069b0ef4f75f1823122b19748c1cc76eaa15efa.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *stored*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/modes/focus-event-mode-is-stored/README.md)

<sub>`xterm-mouse/modes/focus-event-mode-is-stored` · status Awaiting re-verification (recorded: verified) · tests `xterm-mouse/modes/focus-event-mode-is-stored#stored` ❔, `xterm-mouse/modes/focus-event-mode-is-stored#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143613Z-77e8`, single session with resets between cases, recorded 2026-12-19T14:36:13Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `xterm-mouse/modes/focus-event-mode-is-stored#stored`: DECRQM not answered
- Note from test `xterm-mouse/modes/focus-event-mode-is-stored#demo`: DECRQM not answered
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
| xterm-mouse | — (0/8, n<10) | 61.5% (8/13) | 13 | 0 | 8 | 0 | 0 | 5 | 0 | 0 |
| xterm-mouse (own) | — (0/8, n<10) | 61.5% (8/13) | 13 | 0 | 8 | 0 | 0 | 5 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-mouse | — (0/8, n<10) | 88.9% (8/9) | 9 | 0 | 8 | 0 | 0 | 1 | 0 | 0 |
| xterm-mouse (own) | — (0/8, n<10) | 88.9% (8/9) | 9 | 0 | 8 | 0 | 0 | 1 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-20T002258Z-b734`: single cold capture · no level limit · 3 behaviours
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-19T153325Z-6e03`: single session with resets between cases · no level limit · 6 behaviours
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-19T143613Z-77e8`: single session with resets between cases · no level limit · 4 behaviours
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.

</details>
