# Synchronized output (DEC private mode 2026)

[About](#about) · [Behaviours](#behaviours) · [Results for 24 terminals](#results)

<a id="about"></a>

## About

Synchronised output lets a program make several changes to the screen and show the finished result in one update. The number 2026 is the terminal mode that controls it.

### History

iTerm2 introduced commands to mark the beginning and end of a screen update. The Contour project documented a form that uses a private terminal mode, so applications can query support with an existing DEC command. iTerm2 also adopted this form.

### Why it matters

An editor may clear a pane, draw its border and then write the text. A display refresh between those steps can show a blank pane or a half-drawn frame. During a synchronised update, the terminal keeps processing commands while the previous picture stays visible.

### In use today

The tests check what the user sees during the hold and after release. A separate test asks for a reply during the hold to check that the terminal is still reading commands.

### References

- [Synchronized output](https://github.com/contour-terminal/vt-extensions/blob/master/synchronized-output.md)

<a id="behaviours"></a>

## Tested behaviours

The tests cover 3 behaviours. Captures come from passing runs. Illustrations show the expected screen or the messages exchanged.

<a id="from-synchronized-output-2026"></a>

### Defined in Synchronized output (DEC private mode 2026)

[Modes](#from-synchronized-output-2026-area-modes) · [Rendering](#from-synchronized-output-2026-area-rendering) · [Reports](#from-synchronized-output-2026-area-reports)

<a id="from-synchronized-output-2026-area-modes"></a>

#### Modes

<a id="b-synchronized-output-2026-modes-sync-mode-is-stored"></a>

##### [Remembering the screen-update switch](../synchronized-output-2026/modes/sync-mode-is-stored/README.md)

Programs can briefly hold visible updates while drawing. This example turns that switch on and off, then displays the reported off state.

**In practice.** Before grouping several screen changes together, a program can check whether the terminal remembers that it was asked to hold the display.

**Expected result.** The terminal answer should say the switch is reset (2), matching Correct answer. The scored check also asks while the switch is set.

![Correct result for “Remembering the screen-update switch”](../../results/media/32/32d804ce84b03f97215edaa20753010eb824db4e7d005cf37a119feec2852511.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](synchronized-output-2026/_tests-1.md#c-4e26434c017c)

<a id="from-synchronized-output-2026-area-rendering"></a>

#### Rendering

<a id="b-synchronized-output-2026-rendering-sync-holds-until-explicit-release"></a>

##### [Hold keeps WAIT; explicit release shows DONE](../synchronized-output-2026/rendering/sync-holds-until-explicit-release/README.md)

A program can finish drawing a replacement picture before showing it. This demo replaces a red WAIT patch with green DONE while a short hold is active, then explicitly releases the hold.

**In practice.** Holding visible updates while an editor clears and redraws split panes prevents half-drawn borders or blank flashes from appearing between refreshes.

**Expected result.** The red WAIT stays visible until the program clears mode 2026. The whole word changes to green DONE at once.

```
Before     WAIT
On hold    WAIT
Released   DONE
```

**Illustration.** Three views of the same four cells on row 5. The program writes DONE during the hold. You see the change when it releases the screen.

[Compare terminals on 2 tests](synchronized-output-2026/_tests-1.md#c-bb7a112b7ce6)

<a id="from-synchronized-output-2026-area-reports"></a>

#### Reports

<a id="b-synchronized-output-2026-reports-sync-keeps-parser-running"></a>

##### [Drawing commands still run while updates are held](../synchronized-output-2026/reports/sync-keeps-parser-running/README.md)

Holding the visible picture must not stop the terminal reading drawing instructions or answering questions. Three letters advance the cursor three places before updates are released.

**In practice.** An editor can ask for the cursor position while it is still laying out a screen. If the reply waited for the final update, each side could be waiting for the other.

**Expected result.** ABC appears on row 5 after release. Terminal answered should report row 5, column 13; that answer was collected before the hold was released.

![Correct result for “Drawing commands still run while updates are held”](../../results/media/20/2096e647170be9c1b755f282c92ad25124a6f706797e9753e31f8047da7e10cb.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](synchronized-output-2026/_tests-1.md#c-80dbd83fadfa)

<a id="results"></a>

## Results

**[Compare individual tests](synchronized-output-2026/_tests-1.md)** · [All targets](../../README.md). Select a terminal for its results or a count to see those tests.

| Terminal | Passed / applicable | Failed | Unsupported | Inconclusive | Blocked |
|---|--:|--:|--:|--:|--:|
| [Alacritty](synchronized-output-2026/alacritty.md) | [2/6](synchronized-output-2026/alacritty.md) | [4](synchronized-output-2026/alacritty.md#tests-failed) | 0 | 0 | 0 |
| [common-term (cross-check)](synchronized-output-2026/common-term.md) | [2/6](synchronized-output-2026/common-term.md) | [4](synchronized-output-2026/common-term.md#tests-failed) | 0 | 0 | 0 |
| [contour](synchronized-output-2026/contour.md) | [6/6](synchronized-output-2026/contour.md) | 0 | 0 | 0 | 0 |
| [foot](synchronized-output-2026/foot.md) | [6/6](synchronized-output-2026/foot.md) | 0 | 0 | 0 | 0 |
| [Ghostty](synchronized-output-2026/ghostty.md) | [6/6](synchronized-output-2026/ghostty.md) | 0 | 0 | 0 | 0 |
| [libghostty-vt (engine)](synchronized-output-2026/ghostty-vt.md) | [6/6](synchronized-output-2026/ghostty-vt.md) | 0 | 0 | 0 | 0 |
| [kitty](synchronized-output-2026/kitty.md) | [6/6](synchronized-output-2026/kitty.md) | 0 | 0 | 0 | 0 |
| [rio](synchronized-output-2026/rio.md) | [2/6](synchronized-output-2026/rio.md) | [4](synchronized-output-2026/rio.md#tests-failed) | 0 | 0 | 0 |
| [st](synchronized-output-2026/st.md) | [0/6](synchronized-output-2026/st.md) | 0 | [6](synchronized-output-2026/st.md#tests-unsupported) | 0 | 0 |
| [VT100 (emulated)](synchronized-output-2026/terminal-simulator-vt100.md) | [0/6](synchronized-output-2026/terminal-simulator-vt100.md) | 0 | [6](synchronized-output-2026/terminal-simulator-vt100.md#tests-unsupported) | 0 | 0 |
| [tmux in xterm](synchronized-output-2026/tmux-in-xterm.md) | [6/6](synchronized-output-2026/tmux-in-xterm.md) | 0 | 0 | 0 | 0 |
| [rxvt-unicode](synchronized-output-2026/urxvt.md) | [0/6](synchronized-output-2026/urxvt.md) | [6](synchronized-output-2026/urxvt.md#tests-failed) | 0 | 0 | 0 |
| [WezTerm](synchronized-output-2026/wezterm.md) | [2/6](synchronized-output-2026/wezterm.md) | 0 | 0 | [4](synchronized-output-2026/wezterm.md#tests-inconclusive) | 0 |
| [WezTerm (kitty keys)](synchronized-output-2026/wezterm-kitty-keyboard.md) | [2/6](synchronized-output-2026/wezterm-kitty-keyboard.md) | 0 | 0 | [4](synchronized-output-2026/wezterm-kitty-keyboard.md#tests-inconclusive) | 0 |
| [xterm](synchronized-output-2026/xterm.md) | [0/6](synchronized-output-2026/xterm.md) | [6](synchronized-output-2026/xterm.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT102](synchronized-output-2026/xterm-102.md) | [0/6](synchronized-output-2026/xterm-102.md) | [6](synchronized-output-2026/xterm-102.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT220](synchronized-output-2026/xterm-220.md) | [0/6](synchronized-output-2026/xterm-220.md) | [6](synchronized-output-2026/xterm-220.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT220 (8-bit)](synchronized-output-2026/xterm-220-8bit.md) | [0/6](synchronized-output-2026/xterm-220-8bit.md) | [6](synchronized-output-2026/xterm-220-8bit.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT220 (German)](synchronized-output-2026/xterm-220-nrcs.md) | [0/6](synchronized-output-2026/xterm-220-nrcs.md) | [6](synchronized-output-2026/xterm-220-nrcs.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT220 (UDK)](synchronized-output-2026/xterm-220-udk.md) | [0/6](synchronized-output-2026/xterm-220-udk.md) | [6](synchronized-output-2026/xterm-220-udk.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT320](synchronized-output-2026/xterm-320.md) | [0/6](synchronized-output-2026/xterm-320.md) | [6](synchronized-output-2026/xterm-320.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT420](synchronized-output-2026/xterm-420.md) | [0/6](synchronized-output-2026/xterm-420.md) | [6](synchronized-output-2026/xterm-420.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT520](synchronized-output-2026/xterm-520.md) | [0/6](synchronized-output-2026/xterm-520.md) | [6](synchronized-output-2026/xterm-520.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT525](synchronized-output-2026/xterm-525.md) | [0/6](synchronized-output-2026/xterm-525.md) | [6](synchronized-output-2026/xterm-525.md#tests-failed) | 0 | 0 | 0 |

The total includes unsupported, blocked and inconclusive tests. Unsupported applies to the requested feature or report. A blocked test lacked a prerequisite, confirmed input or a usable run. An inconclusive test ran without enough evidence for a verdict. Tests that do not apply to a configuration are excluded.

<details><summary>Compare whole behaviours from direct runs</summary>

A behaviour can involve several tests. This table groups them by behaviour and shows runs made for this standard. The totals above also count identical tests that the same terminal ran for other standards.

Each row is one behaviour that the Synchronized output (DEC private mode 2026) scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). Every cell comes from that column's own scorecard; nothing is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has no result on that behaviour scorecard. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [Alacritty](../../results/alacritty/synchronized-output-2026.card.md) | [common-term · cross-checks only](../../results/common-term/synchronized-output-2026.card.md) | [contour](../../results/contour/synchronized-output-2026.card.md) | [foot](../../results/foot/synchronized-output-2026.card.md) | [Ghostty](../../results/ghostty/synchronized-output-2026.card.md) | [libghostty-vt](../../results/ghostty-vt/synchronized-output-2026.card.md) | [kitty](../../results/kitty/synchronized-output-2026.card.md) | [rio](../../results/rio/synchronized-output-2026.card.md) | [st](../../results/st/synchronized-output-2026.card.md) | [VT100 (emulated)](../../results/terminal-simulator-vt100/synchronized-output-2026.card.md) | [tmux in xterm](../../results/tmux-in-xterm/synchronized-output-2026.card.md) | [rxvt-unicode](../../results/urxvt/synchronized-output-2026.card.md) | [WezTerm](../../results/wezterm/synchronized-output-2026.card.md) | [wezterm-kitty-keyboard](../../results/wezterm-kitty-keyboard/synchronized-output-2026.card.md) | [xterm](../../results/xterm/synchronized-output-2026.card.md) | [xterm VT102](../../results/xterm-102/synchronized-output-2026.card.md) | [xterm VT220](../../results/xterm-220/synchronized-output-2026.card.md) | [xterm VT220 (8-bit)](../../results/xterm-220-8bit/synchronized-output-2026.card.md) | [xterm VT220 (German)](../../results/xterm-220-nrcs/synchronized-output-2026.card.md) | [xterm VT220 (UDK)](../../results/xterm-220-udk/synchronized-output-2026.card.md) | [xterm VT320](../../results/xterm-320/synchronized-output-2026.card.md) | [xterm VT420](../../results/xterm-420/synchronized-output-2026.card.md) | [xterm VT520](../../results/xterm-520/synchronized-output-2026.card.md) | [xterm VT525](../../results/xterm-525/synchronized-output-2026.card.md) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [Remembering the screen-update switch](../synchronized-output-2026/modes/sync-mode-is-stored/README.md) <sub>`synchronized-output-2026/modes/sync-mode-is-stored`</sub> | [❌](../../results/alacritty/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) | [❌](../../results/common-term/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) | [✅](../../results/contour/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) | [✅](../../results/foot/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) | [✅](../../results/ghostty/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) | [✅](../../results/ghostty-vt/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) | [✅](../../results/kitty/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) | [❌](../../results/rio/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) | [🚫](../../results/st/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) | [🚫](../../results/terminal-simulator-vt100/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) | [✅](../../results/tmux-in-xterm/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) | [❌](../../results/urxvt/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) | [❔ cannot be checked here](../../results/wezterm/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) | [❔ cannot be checked here](../../results/wezterm-kitty-keyboard/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) | [❌](../../results/xterm/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) | [❌](../../results/xterm-102/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) | [❌](../../results/xterm-220/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) | [❌](../../results/xterm-220-8bit/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) | [❌](../../results/xterm-220-nrcs/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) | [❌](../../results/xterm-220-udk/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) | [❌](../../results/xterm-320/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) | [❌](../../results/xterm-420/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) | [❌](../../results/xterm-520/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) | [❌](../../results/xterm-525/synchronized-output-2026.card.md#synchronized-output-2026-modes-sync-mode-is-stored) |
| [Drawing commands still run while updates are held](../synchronized-output-2026/reports/sync-keeps-parser-running/README.md) <sub>`synchronized-output-2026/reports/sync-keeps-parser-running`</sub> | [❌](../../results/alacritty/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) | [❌](../../results/common-term/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) | [✅](../../results/contour/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) | [✅](../../results/foot/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) | [✅](../../results/ghostty/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) | [✅](../../results/ghostty-vt/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) | [✅](../../results/kitty/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) | [❌](../../results/rio/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) | [🚫](../../results/st/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) | [🚫](../../results/terminal-simulator-vt100/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) | [✅](../../results/tmux-in-xterm/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) | [❌](../../results/urxvt/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) | [❔ cannot be checked here](../../results/wezterm/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) | [❔ cannot be checked here](../../results/wezterm-kitty-keyboard/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) | [❌](../../results/xterm/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) | [❌](../../results/xterm-102/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) | [❌](../../results/xterm-220/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) | [❌](../../results/xterm-220-8bit/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) | [❌](../../results/xterm-220-nrcs/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) | [❌](../../results/xterm-220-udk/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) | [❌](../../results/xterm-320/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) | [❌](../../results/xterm-420/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) | [❌](../../results/xterm-520/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) | [❌](../../results/xterm-525/synchronized-output-2026.card.md#synchronized-output-2026-reports-sync-keeps-parser-running) |
| [Hold keeps WAIT; explicit release shows DONE](../synchronized-output-2026/rendering/sync-holds-until-explicit-release/README.md) <sub>`synchronized-output-2026/rendering/sync-holds-until-explicit-release`</sub> | [✅](../../results/alacritty/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | [✅](../../results/common-term/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | [✅](../../results/contour/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | [✅](../../results/foot/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | [✅](../../results/ghostty/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | [✅](../../results/ghostty-vt/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | [✅](../../results/kitty/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | [✅](../../results/rio/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | [🚫](../../results/st/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | [🚫](../../results/terminal-simulator-vt100/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | [✅](../../results/tmux-in-xterm/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | [❌](../../results/urxvt/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | [✅](../../results/wezterm/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | [✅](../../results/wezterm-kitty-keyboard/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | [❌](../../results/xterm/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | [❌](../../results/xterm-102/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | [❌](../../results/xterm-220/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | [❌](../../results/xterm-220-8bit/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | [❌](../../results/xterm-220-nrcs/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | [❌](../../results/xterm-220-udk/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | [❌](../../results/xterm-320/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | [❌](../../results/xterm-420/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | [❌](../../results/xterm-520/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | [❌](../../results/xterm-525/synchronized-output-2026.card.md#synchronized-output-2026-rendering-sync-holds-until-explicit-release) |
| gave a definite result | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 1 of 3 | 1 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 |

See also: [the behaviours of Synchronized output (DEC private mode 2026)](../README.md#synchronized-output-2026) · [overview](../../README.md) · [test coverage](../coverage.md)

</details>
