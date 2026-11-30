# How libghostty-vt, Ghostty's terminal library (no window) did against XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll)

The terminal-emulation library from the Ghostty project, driven directly by ttest with no window and no tty. It is not the Ghostty application, so these results say nothing about Ghostty itself. Its pictures are drawn by ttest from the library's screen contents, not screenshots.

The newest results recorded outcomes for 13 behaviours: 9 pass, 4 fail.

<sub>Verification of the rules themselves: 9 verified; 4 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `ghostty-vt` 0.1.0-unstable-2026-08-06 · standard `xterm-mouse`</sub>

This card covers all 13 behaviours in [XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll)](../../library/README.md#xterm-mouse).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Reporting a mouse press and release](#xterm-mouse-events-normal-reports-press-release) | The terminal is asked to report clicks, then the left button is pressed and released at column 4, row 2. |
| ❌ fail | [Finishing a mouse selection handshake](#xterm-mouse-events-highlight-handshake-completes) | The left button is held at column 4, row 2 over a line of text. |
| ✅ pass | [Reporting motion only while a button is held](#xterm-mouse-events-button-motion-requires-button) | A move without a button produces no input. |
| ✅ pass | [Reporting motion without a held button](#xterm-mouse-events-any-motion-reports-movement) | After positioning the pointer, the terminal is asked for all motion events. |
| ✅ pass | [Encoding a distant mouse column as UTF-8](#xterm-mouse-events-utf8-encodes-coordinates) | The window is widened to 120 columns. |
| ✅ pass | [Distinguishing mouse press from release](#xterm-mouse-events-sgr-encodes-press-release) | A left click at column 4, row 2 uses decimal coordinates. |
| ✅ pass | [Writing mouse coordinates as decimal numbers](#xterm-mouse-events-urxvt-encodes-coordinates) | A left click at column 4, row 2 produces decimal button values 32 for press and 35 for release, followed by the column and row. |
| ❌ fail | [Reporting mouse position in pixels](#xterm-mouse-events-sgr-pixel-uses-text-pixels) | The left button is clicked at pixel x=20, y=12 relative to the text area. |
| ✅ pass | [Reporting when the window loses and regains focus](#xterm-mouse-events-focus-reports-transitions) | With mouse tracking disabled and focus notifications enabled independently, moving focus away reports ESC \[ O and bringing it back reports ESC \[ I. |
| ✅ pass | [Turning mouse reporting on and off](#xterm-mouse-modes-mouse-tracking-modes-are-stored) | Programs such as editors, file managers and tmux ask the terminal to report mouse clicks and movement so the mouse can be used inside them. |
| ❌ fail | [Only one kind of mouse reporting at a time](#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | There are several kinds of mouse reporting: clicks only, clicks and dragging, or every movement. |
| ❌ fail | [Choosing how mouse reports are spelled](#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | Mouse reports can be spelled in several ways; the modern one (called SGR) works on any screen size, while older ones break on wide screens. |
| ✅ pass | [Asking to be told when the window gains or loses focus](#xterm-mouse-modes-focus-event-mode-is-stored) | A program can ask the terminal to tell it when the user switches to or away from the terminal window. |

<a id="xterm-mouse-events-normal-reports-press-release"></a>

## ✅ Reporting a mouse press and release

The terminal is asked to report clicks, then the left button is pressed and released at column 4, row 2. Two reports identify the press and release at that cell.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting a mouse press and release on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T211747Z-0824/run.lisp.evidence/xterm-mouse/events/normal-reports-press-release--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 6, column 57
+--------------------------------------------------------------------------------+
|Reporting a mouse press and release                                             |
|                                                                                |
|Gesture: Left click at row 2 column 4                                           |
|Expected escaped bytes: ESC [ M 0x20 $ " + ESC [ M # $ "                        |
|                                                                                |
|Observed escaped bytes: ESC [ M 0x20 $ " + ESC [ M # $ "                        |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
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

[Compare with the original](../../library/xterm-mouse/events/normal-reports-press-release/README.md)

<sub>`xterm-mouse/events/normal-reports-press-release` · status verified · tests `xterm-mouse/events/normal-reports-press-release#scored` ✅, `xterm-mouse/events/normal-reports-press-release#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T211747Z-0824`, reference run, recorded 2026-11-20T21:17:47Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-highlight-handshake-completes"></a>

## ❌ Finishing a mouse selection handshake

The left button is held at column 4, row 2 over a line of text. After its press report, the program supplies the allowed selection rows and starting point, then drags to column 6 before release. The final short selection report identifies column 6, row 2.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Finishing a mouse selection handshake on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T211747Z-0824/run.lisp.evidence/xterm-mouse/events/highlight-handshake-completes--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 6, column 47
+--------------------------------------------------------------------------------+
|Finishing a mouse selection handshake                                           |
|abcdefghijklmnop                                                                |
|Gesture: Hold left at (2,4); host permits rows; drag to (2,6); release          |
|Expected escaped bytes: ESC [ t & "                                             |
|                                                                                |
|Observed escaped bytes: (empty capture) (fail)                                  |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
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

- Test *scored*: expected the terminal to send `ESC [ M 0x20 $ "`; it sent nothing
- Test *demo*: expected the terminal to send `ESC [ M 0x20 $ "`; it sent nothing

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/events/highlight-handshake-completes/README.md)

<sub>`xterm-mouse/events/highlight-handshake-completes` · status verified · tests `xterm-mouse/events/highlight-handshake-completes#scored` ❌, `xterm-mouse/events/highlight-handshake-completes#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T211747Z-0824`, reference run, recorded 2026-11-20T21:17:47Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Exact check for test `xterm-mouse/events/highlight-handshake-completes#scored`: expected `(:INPUT (:BYTES 27 91 77 32 36 34))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Exact check for test `xterm-mouse/events/highlight-handshake-completes#demo`: expected `(:INPUT (:BYTES 27 91 77 32 36 34))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-button-motion-requires-button"></a>

## ✅ Reporting motion only while a button is held

A move without a button produces no input. Holding the left button while moving one cell right produces a press, a motion report, and a release. The pointer is positioned before reporting is enabled.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting motion only while a button is held on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T211747Z-0824/run.lisp.evidence/xterm-mouse/events/button-motion-requires-button--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 73
+--------------------------------------------------------------------------------+
|Reporting motion only while a button is held                                    |
|                                                                                |
|Gesture: Move to row 2 column 5, no button                                      |
|Expected escaped bytes: (empty capture)                                         |
|                                                                                |
|Observed escaped bytes: (empty capture)                                         |
|                                                                                |
|                                                                                |
|Gesture: Hold at column 5, move to 6, release                                   |
|Expected escaped bytes: ESC [ M 0x20 % " + ESC [ M @ & " + ESC [ M # & "        |
|                                                                                |
|Observed escaped bytes: ESC [ M 0x20 % " + ESC [ M @ & " + ESC [ M # & "        |
|                                                                                |
|                                                                                |
|                                                                                |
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

[Compare with the original](../../library/xterm-mouse/events/button-motion-requires-button/README.md)

<sub>`xterm-mouse/events/button-motion-requires-button` · status verified · tests `xterm-mouse/events/button-motion-requires-button#scored` ✅, `xterm-mouse/events/button-motion-requires-button#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T211747Z-0824`, reference run, recorded 2026-11-20T21:17:47Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-any-motion-reports-movement"></a>

## ✅ Reporting motion without a held button

After positioning the pointer, the terminal is asked for all motion events. Moving one cell right with no button held reports the new cell, column 5, row 2.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting motion without a held button on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T211747Z-0824/run.lisp.evidence/xterm-mouse/events/any-motion-reports-movement--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 6, column 38
+--------------------------------------------------------------------------------+
|Reporting motion without a held button                                          |
|                                                                                |
|Gesture: Move to row 2 column 5, no button                                      |
|Expected escaped bytes: ESC [ M C % "                                           |
|                                                                                |
|Observed escaped bytes: ESC [ M C % "                                           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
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

[Compare with the original](../../library/xterm-mouse/events/any-motion-reports-movement/README.md)

<sub>`xterm-mouse/events/any-motion-reports-movement` · status verified · tests `xterm-mouse/events/any-motion-reports-movement#scored` ✅, `xterm-mouse/events/any-motion-reports-movement#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T211747Z-0824`, reference run, recorded 2026-11-20T21:17:47Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-utf8-encodes-coordinates"></a>

## ✅ Encoding a distant mouse column as UTF-8

The window is widened to 120 columns. Clicking column 100, row 2 reports its column plus 32 as the two UTF-8 bytes 0xC2 0x84, for both press and release.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Encoding a distant mouse column as UTF-8 on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T211747Z-0824/run.lisp.evidence/xterm-mouse/events/utf8-encodes-coordinates--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 120 columns; cursor at row 6, column 73
+------------------------------------------------------------------------------------------------------------------------+
|Encoding a distant mouse column as UTF-8                                                                                |
|                                                                                                                        |
|Gesture: Left click at row 2 column 100                                                                                 |
|Expected escaped bytes: ESC [ M 0x20 0xC2 0x84 " + ESC [ M # 0xC2 0x84 "                                                |
|                                                                                                                        |
|Observed escaped bytes: ESC [ M 0x20 0xC2 0x84 " + ESC [ M # 0xC2 0x84 "                                                |
|                                                                                                                        |
|                                                                                                                        |
|                                                                                                                        |
|                                                                                                                        |
|                                                                                                                        |
|                                                                                                                        |
|                                                                                                                        |
|                                                                                                                        |
|                                                                                                                        |
|                                                                                                                        |
|                                                                                                                        |
|                                                                                                                        |
|                                                                                                                        |
|                                                                                                                        |
|                                                                                                                        |
|                                                                                                                        |
|                                                                                                                        |
|                                                                                                                        |
+------------------------------------------------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-mouse/events/utf8-encodes-coordinates/README.md)

<sub>`xterm-mouse/events/utf8-encodes-coordinates` · status verified · tests `xterm-mouse/events/utf8-encodes-coordinates#scored` ✅, `xterm-mouse/events/utf8-encodes-coordinates#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T211747Z-0824`, reference run, recorded 2026-11-20T21:17:47Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-sgr-encodes-press-release"></a>

## ✅ Distinguishing mouse press from release

A left click at column 4, row 2 uses decimal coordinates. The press ends with uppercase M and the release with lowercase m, both identifying the left button as zero.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Distinguishing mouse press from release on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T211747Z-0824/run.lisp.evidence/xterm-mouse/events/sgr-encodes-press-release--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 6, column 66
+--------------------------------------------------------------------------------+
|Distinguishing mouse press from release                                         |
|                                                                                |
|Gesture: Left click at row 2 column 4                                           |
|Expected escaped bytes: ESC [ < 0 ; 4 ; 2 M + ESC [ < 0 ; 4 ; 2 m               |
|                                                                                |
|Observed escaped bytes: ESC [ < 0 ; 4 ; 2 M + ESC [ < 0 ; 4 ; 2 m               |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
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

[Compare with the original](../../library/xterm-mouse/events/sgr-encodes-press-release/README.md)

<sub>`xterm-mouse/events/sgr-encodes-press-release` · status verified · tests `xterm-mouse/events/sgr-encodes-press-release#scored` ✅, `xterm-mouse/events/sgr-encodes-press-release#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T211747Z-0824`, reference run, recorded 2026-11-20T21:17:47Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-urxvt-encodes-coordinates"></a>

## ✅ Writing mouse coordinates as decimal numbers

A left click at column 4, row 2 produces decimal button values 32 for press and 35 for release, followed by the column and row. This spelling originated in rxvt-unicode; xterm is an adoption cross-check.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Writing mouse coordinates as decimal numbers on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T211747Z-0824/run.lisp.evidence/xterm-mouse/events/urxvt-encodes-coordinates--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 6, column 66
+--------------------------------------------------------------------------------+
|Writing mouse coordinates as decimal numbers                                    |
|                                                                                |
|Gesture: Left click at row 2 column 4                                           |
|Expected escaped bytes: ESC [ 3 2 ; 4 ; 2 M + ESC [ 3 5 ; 4 ; 2 M               |
|                                                                                |
|Observed escaped bytes: ESC [ 3 2 ; 4 ; 2 M + ESC [ 3 5 ; 4 ; 2 M               |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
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

[Compare with the original](../../library/xterm-mouse/events/urxvt-encodes-coordinates/README.md)

<sub>`xterm-mouse/events/urxvt-encodes-coordinates` · status verified · tests `xterm-mouse/events/urxvt-encodes-coordinates#scored` ✅, `xterm-mouse/events/urxvt-encodes-coordinates#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T211747Z-0824`, reference run, recorded 2026-11-20T21:17:47Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-sgr-pixel-uses-text-pixels"></a>

## ❌ Reporting mouse position in pixels

The left button is clicked at pixel x=20, y=12 relative to the text area. The reports use one-based pixel coordinates 21 and 13, rather than character cell positions.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting mouse position in pixels on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T211747Z-0824/run.lisp.evidence/xterm-mouse/events/sgr-pixel-uses-text-pixels--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 6, column 80
+--------------------------------------------------------------------------------+
|Reporting mouse position in pixels                                              |
|                                                                                |
|Gesture: Left click at text pixel x=20 y=12                                     |
|Expected escaped bytes: ESC [ < 0 ; 2 1 ; 1 3 M + ESC [ < 0 ; 2 1 ; 1 3 m       |
|                                                                                |
|Observed escaped bytes: ESC [ < 0 ; 2 0 ; 1 2 M + ESC [ < 0 ; 2 0 ; 1 2 m (fail)|
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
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

- Test *scored*: expected the terminal to send `ESC [ < 0 ; 2 1 ; 1 3 M + ESC [ < 0 ; 2 1 ; 1 3 m`; it sent `ESC [ < 0 ; 2 0 ; 1 2 M + ESC [ < 0 ; 2 0 ; 1 2 m`
- Test *demo*: expected the terminal to send `ESC [ < 0 ; 2 1 ; 1 3 M + ESC [ < 0 ; 2 1 ; 1 3 m`; it sent `ESC [ < 0 ; 2 0 ; 1 2 M + ESC [ < 0 ; 2 0 ; 1 2 m`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/events/sgr-pixel-uses-text-pixels/README.md)

<sub>`xterm-mouse/events/sgr-pixel-uses-text-pixels` · status verified · tests `xterm-mouse/events/sgr-pixel-uses-text-pixels#scored` ❌, `xterm-mouse/events/sgr-pixel-uses-text-pixels#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T211747Z-0824`, reference run, recorded 2026-11-20T21:17:47Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Exact check for test `xterm-mouse/events/sgr-pixel-uses-text-pixels#scored`: expected `(:INPUT  (:BYTES 27 91 60 48 59 50 49 59 49 51 77 27 91 60 48 59 50 49 59 49 51 109))`; input bytes `ESC [ < 0 ; 2 0 ; 1 2 M + ESC [ < 0 ; 2 0 ; 1 2 m (fail) [hex: 1B 5B 3C 30 3B 32 30 3B 31 32 4D 1B 5B 3C 30 3B 32 30 3B 31 32 6D] (gui)`
- Exact check for test `xterm-mouse/events/sgr-pixel-uses-text-pixels#demo`: expected `(:INPUT  (:BYTES 27 91 60 48 59 50 49 59 49 51 77 27 91 60 48 59 50 49 59 49 51 109))`; input bytes `ESC [ < 0 ; 2 0 ; 1 2 M + ESC [ < 0 ; 2 0 ; 1 2 m (fail) [hex: 1B 5B 3C 30 3B 32 30 3B 31 32 4D 1B 5B 3C 30 3B 32 30 3B 31 32 6D] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-events-focus-reports-transitions"></a>

## ✅ Reporting when the window loses and regains focus

With mouse tracking disabled and focus notifications enabled independently, moving focus away reports ESC \[ O and bringing it back reports ESC \[ I.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Reporting when the window loses and regains focus on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T211747Z-0824/run.lisp.evidence/xterm-mouse/events/focus-reports-transitions--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 32
+--------------------------------------------------------------------------------+
|Reporting when the window loses and regains focus                               |
|                                                                                |
|Gesture: Move focus away                                                        |
|Expected escaped bytes: ESC [ O                                                 |
|                                                                                |
|Observed escaped bytes: ESC [ O                                                 |
|                                                                                |
|                                                                                |
|Gesture: Bring focus back                                                       |
|Expected escaped bytes: ESC [ I                                                 |
|                                                                                |
|Observed escaped bytes: ESC [ I                                                 |
|                                                                                |
|                                                                                |
|                                                                                |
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

[Compare with the original](../../library/xterm-mouse/events/focus-reports-transitions/README.md)

<sub>`xterm-mouse/events/focus-reports-transitions` · status verified · tests `xterm-mouse/events/focus-reports-transitions#scored` ✅, `xterm-mouse/events/focus-reports-transitions#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T211747Z-0824`, reference run, recorded 2026-11-20T21:17:47Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-modes-mouse-tracking-modes-are-stored"></a>

## ✅ Turning mouse reporting on and off

Programs such as editors, file managers and tmux ask the terminal to report mouse clicks and movement so the mouse can be used inside them. They switch reporting on when they start and off when they exit; if the terminal does not keep track of the switch, clicks either never reach the program or keep arriving as garbage after it has gone.

**What you should see:** Mouse reporting of clicks (mode 1000) was switched on and the terminal was asked whether it is on. The line "Terminal answered:" must read "DECRQM says ?1000 is set (1)", like the line "Correct answer:" above it: the terminal's own report that the setting is on. "reset (2)" means the switch was ignored, "not recognised (0)" means the terminal has no such setting, and "(no answer)" means it cannot report settings at all.

![Turning mouse reporting on and off on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T211747Z-0824/run.lisp.evidence/xterm-mouse/modes/mouse-tracking-modes-are-stored--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 50
+--------------------------------------------------------------------------------+
|Turning mouse reporting on and off                                              |
|                                                                                |
|Reporting of mouse clicks (setting 1000) was switched on, then the              |
|terminal was asked whether it is on.                                            |
|                                                                                |
|Correct answer:      DECRQM says ?1000 is set (1)                               |
|Terminal answered:   DECRQM says ?1000 is set (1)                               |
|                                                                                |
|"reset (2)" means the switch was ignored; "not recognised (0)" means the        |
|terminal has no such setting.                                                   |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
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

[Compare with the original](../../library/xterm-mouse/modes/mouse-tracking-modes-are-stored/README.md)

<sub>`xterm-mouse/modes/mouse-tracking-modes-are-stored` · status Awaiting re-verification (recorded: verified) · tests `xterm-mouse/modes/mouse-tracking-modes-are-stored#button-tracking` ✅, `xterm-mouse/modes/mouse-tracking-modes-are-stored#button-motion` ✅, `xterm-mouse/modes/mouse-tracking-modes-are-stored#any-motion` ✅, `xterm-mouse/modes/mouse-tracking-modes-are-stored#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T211747Z-0824`, reference run, recorded 2026-11-20T21:17:47Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-modes-mouse-protocols-are-mutually-exclusive"></a>

## ❌ Only one kind of mouse reporting at a time

There are several kinds of mouse reporting: clicks only, clicks and dragging, or every movement. A terminal uses one of them at a time, so switching on a new kind switches off the old one. A program that changes its mind about which kind it wants, or two programs in a row with different wishes, then get exactly what they asked for last.

**What you should see:** Reporting of clicks (setting 1000) was switched on, then reporting of clicks and dragging (setting 1002). The terminal was asked about both. For 1000 the line "Terminal answered:" must read "DECRQM says ?1000 is reset (2)" (switched off by the newer choice), and for 1002 "DECRQM says ?1002 is set (1)", each like the "Correct answer:" line above it. "set (1)" for 1000 means the terminal keeps both kinds on at once.

![Only one kind of mouse reporting at a time on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T211747Z-0824/run.lisp.evidence/xterm-mouse/modes/mouse-protocols-are-mutually-exclusive--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 59
+--------------------------------------------------------------------------------+
|Only one kind of mouse reporting at a time                                      |
|                                                                                |
|Reporting of clicks (setting 1000) was switched on, then reporting of           |
|clicks and dragging (setting 1002). The newer choice replaces the older.        |
|                                                                                |
|Is clicks-only reporting still on?                                              |
|Correct answer:      DECRQM says ?1000 is reset (2)                             |
|Terminal answered:   DECRQM says ?1000 is set (1)                               |
|                                                                                |
|Is click-and-drag reporting on?                                                 |
|Correct answer:      DECRQM says ?1002 is set (1)                               |
|Terminal answered:   (not checked: an earlier step failed)                      |
|                                                                                |
|Each pair of lines should match.                                                |
|                                                                                |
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

- Test *button-then-motion*: expected the terminal to report mode `?1000` as reset; it said the mode is set
- Test *motion-then-any*: expected the terminal to report mode `?1002` as reset; it said the mode is set
- Test *demo*: expected the terminal to report mode `?1000` as reset; it said the mode is set

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/modes/mouse-protocols-are-mutually-exclusive/README.md)

<sub>`xterm-mouse/modes/mouse-protocols-are-mutually-exclusive` · status Awaiting re-verification (recorded: verified) · tests `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#button-then-motion` ❌, `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#motion-then-any` ❌, `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T211747Z-0824`, reference run, recorded 2026-11-20T21:17:47Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Exact check for test `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#button-then-motion`: expected `(:MODE (:DEC 1000) :RESET)`; observed `(:MODE (:DEC 1000) :SET 1)`
- Exact check for test `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#motion-then-any`: expected `(:MODE (:DEC 1002) :RESET)`; observed `(:MODE (:DEC 1002) :SET 1)`
- Exact check for test `xterm-mouse/modes/mouse-protocols-are-mutually-exclusive#demo`: expected `(:MODE (:DEC 1000) :RESET)`; observed `(:MODE (:DEC 1000) :SET 1)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-modes-mouse-encodings-are-mutually-exclusive"></a>

## ❌ Choosing how mouse reports are spelled

Mouse reports can be spelled in several ways; the modern one (called SGR) works on any screen size, while older ones break on wide screens. A program picks one spelling, and picking another replaces it, so the terminal never mixes two spellings that the program would misread.

**What you should see:** The modern spelling (setting 1006) was chosen and the terminal asked about it: the first "Terminal answered:" line must read "DECRQM says ?1006 is set (1)". Then another spelling (setting 1015) was chosen and the terminal asked about 1006 again: the second line must read "DECRQM says ?1006 is reset (2)". Each must match the "Correct answer:" line above it; "set (1)" on the second means the terminal keeps two spellings on at once.

![Choosing how mouse reports are spelled on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T211747Z-0824/run.lisp.evidence/xterm-mouse/modes/mouse-encodings-are-mutually-exclusive--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 9, column 50
+--------------------------------------------------------------------------------+
|Choosing how mouse reports are spelled                                          |
|                                                                                |
|The modern spelling (setting 1006) was chosen. Is it on?                        |
|Correct answer:      DECRQM says ?1006 is set (1)                               |
|Terminal answered:   DECRQM says ?1006 is set (1)                               |
|                                                                                |
|Then another spelling (setting 1015) was chosen. Is 1006 still on?              |
|Correct answer:      DECRQM says ?1006 is reset (2)                             |
|Terminal answered:   DECRQM says ?1006 is set (1)                               |
|                                                                                |
|Each pair of lines should match.                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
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

- Test *urxvt-replaces-sgr*: expected the terminal to report mode `?1006` as reset; it said the mode is set
- Test *demo*: expected the terminal to report mode `?1006` as reset; it said the mode is set

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-mouse/modes/mouse-encodings-are-mutually-exclusive/README.md)

<sub>`xterm-mouse/modes/mouse-encodings-are-mutually-exclusive` · status Awaiting re-verification (recorded: verified) · tests `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#sgr-stored` ✅, `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#urxvt-replaces-sgr` ❌, `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T211747Z-0824`, reference run, recorded 2026-11-20T21:17:47Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Exact check for test `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#urxvt-replaces-sgr`: expected `(:MODE (:DEC 1006) :RESET)`; observed `(:MODE (:DEC 1006) :SET 1)`
- Exact check for test `xterm-mouse/modes/mouse-encodings-are-mutually-exclusive#demo`: expected `(:MODE (:DEC 1006) :RESET)`; observed `(:MODE (:DEC 1006) :SET 1)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-mouse-modes-focus-event-mode-is-stored"></a>

## ✅ Asking to be told when the window gains or loses focus

A program can ask the terminal to tell it when the user switches to or away from the terminal window. Editors use this to reload files changed elsewhere, and to stop a blinking cursor while the window is in the background. The program switches the setting on when it starts and off when it exits.

**What you should see:** Focus reports (setting 1004) were switched on, then the terminal was asked whether they are on. The line "Terminal answered:" must read "DECRQM says ?1004 is set (1)", like the line "Correct answer:" above it. "reset (2)" means the switch was ignored, "not recognised (0)" that the terminal has no such setting.

![Asking to be told when the window gains or loses focus on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T211747Z-0824/run.lisp.evidence/xterm-mouse/modes/focus-event-mode-is-stored--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 7, column 50
+--------------------------------------------------------------------------------+
|Asking to be told when the window gains or loses focus                          |
|                                                                                |
|Focus reports (setting 1004) were switched on, then the terminal was            |
|asked whether they are on.                                                      |
|                                                                                |
|Correct answer:      DECRQM says ?1004 is set (1)                               |
|Terminal answered:   DECRQM says ?1004 is set (1)                               |
|                                                                                |
|"reset (2)" means the switch was ignored; "not recognised (0)" means the        |
|terminal has no such setting.                                                   |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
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

[Compare with the original](../../library/xterm-mouse/modes/focus-event-mode-is-stored/README.md)

<sub>`xterm-mouse/modes/focus-event-mode-is-stored` · status Awaiting re-verification (recorded: verified) · tests `xterm-mouse/modes/focus-event-mode-is-stored#stored` ✅, `xterm-mouse/modes/focus-event-mode-is-stored#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T211747Z-0824`, reference run, recorded 2026-11-20T21:17:47Z.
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
| xterm-mouse | 69.2% (9/13) | 100% (13/13) | 13 | 9 | 4 | 0 | 0 | 0 | 0 | 0 |
| xterm-mouse (own) | 69.2% (9/13) | 100% (13/13) | 13 | 9 | 4 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-mouse | — (7/9, n<10) | 100% (9/9) | 9 | 7 | 2 | 0 | 0 | 0 | 0 | 0 |
| xterm-mouse (own) | — (7/9, n<10) | 100% (9/9) | 9 | 7 | 2 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-11-20T211747Z-0824`: reference run · no level limit · 13 behaviours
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
