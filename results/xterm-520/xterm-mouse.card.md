# How xterm acting as a VT520 did against XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll)

xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT520 (decTerminalID 520), in an 80×24 window. It stands in for a real VT520, which ttest cannot run.

The newest results recorded outcomes for 13 behaviours: 13 pass.

<sub>Verification of the rules themselves: 9 verified; 4 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `xterm-520` 412 · standard `xterm-mouse`</sub>

Scope: declared claim.

This card covers all 13 behaviours in [XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll)](../../library/README.md#xterm-mouse).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Reporting a mouse press and release](#xterm-mouse-events-normal-reports-press-release) | The terminal is asked to report clicks, then the left button is pressed and released at column 4, row 2. |
| ✅ pass | [Finishing a mouse selection handshake](#xterm-mouse-events-highlight-handshake-completes) | The left button is held at column 4, row 2 over a line of text. |
| ✅ pass | [Reporting motion only while a button is held](#xterm-mouse-events-button-motion-requires-button) | A move without a button produces no input. |
| ✅ pass | [Reporting motion without a held button](#xterm-mouse-events-any-motion-reports-movement) | After positioning the pointer, the terminal is asked for all motion events. |
| ✅ pass | [Encoding a distant mouse column as UTF-8](#xterm-mouse-events-utf8-encodes-coordinates) | The window is widened to 120 columns. |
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

![Reporting a mouse press and release on xterm acting as a VT520 (test demo)](../media/e6/e69c6ca9cb72afd657666951ba3f05bd430b7daf41015acdd8b04788e62ea024.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/normal-reports-press-release/README.md)

<sub>`xterm-mouse/events/normal-reports-press-release` · status verified · tests `xterm-mouse/events/normal-reports-press-release#scored` ✅, `xterm-mouse/events/normal-reports-press-release#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T121429Z-3d74`, single session with resets between cases, recorded 2026-12-19T12:14:29Z.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment dbad3e71647151df60014fa53e423b11bbbc1fbf3c6ed9a3a0cb86d8935c3578.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-highlight-handshake-completes"></a>

## ✅ Finishing a mouse selection handshake

The left button is held at column 4, row 2 over a line of text. After its press report, the program supplies the allowed selection rows and starting point, then drags to column 6 before release. The final short selection report identifies column 6, row 2.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Finishing a mouse selection handshake on xterm acting as a VT520 (test demo)](../media/1f/1f7f8bee8c0f1eeb03069cc2790f7ad6beb7c3c1294f40926b4993d65cbb4022.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/highlight-handshake-completes/README.md)

<sub>`xterm-mouse/events/highlight-handshake-completes` · status verified · tests `xterm-mouse/events/highlight-handshake-completes#scored` ✅, `xterm-mouse/events/highlight-handshake-completes#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T232318Z-485c`, single cold capture, recorded 2026-12-19T23:23:18Z.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 3fc2dc79a27d216e08163b6369c5b26cf4822b84758fae682b62a566a48571c3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-button-motion-requires-button"></a>

## ✅ Reporting motion only while a button is held

A move without a button produces no input. Holding the left button while moving one cell right produces a press, a motion report, and a release. The pointer is positioned before reporting is enabled.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting motion only while a button is held on xterm acting as a VT520 (test demo)](../media/39/39dd8b77d15c3b29c7257fa3ced9f9d6f473850a32b4e80cc021f97dc328fe8a.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/button-motion-requires-button/README.md)

<sub>`xterm-mouse/events/button-motion-requires-button` · status verified · tests `xterm-mouse/events/button-motion-requires-button#scored` ✅, `xterm-mouse/events/button-motion-requires-button#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T121429Z-3d74`, single session with resets between cases, recorded 2026-12-19T12:14:29Z.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment dbad3e71647151df60014fa53e423b11bbbc1fbf3c6ed9a3a0cb86d8935c3578.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-any-motion-reports-movement"></a>

## ✅ Reporting motion without a held button

After positioning the pointer, the terminal is asked for all motion events. Moving one cell right with no button held reports the new cell, column 5, row 2.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting motion without a held button on xterm acting as a VT520 (test demo)](../media/9c/9c35cfac0a897bedc2e8d65003dc4d424547b685488808e4f63b366d79674272.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/any-motion-reports-movement/README.md)

<sub>`xterm-mouse/events/any-motion-reports-movement` · status verified · tests `xterm-mouse/events/any-motion-reports-movement#scored` ✅, `xterm-mouse/events/any-motion-reports-movement#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T232318Z-485c`, single cold capture, recorded 2026-12-19T23:23:18Z.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 3fc2dc79a27d216e08163b6369c5b26cf4822b84758fae682b62a566a48571c3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-utf8-encodes-coordinates"></a>

## ✅ Encoding a distant mouse column as UTF-8

The window is widened to 120 columns. Clicking column 100, row 2 reports its column plus 32 as the two UTF-8 bytes 0xC2 0x84, for both press and release.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Encoding a distant mouse column as UTF-8 on xterm acting as a VT520 (test demo)](../media/89/89d2dff7119b732afb7904947c0496a26b9df01cb121246c7175e5e226264bbb.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/utf8-encodes-coordinates/README.md)

<sub>`xterm-mouse/events/utf8-encodes-coordinates` · status verified · tests `xterm-mouse/events/utf8-encodes-coordinates#scored` ✅, `xterm-mouse/events/utf8-encodes-coordinates#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T232318Z-485c`, single cold capture, recorded 2026-12-19T23:23:18Z.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 3fc2dc79a27d216e08163b6369c5b26cf4822b84758fae682b62a566a48571c3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-sgr-encodes-press-release"></a>

## ✅ Distinguishing mouse press from release

A left click at column 4, row 2 uses decimal coordinates. The press ends with uppercase M and the release with lowercase m, both identifying the left button as zero.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Distinguishing mouse press from release on xterm acting as a VT520 (test demo)](../media/7b/7bf1e3d192c100842b98ac20259d5f77a9830e2ebf20fb15fa7018704ee8a193.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/sgr-encodes-press-release/README.md)

