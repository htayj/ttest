# XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll)

[About](#about) · [Behaviours](#behaviours) · [Results for 24 terminals](#results)

<a id="about"></a>

## About

A terminal application can ask to receive mouse clicks, drags and wheel movements through the same connection that carries keystrokes.

### History

The original X10 mode reported a button press. X11 tracking added releases and modifiers. Later modes let a program request motion reports during a drag or whenever the pointer moves.

The early format used one byte for each coordinate. Adding 32 to the position left room for just 223 columns. Newer formats include decimal coordinates and even positions measured in pixels.

### Why it matters

A program running on a remote computer cannot see the local window system’s mouse events. The terminal can translate a click into a message giving the button and position. The program can then work out which link, menu item or pane the user clicked.

### In use today

Dragging a divider requires a press, a series of movements and a release. The tests check which events reach the program, how the terminal encodes them and what changes when tracking stops.

### References

- [xterm change log](https://invisible-island.net/xterm/xterm.log.html)
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.html)

<a id="behaviours"></a>

## Tested behaviours

The tests cover 13 behaviours. Captures come from passing runs. Illustrations show the expected screen or the messages exchanged.

<a id="from-xterm-mouse"></a>

### Defined in XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll)

[Events](#from-xterm-mouse-area-events) · [Modes](#from-xterm-mouse-area-modes)

<a id="from-xterm-mouse-area-events"></a>

#### Events

- [Reporting a mouse press and release](#b-xterm-mouse-events-normal-reports-press-release)
- [Finishing a mouse selection handshake](#b-xterm-mouse-events-highlight-handshake-completes)
- [Reporting motion only while a button is held](#b-xterm-mouse-events-button-motion-requires-button)
- [Reporting motion without a held button](#b-xterm-mouse-events-any-motion-reports-movement)
- [Encoding a distant mouse column as UTF-8](#b-xterm-mouse-events-utf8-encodes-coordinates)
- [Distinguishing mouse press from release](#b-xterm-mouse-events-sgr-encodes-press-release)
- [Writing mouse coordinates as decimal numbers](#b-xterm-mouse-events-urxvt-encodes-coordinates)
- [Reporting mouse position in pixels](#b-xterm-mouse-events-sgr-pixel-uses-text-pixels)
- [Reporting when the window loses and regains focus](#b-xterm-mouse-events-focus-reports-transitions)

<a id="b-xterm-mouse-events-normal-reports-press-release"></a>

##### [Reporting a mouse press and release](../xterm-mouse/events/normal-reports-press-release/README.md)

The terminal is asked to report clicks, then the left button is pressed and released at column 4, row 2. Two reports identify the press and release at that cell.

**In practice.** A file manager can open a folder on release only if the pointer is still over the folder where the press began.

**Expected result.** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Correct result for “Reporting a mouse press and release”](../xterm-mouse/events/normal-reports-press-release/exemplar.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](xterm-mouse/_tests-1.md#c-069eafb398d2)

<a id="b-xterm-mouse-events-highlight-handshake-completes"></a>

##### [Finishing a mouse selection handshake](../xterm-mouse/events/highlight-handshake-completes/README.md)

The left button is held at column 4, row 2 over a line of text. After its press report, the program supplies the allowed selection rows and starting point, then drags to column 6 before release. The final short selection report identifies column 6, row 2.

**In practice.** In cooperative selection mode, a multi-pane program replies to a button press with the top and bottom rows of the clicked pane so the terminal highlights text only inside that box.

**Expected result.** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Correct result for “Finishing a mouse selection handshake”](../xterm-mouse/events/highlight-handshake-completes/exemplar.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](xterm-mouse/_tests-1.md#c-1cfb175c31e8)

<a id="b-xterm-mouse-events-button-motion-requires-button"></a>

##### [Reporting motion only while a button is held](../xterm-mouse/events/button-motion-requires-button/README.md)

A move without a button produces no input. Holding the left button while moving one cell right produces a press, a motion report, and a release. The pointer is positioned before reporting is enabled.

**In practice.** A split pane needs to follow the pointer as you drag the divider. Once you let go, ordinary movement no longer needs to reach the program.

**Expected result.** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Correct result for “Reporting motion only while a button is held”](../xterm-mouse/events/button-motion-requires-button/exemplar.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](xterm-mouse/_tests-1.md#c-f23c73406aa0)

<a id="b-xterm-mouse-events-any-motion-reports-movement"></a>

##### [Reporting motion without a held button](../xterm-mouse/events/any-motion-reports-movement/README.md)

After positioning the pointer, the terminal is asked for all motion events. Moving one cell right with no button held reports the new cell, column 5, row 2.

**In practice.** A chart can show a bar’s value as soon as you move the pointer over it, without waiting for a click.

**Expected result.** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Correct result for “Reporting motion without a held button”](../xterm-mouse/events/any-motion-reports-movement/exemplar.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](xterm-mouse/_tests-1.md#c-e860ba89861a)

<a id="b-xterm-mouse-events-utf8-encodes-coordinates"></a>

##### [Encoding a distant mouse column as UTF-8](../xterm-mouse/events/utf8-encodes-coordinates/README.md)

The window is widened to 120 columns. Clicking column 100, row 2 reports its column plus 32 as the two UTF-8 bytes 0xC2 0x84, for both press and release.

**In practice.** On a 120-column window using UTF-8 mouse encoding, clicking at column 100 makes the terminal encode the column offset as a two-byte UTF-8 character.

**Expected result.** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Correct result for “Encoding a distant mouse column as UTF-8”](../xterm-mouse/events/utf8-encodes-coordinates/exemplar.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](xterm-mouse/_tests-1.md#c-b8aaf36247b2)

<a id="b-xterm-mouse-events-sgr-encodes-press-release"></a>

##### [Distinguishing mouse press from release](../xterm-mouse/events/sgr-encodes-press-release/README.md)

A left click at column 4, row 2 uses decimal coordinates. The press ends with uppercase M and the release with lowercase m, both identifying the left button as zero.

**In practice.** A spreadsheet on a wide screen can read clicks beyond column 223 and tell which mouse button you released.

**Expected result.** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Correct result for “Distinguishing mouse press from release”](../xterm-mouse/events/sgr-encodes-press-release/exemplar.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](xterm-mouse/_tests-1.md#c-323246bdd91a)

<a id="b-xterm-mouse-events-urxvt-encodes-coordinates"></a>

##### [Writing mouse coordinates as decimal numbers](../xterm-mouse/events/urxvt-encodes-coordinates/README.md)

A left click at column 4, row 2 produces decimal button values 32 for press and 35 for release, followed by the column and row. This spelling originated in rxvt-unicode; xterm is an adoption cross-check.

**In practice.** A program using the urxvt mouse format can read the column and row as decimal numbers, even beyond the range of the original one-byte coordinates.

**Expected result.** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Correct result for “Writing mouse coordinates as decimal numbers”](../xterm-mouse/events/urxvt-encodes-coordinates/exemplar.png)

*Passing demo on **rxvt-unicode in an isolated X11 window**.*

[Compare terminals on 2 tests](xterm-mouse/_tests-1.md#c-a2f42c957123)

<a id="b-xterm-mouse-events-sgr-pixel-uses-text-pixels"></a>

##### [Reporting mouse position in pixels](../xterm-mouse/events/sgr-pixel-uses-text-pixels/README.md)

The left button is clicked at pixel x=20, y=12 relative to the text area. The reports use one-based pixel coordinates 21 and 13, rather than character cell positions.

**In practice.** A drawing canvas or image viewer turns pixel mouse reporting on so clicks and drags report exact pixel coordinates inside the text area for smooth panning.

**Expected result.** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Correct result for “Reporting mouse position in pixels”](../xterm-mouse/events/sgr-pixel-uses-text-pixels/exemplar.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](xterm-mouse/_tests-1.md#c-91e0a3b53bb5)

<a id="b-xterm-mouse-events-focus-reports-transitions"></a>

##### [Reporting when the window loses and regains focus](../xterm-mouse/events/focus-reports-transitions/README.md)

With mouse tracking disabled and focus notifications enabled independently, moving focus away reports ESC \[ O and bringing it back reports ESC \[ I.

**In practice.** An editor turns focus reporting on so switching back to the terminal window delivers a focus-in report that prompts it to check whether open files changed on disk.

**Expected result.** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Correct result for “Reporting when the window loses and regains focus”](../xterm-mouse/events/focus-reports-transitions/exemplar.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](xterm-mouse/_tests-1.md#c-7dc3871e9066)

<a id="from-xterm-mouse-area-modes"></a>

#### Modes

- [Turning mouse reporting on and off](#b-xterm-mouse-modes-mouse-tracking-modes-are-stored)
- [Only one kind of mouse reporting at a time](#b-xterm-mouse-modes-mouse-protocols-are-mutually-exclusive)
- [Choosing how mouse reports are spelled](#b-xterm-mouse-modes-mouse-encodings-are-mutually-exclusive)
- [Asking to be told when the window gains or loses focus](#b-xterm-mouse-modes-focus-event-mode-is-stored)

<a id="b-xterm-mouse-modes-mouse-tracking-modes-are-stored"></a>

##### [Turning mouse reporting on and off](../xterm-mouse/modes/mouse-tracking-modes-are-stored/README.md)

Programs such as editors, file managers and tmux ask the terminal to report mouse clicks and movement so the mouse can be used inside them. They switch reporting on when they start and off when they exit; if the terminal does not keep track of the switch, clicks either never reach the program or keep arriving as garbage after it has gone.

**In practice.** A system monitor can check that tracking is off before it exits. Otherwise clicks at the shell prompt may insert fragments of mouse reports into a command.

**Expected result.** Mouse reporting of clicks (mode 1000) was switched on and the terminal was asked whether it is on. The line "Terminal answered:" must read "DECRQM says ?1000 is set (1)", like the line "Correct answer:" above it: the terminal's own report that the setting is on. "reset (2)" means the switch was ignored, "not recognised (0)" means the terminal has no such setting, and "(no answer)" means it cannot report settings at all.

![Correct result for “Turning mouse reporting on and off”](../xterm-mouse/modes/mouse-tracking-modes-are-stored/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 4 tests](xterm-mouse/_tests-1.md#c-3d8b0a0d4629)

<a id="b-xterm-mouse-modes-mouse-protocols-are-mutually-exclusive"></a>

##### [Only one kind of mouse reporting at a time](../xterm-mouse/modes/mouse-protocols-are-mutually-exclusive/README.md)

There are several kinds of mouse reporting: clicks only, clicks and dragging, or every movement. A terminal uses one of them at a time, so switching on a new kind switches off the old one. A program that changes its mind about which kind it wants, or two programs in a row with different wishes, then get exactly what they asked for last.

**In practice.** Opening a hover menu lets a program switch from click-only reporting to all-motion reporting and back again on close with only the latest choice active.

**Expected result.** Reporting of clicks (setting 1000) was switched on, then reporting of clicks and dragging (setting 1002). The terminal was asked about both. For 1000 the line "Terminal answered:" must read "DECRQM says ?1000 is reset (2)" (switched off by the newer choice), and for 1002 "DECRQM says ?1002 is set (1)", each like the "Correct answer:" line above it. "set (1)" for 1000 means the terminal keeps both kinds on at once.

![Correct result for “Only one kind of mouse reporting at a time”](../xterm-mouse/modes/mouse-protocols-are-mutually-exclusive/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 3 tests](xterm-mouse/_tests-1.md#c-e63451cd65b5)

<a id="b-xterm-mouse-modes-mouse-encodings-are-mutually-exclusive"></a>

##### [Choosing how mouse reports are spelled](../xterm-mouse/modes/mouse-encodings-are-mutually-exclusive/README.md)

Mouse reports can be spelled in several ways; the modern one (called SGR) works on any screen size, while older ones break on wide screens. A program picks one spelling, and picking another replaces it, so the terminal never mixes two spellings that the program would misread.

**In practice.** When a screen library enables one mouse coordinate format and then selects a newer decimal format, the second choice replaces the first so report styles never mix.

**Expected result.** The modern spelling (setting 1006) was chosen and the terminal asked about it: the first "Terminal answered:" line must read "DECRQM says ?1006 is set (1)". Then another spelling (setting 1015) was chosen and the terminal asked about 1006 again: the second line must read "DECRQM says ?1006 is reset (2)". Each must match the "Correct answer:" line above it; "set (1)" on the second means the terminal keeps two spellings on at once.

![Correct result for “Choosing how mouse reports are spelled”](../xterm-mouse/modes/mouse-encodings-are-mutually-exclusive/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 3 tests](xterm-mouse/_tests-1.md#c-f7f7b9b1305a)

<a id="b-xterm-mouse-modes-focus-event-mode-is-stored"></a>

##### [Asking to be told when the window gains or loses focus](../xterm-mouse/modes/focus-event-mode-is-stored/README.md)

A program can ask the terminal to tell it when the user switches to or away from the terminal window. Editors use this to reload files changed elsewhere, and to stop a blinking cursor while the window is in the background. The program switches the setting on when it starts and off when it exits.

**In practice.** Switching focus notifications off before returning to the shell stops window switches from typing stray focus codes into your next command.

**Expected result.** Focus reports (setting 1004) were switched on, then the terminal was asked whether they are on. The line "Terminal answered:" must read "DECRQM says ?1004 is set (1)", like the line "Correct answer:" above it. "reset (2)" means the switch was ignored, "not recognised (0)" that the terminal has no such setting.

![Correct result for “Asking to be told when the window gains or loses focus”](../xterm-mouse/modes/focus-event-mode-is-stored/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 2 tests](xterm-mouse/_tests-1.md#c-a853e8521c2f)

<a id="results"></a>

## Results

**[Compare individual tests](xterm-mouse/_tests-1.md)** · [All targets](../../README.md). Select a terminal for its results or a count to see those tests.

| Terminal | Passed / applicable | Failed | Unsupported | Inconclusive | Blocked |
|---|--:|--:|--:|--:|--:|
| [Alacritty](xterm-mouse/alacritty.md) | [22/30](xterm-mouse/alacritty.md) | [8](xterm-mouse/alacritty.md#tests-failed) | 0 | 0 | 0 |
| [common-term (cross-check)](xterm-mouse/common-term.md) | [4/30](xterm-mouse/common-term.md) | [26](xterm-mouse/common-term.md#tests-failed) | 0 | 0 | 0 |
| [contour](xterm-mouse/contour.md) | [19/30](xterm-mouse/contour.md) | [11](xterm-mouse/contour.md#tests-failed) | 0 | 0 | 0 |
| [foot](xterm-mouse/foot.md) | [26/30](xterm-mouse/foot.md) | [4](xterm-mouse/foot.md#tests-failed) | 0 | 0 | 0 |
| [Ghostty](xterm-mouse/ghostty.md) | [21/30](xterm-mouse/ghostty.md) | [9](xterm-mouse/ghostty.md#tests-failed) | 0 | 0 | 0 |
| [libghostty-vt (engine)](xterm-mouse/ghostty-vt.md) | [21/30](xterm-mouse/ghostty-vt.md) | [9](xterm-mouse/ghostty-vt.md#tests-failed) | 0 | 0 | 0 |
| [kitty](xterm-mouse/kitty.md) | [23/30](xterm-mouse/kitty.md) | [7](xterm-mouse/kitty.md#tests-failed) | 0 | 0 | 0 |
| [rio](xterm-mouse/rio.md) | [22/30](xterm-mouse/rio.md) | [8](xterm-mouse/rio.md#tests-failed) | 0 | 0 | 0 |
| [st](xterm-mouse/st.md) | [10/30](xterm-mouse/st.md) | [8](xterm-mouse/st.md#tests-failed) | 0 | [12](xterm-mouse/st.md#tests-inconclusive) | 0 |
| [VT100 (emulated)](xterm-mouse/terminal-simulator-vt100.md) | [0/30](xterm-mouse/terminal-simulator-vt100.md) | [16](xterm-mouse/terminal-simulator-vt100.md#tests-failed) | 0 | [12](xterm-mouse/terminal-simulator-vt100.md#tests-inconclusive) | [2](xterm-mouse/terminal-simulator-vt100.md#tests-blocked) |
| [tmux in xterm](xterm-mouse/tmux-in-xterm.md) | [20/30](xterm-mouse/tmux-in-xterm.md) | [10](xterm-mouse/tmux-in-xterm.md#tests-failed) | 0 | 0 | 0 |
| [rxvt-unicode](xterm-mouse/urxvt.md) | [22/30](xterm-mouse/urxvt.md) | [8](xterm-mouse/urxvt.md#tests-failed) | 0 | 0 | 0 |
| [WezTerm](xterm-mouse/wezterm.md) | [21/30](xterm-mouse/wezterm.md) | [9](xterm-mouse/wezterm.md#tests-failed) | 0 | 0 | 0 |
| [WezTerm (kitty keys)](xterm-mouse/wezterm-kitty-keyboard.md) | [21/30](xterm-mouse/wezterm-kitty-keyboard.md) | [9](xterm-mouse/wezterm-kitty-keyboard.md#tests-failed) | 0 | 0 | 0 |
| [xterm](xterm-mouse/xterm.md) | [30/30](xterm-mouse/xterm.md) | 0 | 0 | 0 | 0 |
| [xterm VT102](xterm-mouse/xterm-102.md) | [30/30](xterm-mouse/xterm-102.md) | 0 | 0 | 0 | 0 |
| [xterm VT220](xterm-mouse/xterm-220.md) | [30/30](xterm-mouse/xterm-220.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (8-bit)](xterm-mouse/xterm-220-8bit.md) | [30/30](xterm-mouse/xterm-220-8bit.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (German)](xterm-mouse/xterm-220-nrcs.md) | [30/30](xterm-mouse/xterm-220-nrcs.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (UDK)](xterm-mouse/xterm-220-udk.md) | [30/30](xterm-mouse/xterm-220-udk.md) | 0 | 0 | 0 | 0 |
| [xterm VT320](xterm-mouse/xterm-320.md) | [30/30](xterm-mouse/xterm-320.md) | 0 | 0 | 0 | 0 |
| [xterm VT420](xterm-mouse/xterm-420.md) | [30/30](xterm-mouse/xterm-420.md) | 0 | 0 | 0 | 0 |
| [xterm VT520](xterm-mouse/xterm-520.md) | [30/30](xterm-mouse/xterm-520.md) | 0 | 0 | 0 | 0 |
| [xterm VT525](xterm-mouse/xterm-525.md) | [30/30](xterm-mouse/xterm-525.md) | 0 | 0 | 0 | 0 |

The total includes unsupported, blocked and inconclusive tests. Unsupported applies to the requested feature or report. A blocked test lacked a prerequisite, confirmed input or a usable run. An inconclusive test ran without enough evidence for a verdict. Tests that do not apply to a configuration are excluded.

<details><summary>Compare whole behaviours from direct runs</summary>

A behaviour can involve several tests. This table groups them by behaviour and shows runs made for this standard. The totals above also count identical tests that the same terminal ran for other standards.

Each row is one behaviour that the XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll) scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). Every cell comes from that column's own scorecard; nothing is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has no result on that behaviour scorecard. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [Alacritty](../../results/alacritty/xterm-mouse.card.md) | [common-term · cross-checks only](../../results/common-term/xterm-mouse.card.md) | [contour](../../results/contour/xterm-mouse.card.md) | [foot](../../results/foot/xterm-mouse.card.md) | [Ghostty](../../results/ghostty/xterm-mouse.card.md) | [libghostty-vt](../../results/ghostty-vt/xterm-mouse.card.md) | [kitty](../../results/kitty/xterm-mouse.card.md) | [rio](../../results/rio/xterm-mouse.card.md) | [st](../../results/st/xterm-mouse.card.md) | [VT100 (emulated)](../../results/terminal-simulator-vt100/xterm-mouse.card.md) | [tmux in xterm](../../results/tmux-in-xterm/xterm-mouse.card.md) | [rxvt-unicode](../../results/urxvt/xterm-mouse.card.md) | [WezTerm](../../results/wezterm/xterm-mouse.card.md) | [wezterm-kitty-keyboard](../../results/wezterm-kitty-keyboard/xterm-mouse.card.md) | [xterm](../../results/xterm/xterm-mouse.card.md) | [xterm VT102](../../results/xterm-102/xterm-mouse.card.md) | [xterm VT220](../../results/xterm-220/xterm-mouse.card.md) | [xterm VT220 (8-bit)](../../results/xterm-220-8bit/xterm-mouse.card.md) | [xterm VT220 (German)](../../results/xterm-220-nrcs/xterm-mouse.card.md) | [xterm VT220 (UDK)](../../results/xterm-220-udk/xterm-mouse.card.md) | [xterm VT320](../../results/xterm-320/xterm-mouse.card.md) | [xterm VT420](../../results/xterm-420/xterm-mouse.card.md) | [xterm VT520](../../results/xterm-520/xterm-mouse.card.md) | [xterm VT525](../../results/xterm-525/xterm-mouse.card.md) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [Reporting a mouse press and release](../xterm-mouse/events/normal-reports-press-release/README.md) <sub>`xterm-mouse/events/normal-reports-press-release`</sub> | [✅](../../results/alacritty/xterm-mouse.card.md#xterm-mouse-events-normal-reports-press-release) | [❌](../../results/common-term/xterm-mouse.card.md#xterm-mouse-events-normal-reports-press-release) | [✅](../../results/contour/xterm-mouse.card.md#xterm-mouse-events-normal-reports-press-release) | [✅](../../results/foot/xterm-mouse.card.md#xterm-mouse-events-normal-reports-press-release) | [✅](../../results/ghostty/xterm-mouse.card.md#xterm-mouse-events-normal-reports-press-release) | [✅](../../results/ghostty-vt/xterm-mouse.card.md#xterm-mouse-events-normal-reports-press-release) | [✅](../../results/kitty/xterm-mouse.card.md#xterm-mouse-events-normal-reports-press-release) | [✅](../../results/rio/xterm-mouse.card.md#xterm-mouse-events-normal-reports-press-release) | [✅](../../results/st/xterm-mouse.card.md#xterm-mouse-events-normal-reports-press-release) | [❌](../../results/terminal-simulator-vt100/xterm-mouse.card.md#xterm-mouse-events-normal-reports-press-release) | [✅](../../results/tmux-in-xterm/xterm-mouse.card.md#xterm-mouse-events-normal-reports-press-release) | [✅](../../results/urxvt/xterm-mouse.card.md#xterm-mouse-events-normal-reports-press-release) | [✅](../../results/wezterm/xterm-mouse.card.md#xterm-mouse-events-normal-reports-press-release) | [✅](../../results/wezterm-kitty-keyboard/xterm-mouse.card.md#xterm-mouse-events-normal-reports-press-release) | [✅](../../results/xterm/xterm-mouse.card.md#xterm-mouse-events-normal-reports-press-release) | [✅](../../results/xterm-102/xterm-mouse.card.md#xterm-mouse-events-normal-reports-press-release) | [✅](../../results/xterm-220/xterm-mouse.card.md#xterm-mouse-events-normal-reports-press-release) | [✅](../../results/xterm-220-8bit/xterm-mouse.card.md#xterm-mouse-events-normal-reports-press-release) | [✅](../../results/xterm-220-nrcs/xterm-mouse.card.md#xterm-mouse-events-normal-reports-press-release) | [✅](../../results/xterm-220-udk/xterm-mouse.card.md#xterm-mouse-events-normal-reports-press-release) | [✅](../../results/xterm-320/xterm-mouse.card.md#xterm-mouse-events-normal-reports-press-release) | [✅](../../results/xterm-420/xterm-mouse.card.md#xterm-mouse-events-normal-reports-press-release) | [✅](../../results/xterm-520/xterm-mouse.card.md#xterm-mouse-events-normal-reports-press-release) | [✅](../../results/xterm-525/xterm-mouse.card.md#xterm-mouse-events-normal-reports-press-release) |
| [Finishing a mouse selection handshake](../xterm-mouse/events/highlight-handshake-completes/README.md) <sub>`xterm-mouse/events/highlight-handshake-completes`</sub> | [❌](../../results/alacritty/xterm-mouse.card.md#xterm-mouse-events-highlight-handshake-completes) | [❌](../../results/common-term/xterm-mouse.card.md#xterm-mouse-events-highlight-handshake-completes) | [❌](../../results/contour/xterm-mouse.card.md#xterm-mouse-events-highlight-handshake-completes) | [❌](../../results/foot/xterm-mouse.card.md#xterm-mouse-events-highlight-handshake-completes) | [❌](../../results/ghostty/xterm-mouse.card.md#xterm-mouse-events-highlight-handshake-completes) | [❌](../../results/ghostty-vt/xterm-mouse.card.md#xterm-mouse-events-highlight-handshake-completes) | [❌](../../results/kitty/xterm-mouse.card.md#xterm-mouse-events-highlight-handshake-completes) | [❌](../../results/rio/xterm-mouse.card.md#xterm-mouse-events-highlight-handshake-completes) | [❌](../../results/st/xterm-mouse.card.md#xterm-mouse-events-highlight-handshake-completes) | [❌](../../results/terminal-simulator-vt100/xterm-mouse.card.md#xterm-mouse-events-highlight-handshake-completes) | [❌](../../results/tmux-in-xterm/xterm-mouse.card.md#xterm-mouse-events-highlight-handshake-completes) | [❌](../../results/urxvt/xterm-mouse.card.md#xterm-mouse-events-highlight-handshake-completes) | [❌](../../results/wezterm/xterm-mouse.card.md#xterm-mouse-events-highlight-handshake-completes) | [❌](../../results/wezterm-kitty-keyboard/xterm-mouse.card.md#xterm-mouse-events-highlight-handshake-completes) | [✅](../../results/xterm/xterm-mouse.card.md#xterm-mouse-events-highlight-handshake-completes) | [✅](../../results/xterm-102/xterm-mouse.card.md#xterm-mouse-events-highlight-handshake-completes) | [✅](../../results/xterm-220/xterm-mouse.card.md#xterm-mouse-events-highlight-handshake-completes) | [✅](../../results/xterm-220-8bit/xterm-mouse.card.md#xterm-mouse-events-highlight-handshake-completes) | [✅](../../results/xterm-220-nrcs/xterm-mouse.card.md#xterm-mouse-events-highlight-handshake-completes) | [✅](../../results/xterm-220-udk/xterm-mouse.card.md#xterm-mouse-events-highlight-handshake-completes) | [✅](../../results/xterm-320/xterm-mouse.card.md#xterm-mouse-events-highlight-handshake-completes) | [✅](../../results/xterm-420/xterm-mouse.card.md#xterm-mouse-events-highlight-handshake-completes) | [✅](../../results/xterm-520/xterm-mouse.card.md#xterm-mouse-events-highlight-handshake-completes) | [✅](../../results/xterm-525/xterm-mouse.card.md#xterm-mouse-events-highlight-handshake-completes) |
| [Reporting motion only while a button is held](../xterm-mouse/events/button-motion-requires-button/README.md) <sub>`xterm-mouse/events/button-motion-requires-button`</sub> | [✅](../../results/alacritty/xterm-mouse.card.md#xterm-mouse-events-button-motion-requires-button) | [❌](../../results/common-term/xterm-mouse.card.md#xterm-mouse-events-button-motion-requires-button) | [✅](../../results/contour/xterm-mouse.card.md#xterm-mouse-events-button-motion-requires-button) | [✅](../../results/foot/xterm-mouse.card.md#xterm-mouse-events-button-motion-requires-button) | [✅](../../results/ghostty/xterm-mouse.card.md#xterm-mouse-events-button-motion-requires-button) | [✅](../../results/ghostty-vt/xterm-mouse.card.md#xterm-mouse-events-button-motion-requires-button) | [✅](../../results/kitty/xterm-mouse.card.md#xterm-mouse-events-button-motion-requires-button) | [✅](../../results/rio/xterm-mouse.card.md#xterm-mouse-events-button-motion-requires-button) | [✅](../../results/st/xterm-mouse.card.md#xterm-mouse-events-button-motion-requires-button) | [❌](../../results/terminal-simulator-vt100/xterm-mouse.card.md#xterm-mouse-events-button-motion-requires-button) | [✅](../../results/tmux-in-xterm/xterm-mouse.card.md#xterm-mouse-events-button-motion-requires-button) | [✅](../../results/urxvt/xterm-mouse.card.md#xterm-mouse-events-button-motion-requires-button) | [✅](../../results/wezterm/xterm-mouse.card.md#xterm-mouse-events-button-motion-requires-button) | [✅](../../results/wezterm-kitty-keyboard/xterm-mouse.card.md#xterm-mouse-events-button-motion-requires-button) | [✅](../../results/xterm/xterm-mouse.card.md#xterm-mouse-events-button-motion-requires-button) | [✅](../../results/xterm-102/xterm-mouse.card.md#xterm-mouse-events-button-motion-requires-button) | [✅](../../results/xterm-220/xterm-mouse.card.md#xterm-mouse-events-button-motion-requires-button) | [✅](../../results/xterm-220-8bit/xterm-mouse.card.md#xterm-mouse-events-button-motion-requires-button) | [✅](../../results/xterm-220-nrcs/xterm-mouse.card.md#xterm-mouse-events-button-motion-requires-button) | [✅](../../results/xterm-220-udk/xterm-mouse.card.md#xterm-mouse-events-button-motion-requires-button) | [✅](../../results/xterm-320/xterm-mouse.card.md#xterm-mouse-events-button-motion-requires-button) | [✅](../../results/xterm-420/xterm-mouse.card.md#xterm-mouse-events-button-motion-requires-button) | [✅](../../results/xterm-520/xterm-mouse.card.md#xterm-mouse-events-button-motion-requires-button) | [✅](../../results/xterm-525/xterm-mouse.card.md#xterm-mouse-events-button-motion-requires-button) |
| [Reporting motion without a held button](../xterm-mouse/events/any-motion-reports-movement/README.md) <sub>`xterm-mouse/events/any-motion-reports-movement`</sub> | [✅](../../results/alacritty/xterm-mouse.card.md#xterm-mouse-events-any-motion-reports-movement) | [❌](../../results/common-term/xterm-mouse.card.md#xterm-mouse-events-any-motion-reports-movement) | [✅](../../results/contour/xterm-mouse.card.md#xterm-mouse-events-any-motion-reports-movement) | [✅](../../results/foot/xterm-mouse.card.md#xterm-mouse-events-any-motion-reports-movement) | [✅](../../results/ghostty/xterm-mouse.card.md#xterm-mouse-events-any-motion-reports-movement) | [✅](../../results/ghostty-vt/xterm-mouse.card.md#xterm-mouse-events-any-motion-reports-movement) | [✅](../../results/kitty/xterm-mouse.card.md#xterm-mouse-events-any-motion-reports-movement) | [✅](../../results/rio/xterm-mouse.card.md#xterm-mouse-events-any-motion-reports-movement) | [✅](../../results/st/xterm-mouse.card.md#xterm-mouse-events-any-motion-reports-movement) | [❌](../../results/terminal-simulator-vt100/xterm-mouse.card.md#xterm-mouse-events-any-motion-reports-movement) | [✅](../../results/tmux-in-xterm/xterm-mouse.card.md#xterm-mouse-events-any-motion-reports-movement) | [❌](../../results/urxvt/xterm-mouse.card.md#xterm-mouse-events-any-motion-reports-movement) | [✅](../../results/wezterm/xterm-mouse.card.md#xterm-mouse-events-any-motion-reports-movement) | [✅](../../results/wezterm-kitty-keyboard/xterm-mouse.card.md#xterm-mouse-events-any-motion-reports-movement) | [✅](../../results/xterm/xterm-mouse.card.md#xterm-mouse-events-any-motion-reports-movement) | [✅](../../results/xterm-102/xterm-mouse.card.md#xterm-mouse-events-any-motion-reports-movement) | [✅](../../results/xterm-220/xterm-mouse.card.md#xterm-mouse-events-any-motion-reports-movement) | [✅](../../results/xterm-220-8bit/xterm-mouse.card.md#xterm-mouse-events-any-motion-reports-movement) | [✅](../../results/xterm-220-nrcs/xterm-mouse.card.md#xterm-mouse-events-any-motion-reports-movement) | [✅](../../results/xterm-220-udk/xterm-mouse.card.md#xterm-mouse-events-any-motion-reports-movement) | [✅](../../results/xterm-320/xterm-mouse.card.md#xterm-mouse-events-any-motion-reports-movement) | [✅](../../results/xterm-420/xterm-mouse.card.md#xterm-mouse-events-any-motion-reports-movement) | [✅](../../results/xterm-520/xterm-mouse.card.md#xterm-mouse-events-any-motion-reports-movement) | [✅](../../results/xterm-525/xterm-mouse.card.md#xterm-mouse-events-any-motion-reports-movement) |
| [Encoding a distant mouse column as UTF-8](../xterm-mouse/events/utf8-encodes-coordinates/README.md) <sub>`xterm-mouse/events/utf8-encodes-coordinates`</sub> | [✅](../../results/alacritty/xterm-mouse.card.md#xterm-mouse-events-utf8-encodes-coordinates) | [❌](../../results/common-term/xterm-mouse.card.md#xterm-mouse-events-utf8-encodes-coordinates) | [✅](../../results/contour/xterm-mouse.card.md#xterm-mouse-events-utf8-encodes-coordinates) | [❌](../../results/foot/xterm-mouse.card.md#xterm-mouse-events-utf8-encodes-coordinates) | [✅](../../results/ghostty/xterm-mouse.card.md#xterm-mouse-events-utf8-encodes-coordinates) | [✅](../../results/ghostty-vt/xterm-mouse.card.md#xterm-mouse-events-utf8-encodes-coordinates) | [✅](../../results/kitty/xterm-mouse.card.md#xterm-mouse-events-utf8-encodes-coordinates) | [✅](../../results/rio/xterm-mouse.card.md#xterm-mouse-events-utf8-encodes-coordinates) | [❌](../../results/st/xterm-mouse.card.md#xterm-mouse-events-utf8-encodes-coordinates) | [❔ not checked yet](../../results/terminal-simulator-vt100/xterm-mouse.card.md#xterm-mouse-events-utf8-encodes-coordinates) | [✅](../../results/tmux-in-xterm/xterm-mouse.card.md#xterm-mouse-events-utf8-encodes-coordinates) | [✅](../../results/urxvt/xterm-mouse.card.md#xterm-mouse-events-utf8-encodes-coordinates) | [✅](../../results/wezterm/xterm-mouse.card.md#xterm-mouse-events-utf8-encodes-coordinates) | [✅](../../results/wezterm-kitty-keyboard/xterm-mouse.card.md#xterm-mouse-events-utf8-encodes-coordinates) | [✅](../../results/xterm/xterm-mouse.card.md#xterm-mouse-events-utf8-encodes-coordinates) | [✅](../../results/xterm-102/xterm-mouse.card.md#xterm-mouse-events-utf8-encodes-coordinates) | [✅](../../results/xterm-220/xterm-mouse.card.md#xterm-mouse-events-utf8-encodes-coordinates) | [✅](../../results/xterm-220-8bit/xterm-mouse.card.md#xterm-mouse-events-utf8-encodes-coordinates) | [✅](../../results/xterm-220-nrcs/xterm-mouse.card.md#xterm-mouse-events-utf8-encodes-coordinates) | [✅](../../results/xterm-220-udk/xterm-mouse.card.md#xterm-mouse-events-utf8-encodes-coordinates) | [✅](../../results/xterm-320/xterm-mouse.card.md#xterm-mouse-events-utf8-encodes-coordinates) | [✅](../../results/xterm-420/xterm-mouse.card.md#xterm-mouse-events-utf8-encodes-coordinates) | [✅](../../results/xterm-520/xterm-mouse.card.md#xterm-mouse-events-utf8-encodes-coordinates) | [✅](../../results/xterm-525/xterm-mouse.card.md#xterm-mouse-events-utf8-encodes-coordinates) |
| [Distinguishing mouse press from release](../xterm-mouse/events/sgr-encodes-press-release/README.md) <sub>`xterm-mouse/events/sgr-encodes-press-release`</sub> | [✅](../../results/alacritty/xterm-mouse.card.md#xterm-mouse-events-sgr-encodes-press-release) | [❌](../../results/common-term/xterm-mouse.card.md#xterm-mouse-events-sgr-encodes-press-release) | [✅](../../results/contour/xterm-mouse.card.md#xterm-mouse-events-sgr-encodes-press-release) | [✅](../../results/foot/xterm-mouse.card.md#xterm-mouse-events-sgr-encodes-press-release) | [✅](../../results/ghostty/xterm-mouse.card.md#xterm-mouse-events-sgr-encodes-press-release) | [✅](../../results/ghostty-vt/xterm-mouse.card.md#xterm-mouse-events-sgr-encodes-press-release) | [✅](../../results/kitty/xterm-mouse.card.md#xterm-mouse-events-sgr-encodes-press-release) | [✅](../../results/rio/xterm-mouse.card.md#xterm-mouse-events-sgr-encodes-press-release) | [✅](../../results/st/xterm-mouse.card.md#xterm-mouse-events-sgr-encodes-press-release) | [❌](../../results/terminal-simulator-vt100/xterm-mouse.card.md#xterm-mouse-events-sgr-encodes-press-release) | [✅](../../results/tmux-in-xterm/xterm-mouse.card.md#xterm-mouse-events-sgr-encodes-press-release) | [✅](../../results/urxvt/xterm-mouse.card.md#xterm-mouse-events-sgr-encodes-press-release) | [✅](../../results/wezterm/xterm-mouse.card.md#xterm-mouse-events-sgr-encodes-press-release) | [✅](../../results/wezterm-kitty-keyboard/xterm-mouse.card.md#xterm-mouse-events-sgr-encodes-press-release) | [✅](../../results/xterm/xterm-mouse.card.md#xterm-mouse-events-sgr-encodes-press-release) | [✅](../../results/xterm-102/xterm-mouse.card.md#xterm-mouse-events-sgr-encodes-press-release) | [✅](../../results/xterm-220/xterm-mouse.card.md#xterm-mouse-events-sgr-encodes-press-release) | [✅](../../results/xterm-220-8bit/xterm-mouse.card.md#xterm-mouse-events-sgr-encodes-press-release) | [✅](../../results/xterm-220-nrcs/xterm-mouse.card.md#xterm-mouse-events-sgr-encodes-press-release) | [✅](../../results/xterm-220-udk/xterm-mouse.card.md#xterm-mouse-events-sgr-encodes-press-release) | [✅](../../results/xterm-320/xterm-mouse.card.md#xterm-mouse-events-sgr-encodes-press-release) | [✅](../../results/xterm-420/xterm-mouse.card.md#xterm-mouse-events-sgr-encodes-press-release) | [✅](../../results/xterm-520/xterm-mouse.card.md#xterm-mouse-events-sgr-encodes-press-release) | [✅](../../results/xterm-525/xterm-mouse.card.md#xterm-mouse-events-sgr-encodes-press-release) |
| [Writing mouse coordinates as decimal numbers](../xterm-mouse/events/urxvt-encodes-coordinates/README.md) <sub>`xterm-mouse/events/urxvt-encodes-coordinates`</sub> | [❌](../../results/alacritty/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates) | [❌](../../results/common-term/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates) | [❌](../../results/contour/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates) | [✅](../../results/foot/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates) | [✅](../../results/ghostty/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates) | [✅](../../results/ghostty-vt/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates) | [❌](../../results/kitty/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates) | [❌](../../results/rio/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates) | [❌](../../results/st/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates) | [❌](../../results/terminal-simulator-vt100/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates) | [❌](../../results/tmux-in-xterm/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates) | [✅](../../results/urxvt/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates) | [❌](../../results/wezterm/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates) | [❌](../../results/wezterm-kitty-keyboard/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates) | [✅](../../results/xterm/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates) | [✅](../../results/xterm-102/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates) | [✅](../../results/xterm-220/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates) | [✅](../../results/xterm-220-8bit/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates) | [✅](../../results/xterm-220-nrcs/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates) | [✅](../../results/xterm-220-udk/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates) | [✅](../../results/xterm-320/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates) | [✅](../../results/xterm-420/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates) | [✅](../../results/xterm-520/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates) | [✅](../../results/xterm-525/xterm-mouse.card.md#xterm-mouse-events-urxvt-encodes-coordinates) |
| [Reporting mouse position in pixels](../xterm-mouse/events/sgr-pixel-uses-text-pixels/README.md) <sub>`xterm-mouse/events/sgr-pixel-uses-text-pixels`</sub> | [❌](../../results/alacritty/xterm-mouse.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels) | [❌](../../results/common-term/xterm-mouse.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels) | [❌](../../results/contour/xterm-mouse.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels) | [✅](../../results/foot/xterm-mouse.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels) | [❌](../../results/ghostty/xterm-mouse.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels) | [❌](../../results/ghostty-vt/xterm-mouse.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels) | [❌](../../results/kitty/xterm-mouse.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels) | [❌](../../results/rio/xterm-mouse.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels) | [❌](../../results/st/xterm-mouse.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels) | [❌](../../results/terminal-simulator-vt100/xterm-mouse.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels) | [❌](../../results/tmux-in-xterm/xterm-mouse.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels) | [❌](../../results/urxvt/xterm-mouse.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels) | [✅](../../results/wezterm/xterm-mouse.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels) | [✅](../../results/wezterm-kitty-keyboard/xterm-mouse.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels) | [✅](../../results/xterm/xterm-mouse.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels) | [✅](../../results/xterm-102/xterm-mouse.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels) | [✅](../../results/xterm-220/xterm-mouse.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels) | [✅](../../results/xterm-220-8bit/xterm-mouse.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels) | [✅](../../results/xterm-220-nrcs/xterm-mouse.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels) | [✅](../../results/xterm-220-udk/xterm-mouse.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels) | [✅](../../results/xterm-320/xterm-mouse.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels) | [✅](../../results/xterm-420/xterm-mouse.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels) | [✅](../../results/xterm-520/xterm-mouse.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels) | [✅](../../results/xterm-525/xterm-mouse.card.md#xterm-mouse-events-sgr-pixel-uses-text-pixels) |
| [Reporting when the window loses and regains focus](../xterm-mouse/events/focus-reports-transitions/README.md) <sub>`xterm-mouse/events/focus-reports-transitions`</sub> | [✅](../../results/alacritty/xterm-mouse.card.md#xterm-mouse-events-focus-reports-transitions) | [✅](../../results/common-term/xterm-mouse.card.md#xterm-mouse-events-focus-reports-transitions) | [✅](../../results/contour/xterm-mouse.card.md#xterm-mouse-events-focus-reports-transitions) | [✅](../../results/foot/xterm-mouse.card.md#xterm-mouse-events-focus-reports-transitions) | [✅](../../results/ghostty/xterm-mouse.card.md#xterm-mouse-events-focus-reports-transitions) | [✅](../../results/ghostty-vt/xterm-mouse.card.md#xterm-mouse-events-focus-reports-transitions) | [✅](../../results/kitty/xterm-mouse.card.md#xterm-mouse-events-focus-reports-transitions) | [✅](../../results/rio/xterm-mouse.card.md#xterm-mouse-events-focus-reports-transitions) | [✅](../../results/st/xterm-mouse.card.md#xterm-mouse-events-focus-reports-transitions) | [❌](../../results/terminal-simulator-vt100/xterm-mouse.card.md#xterm-mouse-events-focus-reports-transitions) | [❌](../../results/tmux-in-xterm/xterm-mouse.card.md#xterm-mouse-events-focus-reports-transitions) | [✅](../../results/urxvt/xterm-mouse.card.md#xterm-mouse-events-focus-reports-transitions) | [✅](../../results/wezterm/xterm-mouse.card.md#xterm-mouse-events-focus-reports-transitions) | [✅](../../results/wezterm-kitty-keyboard/xterm-mouse.card.md#xterm-mouse-events-focus-reports-transitions) | [✅](../../results/xterm/xterm-mouse.card.md#xterm-mouse-events-focus-reports-transitions) | [✅](../../results/xterm-102/xterm-mouse.card.md#xterm-mouse-events-focus-reports-transitions) | [✅](../../results/xterm-220/xterm-mouse.card.md#xterm-mouse-events-focus-reports-transitions) | [✅](../../results/xterm-220-8bit/xterm-mouse.card.md#xterm-mouse-events-focus-reports-transitions) | [✅](../../results/xterm-220-nrcs/xterm-mouse.card.md#xterm-mouse-events-focus-reports-transitions) | [✅](../../results/xterm-220-udk/xterm-mouse.card.md#xterm-mouse-events-focus-reports-transitions) | [✅](../../results/xterm-320/xterm-mouse.card.md#xterm-mouse-events-focus-reports-transitions) | [✅](../../results/xterm-420/xterm-mouse.card.md#xterm-mouse-events-focus-reports-transitions) | [✅](../../results/xterm-520/xterm-mouse.card.md#xterm-mouse-events-focus-reports-transitions) | [✅](../../results/xterm-525/xterm-mouse.card.md#xterm-mouse-events-focus-reports-transitions) |
| [Turning mouse reporting on and off](../xterm-mouse/modes/mouse-tracking-modes-are-stored/README.md) <sub>`xterm-mouse/modes/mouse-tracking-modes-are-stored`</sub> | [✅](../../results/alacritty/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) | [❌](../../results/common-term/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) | [✅](../../results/contour/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) | [✅](../../results/foot/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) | [✅](../../results/ghostty/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) | [✅](../../results/ghostty-vt/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) | [✅](../../results/kitty/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) | [✅](../../results/rio/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) | [❔ not checked yet](../../results/st/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) | [❔ not checked yet](../../results/terminal-simulator-vt100/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) | [✅](../../results/tmux-in-xterm/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) | [✅](../../results/urxvt/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) | [✅](../../results/wezterm/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) | [✅](../../results/wezterm-kitty-keyboard/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) | [✅](../../results/xterm/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) | [✅](../../results/xterm-102/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) | [✅](../../results/xterm-220/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) | [✅](../../results/xterm-220-8bit/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) | [✅](../../results/xterm-220-nrcs/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) | [✅](../../results/xterm-220-udk/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) | [✅](../../results/xterm-320/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) | [✅](../../results/xterm-420/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) | [✅](../../results/xterm-520/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) | [✅](../../results/xterm-525/xterm-mouse.card.md#xterm-mouse-modes-mouse-tracking-modes-are-stored) |
| [Only one kind of mouse reporting at a time](../xterm-mouse/modes/mouse-protocols-are-mutually-exclusive/README.md) <sub>`xterm-mouse/modes/mouse-protocols-are-mutually-exclusive`</sub> | [✅](../../results/alacritty/xterm-mouse.card.md#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | [❌](../../results/common-term/xterm-mouse.card.md#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | [❌](../../results/contour/xterm-mouse.card.md#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | [✅](../../results/foot/xterm-mouse.card.md#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | [❌](../../results/ghostty/xterm-mouse.card.md#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | [❌](../../results/ghostty-vt/xterm-mouse.card.md#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | [✅](../../results/kitty/xterm-mouse.card.md#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | [✅](../../results/rio/xterm-mouse.card.md#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | [❔ not checked yet](../../results/st/xterm-mouse.card.md#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | [❔ not checked yet](../../results/terminal-simulator-vt100/xterm-mouse.card.md#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | [✅](../../results/tmux-in-xterm/xterm-mouse.card.md#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | [✅](../../results/urxvt/xterm-mouse.card.md#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | [❌](../../results/wezterm/xterm-mouse.card.md#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | [❌](../../results/wezterm-kitty-keyboard/xterm-mouse.card.md#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | [✅](../../results/xterm/xterm-mouse.card.md#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | [✅](../../results/xterm-102/xterm-mouse.card.md#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | [✅](../../results/xterm-220/xterm-mouse.card.md#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | [✅](../../results/xterm-220-8bit/xterm-mouse.card.md#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | [✅](../../results/xterm-220-nrcs/xterm-mouse.card.md#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | [✅](../../results/xterm-220-udk/xterm-mouse.card.md#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | [✅](../../results/xterm-320/xterm-mouse.card.md#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | [✅](../../results/xterm-420/xterm-mouse.card.md#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | [✅](../../results/xterm-520/xterm-mouse.card.md#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) | [✅](../../results/xterm-525/xterm-mouse.card.md#xterm-mouse-modes-mouse-protocols-are-mutually-exclusive) |
| [Choosing how mouse reports are spelled](../xterm-mouse/modes/mouse-encodings-are-mutually-exclusive/README.md) <sub>`xterm-mouse/modes/mouse-encodings-are-mutually-exclusive`</sub> | [❌](../../results/alacritty/xterm-mouse.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | [❌](../../results/common-term/xterm-mouse.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | [❌](../../results/contour/xterm-mouse.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | [✅](../../results/foot/xterm-mouse.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | [❌](../../results/ghostty/xterm-mouse.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | [❌](../../results/ghostty-vt/xterm-mouse.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | [❌](../../results/kitty/xterm-mouse.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | [❌](../../results/rio/xterm-mouse.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | [❔ not checked yet](../../results/st/xterm-mouse.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | [❔ not checked yet](../../results/terminal-simulator-vt100/xterm-mouse.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | [❌](../../results/tmux-in-xterm/xterm-mouse.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | [❌](../../results/urxvt/xterm-mouse.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | [❌](../../results/wezterm/xterm-mouse.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | [❌](../../results/wezterm-kitty-keyboard/xterm-mouse.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | [✅](../../results/xterm/xterm-mouse.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | [✅](../../results/xterm-102/xterm-mouse.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | [✅](../../results/xterm-220/xterm-mouse.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | [✅](../../results/xterm-220-8bit/xterm-mouse.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | [✅](../../results/xterm-220-nrcs/xterm-mouse.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | [✅](../../results/xterm-220-udk/xterm-mouse.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | [✅](../../results/xterm-320/xterm-mouse.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | [✅](../../results/xterm-420/xterm-mouse.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | [✅](../../results/xterm-520/xterm-mouse.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) | [✅](../../results/xterm-525/xterm-mouse.card.md#xterm-mouse-modes-mouse-encodings-are-mutually-exclusive) |
| [Asking to be told when the window gains or loses focus](../xterm-mouse/modes/focus-event-mode-is-stored/README.md) <sub>`xterm-mouse/modes/focus-event-mode-is-stored`</sub> | [✅](../../results/alacritty/xterm-mouse.card.md#xterm-mouse-modes-focus-event-mode-is-stored) | [✅](../../results/common-term/xterm-mouse.card.md#xterm-mouse-modes-focus-event-mode-is-stored) | [✅](../../results/contour/xterm-mouse.card.md#xterm-mouse-modes-focus-event-mode-is-stored) | [✅](../../results/foot/xterm-mouse.card.md#xterm-mouse-modes-focus-event-mode-is-stored) | [✅](../../results/ghostty/xterm-mouse.card.md#xterm-mouse-modes-focus-event-mode-is-stored) | [✅](../../results/ghostty-vt/xterm-mouse.card.md#xterm-mouse-modes-focus-event-mode-is-stored) | [✅](../../results/kitty/xterm-mouse.card.md#xterm-mouse-modes-focus-event-mode-is-stored) | [✅](../../results/rio/xterm-mouse.card.md#xterm-mouse-modes-focus-event-mode-is-stored) | [❔ not checked yet](../../results/st/xterm-mouse.card.md#xterm-mouse-modes-focus-event-mode-is-stored) | [❔ not checked yet](../../results/terminal-simulator-vt100/xterm-mouse.card.md#xterm-mouse-modes-focus-event-mode-is-stored) | [✅](../../results/tmux-in-xterm/xterm-mouse.card.md#xterm-mouse-modes-focus-event-mode-is-stored) | [✅](../../results/urxvt/xterm-mouse.card.md#xterm-mouse-modes-focus-event-mode-is-stored) | [✅](../../results/wezterm/xterm-mouse.card.md#xterm-mouse-modes-focus-event-mode-is-stored) | [✅](../../results/wezterm-kitty-keyboard/xterm-mouse.card.md#xterm-mouse-modes-focus-event-mode-is-stored) | [✅](../../results/xterm/xterm-mouse.card.md#xterm-mouse-modes-focus-event-mode-is-stored) | [✅](../../results/xterm-102/xterm-mouse.card.md#xterm-mouse-modes-focus-event-mode-is-stored) | [✅](../../results/xterm-220/xterm-mouse.card.md#xterm-mouse-modes-focus-event-mode-is-stored) | [✅](../../results/xterm-220-8bit/xterm-mouse.card.md#xterm-mouse-modes-focus-event-mode-is-stored) | [✅](../../results/xterm-220-nrcs/xterm-mouse.card.md#xterm-mouse-modes-focus-event-mode-is-stored) | [✅](../../results/xterm-220-udk/xterm-mouse.card.md#xterm-mouse-modes-focus-event-mode-is-stored) | [✅](../../results/xterm-320/xterm-mouse.card.md#xterm-mouse-modes-focus-event-mode-is-stored) | [✅](../../results/xterm-420/xterm-mouse.card.md#xterm-mouse-modes-focus-event-mode-is-stored) | [✅](../../results/xterm-520/xterm-mouse.card.md#xterm-mouse-modes-focus-event-mode-is-stored) | [✅](../../results/xterm-525/xterm-mouse.card.md#xterm-mouse-modes-focus-event-mode-is-stored) |
| gave a definite result | 13 of 13 | 13 of 13 | 13 of 13 | 13 of 13 | 13 of 13 | 13 of 13 | 13 of 13 | 13 of 13 | 9 of 13 | 8 of 13 | 13 of 13 | 13 of 13 | 13 of 13 | 13 of 13 | 13 of 13 | 13 of 13 | 13 of 13 | 13 of 13 | 13 of 13 | 13 of 13 | 13 of 13 | 13 of 13 | 13 of 13 | 13 of 13 |

See also: [the behaviours of XTerm mouse tracking (9, 1000-1007, 1015, 1016, alternate scroll)](../README.md#xterm-mouse) · [overview](../../README.md) · [test coverage](../coverage.md)

</details>
