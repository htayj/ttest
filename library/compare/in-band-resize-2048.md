# In-band window resize notifications (DEC 2048)

[About](#about) · [Behaviours](#behaviours) · [Results for 24 terminals](#results)

<a id="about"></a>

## About

Mode 2048 lets an application receive the size of the terminal as a message alongside keystrokes and mouse events. The terminal sends the report when the new size is ready to use.

### History

Unix programs traditionally handle a window change signal, SIGWINCH, and then ask the operating system for the size. The in-band resize proposal, published in 2024, brings that information into the terminal’s input stream.

### Why it matters

A signal can interrupt a program while it is still processing input for the old window. A size report in the input stream gives it a point at which to update its layout before handling the next event.

### In use today

A full-screen application can request the current size when it starts and receive later changes automatically. The reports give the height and width in cells and, when available, in pixels.

### References

- [In-band window resize notifications](https://gist.github.com/rockorager/e695fb2924d36b2bcf1fff4a3704bd83)

<a id="behaviours"></a>

## Tested behaviours

The tests cover 5 behaviours. Captures come from passing runs. Illustrations show the expected screen or the messages exchanged.

<a id="from-in-band-resize-2048"></a>

### Defined in In-band window resize notifications (DEC 2048)

[Modes](#from-in-band-resize-2048-area-modes) · [Reports](#from-in-band-resize-2048-area-reports)

<a id="from-in-band-resize-2048-area-modes"></a>

#### Modes

<a id="b-in-band-resize-2048-modes-resize-mode-is-stored"></a>

##### [Remembering the resize-report switch](../in-band-resize-2048/modes/resize-mode-is-stored/README.md)

Programs can ask for automatic messages whenever the window size changes. This example turns that switch on and off and displays the reported off state.

**In practice.** A program can check that size reports are enabled before it starts waiting for them. Otherwise it may miss the next window change.

**Expected result.** Terminal answered should say reset (2), matching Correct answer. The initial size message is collected separately before the switch is queried.

![Correct result for “Remembering the resize-report switch”](../../results/media/67/67b8ded6d130912c5489e8ac2a3767a8a11e47a18a33ce15fc5a517cb7fabd82.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](in-band-resize-2048/_tests-1.md#c-7fcf64f7d52f)

<a id="from-in-band-resize-2048-area-reports"></a>

#### Reports

- [Turning size messages on sends the current size](#b-in-band-resize-2048-reports-resize-enable-notifies)
- [Turning size messages on again sends another message](#b-in-band-resize-2048-reports-resize-reenable-notifies)
- [Resizing the window sends its completed new size](#b-in-band-resize-2048-reports-resize-completion-notifies)
- [Turning size messages off stops automatic updates](#b-in-band-resize-2048-reports-resize-reset-suppresses)

<a id="b-in-band-resize-2048-reports-resize-enable-notifies"></a>

##### [Turning size messages on sends the current size](../in-band-resize-2048/reports/resize-enable-notifies/README.md)

A program should learn the current window size as soon as it requests automatic size messages. This demo enables messages in a 24-row, 80-column window.

**In practice.** A remote program can lay out its first screen as soon as it enables size reports, without a second trip across the network.

**Expected result.** The fixed Gesture label names the action. Expected escaped bytes describes the size message; H and W mean independently measured text height and width in pixels, not the window padding. Observed escaped bytes should show the actual message, with escape written visibly.

![Correct result for “Turning size messages on sends the current size”](../../results/media/71/71f04dc1d9396fd18b6c33ede29f294fdb415b854e5c09a75e0a11fc9ac35060.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](in-band-resize-2048/_tests-1.md#c-9819ed07a87e)

<a id="b-in-band-resize-2048-reports-resize-reenable-notifies"></a>

##### [Turning size messages on again sends another message](../in-band-resize-2048/reports/resize-reenable-notifies/README.md)

Asking again for size messages should send the current size again, even though the switch is already on. This demo enables the switch, requests it again, and displays the second request's captured input. An absent first message is checked by a separate rule.

**In practice.** When a paused full-screen program resumes in the foreground, turning resize messages on again triggers a fresh size report that reveals any resize missed while suspended.

**Expected result.** The fixed Gesture label names the action. Expected escaped bytes describes the size message; H and W mean independently measured text height and width in pixels, not the window padding. Observed escaped bytes should show the actual message, with escape written visibly.

![Correct result for “Turning size messages on again sends another message”](../../results/media/77/777fad8878430440bf8d0bd7a97ed944c49583eb95ae89097db9afb135e0290c.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](in-band-resize-2048/_tests-1.md#c-c80d316763c7)

<a id="b-in-band-resize-2048-reports-resize-completion-notifies"></a>

##### [Resizing the window sends its completed new size](../in-band-resize-2048/reports/resize-completion-notifies/README.md)

When a window is resized from outside, the program should receive its new usable size after the terminal has applied the change. This demo changes the actual window from 24 by 80 to 30 by 100, records that size, and takes a resized picture. A second picture shows the original window size restored, with the captured message still visible.

**In practice.** As you drag a window corner, an image viewer can use the new row and pixel counts together to resize a photograph and the caption beneath it.

**Expected result.** The fixed Gesture label names the action. Expected escaped bytes describes the size message; H and W mean independently measured text height and width in pixels, not the window padding. Observed escaped bytes should show the actual message, with escape written visibly.

![Correct result for “Resizing the window sends its completed new size” (resized)](../../results/media/60/60c3928686c8934d9a6d64b7985ce9eba63c0ec05725dc18a4010ff3c3547d1d.png)

***1. Resized**. Passing demo on **kitty in an isolated X11 window**.*

![Correct result for “Resizing the window sends its completed new size” (restored)](../../results/media/c9/c9c8325e6f177427f352fc9e28539881934d06f30281e3c4b1814d6a1315e3a4.png)

***2. Restored**. Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](in-band-resize-2048/_tests-1.md#c-afc8c79273d8)

<a id="b-in-band-resize-2048-reports-resize-reset-suppresses"></a>

##### [Turning size messages off stops automatic updates](../in-band-resize-2048/reports/resize-reset-suppresses/README.md)

Turning automatic messages off should stop size-change messages, not stop the terminal answering questions. This demo resizes the actual window with messages off, listens briefly for silence, then separately checks cursor reporting. The resized picture shows the larger window; the restored picture shows the original size again. Both retain the empty-input observation and the separate cursor answer.

**In practice.** Switching resize messages off on exit stops later window size changes from typing raw size-report codes onto your shell command line.

**Expected result.** Expected escaped bytes says empty; Observed escaped bytes should show an empty capture, not a size message. The separately labelled channel-health answer should report row 12, column 7.

![Correct result for “Turning size messages off stops automatic updates” (resized)](../../results/media/82/82808192d8afa0598f2d140ab3d74d8802fc5b50d0b5bcfdf46783aaa54475b3.png)

***1. Resized**. Passing demo on **kitty in an isolated X11 window**.*

![Correct result for “Turning size messages off stops automatic updates” (restored)](../../results/media/02/02e0e8ff08aa0f5614ccce1220fa44ad646a25230340e84d4ad81702f9d65c58.png)

***2. Restored**. Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](in-band-resize-2048/_tests-1.md#c-d93e045252a8)

<a id="results"></a>

## Results

**[Compare individual tests](in-band-resize-2048/_tests-1.md)** · [All targets](../../README.md). Select a terminal for its results or a count to see those tests.

| Terminal | Passed / applicable | Failed | Unsupported | Inconclusive | Blocked |
|---|--:|--:|--:|--:|--:|
| [Alacritty](in-band-resize-2048/alacritty.md) | [0/10](in-band-resize-2048/alacritty.md) | [10](in-band-resize-2048/alacritty.md#tests-failed) | 0 | 0 | 0 |
| [common-term (cross-check)](in-band-resize-2048/common-term.md) | [0/10](in-band-resize-2048/common-term.md) | [10](in-band-resize-2048/common-term.md#tests-failed) | 0 | 0 | 0 |
| [contour](in-band-resize-2048/contour.md) | [6/10](in-band-resize-2048/contour.md) | [4](in-band-resize-2048/contour.md#tests-failed) | 0 | 0 | 0 |
| [foot](in-band-resize-2048/foot.md) | [10/10](in-band-resize-2048/foot.md) | 0 | 0 | 0 | 0 |
| [Ghostty](in-band-resize-2048/ghostty.md) | [10/10](in-band-resize-2048/ghostty.md) | 0 | 0 | 0 | 0 |
| [libghostty-vt (engine)](in-band-resize-2048/ghostty-vt.md) | [6/10](in-band-resize-2048/ghostty-vt.md) | [4](in-band-resize-2048/ghostty-vt.md#tests-failed) | 0 | 0 | 0 |
| [kitty](in-band-resize-2048/kitty.md) | [10/10](in-band-resize-2048/kitty.md) | 0 | 0 | 0 | 0 |
| [rio](in-band-resize-2048/rio.md) | [0/10](in-band-resize-2048/rio.md) | [10](in-band-resize-2048/rio.md#tests-failed) | 0 | 0 | 0 |
| [st](in-band-resize-2048/st.md) | [0/10](in-band-resize-2048/st.md) | [6](in-band-resize-2048/st.md#tests-failed) | 0 | [4](in-band-resize-2048/st.md#tests-inconclusive) | 0 |
| [VT100 (emulated)](in-band-resize-2048/terminal-simulator-vt100.md) | [0/10](in-band-resize-2048/terminal-simulator-vt100.md) | [4](in-band-resize-2048/terminal-simulator-vt100.md#tests-failed) | 0 | [6](in-band-resize-2048/terminal-simulator-vt100.md#tests-inconclusive) | 0 |
| [tmux in xterm](in-band-resize-2048/tmux-in-xterm.md) | [0/10](in-band-resize-2048/tmux-in-xterm.md) | [10](in-band-resize-2048/tmux-in-xterm.md#tests-failed) | 0 | 0 | 0 |
| [rxvt-unicode](in-band-resize-2048/urxvt.md) | [0/10](in-band-resize-2048/urxvt.md) | [10](in-band-resize-2048/urxvt.md#tests-failed) | 0 | 0 | 0 |
| [WezTerm](in-band-resize-2048/wezterm.md) | [0/10](in-band-resize-2048/wezterm.md) | [10](in-band-resize-2048/wezterm.md#tests-failed) | 0 | 0 | 0 |
| [WezTerm (kitty keys)](in-band-resize-2048/wezterm-kitty-keyboard.md) | [0/10](in-band-resize-2048/wezterm-kitty-keyboard.md) | [10](in-band-resize-2048/wezterm-kitty-keyboard.md#tests-failed) | 0 | 0 | 0 |
| [xterm](in-band-resize-2048/xterm.md) | [0/10](in-band-resize-2048/xterm.md) | [10](in-band-resize-2048/xterm.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT102](in-band-resize-2048/xterm-102.md) | [0/10](in-band-resize-2048/xterm-102.md) | [10](in-band-resize-2048/xterm-102.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT220](in-band-resize-2048/xterm-220.md) | [0/10](in-band-resize-2048/xterm-220.md) | [10](in-band-resize-2048/xterm-220.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT220 (8-bit)](in-band-resize-2048/xterm-220-8bit.md) | [0/10](in-band-resize-2048/xterm-220-8bit.md) | [10](in-band-resize-2048/xterm-220-8bit.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT220 (German)](in-band-resize-2048/xterm-220-nrcs.md) | [0/10](in-band-resize-2048/xterm-220-nrcs.md) | [10](in-band-resize-2048/xterm-220-nrcs.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT220 (UDK)](in-band-resize-2048/xterm-220-udk.md) | [0/10](in-band-resize-2048/xterm-220-udk.md) | [10](in-band-resize-2048/xterm-220-udk.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT320](in-band-resize-2048/xterm-320.md) | [0/10](in-band-resize-2048/xterm-320.md) | [10](in-band-resize-2048/xterm-320.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT420](in-band-resize-2048/xterm-420.md) | [0/10](in-band-resize-2048/xterm-420.md) | [10](in-band-resize-2048/xterm-420.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT520](in-band-resize-2048/xterm-520.md) | [0/10](in-band-resize-2048/xterm-520.md) | [10](in-band-resize-2048/xterm-520.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT525](in-band-resize-2048/xterm-525.md) | [0/10](in-band-resize-2048/xterm-525.md) | [10](in-band-resize-2048/xterm-525.md#tests-failed) | 0 | 0 | 0 |

The total includes unsupported, blocked and inconclusive tests. Unsupported applies to the requested feature or report. A blocked test lacked a prerequisite, confirmed input or a usable run. An inconclusive test ran without enough evidence for a verdict. Tests that do not apply to a configuration are excluded.

<details><summary>Compare whole behaviours from direct runs</summary>

A behaviour can involve several tests. This table groups them by behaviour and shows runs made for this standard. The totals above also count identical tests that the same terminal ran for other standards.

Each row is one behaviour that the In-band window resize notifications (DEC 2048) scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). Every cell comes from that column's own scorecard; nothing is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has no result on that behaviour scorecard. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [Alacritty](../../results/alacritty/in-band-resize-2048.card.md) | [common-term · cross-checks only](../../results/common-term/in-band-resize-2048.card.md) | [contour](../../results/contour/in-band-resize-2048.card.md) | [foot](../../results/foot/in-band-resize-2048.card.md) | [Ghostty](../../results/ghostty/in-band-resize-2048.card.md) | [libghostty-vt](../../results/ghostty-vt/in-band-resize-2048.card.md) | [kitty](../../results/kitty/in-band-resize-2048.card.md) | [rio](../../results/rio/in-band-resize-2048.card.md) | [st](../../results/st/in-band-resize-2048.card.md) | [VT100 (emulated)](../../results/terminal-simulator-vt100/in-band-resize-2048.card.md) | [tmux in xterm](../../results/tmux-in-xterm/in-band-resize-2048.card.md) | [rxvt-unicode](../../results/urxvt/in-band-resize-2048.card.md) | [WezTerm](../../results/wezterm/in-band-resize-2048.card.md) | [wezterm-kitty-keyboard](../../results/wezterm-kitty-keyboard/in-band-resize-2048.card.md) | [xterm](../../results/xterm/in-band-resize-2048.card.md) | [xterm VT102](../../results/xterm-102/in-band-resize-2048.card.md) | [xterm VT220](../../results/xterm-220/in-band-resize-2048.card.md) | [xterm VT220 (8-bit)](../../results/xterm-220-8bit/in-band-resize-2048.card.md) | [xterm VT220 (German)](../../results/xterm-220-nrcs/in-band-resize-2048.card.md) | [xterm VT220 (UDK)](../../results/xterm-220-udk/in-band-resize-2048.card.md) | [xterm VT320](../../results/xterm-320/in-band-resize-2048.card.md) | [xterm VT420](../../results/xterm-420/in-band-resize-2048.card.md) | [xterm VT520](../../results/xterm-520/in-band-resize-2048.card.md) | [xterm VT525](../../results/xterm-525/in-band-resize-2048.card.md) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [Remembering the resize-report switch](../in-band-resize-2048/modes/resize-mode-is-stored/README.md) <sub>`in-band-resize-2048/modes/resize-mode-is-stored`</sub> | [❌](../../results/alacritty/in-band-resize-2048.card.md#in-band-resize-2048-modes-resize-mode-is-stored) | [❌](../../results/common-term/in-band-resize-2048.card.md#in-band-resize-2048-modes-resize-mode-is-stored) | [✅](../../results/contour/in-band-resize-2048.card.md#in-band-resize-2048-modes-resize-mode-is-stored) | [✅](../../results/foot/in-band-resize-2048.card.md#in-band-resize-2048-modes-resize-mode-is-stored) | [✅](../../results/ghostty/in-band-resize-2048.card.md#in-band-resize-2048-modes-resize-mode-is-stored) | [✅](../../results/ghostty-vt/in-band-resize-2048.card.md#in-band-resize-2048-modes-resize-mode-is-stored) | [✅](../../results/kitty/in-band-resize-2048.card.md#in-band-resize-2048-modes-resize-mode-is-stored) | [❌](../../results/rio/in-band-resize-2048.card.md#in-band-resize-2048-modes-resize-mode-is-stored) | [❔ not checked yet](../../results/st/in-band-resize-2048.card.md#in-band-resize-2048-modes-resize-mode-is-stored) | [❔ not checked yet](../../results/terminal-simulator-vt100/in-band-resize-2048.card.md#in-band-resize-2048-modes-resize-mode-is-stored) | [❌](../../results/tmux-in-xterm/in-band-resize-2048.card.md#in-band-resize-2048-modes-resize-mode-is-stored) | [❌](../../results/urxvt/in-band-resize-2048.card.md#in-band-resize-2048-modes-resize-mode-is-stored) | [❌](../../results/wezterm/in-band-resize-2048.card.md#in-band-resize-2048-modes-resize-mode-is-stored) | [❌](../../results/wezterm-kitty-keyboard/in-band-resize-2048.card.md#in-band-resize-2048-modes-resize-mode-is-stored) | [❌](../../results/xterm/in-band-resize-2048.card.md#in-band-resize-2048-modes-resize-mode-is-stored) | [❌](../../results/xterm-102/in-band-resize-2048.card.md#in-band-resize-2048-modes-resize-mode-is-stored) | [❌](../../results/xterm-220/in-band-resize-2048.card.md#in-band-resize-2048-modes-resize-mode-is-stored) | [❌](../../results/xterm-220-8bit/in-band-resize-2048.card.md#in-band-resize-2048-modes-resize-mode-is-stored) | [❌](../../results/xterm-220-nrcs/in-band-resize-2048.card.md#in-band-resize-2048-modes-resize-mode-is-stored) | [❌](../../results/xterm-220-udk/in-band-resize-2048.card.md#in-band-resize-2048-modes-resize-mode-is-stored) | [❌](../../results/xterm-320/in-band-resize-2048.card.md#in-band-resize-2048-modes-resize-mode-is-stored) | [❌](../../results/xterm-420/in-band-resize-2048.card.md#in-band-resize-2048-modes-resize-mode-is-stored) | [❌](../../results/xterm-520/in-band-resize-2048.card.md#in-band-resize-2048-modes-resize-mode-is-stored) | [❌](../../results/xterm-525/in-band-resize-2048.card.md#in-band-resize-2048-modes-resize-mode-is-stored) |
| [Turning size messages on sends the current size](../in-band-resize-2048/reports/resize-enable-notifies/README.md) <sub>`in-band-resize-2048/reports/resize-enable-notifies`</sub> | [❌](../../results/alacritty/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-enable-notifies) | [❌](../../results/common-term/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-enable-notifies) | [✅](../../results/contour/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-enable-notifies) | [✅](../../results/foot/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-enable-notifies) | [✅](../../results/ghostty/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-enable-notifies) | [❌](../../results/ghostty-vt/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-enable-notifies) | [✅](../../results/kitty/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-enable-notifies) | [❌](../../results/rio/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-enable-notifies) | [❌](../../results/st/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-enable-notifies) | [❌](../../results/terminal-simulator-vt100/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-enable-notifies) | [❌](../../results/tmux-in-xterm/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-enable-notifies) | [❌](../../results/urxvt/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-enable-notifies) | [❌](../../results/wezterm/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-enable-notifies) | [❌](../../results/wezterm-kitty-keyboard/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-enable-notifies) | [❌](../../results/xterm/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-enable-notifies) | [❌](../../results/xterm-102/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-enable-notifies) | [❌](../../results/xterm-220/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-enable-notifies) | [❌](../../results/xterm-220-8bit/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-enable-notifies) | [❌](../../results/xterm-220-nrcs/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-enable-notifies) | [❌](../../results/xterm-220-udk/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-enable-notifies) | [❌](../../results/xterm-320/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-enable-notifies) | [❌](../../results/xterm-420/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-enable-notifies) | [❌](../../results/xterm-520/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-enable-notifies) | [❌](../../results/xterm-525/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-enable-notifies) |
| [Turning size messages on again sends another message](../in-band-resize-2048/reports/resize-reenable-notifies/README.md) <sub>`in-band-resize-2048/reports/resize-reenable-notifies`</sub> | [❌](../../results/alacritty/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) | [❌](../../results/common-term/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) | [❌](../../results/contour/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) | [✅](../../results/foot/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) | [✅](../../results/ghostty/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) | [❌](../../results/ghostty-vt/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) | [✅](../../results/kitty/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) | [❌](../../results/rio/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) | [❌](../../results/st/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) | [❌](../../results/terminal-simulator-vt100/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) | [❌](../../results/tmux-in-xterm/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) | [❌](../../results/urxvt/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) | [❌](../../results/wezterm/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) | [❌](../../results/wezterm-kitty-keyboard/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) | [❌](../../results/xterm/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) | [❌](../../results/xterm-102/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) | [❌](../../results/xterm-220/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) | [❌](../../results/xterm-220-8bit/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) | [❌](../../results/xterm-220-nrcs/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) | [❌](../../results/xterm-220-udk/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) | [❌](../../results/xterm-320/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) | [❌](../../results/xterm-420/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) | [❌](../../results/xterm-520/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) | [❌](../../results/xterm-525/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reenable-notifies) |
| [Resizing the window sends its completed new size](../in-band-resize-2048/reports/resize-completion-notifies/README.md) <sub>`in-band-resize-2048/reports/resize-completion-notifies`</sub> | [❌](../../results/alacritty/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-completion-notifies) | [❌](../../results/common-term/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-completion-notifies) | [❌](../../results/contour/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-completion-notifies) | [✅](../../results/foot/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-completion-notifies) | [✅](../../results/ghostty/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-completion-notifies) | [✅](../../results/ghostty-vt/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-completion-notifies) | [✅](../../results/kitty/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-completion-notifies) | [❌](../../results/rio/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-completion-notifies) | [❌](../../results/st/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-completion-notifies) | [❔ not checked yet](../../results/terminal-simulator-vt100/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-completion-notifies) | [❌](../../results/tmux-in-xterm/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-completion-notifies) | [❌](../../results/urxvt/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-completion-notifies) | [❌](../../results/wezterm/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-completion-notifies) | [❌](../../results/wezterm-kitty-keyboard/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-completion-notifies) | [❌](../../results/xterm/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-completion-notifies) | [❌](../../results/xterm-102/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-completion-notifies) | [❌](../../results/xterm-220/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-completion-notifies) | [❌](../../results/xterm-220-8bit/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-completion-notifies) | [❌](../../results/xterm-220-nrcs/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-completion-notifies) | [❌](../../results/xterm-220-udk/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-completion-notifies) | [❌](../../results/xterm-320/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-completion-notifies) | [❌](../../results/xterm-420/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-completion-notifies) | [❌](../../results/xterm-520/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-completion-notifies) | [❌](../../results/xterm-525/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-completion-notifies) |
| [Turning size messages off stops automatic updates](../in-band-resize-2048/reports/resize-reset-suppresses/README.md) <sub>`in-band-resize-2048/reports/resize-reset-suppresses`</sub> | [❌](../../results/alacritty/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reset-suppresses) | [❌](../../results/common-term/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reset-suppresses) | [✅](../../results/contour/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reset-suppresses) | [✅](../../results/foot/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reset-suppresses) | [✅](../../results/ghostty/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reset-suppresses) | [✅](../../results/ghostty-vt/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reset-suppresses) | [✅](../../results/kitty/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reset-suppresses) | [❌](../../results/rio/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reset-suppresses) | [❔ not checked yet](../../results/st/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reset-suppresses) | [❔ not checked yet](../../results/terminal-simulator-vt100/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reset-suppresses) | [❌](../../results/tmux-in-xterm/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reset-suppresses) | [❌](../../results/urxvt/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reset-suppresses) | [❌](../../results/wezterm/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reset-suppresses) | [❌](../../results/wezterm-kitty-keyboard/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reset-suppresses) | [❌](../../results/xterm/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reset-suppresses) | [❌](../../results/xterm-102/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reset-suppresses) | [❌](../../results/xterm-220/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reset-suppresses) | [❌](../../results/xterm-220-8bit/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reset-suppresses) | [❌](../../results/xterm-220-nrcs/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reset-suppresses) | [❌](../../results/xterm-220-udk/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reset-suppresses) | [❌](../../results/xterm-320/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reset-suppresses) | [❌](../../results/xterm-420/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reset-suppresses) | [❌](../../results/xterm-520/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reset-suppresses) | [❌](../../results/xterm-525/in-band-resize-2048.card.md#in-band-resize-2048-reports-resize-reset-suppresses) |
| gave a definite result | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 3 of 5 | 2 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 |

See also: [the behaviours of In-band window resize notifications (DEC 2048)](../README.md#in-band-resize-2048) · [overview](../../README.md) · [test coverage](../coverage.md)

</details>