<sub>`xterm-mouse/events/sgr-encodes-press-release` · status verified · tests `xterm-mouse/events/sgr-encodes-press-release#scored` ✅, `xterm-mouse/events/sgr-encodes-press-release#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T121429Z-3d74`, single session with resets between cases, recorded 2026-12-19T12:14:29Z.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment dbad3e71647151df60014fa53e423b11bbbc1fbf3c6ed9a3a0cb86d8935c3578.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-urxvt-encodes-coordinates"></a>

## ✅ Writing mouse coordinates as decimal numbers

A left click at column 4, row 2 produces decimal button values 32 for press and 35 for release, followed by the column and row. This spelling originated in rxvt-unicode; xterm is an adoption cross-check.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Writing mouse coordinates as decimal numbers on xterm acting as a VT520 (test demo)](../media/8c/8cd6ef0b1308e2e72045a626d83f658f2e3773cfa0009fa8e00b1eda7e39a824.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/urxvt-encodes-coordinates/README.md)

<sub>`xterm-mouse/events/urxvt-encodes-coordinates` · status verified · tests `xterm-mouse/events/urxvt-encodes-coordinates#scored` ✅, `xterm-mouse/events/urxvt-encodes-coordinates#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T121429Z-3d74`, single session with resets between cases, recorded 2026-12-19T12:14:29Z.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment dbad3e71647151df60014fa53e423b11bbbc1fbf3c6ed9a3a0cb86d8935c3578.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-sgr-pixel-uses-text-pixels"></a>

## ✅ Reporting mouse position in pixels

The left button is clicked at pixel x=20, y=12 relative to the text area. The reports use one-based pixel coordinates 21 and 13, rather than character cell positions.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting mouse position in pixels on xterm acting as a VT520 (test demo)](../media/80/8067ffd0bacab7ce616af01bcbe4ea257c6e623daa4196cad70f93e2106ec825.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/sgr-pixel-uses-text-pixels/README.md)

