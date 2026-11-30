# How common-term in an isolated X11 window did against XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll)

common-term, a Common Lisp terminal, running on a private display with its built-in Terminus bitmap font, its own colour palette and its CPU renderer. Screenshots are its own output. common-term declares no standard, so every result here is a cross-check. Asked for its primary device attributes (DA1) it answers CSI ? 1 ; 2 c, which reads as a VT100 with the Advanced Video Option; asked for its secondary device attributes (DA2) it answers CSI &gt; 1 ; 10 ; 0 c, whose first parameter xterm's table reads as a VT220-class terminal. The two replies disagree; both are shown and neither is treated as a claim. Colours are scored as common-term draws them. When asked for its colours it reports different values (it draws dark red as aa0000 but reports 800000, and draws its default text colour as aaaaaa but reports ffffff); the reported values are recorded separately as a finding. The protocol roster does not cover the full DEC or ECMA suites. The separate ECMA-48 cross-check covers cursor-position reports only. The same person owns and maintains ttest and common-term.

The newest results recorded outcomes for 13 behaviours: 2 pass, 11 fail.

<sub>Verification of the rules themselves: 9 verified; 4 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `common-term` 0-unstable-2026-11-24-8bfc651 · standard `xterm-mouse`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 13 behaviours in [XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll)](../../library/README.md#xterm-mouse).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Reporting a mouse press and release](#xterm-mouse-events-normal-reports-press-release) | The terminal is asked to report clicks, then the left button is pressed and released at column 4, row 2. |
| ❌ fail | [Finishing a mouse selection handshake](#xterm-mouse-events-highlight-handshake-completes) | The left button is held at column 4, row 2 over a line of text. |
| ❌ fail | [Reporting motion only while a button is held](#xterm-mouse-events-button-motion-requires-button) | A move without a button produces no input. |
| ❌ fail | [Reporting motion without a held button](#xterm-mouse-events-any-motion-reports-movement) | After positioning the pointer, the terminal is asked for all motion events. |
| ❌ fail | [Encoding a distant mouse column as UTF-8](#xterm-mouse-events-utf8-encodes-coordinates) | The window is widened to 120 columns. |
| ❌ fail | [Distinguishing mouse press from release](#xterm-mouse-events-sgr-encodes-press-release) | A left click at column 4, row 2 uses decimal coordinates. |
| ❌ fail | [Writing mouse coordinates as decimal numbers](#xterm-mouse-events-urxvt-encodes-coordinates) | A left click at column 4, row 2 produces decimal button values 32 for press and 35 for release, followed by the column and row. |
| ❌ fail | [Reporting mouse position in pixels](#xterm-mouse-events-sgr-pixel-uses-text-pixels) | The left button is clicked at pixel x=20, y=12 relative to the text area. |
| ✅ pass | [Reporting when the window loses and regains focus](#xterm-mouse-events-focus-reports-transitions) | With mouse tracking disabled and focus notifications enabled independently, moving focus away reports ESC \[ O and bringing it back reports ESC \[ I. |
| ❌ fail | [Turning mouse reporting on and off](#xterm-mouse-modes-mouse-tracking-modes-are-stored) | Programs such as editors, file managers and tmux ask the terminal to report mouse clicks and movement so the mouse can be used inside them. |
| ❌ fail | [Only one kind of mouse reporting at a time](#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | There are several kinds of mouse reporting: clicks only, clicks and dragging, or every movement. |
| ❌ fail | [Choosing how mouse reports are spelled](#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | Mouse reports can be spelled in several ways; the modern one (called SGR) works on any screen size, while older ones break on wide screens. |
| ✅ pass | [Asking to be told when the window gains or loses focus](#xterm-mouse-modes-focus-event-mode-is-stored) | A program can ask the terminal to tell it when the user switches to or away from the terminal window. |

<a id="xterm-mouse-events-normal-reports-press-release"></a>

## ❌ Reporting a mouse press and release

The terminal is asked to report clicks, then the left button is pressed and released at column 4, row 2. Two reports identify the press and release at that cell.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting a mouse press and release on common-term in an isolated X11 window (test demo)](pairs/2026-11-25T044122Z-971d/run.lisp.evidence/2026-11-25T044122Z-971d/1/2/captures/xterm-mouse-events-normal-reports-press-release--demo.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ M 0x20 $ " + ESC [ M # $ "`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ M 0x20 $ " + ESC [ M # $ "`; it sent nothing

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/events/normal-reports-press-release/README.md)

<sub>`xterm-mouse/events/normal-reports-press-release` · status verified · tests `xterm-mouse/events/normal-reports-press-release#scored` ❌, `xterm-mouse/events/normal-reports-press-release#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T044122Z-971d`, primary cold run of a paired acquisition, recorded 2026-11-25T04:41:22Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Exact check for test `xterm-mouse/events/normal-reports-press-release#scored`: expected `(:INPUT (:BYTES 27 91 77 32 36 34 27 91 77 35 36 34))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `xterm-mouse/events/normal-reports-press-release#demo`: expected `(:INPUT (:BYTES 27 91 77 32 36 34 27 91 77 35 36 34))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-highlight-handshake-completes"></a>

## ❌ Finishing a mouse selection handshake

The left button is held at column 4, row 2 over a line of text. After its press report, the program supplies the allowed selection rows and starting point, then drags to column 6 before release. The final short selection report identifies column 6, row 2.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Finishing a mouse selection handshake on common-term in an isolated X11 window (test demo)](pairs/2026-11-25T044122Z-971d/run.lisp.evidence/2026-11-25T044122Z-971d/1/4/captures/xterm-mouse-events-highlight-handshake-completes--demo.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ M 0x20 $ "`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ M 0x20 $ "`; it sent nothing

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/events/highlight-handshake-completes/README.md)

<sub>`xterm-mouse/events/highlight-handshake-completes` · status verified · tests `xterm-mouse/events/highlight-handshake-completes#scored` ❌, `xterm-mouse/events/highlight-handshake-completes#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T044122Z-971d`, primary cold run of a paired acquisition, recorded 2026-11-25T04:41:22Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Exact check for test `xterm-mouse/events/highlight-handshake-completes#scored`: expected `(:INPUT (:BYTES 27 91 77 32 36 34))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `xterm-mouse/events/highlight-handshake-completes#demo`: expected `(:INPUT (:BYTES 27 91 77 32 36 34))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-button-motion-requires-button"></a>

## ❌ Reporting motion only while a button is held

A move without a button produces no input. Holding the left button while moving one cell right produces a press, a motion report, and a release. The pointer is positioned before reporting is enabled.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting motion only while a button is held on common-term in an isolated X11 window (test demo)](pairs/2026-11-25T044122Z-971d/run.lisp.evidence/2026-11-25T044122Z-971d/1/6/captures/xterm-mouse-events-button-motion-requires-button--demo.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ M 0x20 % " + ESC [ M @ & " + ESC [ M # & "`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ M 0x20 % " + ESC [ M @ & " + ESC [ M # & "`; it sent nothing

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/events/button-motion-requires-button/README.md)

<sub>`xterm-mouse/events/button-motion-requires-button` · status verified · tests `xterm-mouse/events/button-motion-requires-button#scored` ❌, `xterm-mouse/events/button-motion-requires-button#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T044122Z-971d`, primary cold run of a paired acquisition, recorded 2026-11-25T04:41:22Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Exact check for test `xterm-mouse/events/button-motion-requires-button#scored`: expected `(:INPUT (:BYTES 27 91 77 32 37 34 27 91 77 64 38 34 27 91 77 35 38 34))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `xterm-mouse/events/button-motion-requires-button#demo`: expected `(:INPUT (:BYTES 27 91 77 32 37 34 27 91 77 64 38 34 27 91 77 35 38 34))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-any-motion-reports-movement"></a>

## ❌ Reporting motion without a held button

After positioning the pointer, the terminal is asked for all motion events. Moving one cell right with no button held reports the new cell, column 5, row 2.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting motion without a held button on common-term in an isolated X11 window (test demo)](pairs/2026-11-25T044122Z-971d/run.lisp.evidence/2026-11-25T044122Z-971d/1/8/captures/xterm-mouse-events-any-motion-reports-movement--demo.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ M C % "`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ M C % "`; it sent nothing

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/events/any-motion-reports-movement/README.md)

<sub>`xterm-mouse/events/any-motion-reports-movement` · status verified · tests `xterm-mouse/events/any-motion-reports-movement#scored` ❌, `xterm-mouse/events/any-motion-reports-movement#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T044122Z-971d`, primary cold run of a paired acquisition, recorded 2026-11-25T04:41:22Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Exact check for test `xterm-mouse/events/any-motion-reports-movement#scored`: expected `(:INPUT (:BYTES 27 91 77 67 37 34))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `xterm-mouse/events/any-motion-reports-movement#demo`: expected `(:INPUT (:BYTES 27 91 77 67 37 34))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-utf8-encodes-coordinates"></a>

## ❌ Encoding a distant mouse column as UTF-8

The window is widened to 120 columns. Clicking column 100, row 2 reports its column plus 32 as the two UTF-8 bytes 0xC2 0x84, for both press and release.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Encoding a distant mouse column as UTF-8 on common-term in an isolated X11 window (test demo)](pairs/2026-11-25T044122Z-971d/run.lisp.evidence/2026-11-25T044122Z-971d/1/10/captures/xterm-mouse-events-utf8-encodes-coordinates--demo.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ M 0x20 0xC2 0x84 " + ESC [ M # 0xC2 0x84 "`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ M 0x20 0xC2 0x84 " + ESC [ M # 0xC2 0x84 "`; it sent nothing

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/events/utf8-encodes-coordinates/README.md)

<sub>`xterm-mouse/events/utf8-encodes-coordinates` · status verified · tests `xterm-mouse/events/utf8-encodes-coordinates#scored` ❌, `xterm-mouse/events/utf8-encodes-coordinates#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T044122Z-971d`, primary cold run of a paired acquisition, recorded 2026-11-25T04:41:22Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Exact check for test `xterm-mouse/events/utf8-encodes-coordinates#scored`: expected `(:INPUT (:BYTES 27 91 77 32 194 132 34 27 91 77 35 194 132 34))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `xterm-mouse/events/utf8-encodes-coordinates#demo`: expected `(:INPUT (:BYTES 27 91 77 32 194 132 34 27 91 77 35 194 132 34))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-sgr-encodes-press-release"></a>

## ❌ Distinguishing mouse press from release

A left click at column 4, row 2 uses decimal coordinates. The press ends with uppercase M and the release with lowercase m, both identifying the left button as zero.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Distinguishing mouse press from release on common-term in an isolated X11 window (test demo)](pairs/2026-11-25T044122Z-971d/run.lisp.evidence/2026-11-25T044122Z-971d/1/12/captures/xterm-mouse-events-sgr-encodes-press-release--demo.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ < 0 ; 4 ; 2 M + ESC [ < 0 ; 4 ; 2 m`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ < 0 ; 4 ; 2 M + ESC [ < 0 ; 4 ; 2 m`; it sent nothing

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/events/sgr-encodes-press-release/README.md)

<sub>`xterm-mouse/events/sgr-encodes-press-release` · status verified · tests `xterm-mouse/events/sgr-encodes-press-release#scored` ❌, `xterm-mouse/events/sgr-encodes-press-release#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T044122Z-971d`, primary cold run of a paired acquisition, recorded 2026-11-25T04:41:22Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Exact check for test `xterm-mouse/events/sgr-encodes-press-release#scored`: expected `(:INPUT (:BYTES 27 91 60 48 59 52 59 50 77 27 91 60 48 59 52 59 50 109))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `xterm-mouse/events/sgr-encodes-press-release#demo`: expected `(:INPUT (:BYTES 27 91 60 48 59 52 59 50 77 27 91 60 48 59 52 59 50 109))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-urxvt-encodes-coordinates"></a>

## ❌ Writing mouse coordinates as decimal numbers

A left click at column 4, row 2 produces decimal button values 32 for press and 35 for release, followed by the column and row. This spelling originated in rxvt-unicode; xterm is an adoption cross-check.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Writing mouse coordinates as decimal numbers on common-term in an isolated X11 window (test demo)](pairs/2026-11-25T044122Z-971d/run.lisp.evidence/2026-11-25T044122Z-971d/1/14/captures/xterm-mouse-events-urxvt-encodes-coordinates--demo.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ 3 2 ; 4 ; 2 M + ESC [ 3 5 ; 4 ; 2 M`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ 3 2 ; 4 ; 2 M + ESC [ 3 5 ; 4 ; 2 M`; it sent nothing

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/events/urxvt-encodes-coordinates/README.md)

<sub>`xterm-mouse/events/urxvt-encodes-coordinates` · status verified · tests `xterm-mouse/events/urxvt-encodes-coordinates#scored` ❌, `xterm-mouse/events/urxvt-encodes-coordinates#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T044122Z-971d`, primary cold run of a paired acquisition, recorded 2026-11-25T04:41:22Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Exact check for test `xterm-mouse/events/urxvt-encodes-coordinates#scored`: expected `(:INPUT (:BYTES 27 91 51 50 59 52 59 50 77 27 91 51 53 59 52 59 50 77))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `xterm-mouse/events/urxvt-encodes-coordinates#demo`: expected `(:INPUT (:BYTES 27 91 51 50 59 52 59 50 77 27 91 51 53 59 52 59 50 77))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-sgr-pixel-uses-text-pixels"></a>

## ❌ Reporting mouse position in pixels

The left button is clicked at pixel x=20, y=12 relative to the text area. The reports use one-based pixel coordinates 21 and 13, rather than character cell positions.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting mouse position in pixels on common-term in an isolated X11 window (test demo)](pairs/2026-11-25T044122Z-971d/run.lisp.evidence/2026-11-25T044122Z-971d/1/16/captures/xterm-mouse-events-sgr-pixel-uses-text-pixels--demo.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC [ < 0 ; 2 1 ; 1 3 M + ESC [ < 0 ; 2 1 ; 1 3 m`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ < 0 ; 2 1 ; 1 3 M + ESC [ < 0 ; 2 1 ; 1 3 m`; it sent nothing

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/events/sgr-pixel-uses-text-pixels/README.md)

<sub>`xterm-mouse/events/sgr-pixel-uses-text-pixels` · status verified · tests `xterm-mouse/events/sgr-pixel-uses-text-pixels#scored` ❌, `xterm-mouse/events/sgr-pixel-uses-text-pixels#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T044122Z-971d`, primary cold run of a paired acquisition, recorded 2026-11-25T04:41:22Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Exact check for test `xterm-mouse/events/sgr-pixel-uses-text-pixels#scored`: expected `(:INPUT  (:BYTES 27 91 60 48 59 50 49 59 49 51 77 27 91 60 48 59 50 49 59 49 51 109))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `xterm-mouse/events/sgr-pixel-uses-text-pixels#demo`: expected `(:INPUT  (:BYTES 27 91 60 48 59 50 49 59 49 51 77 27 91 60 48 59 50 49 59 49 51 109))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-focus-reports-transitions"></a>

## ✅ Reporting when the window loses and regains focus

With mouse tracking disabled and focus notifications enabled independently, moving focus away reports ESC \[ O and bringing it back reports ESC \[ I.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting when the window loses and regains focus on common-term in an isolated X11 window (test demo)](pairs/2026-11-25T044122Z-971d/run.lisp.evidence/2026-11-25T044122Z-971d/1/18/captures/xterm-mouse-events-focus-reports-transitions--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/focus-reports-transitions/README.md)

<sub>`xterm-mouse/events/focus-reports-transitions` · status verified · tests `xterm-mouse/events/focus-reports-transitions#scored` ✅, `xterm-mouse/events/focus-reports-transitions#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T044122Z-971d`, primary cold run of a paired acquisition, recorded 2026-11-25T04:41:22Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-modes-mouse-tracking-modes-are-stored"></a>

## ❌ Turning mouse reporting on and off

Programs such as editors, file managers and tmux ask the terminal to report mouse clicks and movement so the mouse can be used inside them. They switch reporting on when they start and off when they exit; if the terminal does not keep track of the switch, clicks either never reach the program or keep arriving as garbage after it has gone.

**What you should see:** Mouse reporting of clicks (mode 1000) was switched on and the terminal was asked whether it is on. The line "Terminal answered:" must read "DECRQM says ?1000 is set (1)", like the line "Correct answer:" above it: the terminal's own report that the setting is on. "reset (2)" means the switch was ignored, "not recognised (0)" means the terminal has no such setting, and "(no answer)" means it cannot report settings at all.

![Turning mouse reporting on and off on common-term in an isolated X11 window (test demo)](pairs/2026-11-25T044122Z-971d/run.lisp.evidence/2026-11-25T044122Z-971d/1/22/captures/xterm-mouse-modes-mouse-tracking-modes-are-stored--demo.png)

**What went wrong**

- Test *button-tracking*: expected the terminal to report mode `?1000` as set; it said it does not recognise that mode
- Test *button-motion*: expected the terminal to report mode `?1002` as set; it said it does not recognise that mode
- Test *any-motion*: expected the terminal to report mode `?1003` as set; it said it does not recognise that mode
- Test *demo*: expected the terminal to report mode `?1000` as set; it said it does not recognise that mode

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/modes/mouse-tracking-modes-are-stored/README.md)

<sub>`xterm-mouse/modes/mouse-tracking-modes-are-stored` · status Awaiting re-verification (recorded: verified) · tests `xterm-mouse/modes/mouse-tracking-modes-are-stored#button-tracking` ❌, `xterm-mouse/modes/mouse-tracking-modes-are-stored#button-motion` ❌, `xterm-mouse/modes/mouse-tracking-modes-are-stored#any-motion` ❌, `xterm-mouse/modes/mouse-tracking-modes-are-stored#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T044122Z-971d`, primary cold run of a paired acquisition, recorded 2026-11-25T04:41:22Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Exact check for test `xterm-mouse/modes/mouse-tracking-modes-are-stored#button-tracking`: expected `(:MODE (:DEC 1000) :SET)`; observed `(:MODE (:DEC 1000) :NOT-RECOGNISED 0)`
- Exact check for test `xterm-mouse/modes/mouse-tracking-modes-are-stored#button-motion`: expected `(:MODE (:DEC 1002) :SET)`; observed `(:MODE (:DEC 1002) :NOT-RECOGNISED 0)`
- Exact check for test `xterm-mouse/modes/mouse-tracking-modes-are-stored#any-motion`: expected `(:MODE (:DEC 1003) :SET)`; observed `(:MODE (:DEC 1003) :NOT-RECOGNISED 0)`
- Exact check for test `xterm-mouse/modes/mouse-tracking-modes-are-stored#demo`: expected `(:MODE (:DEC 1000) :SET)`; observed `(:MODE (:DEC 1000) :NOT-RECOGNISED 0)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-modes-mouse-protocols-are-mutually-exclusive"></a>

## ❌ Only one kind of mouse reporting at a time

There are several kinds of mouse reporting: clicks only, clicks and dragging, or every movement. A terminal uses one of them at a time, so switching on a new kind switches off the old one. A program that changes its mind about which kind it wants, or two programs in a row with different wishes, then get exactly what they asked for last.

**What you should see:** Reporting of clicks (setting 1000) was switched on, then reporting of clicks and dragging (setting 1002). The terminal was asked about both. For 1000 the line "Terminal answered:" must read "DECRQM says ?1000 is reset (2)" (switched off by the newer choice), and for 1002 "DECRQM says ?1002 is set (1)", each like the "Correct answer:" line above it. "set (1)" for 1000 means the terminal keeps both kinds on at once.

![Only one kind of mouse reporting at a time on common-term in an isolated X11 window (test demo)](pairs/2026-11-25T044122Z-971d/run.lisp.evidence/2026-11-25T044122Z-971d/1/25/captures/xterm-mouse-modes-mouse-protocols-are-mutually-exclusive--demo.png)

**What went wrong**

- Test *button-then-motion*: expected the terminal to report mode `?1000` as reset; it said it does not recognise that mode
- Test *motion-then-any*: expected the terminal to report mode `?1002` as reset; it said it does not recognise that mode
- Test *demo*: expected the terminal to report mode `?1000` as reset; it said it does not recognise that mode

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/modes/mouse-protocols-are-mutually-exclusive/README.md)

<sub>`xterm-mouse/modes/mouse-protocols-are-mutually-exclusive` · status Awaiting re-verification (recorded: verified) · tests `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#button-then-motion` ❌, `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#motion-then-any` ❌, `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T044122Z-971d`, primary cold run of a paired acquisition, recorded 2026-11-25T04:41:22Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Exact check for test `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#button-then-motion`: expected `(:MODE (:DEC 1000) :RESET)`; observed `(:MODE (:DEC 1000) :NOT-RECOGNISED 0)`
- Exact check for test `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#motion-then-any`: expected `(:MODE (:DEC 1002) :RESET)`; observed `(:MODE (:DEC 1002) :NOT-RECOGNISED 0)`
- Exact check for test `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#demo`: expected `(:MODE (:DEC 1000) :RESET)`; observed `(:MODE (:DEC 1000) :NOT-RECOGNISED 0)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-modes-mouse-encodings-are-mutually-exclusive"></a>

## ❌ Choosing how mouse reports are spelled

Mouse reports can be spelled in several ways; the modern one (called SGR) works on any screen size, while older ones break on wide screens. A program picks one spelling, and picking another replaces it, so the terminal never mixes two spellings that the program would misread.

**What you should see:** The modern spelling (setting 1006) was chosen and the terminal asked about it: the first "Terminal answered:" line must read "DECRQM says ?1006 is set (1)". Then another spelling (setting 1015) was chosen and the terminal asked about 1006 again: the second line must read "DECRQM says ?1006 is reset (2)". Each must match the "Correct answer:" line above it; "set (1)" on the second means the terminal keeps two spellings on at once.

![Choosing how mouse reports are spelled on common-term in an isolated X11 window (test demo)](pairs/2026-11-25T044122Z-971d/run.lisp.evidence/2026-11-25T044122Z-971d/1/28/captures/xterm-mouse-modes-mouse-encodings-are-mutually-exclusive--demo.png)

**What went wrong**

- Test *sgr-stored*: expected the terminal to report mode `?1006` as set; it said it does not recognise that mode
- Test *urxvt-replaces-sgr*: expected the terminal to report mode `?1006` as reset; it said it does not recognise that mode
- Test *demo*: expected the terminal to report mode `?1006` as set; it said it does not recognise that mode

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/modes/mouse-encodings-are-mutually-exclusive/README.md)

<sub>`xterm-mouse/modes/mouse-encodings-are-mutually-exclusive` · status Awaiting re-verification (recorded: verified) · tests `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#sgr-stored` ❌, `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#urxvt-replaces-sgr` ❌, `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T044122Z-971d`, primary cold run of a paired acquisition, recorded 2026-11-25T04:41:22Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Exact check for test `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#sgr-stored`: expected `(:MODE (:DEC 1006) :SET)`; observed `(:MODE (:DEC 1006) :NOT-RECOGNISED 0)`
- Exact check for test `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#urxvt-replaces-sgr`: expected `(:MODE (:DEC 1006) :RESET)`; observed `(:MODE (:DEC 1006) :NOT-RECOGNISED 0)`
- Exact check for test `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#demo`: expected `(:MODE (:DEC 1006) :SET)`; observed `(:MODE (:DEC 1006) :NOT-RECOGNISED 0)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-modes-focus-event-mode-is-stored"></a>

## ✅ Asking to be told when the window gains or loses focus

A program can ask the terminal to tell it when the user switches to or away from the terminal window. Editors use this to reload files changed elsewhere, and to stop a blinking cursor while the window is in the background. The program switches the setting on when it starts and off when it exits.

**What you should see:** Focus reports (setting 1004) were switched on, then the terminal was asked whether they are on. The line "Terminal answered:" must read "DECRQM says ?1004 is set (1)", like the line "Correct answer:" above it. "reset (2)" means the switch was ignored, "not recognised (0)" that the terminal has no such setting.

![Asking to be told when the window gains or loses focus on common-term in an isolated X11 window (test demo)](pairs/2026-11-25T044122Z-971d/run.lisp.evidence/2026-11-25T044122Z-971d/1/30/captures/xterm-mouse-modes-focus-event-mode-is-stored--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/modes/focus-event-mode-is-stored/README.md)

<sub>`xterm-mouse/modes/focus-event-mode-is-stored` · status Awaiting re-verification (recorded: verified) · tests `xterm-mouse/modes/focus-event-mode-is-stored#stored` ✅, `xterm-mouse/modes/focus-event-mode-is-stored#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T044122Z-971d`, primary cold run of a paired acquisition, recorded 2026-11-25T04:41:22Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **measured set** counts every behaviour whose rule can be scored: verified rules, rules still being verified, rules awaiting re-verification and drafts. A measurement records what the terminal did, not how recently the rule was checked. Results for a rule that is disputed or unsettled are shown but never scored. The **verified-only set** counts only the behaviours whose rule is verified today.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

The first row scores the behaviours measured in this cross-check. The (own) rows retain the counts but show no score or coverage percentage because the terminal declares no claim here.

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-mouse | 15.4% (2/13) | 100% (13/13) | 13 | 2 | 11 | 0 | 0 | 0 | 0 | 0 |
| xterm-mouse (own) | — | — | 13 | 2 | 11 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-mouse | — (1/9, n<10) | 100% (9/9) | 9 | 1 | 8 | 0 | 0 | 0 | 0 | 0 |
| xterm-mouse (own) | — | — | 9 | 1 | 8 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-11-25T044122Z-971d`: primary cold run of a paired acquisition · no level limit · 13 behaviours
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `nerimux lispterm/nerimux-0.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level inferred from DA1 (not a declared claim): Level 1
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

No mismatches.

Prerequisite-blocked: 0. These cases did not execute; they are neither passes nor measured terminal failures.
