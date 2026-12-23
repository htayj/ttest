# XTWINOPS window manipulation (CSI Ps;Ps;Ps t)

[About](#about) · [Behaviours](#behaviours) · [Results for 24 terminals](#results)

<a id="about"></a>

## About

A program can ask for a terminal window’s size in rows and columns or in pixels. It can also ask how much space one character cell occupies.

### History

The window controls trace back to SunView’s shelltool in 1986. An early version of xterm understood some of the same commands. After a gap, xterm reintroduced them in July 1996 using the Common Desktop Environment’s dtterm manuals and later added more queries.

### Why it matters

A program on the local computer can usually ask the operating system how many characters fit in the window. It may get no useful pixel dimensions. A program on a serial line may have no such connection to the local operating system at all.

### In use today

An image viewer can use the size of a cell to reserve enough rows for a picture. The tests distinguish the text area, the whole screen and the individual cell.

### References

- [xterm change log](https://invisible-island.net/xterm/xterm.log.html)
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.html)

<a id="behaviours"></a>

## Tested behaviours

The tests cover 4 behaviours. Captures come from passing runs. Illustrations show the expected screen or the messages exchanged.

<a id="from-xterm-winops"></a>

### Defined in XTWINOPS window manipulation (CSI Ps;Ps;Ps t)

- [Asking how many rows and columns the screen has](#b-xterm-winops-winops-xtwinops-18-reports-text-area-in-characters)
- [Asking how much text would fit on the whole display](#b-xterm-winops-winops-xtwinops-19-reports-screen-in-characters)
- [Asking how big the text area and one character are in pixels](#b-xterm-winops-winops-xtwinops-14-16-report-pixel-sizes)
- [Asking whether the terminal window is open or minimised](#b-xterm-winops-winops-xtwinops-11-reports-window-state)

<a id="b-xterm-winops-winops-xtwinops-18-reports-text-area-in-characters"></a>

#### [Asking how many rows and columns the screen has](../xterm-winops/winops/xtwinops-18-reports-text-area-in-characters/README.md)

A program can ask the terminal how many rows and columns of text fit on the screen, and the terminal answers with the two numbers. Full-screen programs need the size to lay out their display, and this question works even where the operating system cannot tell them, for example over a serial line.

**In practice.** A program using a serial connection may get a window size of zero from the operating system. It can ask the terminal directly before laying out a form.

**Expected result.** The terminal, whose screen is 24 rows by 80 columns, was asked for its size. The line "Terminal answered:" must read ESC \[ 8 ; 2 4 ; 8 0 t, like the line "Correct answer:" above it: 8 marks the kind of answer, then 24 rows and 80 columns. Other numbers mean the terminal reported the wrong size; "(no answer)" means it does not answer the question.

![Correct result for “Asking how many rows and columns the screen has”](../xterm-winops/winops/xtwinops-18-reports-text-area-in-characters/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 2 tests](xterm-winops/_tests-1.md#c-1fca98e2046a)

<a id="b-xterm-winops-winops-xtwinops-19-reports-screen-in-characters"></a>

#### [Asking how much text would fit on the whole display](../xterm-winops/winops/xtwinops-19-reports-screen-in-characters/README.md)

A program can ask how many rows and columns of text would fit if the terminal window filled the whole display. Programs use it to decide how far they may grow the window, or to pick a layout before resizing.

**In practice.** A log viewer can offer line wrapping for a 132-column report if even a maximised window would hold only 120 columns.

**Expected result.** The terminal was asked how much text would fit on its whole display. The line "Terminal answered:" must have the shape of the line "Correct answer:" above it: ESC \[ 9 ;, a number of rows, ;, a number of columns, and t. The numbers depend on the display and font (for example, xterm on a 1280 by 1024 display answers 78 rows and 213 columns) and describe the display, not the window; a window can extend beyond the display. A reply that does not start with 9, or "(no answer)", is a failure.

![Correct result for “Asking how much text would fit on the whole display”](../xterm-winops/winops/xtwinops-19-reports-screen-in-characters/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 2 tests](xterm-winops/_tests-1.md#c-9a1732f544f5)

<a id="b-xterm-winops-winops-xtwinops-14-16-report-pixel-sizes"></a>

#### [Asking how big the text area and one character are in pixels](../xterm-winops/winops/xtwinops-14-16-report-pixel-sizes/README.md)

A program can ask how many pixels high and wide the text area is, and how big one character cell is. Programs that draw pictures in the terminal need these numbers to make an image line up with the text around it.

**In practice.** An inline image viewer asks for the pixel size of the text area and of a single character cell so it can scale a photograph to an exact grid of rows and columns.

**Expected result.** The terminal was asked two questions. For the size of the text area the line "Terminal answered:" must have the shape ESC \[ 4 ; height ; width t, and for the size of one character ESC \[ 6 ; height ; width t, as on the "Correct answer:" lines. The numbers depend on the font; for a 6 by 13 pixel font, such as xterm's fixed font, they are 312 by 480 and 13 by 6, and the text area is 24 rows times the character height and 80 columns times its width. A reply starting with another number, or "(no answer)", is a failure.

![Correct result for “Asking how big the text area and one character are in pixels”](../xterm-winops/winops/xtwinops-14-16-report-pixel-sizes/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 3 tests](xterm-winops/_tests-1.md#c-1ea92b94bb65)

<a id="b-xterm-winops-winops-xtwinops-11-reports-window-state"></a>

#### [Asking whether the terminal window is open or minimised](../xterm-winops/winops/xtwinops-11-reports-window-state/README.md)

A program can ask whether the terminal's window is open on the screen or shrunk to an icon. A program can use the answer to avoid redrawing, or to stop showing animations, while nobody can see the window.

**In practice.** A network monitor can keep collecting samples while its window is minimised and draw just the latest graph when the window reopens.

**Expected result.** The terminal, whose window is open on the screen, was asked whether it is open or minimised. The line "Terminal answered:" must read ESC \[ 1 t, like the line "Correct answer:" above it; 1 means open. ESC \[ 2 t would claim the window is minimised, and "(no answer)" means the terminal does not answer the question.

![Correct result for “Asking whether the terminal window is open or minimised”](../xterm-winops/winops/xtwinops-11-reports-window-state/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 2 tests](xterm-winops/_tests-1.md#c-97dca36ba33e)

<a id="results"></a>

## Results

**[Compare individual tests](xterm-winops/_tests-1.md)** · [All targets](../../README.md). Select a terminal for its results or a count to see those tests.

| Terminal | Passed / applicable | Failed | Unsupported | Inconclusive | Blocked |
|---|--:|--:|--:|--:|--:|
| [Alacritty](xterm-winops/alacritty.md) | [3/9](xterm-winops/alacritty.md) | 0 | [6](xterm-winops/alacritty.md#tests-unsupported) | 0 | 0 |
| [common-term (cross-check)](xterm-winops/common-term.md) | [4/9](xterm-winops/common-term.md) | 0 | [5](xterm-winops/common-term.md#tests-unsupported) | 0 | 0 |
| [contour](xterm-winops/contour.md) | [9/9](xterm-winops/contour.md) | 0 | 0 | 0 | 0 |
| [foot](xterm-winops/foot.md) | [9/9](xterm-winops/foot.md) | 0 | 0 | 0 | 0 |
| [Ghostty](xterm-winops/ghostty.md) | [7/9](xterm-winops/ghostty.md) | 0 | [2](xterm-winops/ghostty.md#tests-unsupported) | 0 | 0 |
| [libghostty-vt (engine)](xterm-winops/ghostty-vt.md) | [0/9](xterm-winops/ghostty-vt.md) | 0 | [9](xterm-winops/ghostty-vt.md#tests-unsupported) | 0 | 0 |
| [kitty](xterm-winops/kitty.md) | [5/9](xterm-winops/kitty.md) | 0 | [4](xterm-winops/kitty.md#tests-unsupported) | 0 | 0 |
| [rio](xterm-winops/rio.md) | [5/9](xterm-winops/rio.md) | 0 | [4](xterm-winops/rio.md#tests-unsupported) | 0 | 0 |
| [st](xterm-winops/st.md) | [0/9](xterm-winops/st.md) | 0 | [9](xterm-winops/st.md#tests-unsupported) | 0 | 0 |
| [VT100 (emulated)](xterm-winops/terminal-simulator-vt100.md) | [0/9](xterm-winops/terminal-simulator-vt100.md) | 0 | [9](xterm-winops/terminal-simulator-vt100.md#tests-unsupported) | 0 | 0 |
| [tmux in xterm](xterm-winops/tmux-in-xterm.md) | [7/9](xterm-winops/tmux-in-xterm.md) | 0 | [2](xterm-winops/tmux-in-xterm.md#tests-unsupported) | 0 | 0 |
| [rxvt-unicode](xterm-winops/urxvt.md) | [7/9](xterm-winops/urxvt.md) | 0 | [2](xterm-winops/urxvt.md#tests-unsupported) | 0 | 0 |
| [WezTerm](xterm-winops/wezterm.md) | [5/9](xterm-winops/wezterm.md) | 0 | [4](xterm-winops/wezterm.md#tests-unsupported) | 0 | 0 |
| [WezTerm (kitty keys)](xterm-winops/wezterm-kitty-keyboard.md) | [5/9](xterm-winops/wezterm-kitty-keyboard.md) | 0 | [4](xterm-winops/wezterm-kitty-keyboard.md#tests-unsupported) | 0 | 0 |
| [xterm](xterm-winops/xterm.md) | [9/9](xterm-winops/xterm.md) | 0 | 0 | 0 | 0 |
| [xterm VT102](xterm-winops/xterm-102.md) | [9/9](xterm-winops/xterm-102.md) | 0 | 0 | 0 | 0 |
| [xterm VT220](xterm-winops/xterm-220.md) | [9/9](xterm-winops/xterm-220.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (8-bit)](xterm-winops/xterm-220-8bit.md) | [9/9](xterm-winops/xterm-220-8bit.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (German)](xterm-winops/xterm-220-nrcs.md) | [9/9](xterm-winops/xterm-220-nrcs.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (UDK)](xterm-winops/xterm-220-udk.md) | [9/9](xterm-winops/xterm-220-udk.md) | 0 | 0 | 0 | 0 |
| [xterm VT320](xterm-winops/xterm-320.md) | [9/9](xterm-winops/xterm-320.md) | 0 | 0 | 0 | 0 |
| [xterm VT420](xterm-winops/xterm-420.md) | [9/9](xterm-winops/xterm-420.md) | 0 | 0 | 0 | 0 |
| [xterm VT520](xterm-winops/xterm-520.md) | [9/9](xterm-winops/xterm-520.md) | 0 | 0 | 0 | 0 |
| [xterm VT525](xterm-winops/xterm-525.md) | [9/9](xterm-winops/xterm-525.md) | 0 | 0 | 0 | 0 |

The total includes unsupported, blocked and inconclusive tests. Unsupported applies to the requested feature or report. A blocked test lacked a prerequisite, confirmed input or a usable run. An inconclusive test ran without enough evidence for a verdict. Tests that do not apply to a configuration are excluded.

<details><summary>Compare whole behaviours from direct runs</summary>

A behaviour can involve several tests. This table groups them by behaviour and shows runs made for this standard. The totals above also count identical tests that the same terminal ran for other standards.

Each row is one behaviour that the XTWINOPS window manipulation (CSI Ps;Ps;Ps t) scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). Every cell comes from that column's own scorecard; nothing is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has no result on that behaviour scorecard. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [Alacritty](../../results/alacritty/xterm-winops.card.md) | [common-term · cross-checks only](../../results/common-term/xterm-winops.card.md) | [contour](../../results/contour/xterm-winops.card.md) | [foot](../../results/foot/xterm-winops.card.md) | [Ghostty](../../results/ghostty/xterm-winops.card.md) | [libghostty-vt](../../results/ghostty-vt/xterm-winops.card.md) | [kitty](../../results/kitty/xterm-winops.card.md) | [rio](../../results/rio/xterm-winops.card.md) | [st](../../results/st/xterm-winops.card.md) | [VT100 (emulated)](../../results/terminal-simulator-vt100/xterm-winops.card.md) | [tmux in xterm](../../results/tmux-in-xterm/xterm-winops.card.md) | [rxvt-unicode](../../results/urxvt/xterm-winops.card.md) | [WezTerm](../../results/wezterm/xterm-winops.card.md) | [wezterm-kitty-keyboard](../../results/wezterm-kitty-keyboard/xterm-winops.card.md) | [xterm](../../results/xterm/xterm-winops.card.md) | [xterm VT102](../../results/xterm-102/xterm-winops.card.md) | [xterm VT220](../../results/xterm-220/xterm-winops.card.md) | [xterm VT220 (8-bit)](../../results/xterm-220-8bit/xterm-winops.card.md) | [xterm VT220 (German)](../../results/xterm-220-nrcs/xterm-winops.card.md) | [xterm VT220 (UDK)](../../results/xterm-220-udk/xterm-winops.card.md) | [xterm VT320](../../results/xterm-320/xterm-winops.card.md) | [xterm VT420](../../results/xterm-420/xterm-winops.card.md) | [xterm VT520](../../results/xterm-520/xterm-winops.card.md) | [xterm VT525](../../results/xterm-525/xterm-winops.card.md) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [Asking how many rows and columns the screen has](../xterm-winops/winops/xtwinops-18-reports-text-area-in-characters/README.md) <sub>`xterm-winops/winops/xtwinops-18-reports-text-area-in-characters`</sub> | [✅](../../results/alacritty/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | [✅](../../results/common-term/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | [✅](../../results/contour/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | [✅](../../results/foot/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | [✅](../../results/ghostty/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | [🚫](../../results/ghostty-vt/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | [✅](../../results/kitty/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | [✅](../../results/rio/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | [🚫](../../results/st/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | [🚫](../../results/terminal-simulator-vt100/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | [✅](../../results/tmux-in-xterm/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | [✅](../../results/urxvt/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | [✅](../../results/wezterm/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | [✅](../../results/wezterm-kitty-keyboard/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | [✅](../../results/xterm/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | [✅](../../results/xterm-102/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | [✅](../../results/xterm-220/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | [✅](../../results/xterm-220-8bit/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | [✅](../../results/xterm-220-nrcs/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | [✅](../../results/xterm-220-udk/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | [✅](../../results/xterm-320/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | [✅](../../results/xterm-420/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | [✅](../../results/xterm-520/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) | [✅](../../results/xterm-525/xterm-winops.card.md#xterm-winops-winops-xtwinops-18-reports-text-area-in-characters) |
| [Asking how much text would fit on the whole display](../xterm-winops/winops/xtwinops-19-reports-screen-in-characters/README.md) <sub>`xterm-winops/winops/xtwinops-19-reports-screen-in-characters`</sub> | [🚫](../../results/alacritty/xterm-winops.card.md#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) | [✅](../../results/common-term/xterm-winops.card.md#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) | [✅](../../results/contour/xterm-winops.card.md#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) | [✅](../../results/foot/xterm-winops.card.md#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) | [✅](../../results/ghostty/xterm-winops.card.md#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) | [🚫](../../results/ghostty-vt/xterm-winops.card.md#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) | [🚫](../../results/kitty/xterm-winops.card.md#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) | [🚫](../../results/rio/xterm-winops.card.md#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) | [🚫](../../results/st/xterm-winops.card.md#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) | [🚫](../../results/terminal-simulator-vt100/xterm-winops.card.md#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) | [✅](../../results/tmux-in-xterm/xterm-winops.card.md#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) | [✅](../../results/urxvt/xterm-winops.card.md#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) | [🚫](../../results/wezterm/xterm-winops.card.md#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) | [🚫](../../results/wezterm-kitty-keyboard/xterm-winops.card.md#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) | [✅](../../results/xterm/xterm-winops.card.md#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) | [✅](../../results/xterm-102/xterm-winops.card.md#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) | [✅](../../results/xterm-220/xterm-winops.card.md#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) | [✅](../../results/xterm-220-8bit/xterm-winops.card.md#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) | [✅](../../results/xterm-220-nrcs/xterm-winops.card.md#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) | [✅](../../results/xterm-220-udk/xterm-winops.card.md#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) | [✅](../../results/xterm-320/xterm-winops.card.md#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) | [✅](../../results/xterm-420/xterm-winops.card.md#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) | [✅](../../results/xterm-520/xterm-winops.card.md#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) | [✅](../../results/xterm-525/xterm-winops.card.md#xterm-winops-winops-xtwinops-19-reports-screen-in-characters) |
| [Asking how big the text area and one character are in pixels](../xterm-winops/winops/xtwinops-14-16-report-pixel-sizes/README.md) <sub>`xterm-winops/winops/xtwinops-14-16-report-pixel-sizes`</sub> | [🚫](../../results/alacritty/xterm-winops.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | [🚫](../../results/common-term/xterm-winops.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | [✅](../../results/contour/xterm-winops.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | [✅](../../results/foot/xterm-winops.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | [✅](../../results/ghostty/xterm-winops.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | [🚫](../../results/ghostty-vt/xterm-winops.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | [✅](../../results/kitty/xterm-winops.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | [✅](../../results/rio/xterm-winops.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | [🚫](../../results/st/xterm-winops.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | [🚫](../../results/terminal-simulator-vt100/xterm-winops.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | [✅](../../results/tmux-in-xterm/xterm-winops.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | [🚫](../../results/urxvt/xterm-winops.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | [✅](../../results/wezterm/xterm-winops.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | [✅](../../results/wezterm-kitty-keyboard/xterm-winops.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | [✅](../../results/xterm/xterm-winops.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | [✅](../../results/xterm-102/xterm-winops.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | [✅](../../results/xterm-220/xterm-winops.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | [✅](../../results/xterm-220-8bit/xterm-winops.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | [✅](../../results/xterm-220-nrcs/xterm-winops.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | [✅](../../results/xterm-220-udk/xterm-winops.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | [✅](../../results/xterm-320/xterm-winops.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | [✅](../../results/xterm-420/xterm-winops.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | [✅](../../results/xterm-520/xterm-winops.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) | [✅](../../results/xterm-525/xterm-winops.card.md#xterm-winops-winops-xtwinops-14-16-report-pixel-sizes) |
| [Asking whether the terminal window is open or minimised](../xterm-winops/winops/xtwinops-11-reports-window-state/README.md) <sub>`xterm-winops/winops/xtwinops-11-reports-window-state`</sub> | [🚫](../../results/alacritty/xterm-winops.card.md#xterm-winops-winops-xtwinops-11-reports-window-state) | [🚫](../../results/common-term/xterm-winops.card.md#xterm-winops-winops-xtwinops-11-reports-window-state) | [✅](../../results/contour/xterm-winops.card.md#xterm-winops-winops-xtwinops-11-reports-window-state) | [✅](../../results/foot/xterm-winops.card.md#xterm-winops-winops-xtwinops-11-reports-window-state) | [🚫](../../results/ghostty/xterm-winops.card.md#xterm-winops-winops-xtwinops-11-reports-window-state) | [🚫](../../results/ghostty-vt/xterm-winops.card.md#xterm-winops-winops-xtwinops-11-reports-window-state) | [🚫](../../results/kitty/xterm-winops.card.md#xterm-winops-winops-xtwinops-11-reports-window-state) | [🚫](../../results/rio/xterm-winops.card.md#xterm-winops-winops-xtwinops-11-reports-window-state) | [🚫](../../results/st/xterm-winops.card.md#xterm-winops-winops-xtwinops-11-reports-window-state) | [🚫](../../results/terminal-simulator-vt100/xterm-winops.card.md#xterm-winops-winops-xtwinops-11-reports-window-state) | [🚫](../../results/tmux-in-xterm/xterm-winops.card.md#xterm-winops-winops-xtwinops-11-reports-window-state) | [✅](../../results/urxvt/xterm-winops.card.md#xterm-winops-winops-xtwinops-11-reports-window-state) | [🚫](../../results/wezterm/xterm-winops.card.md#xterm-winops-winops-xtwinops-11-reports-window-state) | [🚫](../../results/wezterm-kitty-keyboard/xterm-winops.card.md#xterm-winops-winops-xtwinops-11-reports-window-state) | [✅](../../results/xterm/xterm-winops.card.md#xterm-winops-winops-xtwinops-11-reports-window-state) | [✅](../../results/xterm-102/xterm-winops.card.md#xterm-winops-winops-xtwinops-11-reports-window-state) | [✅](../../results/xterm-220/xterm-winops.card.md#xterm-winops-winops-xtwinops-11-reports-window-state) | [✅](../../results/xterm-220-8bit/xterm-winops.card.md#xterm-winops-winops-xtwinops-11-reports-window-state) | [✅](../../results/xterm-220-nrcs/xterm-winops.card.md#xterm-winops-winops-xtwinops-11-reports-window-state) | [✅](../../results/xterm-220-udk/xterm-winops.card.md#xterm-winops-winops-xtwinops-11-reports-window-state) | [✅](../../results/xterm-320/xterm-winops.card.md#xterm-winops-winops-xtwinops-11-reports-window-state) | [✅](../../results/xterm-420/xterm-winops.card.md#xterm-winops-winops-xtwinops-11-reports-window-state) | [✅](../../results/xterm-520/xterm-winops.card.md#xterm-winops-winops-xtwinops-11-reports-window-state) | [✅](../../results/xterm-525/xterm-winops.card.md#xterm-winops-winops-xtwinops-11-reports-window-state) |
| gave a definite result | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 | 4 of 4 |

See also: [the behaviours of XTWINOPS window manipulation (CSI Ps;Ps;Ps t)](../README.md#xterm-winops) · [overview](../../README.md) · [test coverage](../coverage.md)

</details>
