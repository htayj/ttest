# Bracketed paste (DECSET 2004) and xterm readline paste modes

[About](#about) · [Behaviours](#behaviours) · [Results for 24 terminals](#results)

<a id="about"></a>

## About

Bracketed paste lets a program distinguish pasted text from keystrokes. The terminal puts a marker before the text and another after it.

### History

The feature appeared in xterm in 2002 to help editors handle pasted text. It uses private mode 2004. GNU Readline later made bracketed paste the default for supported terminals, bringing it to many command prompts.

### Why it matters

An editor that automatically indents new lines can double the indentation of pasted code. A shell may interpret a pasted newline as a request to run the command. With the markers in place, each program can handle the whole block as one edit.

### In use today

A shell can leave several pasted lines at the prompt for review. The tests check that the terminal sends both markers when asked and goes back to plain paste when the program switches the mode off.

### References

- [Bracketed-paste (Wikipedia)](https://en.wikipedia.org/wiki/Bracketed-paste)
- [xterm FAQ](https://invisible-island.net/xterm/xterm.faq.html)
- [readline change log](https://tiswww.case.edu/php/chet/readline/CHANGES)

<a id="behaviours"></a>

## Tested behaviours

The tests cover 3 behaviours. Captures come from passing runs. Illustrations show the expected screen or the messages exchanged.

<a id="from-bracketed-paste"></a>

### Defined in Bracketed paste (DECSET 2004) and xterm readline paste modes

[Events](#from-bracketed-paste-area-events) · [Modes](#from-bracketed-paste-area-modes)

<a id="from-bracketed-paste-area-events"></a>

#### Events

- [Marking pasted text](#b-bracketed-paste-events-paste-wraps-when-enabled)
- [Leaving pasted text unmarked](#b-bracketed-paste-events-paste-unwrapped-when-disabled)

<a id="b-bracketed-paste-events-paste-wraps-when-enabled"></a>

##### [Marking pasted text](../bracketed-paste/events/paste-wraps-when-enabled/README.md)

A real clipboard paste inserts two leading spaces, paste me, and two trailing spaces. Paste mode adds an opening and closing marker around that exact interior.

**In practice.** With both paste markers, a shell can leave all three lines of a pasted command at the prompt for review. The first two newlines needn’t run anything.

**Expected result.** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Correct result for “Marking pasted text”](../bracketed-paste/events/paste-wraps-when-enabled/exemplar.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](bracketed-paste/_tests-1.md#c-ae8da054fb5d)

<a id="b-bracketed-paste-events-paste-unwrapped-when-disabled"></a>

##### [Leaving pasted text unmarked](../bracketed-paste/events/paste-unwrapped-when-disabled/README.md)

A real clipboard paste inserts two leading spaces, paste me, and two trailing spaces. With paste mode off, only that exact interior is sent, without markers.

**In practice.** A program expecting plain input would take the extra marker bytes as part of the answer. Switching the markers off lets it accept a pasted reference number.

**Expected result.** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Correct result for “Leaving pasted text unmarked”](../bracketed-paste/events/paste-unwrapped-when-disabled/exemplar.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](bracketed-paste/_tests-1.md#c-26a4d639235b)

<a id="from-bracketed-paste-area-modes"></a>

#### Modes

<a id="b-bracketed-paste-modes-bracketed-paste-mode-is-stored"></a>

##### [Asking to have pasted text marked as pasted](../bracketed-paste/modes/bracketed-paste-mode-is-stored/README.md)

Shells and editors can ask the terminal to mark text that is pasted, as opposed to typed, with an invisible code before and after it. The program can then insert pasted text as it is, instead of running each pasted line as a command or re-indenting it. Programs switch this on when they start and off when they exit.

**In practice.** A shell switches paste markers off right before starting a child program and turns them back on before drawing the next prompt.

**Expected result.** Marking of pasted text (setting 2004) was switched on, then the terminal was asked whether it is on. The line "Terminal answered:" must read "DECRQM says ?2004 is set (1)", like the line "Correct answer:" above it. "reset (2)" means the switch was ignored, "not recognised (0)" that the terminal has no such setting, and "(no answer)" that it cannot report settings at all.

![Correct result for “Asking to have pasted text marked as pasted”](../bracketed-paste/modes/bracketed-paste-mode-is-stored/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 2 tests](bracketed-paste/_tests-1.md#c-52efe8c9ab01)

<a id="results"></a>

## Results

**[Compare individual tests](bracketed-paste/_tests-1.md)** · [All targets](../../README.md). Select a terminal for its results or a count to see those tests.

| Terminal | Passed / applicable | Failed | Unsupported | Inconclusive | Blocked |
|---|--:|--:|--:|--:|--:|
| [Alacritty](bracketed-paste/alacritty.md) | [6/6](bracketed-paste/alacritty.md) | 0 | 0 | 0 | 0 |
| [common-term (cross-check)](bracketed-paste/common-term.md) | [6/6](bracketed-paste/common-term.md) | 0 | 0 | 0 | 0 |
| [contour](bracketed-paste/contour.md) | [6/6](bracketed-paste/contour.md) | 0 | 0 | 0 | 0 |
| [foot](bracketed-paste/foot.md) | [6/6](bracketed-paste/foot.md) | 0 | 0 | 0 | 0 |
| [Ghostty](bracketed-paste/ghostty.md) | [6/6](bracketed-paste/ghostty.md) | 0 | 0 | 0 | 0 |
| [libghostty-vt (engine)](bracketed-paste/ghostty-vt.md) | [6/6](bracketed-paste/ghostty-vt.md) | 0 | 0 | 0 | 0 |
| [kitty](bracketed-paste/kitty.md) | [6/6](bracketed-paste/kitty.md) | 0 | 0 | 0 | 0 |
| [rio](bracketed-paste/rio.md) | [6/6](bracketed-paste/rio.md) | 0 | 0 | 0 | 0 |
| [st](bracketed-paste/st.md) | [4/6](bracketed-paste/st.md) | 0 | 0 | [2](bracketed-paste/st.md#tests-inconclusive) | 0 |
| [VT100 (emulated)](bracketed-paste/terminal-simulator-vt100.md) | [0/6](bracketed-paste/terminal-simulator-vt100.md) | 0 | 0 | [2](bracketed-paste/terminal-simulator-vt100.md#tests-inconclusive) | [4](bracketed-paste/terminal-simulator-vt100.md#tests-blocked) |
| [tmux in xterm](bracketed-paste/tmux-in-xterm.md) | [6/6](bracketed-paste/tmux-in-xterm.md) | 0 | 0 | 0 | 0 |
| [rxvt-unicode](bracketed-paste/urxvt.md) | [6/6](bracketed-paste/urxvt.md) | 0 | 0 | 0 | 0 |
| [WezTerm](bracketed-paste/wezterm.md) | [6/6](bracketed-paste/wezterm.md) | 0 | 0 | 0 | 0 |
| [WezTerm (kitty keys)](bracketed-paste/wezterm-kitty-keyboard.md) | [6/6](bracketed-paste/wezterm-kitty-keyboard.md) | 0 | 0 | 0 | 0 |
| [xterm](bracketed-paste/xterm.md) | [6/6](bracketed-paste/xterm.md) | 0 | 0 | 0 | 0 |
| [xterm VT102](bracketed-paste/xterm-102.md) | [6/6](bracketed-paste/xterm-102.md) | 0 | 0 | 0 | 0 |
| [xterm VT220](bracketed-paste/xterm-220.md) | [6/6](bracketed-paste/xterm-220.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (8-bit)](bracketed-paste/xterm-220-8bit.md) | [6/6](bracketed-paste/xterm-220-8bit.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (German)](bracketed-paste/xterm-220-nrcs.md) | [6/6](bracketed-paste/xterm-220-nrcs.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (UDK)](bracketed-paste/xterm-220-udk.md) | [6/6](bracketed-paste/xterm-220-udk.md) | 0 | 0 | 0 | 0 |
| [xterm VT320](bracketed-paste/xterm-320.md) | [6/6](bracketed-paste/xterm-320.md) | 0 | 0 | 0 | 0 |
| [xterm VT420](bracketed-paste/xterm-420.md) | [6/6](bracketed-paste/xterm-420.md) | 0 | 0 | 0 | 0 |
| [xterm VT520](bracketed-paste/xterm-520.md) | [6/6](bracketed-paste/xterm-520.md) | 0 | 0 | 0 | 0 |
| [xterm VT525](bracketed-paste/xterm-525.md) | [6/6](bracketed-paste/xterm-525.md) | 0 | 0 | 0 | 0 |

The total includes unsupported, blocked and inconclusive tests. Unsupported applies to the requested feature or report. A blocked test lacked a prerequisite, confirmed input or a usable run. An inconclusive test ran without enough evidence for a verdict. Tests that do not apply to a configuration are excluded.

<details><summary>Compare whole behaviours from direct runs</summary>

A behaviour can involve several tests. This table groups them by behaviour and shows runs made for this standard. The totals above also count identical tests that the same terminal ran for other standards.

Each row is one behaviour that the Bracketed paste (DECSET 2004) and xterm readline paste modes scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). Every cell comes from that column's own scorecard; nothing is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has no result on that behaviour scorecard. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [Alacritty](../../results/alacritty/bracketed-paste.card.md) | [common-term · cross-checks only](../../results/common-term/bracketed-paste.card.md) | [contour](../../results/contour/bracketed-paste.card.md) | [foot](../../results/foot/bracketed-paste.card.md) | [Ghostty](../../results/ghostty/bracketed-paste.card.md) | [libghostty-vt](../../results/ghostty-vt/bracketed-paste.card.md) | [kitty](../../results/kitty/bracketed-paste.card.md) | [rio](../../results/rio/bracketed-paste.card.md) | [st](../../results/st/bracketed-paste.card.md) | [VT100 (emulated)](../../results/terminal-simulator-vt100/bracketed-paste.card.md) | [tmux in xterm](../../results/tmux-in-xterm/bracketed-paste.card.md) | [rxvt-unicode](../../results/urxvt/bracketed-paste.card.md) | [WezTerm](../../results/wezterm/bracketed-paste.card.md) | [wezterm-kitty-keyboard](../../results/wezterm-kitty-keyboard/bracketed-paste.card.md) | [xterm](../../results/xterm/bracketed-paste.card.md) | [xterm VT102](../../results/xterm-102/bracketed-paste.card.md) | [xterm VT220](../../results/xterm-220/bracketed-paste.card.md) | [xterm VT220 (8-bit)](../../results/xterm-220-8bit/bracketed-paste.card.md) | [xterm VT220 (German)](../../results/xterm-220-nrcs/bracketed-paste.card.md) | [xterm VT220 (UDK)](../../results/xterm-220-udk/bracketed-paste.card.md) | [xterm VT320](../../results/xterm-320/bracketed-paste.card.md) | [xterm VT420](../../results/xterm-420/bracketed-paste.card.md) | [xterm VT520](../../results/xterm-520/bracketed-paste.card.md) | [xterm VT525](../../results/xterm-525/bracketed-paste.card.md) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [Marking pasted text](../bracketed-paste/events/paste-wraps-when-enabled/README.md) <sub>`bracketed-paste/events/paste-wraps-when-enabled`</sub> | [✅](../../results/alacritty/bracketed-paste.card.md#bracketed-paste-events-paste-wraps-when-enabled) | [✅](../../results/common-term/bracketed-paste.card.md#bracketed-paste-events-paste-wraps-when-enabled) | [✅](../../results/contour/bracketed-paste.card.md#bracketed-paste-events-paste-wraps-when-enabled) | [✅](../../results/foot/bracketed-paste.card.md#bracketed-paste-events-paste-wraps-when-enabled) | [✅](../../results/ghostty/bracketed-paste.card.md#bracketed-paste-events-paste-wraps-when-enabled) | [✅](../../results/ghostty-vt/bracketed-paste.card.md#bracketed-paste-events-paste-wraps-when-enabled) | [✅](../../results/kitty/bracketed-paste.card.md#bracketed-paste-events-paste-wraps-when-enabled) | [✅](../../results/rio/bracketed-paste.card.md#bracketed-paste-events-paste-wraps-when-enabled) | [✅](../../results/st/bracketed-paste.card.md#bracketed-paste-events-paste-wraps-when-enabled) | [❔ not checked yet](../../results/terminal-simulator-vt100/bracketed-paste.card.md#bracketed-paste-events-paste-wraps-when-enabled) | [✅](../../results/tmux-in-xterm/bracketed-paste.card.md#bracketed-paste-events-paste-wraps-when-enabled) | [✅](../../results/urxvt/bracketed-paste.card.md#bracketed-paste-events-paste-wraps-when-enabled) | [✅](../../results/wezterm/bracketed-paste.card.md#bracketed-paste-events-paste-wraps-when-enabled) | [✅](../../results/wezterm-kitty-keyboard/bracketed-paste.card.md#bracketed-paste-events-paste-wraps-when-enabled) | [✅](../../results/xterm/bracketed-paste.card.md#bracketed-paste-events-paste-wraps-when-enabled) | [✅](../../results/xterm-102/bracketed-paste.card.md#bracketed-paste-events-paste-wraps-when-enabled) | [✅](../../results/xterm-220/bracketed-paste.card.md#bracketed-paste-events-paste-wraps-when-enabled) | [✅](../../results/xterm-220-8bit/bracketed-paste.card.md#bracketed-paste-events-paste-wraps-when-enabled) | [✅](../../results/xterm-220-nrcs/bracketed-paste.card.md#bracketed-paste-events-paste-wraps-when-enabled) | [✅](../../results/xterm-220-udk/bracketed-paste.card.md#bracketed-paste-events-paste-wraps-when-enabled) | [✅](../../results/xterm-320/bracketed-paste.card.md#bracketed-paste-events-paste-wraps-when-enabled) | [✅](../../results/xterm-420/bracketed-paste.card.md#bracketed-paste-events-paste-wraps-when-enabled) | [✅](../../results/xterm-520/bracketed-paste.card.md#bracketed-paste-events-paste-wraps-when-enabled) | [✅](../../results/xterm-525/bracketed-paste.card.md#bracketed-paste-events-paste-wraps-when-enabled) |
| [Leaving pasted text unmarked](../bracketed-paste/events/paste-unwrapped-when-disabled/README.md) <sub>`bracketed-paste/events/paste-unwrapped-when-disabled`</sub> | [✅](../../results/alacritty/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled) | [✅](../../results/common-term/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled) | [✅](../../results/contour/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled) | [✅](../../results/foot/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled) | [✅](../../results/ghostty/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled) | [✅](../../results/ghostty-vt/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled) | [✅](../../results/kitty/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled) | [✅](../../results/rio/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled) | [✅](../../results/st/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled) | [❔ not checked yet](../../results/terminal-simulator-vt100/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled) | [✅](../../results/tmux-in-xterm/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled) | [✅](../../results/urxvt/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled) | [✅](../../results/wezterm/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled) | [✅](../../results/wezterm-kitty-keyboard/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled) | [✅](../../results/xterm/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled) | [✅](../../results/xterm-102/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled) | [✅](../../results/xterm-220/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled) | [✅](../../results/xterm-220-8bit/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled) | [✅](../../results/xterm-220-nrcs/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled) | [✅](../../results/xterm-220-udk/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled) | [✅](../../results/xterm-320/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled) | [✅](../../results/xterm-420/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled) | [✅](../../results/xterm-520/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled) | [✅](../../results/xterm-525/bracketed-paste.card.md#bracketed-paste-events-paste-unwrapped-when-disabled) |
| [Asking to have pasted text marked as pasted](../bracketed-paste/modes/bracketed-paste-mode-is-stored/README.md) <sub>`bracketed-paste/modes/bracketed-paste-mode-is-stored`</sub> | [✅](../../results/alacritty/bracketed-paste.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) | [✅](../../results/common-term/bracketed-paste.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) | [✅](../../results/contour/bracketed-paste.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) | [✅](../../results/foot/bracketed-paste.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) | [✅](../../results/ghostty/bracketed-paste.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) | [✅](../../results/ghostty-vt/bracketed-paste.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) | [✅](../../results/kitty/bracketed-paste.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) | [✅](../../results/rio/bracketed-paste.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) | [❔ not checked yet](../../results/st/bracketed-paste.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) | [❔ not checked yet](../../results/terminal-simulator-vt100/bracketed-paste.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) | [✅](../../results/tmux-in-xterm/bracketed-paste.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) | [✅](../../results/urxvt/bracketed-paste.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) | [✅](../../results/wezterm/bracketed-paste.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) | [✅](../../results/wezterm-kitty-keyboard/bracketed-paste.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) | [✅](../../results/xterm/bracketed-paste.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) | [✅](../../results/xterm-102/bracketed-paste.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) | [✅](../../results/xterm-220/bracketed-paste.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) | [✅](../../results/xterm-220-8bit/bracketed-paste.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) | [✅](../../results/xterm-220-nrcs/bracketed-paste.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) | [✅](../../results/xterm-220-udk/bracketed-paste.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) | [✅](../../results/xterm-320/bracketed-paste.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) | [✅](../../results/xterm-420/bracketed-paste.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) | [✅](../../results/xterm-520/bracketed-paste.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) | [✅](../../results/xterm-525/bracketed-paste.card.md#bracketed-paste-modes-bracketed-paste-mode-is-stored) |
| gave a definite result | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 2 of 3 | 0 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 |

See also: [the behaviours of Bracketed paste (DECSET 2004) and xterm readline paste modes](../README.md#bracketed-paste) · [overview](../../README.md) · [test coverage](../coverage.md)

</details>