<sub>`xterm-mouse/events/sgr-pixel-uses-text-pixels` · status verified · tests `xterm-mouse/events/sgr-pixel-uses-text-pixels#scored` ✅, `xterm-mouse/events/sgr-pixel-uses-text-pixels#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T121429Z-3d74`, single session with resets between cases, recorded 2026-12-19T12:14:29Z.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment dbad3e71647151df60014fa53e423b11bbbc1fbf3c6ed9a3a0cb86d8935c3578.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-focus-reports-transitions"></a>

## ✅ Reporting when the window loses and regains focus

With mouse tracking disabled and focus notifications enabled independently, moving focus away reports ESC \[ O and bringing it back reports ESC \[ I.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting when the window loses and regains focus on xterm acting as a VT520 (test demo)](../media/fc/fc4cd6d45462828062d933fa3ec5b6f71e66a3d2b04a2ab4055161165f313c52.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/focus-reports-transitions/README.md)

<sub>`xterm-mouse/events/focus-reports-transitions` · status verified · tests `xterm-mouse/events/focus-reports-transitions#scored` ✅, `xterm-mouse/events/focus-reports-transitions#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T121429Z-3d74`, single session with resets between cases, recorded 2026-12-19T12:14:29Z.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment dbad3e71647151df60014fa53e423b11bbbc1fbf3c6ed9a3a0cb86d8935c3578.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-modes-mouse-tracking-modes-are-stored"></a>

## ✅ Turning mouse reporting on and off

Programs such as editors, file managers and tmux ask the terminal to report mouse clicks and movement so the mouse can be used inside them. They switch reporting on when they start and off when they exit; if the terminal does not keep track of the switch, clicks either never reach the program or keep arriving as garbage after it has gone.

**What you should see:** Mouse reporting of clicks (mode 1000) was switched on and the terminal was asked whether it is on. The line "Terminal answered:" must read "DECRQM says ?1000 is set (1)", like the line "Correct answer:" above it: the terminal's own report that the setting is on. "reset (2)" means the switch was ignored, "not recognised (0)" means the terminal has no such setting, and "(no answer)" means it cannot report settings at all.

![Turning mouse reporting on and off on xterm acting as a VT520 (test demo)](../media/94/94b5b06f7e0f95b3b89e711ff554f94c7929f93b3e6f793c24e200cc080bbc81.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/modes/mouse-tracking-modes-are-stored/README.md)

<sub>`xterm-mouse/modes/mouse-tracking-modes-are-stored` · status Awaiting re-verification (recorded: verified) · tests `xterm-mouse/modes/mouse-tracking-modes-are-stored#button-tracking` ✅, `xterm-mouse/modes/mouse-tracking-modes-are-stored#button-motion` ✅, `xterm-mouse/modes/mouse-tracking-modes-are-stored#any-motion` ✅, `xterm-mouse/modes/mouse-tracking-modes-are-stored#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T121429Z-3d74`, single session with resets between cases, recorded 2026-12-19T12:14:29Z.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment dbad3e71647151df60014fa53e423b11bbbc1fbf3c6ed9a3a0cb86d8935c3578.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-modes-mouse-protocols-are-mutually-exclusive"></a>

## ✅ Only one kind of mouse reporting at a time

There are several kinds of mouse reporting: clicks only, clicks and dragging, or every movement. A terminal uses one of them at a time, so switching on a new kind switches off the old one. A program that changes its mind about which kind it wants, or two programs in a row with different wishes, then get exactly what they asked for last.

**What you should see:** Reporting of clicks (setting 1000) was switched on, then reporting of clicks and dragging (setting 1002). The terminal was asked about both. For 1000 the line "Terminal answered:" must read "DECRQM says ?1000 is reset (2)" (switched off by the newer choice), and for 1002 "DECRQM says ?1002 is set (1)", each like the "Correct answer:" line above it. "set (1)" for 1000 means the terminal keeps both kinds on at once.

![Only one kind of mouse reporting at a time on xterm acting as a VT520 (test demo)](../media/c2/c23b41262b0acff747bf460cd311ef45378d799c4f21299ba525e9c5a3c66d89.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/modes/mouse-protocols-are-mutually-exclusive/README.md)

<sub>`xterm-mouse/modes/mouse-protocols-are-mutually-exclusive` · status Awaiting re-verification (recorded: verified) · tests `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#button-then-motion` ✅, `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#motion-then-any` ✅, `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T121429Z-3d74`, single session with resets between cases, recorded 2026-12-19T12:14:29Z.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment dbad3e71647151df60014fa53e423b11bbbc1fbf3c6ed9a3a0cb86d8935c3578.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-modes-mouse-encodings-are-mutually-exclusive"></a>

## ✅ Choosing how mouse reports are spelled

Mouse reports can be spelled in several ways; the modern one (called SGR) works on any screen size, while older ones break on wide screens. A program picks one spelling, and picking another replaces it, so the terminal never mixes two spellings that the program would misread.

**What you should see:** The modern spelling (setting 1006) was chosen and the terminal asked about it: the first "Terminal answered:" line must read "DECRQM says ?1006 is set (1)". Then another spelling (setting 1015) was chosen and the terminal asked about 1006 again: the second line must read "DECRQM says ?1006 is reset (2)". Each must match the "Correct answer:" line above it; "set (1)" on the second means the terminal keeps two spellings on at once.

![Choosing how mouse reports are spelled on xterm acting as a VT520 (test demo)](../media/80/808946dc6ec0bc2384daef458f8740a9d44444be4a8ee835084791d79514d78e.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/modes/mouse-encodings-are-mutually-exclusive/README.md)

<sub>`xterm-mouse/modes/mouse-encodings-are-mutually-exclusive` · status Awaiting re-verification (recorded: verified) · tests `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#sgr-stored` ✅, `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#urxvt-replaces-sgr` ✅, `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T121429Z-3d74`, single session with resets between cases, recorded 2026-12-19T12:14:29Z.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment dbad3e71647151df60014fa53e423b11bbbc1fbf3c6ed9a3a0cb86d8935c3578.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-modes-focus-event-mode-is-stored"></a>

## ✅ Asking to be told when the window gains or loses focus

A program can ask the terminal to tell it when the user switches to or away from the terminal window. Editors use this to reload files changed elsewhere, and to stop a blinking cursor while the window is in the background. The program switches the setting on when it starts and off when it exits.

**What you should see:** Focus reports (setting 1004) were switched on, then the terminal was asked whether they are on. The line "Terminal answered:" must read "DECRQM says ?1004 is set (1)", like the line "Correct answer:" above it. "reset (2)" means the switch was ignored, "not recognised (0)" that the terminal has no such setting.

![Asking to be told when the window gains or loses focus on xterm acting as a VT520 (test demo)](../media/f7/f7fd071e0f0b1321515b44abb90251e2bfe68d5917e3d83b5f37d53fc23c4221.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/modes/focus-event-mode-is-stored/README.md)

<sub>`xterm-mouse/modes/focus-event-mode-is-stored` · status Awaiting re-verification (recorded: verified) · tests `xterm-mouse/modes/focus-event-mode-is-stored#stored` ✅, `xterm-mouse/modes/focus-event-mode-is-stored#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T121429Z-3d74`, single session with resets between cases, recorded 2026-12-19T12:14:29Z.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment dbad3e71647151df60014fa53e423b11bbbc1fbf3c6ed9a3a0cb86d8935c3578.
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
| xterm-mouse | 100% (13/13) | 100% (13/13) | 13 | 13 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-mouse (own) | 100% (13/13) | 100% (13/13) | 13 | 13 | 0 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-mouse | — (9/9, n<10) | 100% (9/9) | 9 | 9 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-mouse (own) | — (9/9, n<10) | 100% (9/9) | 9 | 9 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T232318Z-485c`: single cold capture · no level limit · 3 behaviours
- device attributes (DA1): `?65;1;2;6;9;15;16;17;18;21;22;28;29c`
- secondary device attributes (DA2): `>64;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- screen print (Media Copy): `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints, with bold, underline, blink, reverse and invisible. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-12-19T121429Z-3d74`: single session with resets between cases · no level limit · 10 behaviours
- device attributes (DA1): `?65;1;2;6;9;15;16;17;18;21;22;28;29c`
- secondary device attributes (DA2): `>64;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- screen print (Media Copy): `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints, with bold, underline, blink, reverse and invisible. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.

</details>
