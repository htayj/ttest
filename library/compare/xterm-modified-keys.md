# XTerm keyboard encoding extensions (modifyOtherKeys, formatOtherKeys, PC-style keys)

[About](#about) · [Behaviours](#behaviours) · [Results for 24 terminals](#results)

<a id="about"></a>

## About

xterm can report the modifiers held down with a printable key. That lets a program give Ctrl+Shift+A a different meaning from Ctrl+A.

### History

xterm first added configurable modifier reporting for cursor keys. In June 2006 it extended the idea to ordinary keys with modifyOtherKeys. In April 2008 it added formatOtherKeys, which offers a shorter spelling ending in the letter u.

### Why it matters

If two shortcuts produce the same control byte, the application has no way to recover which one the user pressed. A modified-key report can carry both a character code and a number indicating which modifiers were down.

### In use today

An editor can request extended key reports while it is running and turn them off again before the shell takes over. The tests check the settings and the bytes the application receives.

### References

- [xterm change log](https://invisible-island.net/xterm/xterm.log.html)
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.html)

<a id="behaviours"></a>

## Tested behaviours

The tests cover 5 behaviours. Captures come from passing runs. Illustrations show the expected screen or the messages exchanged.

<a id="from-xterm-modified-keys"></a>

### Defined in XTerm keyboard encoding extensions (modifyOtherKeys, formatOtherKeys, PC-style keys)

[Encoding](#from-xterm-modified-keys-area-encoding) · [Modes](#from-xterm-modified-keys-area-modes)

<a id="from-xterm-modified-keys-area-encoding"></a>

#### Encoding

- [Spelling out Control-1](#b-xterm-modified-keys-encoding-modify-other-keys-level-one)
- [Telling Control-Space apart from a zero byte](#b-xterm-modified-keys-encoding-modify-other-keys-level-two)
- [Changing the spelling of Control-1](#b-xterm-modified-keys-encoding-format-other-keys-selects-csi-u)

<a id="b-xterm-modified-keys-encoding-modify-other-keys-level-one"></a>

##### [Spelling out Control-1](../xterm-modified-keys/encoding/modify-other-keys-level-one/README.md)

The program selects xterm keyboard level 1 and its usual report format. Holding Control while tapping 1 sends a report containing 49 for the digit and 5 for Control. Holding Control while tapping Space still sends its familiar invisible zero byte, shown as 0x00. The two comparisons demonstrate which combinations level 1 changes. This is xterm modifyOtherKeys, not the kitty keyboard protocol.

**In practice.** A tabbed editor can assign Ctrl-1 to its first tab and keep the plain 1 key for typing a digit.

**Expected result.** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Correct result for “Spelling out Control-1”](../xterm-modified-keys/encoding/modify-other-keys-level-one/exemplar.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](xterm-modified-keys/_tests-1.md#c-b789cc24dce2)

<a id="b-xterm-modified-keys-encoding-modify-other-keys-level-two"></a>

##### [Telling Control-Space apart from a zero byte](../xterm-modified-keys/encoding/modify-other-keys-level-two/README.md)

The program selects xterm keyboard level 2 and its usual report format. Holding Control while tapping Space now sends a report containing 32 for Space and 5 for Control, instead of its usual invisible zero byte. The screen compares that report with the bytes actually received. This is xterm modifyOtherKeys, not the kitty keyboard protocol.

**In practice.** A completion menu can use Ctrl-Space as a shortcut without taking over the zero byte a user might want to insert in a file.

**Expected result.** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Correct result for “Telling Control-Space apart from a zero byte”](../xterm-modified-keys/encoding/modify-other-keys-level-two/exemplar.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](xterm-modified-keys/_tests-1.md#c-c941b40ce4d8)

<a id="b-xterm-modified-keys-encoding-format-other-keys-selects-csi-u"></a>

##### [Changing the spelling of Control-1](../xterm-modified-keys/encoding/format-other-keys-selects-csi-u/README.md)

The program selects xterm keyboard level 1 and its alternate report format. Holding Control while tapping 1 sends a report containing 49 for the digit, then 5 for Control, ending in lowercase u. The screen compares that spelling with the bytes actually received. This is xterm formatOtherKeys, not the kitty keyboard protocol.

**In practice.** Choosing the alternate report spelling makes the terminal end modified-key reports with lowercase u so an editor can read modified keys through a single parser.

**Expected result.** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Correct result for “Changing the spelling of Control-1”](../xterm-modified-keys/encoding/format-other-keys-selects-csi-u/exemplar.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](xterm-modified-keys/_tests-1.md#c-f3651a1e8f1d)

<a id="from-xterm-modified-keys-area-modes"></a>

#### Modes

- [Asking the keyboard to report Ctrl and Alt combinations in full](#b-xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys)
- [Asking for the keyboard setting through the general settings report](#b-xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss)

<a id="b-xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys"></a>

##### [Asking the keyboard to report Ctrl and Alt combinations in full](../xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys/README.md)

Ordinarily a terminal cannot tell a program about some key combinations, such as Ctrl together with a digit or Ctrl+Shift+a letter. A program like an editor can switch on an extended keyboard setting that spells such combinations out, ask the terminal whether the setting is on, and switch it back to the default when it exits.

**In practice.** An editor can turn on more detailed key reports for its own shortcuts, then restore the terminal’s initial setting for the next program.

**Expected result.** The extended keyboard setting (number 4) was set to level 2 and the terminal was asked for it: the first "Terminal answered:" line must read ESC \[ &gt; 4 ; 2 m. Then the setting was returned to its default and asked for again: the second line must read ESC \[ &gt; 4 ; 0 m. Each must match the "Correct answer:" line above it. A 0 in the first answer means the setting was ignored; "(no answer)" means the terminal cannot report it.

![Correct result for “Asking the keyboard to report Ctrl and Alt combinations in full”](../xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 3 tests](xterm-modified-keys/_tests-1.md#c-732ea40aeec9)

<a id="b-xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss"></a>

##### [Asking for the keyboard setting through the general settings report](../xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss/README.md)

Besides its own question for the extended keyboard setting, xterm also answers it through the general "report a setting" mechanism that DEC terminals use for their own settings. Programs that already use that mechanism can read the keyboard setting the same way.

**In practice.** A pop-up tool launched inside an editor asks for the current extended-keyboard setting through the general settings query so it can put the editor's level back on exit.

**Expected result.** The extended keyboard setting (number 4) was set to level 2, then requested through the general settings report. The line "Terminal answered:" must read DECRQSS "&gt;4m" answered "&gt;4;2m" (flag 1), like the line "Correct answer:" above it. "answered nothing" means the terminal does not know this setting; "(no answer)" means it does not answer settings reports at all.

![Correct result for “Asking for the keyboard setting through the general settings report”](../xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 2 tests](xterm-modified-keys/_tests-1.md#c-538360a2d351)

<a id="results"></a>

## Results

**[Compare individual tests](xterm-modified-keys/_tests-1.md)** · [All targets](../../README.md). Select a terminal for its results or a count to see those tests.

| Terminal | Passed / applicable | Failed | Unsupported | Inconclusive | Blocked |
|---|--:|--:|--:|--:|--:|
| [Alacritty](xterm-modified-keys/alacritty.md) | [0/11](xterm-modified-keys/alacritty.md) | [6](xterm-modified-keys/alacritty.md#tests-failed) | [3](xterm-modified-keys/alacritty.md#tests-unsupported) | [2](xterm-modified-keys/alacritty.md#tests-inconclusive) | 0 |
| [common-term (cross-check)](xterm-modified-keys/common-term.md) | [0/11](xterm-modified-keys/common-term.md) | [6](xterm-modified-keys/common-term.md#tests-failed) | [5](xterm-modified-keys/common-term.md#tests-unsupported) | 0 | 0 |
| [contour](xterm-modified-keys/contour.md) | [2/11](xterm-modified-keys/contour.md) | [4](xterm-modified-keys/contour.md#tests-failed) | [3](xterm-modified-keys/contour.md#tests-unsupported) | [2](xterm-modified-keys/contour.md#tests-inconclusive) | 0 |
| [foot](xterm-modified-keys/foot.md) | [5/11](xterm-modified-keys/foot.md) | [4](xterm-modified-keys/foot.md#tests-failed) | [2](xterm-modified-keys/foot.md#tests-unsupported) | 0 | 0 |
| [Ghostty](xterm-modified-keys/ghostty.md) | [2/11](xterm-modified-keys/ghostty.md) | [4](xterm-modified-keys/ghostty.md#tests-failed) | [3](xterm-modified-keys/ghostty.md#tests-unsupported) | [2](xterm-modified-keys/ghostty.md#tests-inconclusive) | 0 |
| [libghostty-vt (engine)](xterm-modified-keys/ghostty-vt.md) | [0/11](xterm-modified-keys/ghostty-vt.md) | [6](xterm-modified-keys/ghostty-vt.md#tests-failed) | [3](xterm-modified-keys/ghostty-vt.md#tests-unsupported) | [2](xterm-modified-keys/ghostty-vt.md#tests-inconclusive) | 0 |
| [kitty](xterm-modified-keys/kitty.md) | [0/11](xterm-modified-keys/kitty.md) | [6](xterm-modified-keys/kitty.md#tests-failed) | [5](xterm-modified-keys/kitty.md#tests-unsupported) | 0 | 0 |
| [rio](xterm-modified-keys/rio.md) | [0/11](xterm-modified-keys/rio.md) | [6](xterm-modified-keys/rio.md#tests-failed) | [3](xterm-modified-keys/rio.md#tests-unsupported) | [2](xterm-modified-keys/rio.md#tests-inconclusive) | 0 |
| [st](xterm-modified-keys/st.md) | [0/11](xterm-modified-keys/st.md) | [6](xterm-modified-keys/st.md#tests-failed) | [3](xterm-modified-keys/st.md#tests-unsupported) | [2](xterm-modified-keys/st.md#tests-inconclusive) | 0 |
| [VT100 (emulated)](xterm-modified-keys/terminal-simulator-vt100.md) | [0/11](xterm-modified-keys/terminal-simulator-vt100.md) | [6](xterm-modified-keys/terminal-simulator-vt100.md#tests-failed) | [3](xterm-modified-keys/terminal-simulator-vt100.md#tests-unsupported) | [2](xterm-modified-keys/terminal-simulator-vt100.md#tests-inconclusive) | 0 |
| [tmux in xterm](xterm-modified-keys/tmux-in-xterm.md) | [0/11](xterm-modified-keys/tmux-in-xterm.md) | [6](xterm-modified-keys/tmux-in-xterm.md#tests-failed) | [5](xterm-modified-keys/tmux-in-xterm.md#tests-unsupported) | 0 | 0 |
| [rxvt-unicode](xterm-modified-keys/urxvt.md) | [0/11](xterm-modified-keys/urxvt.md) | [6](xterm-modified-keys/urxvt.md#tests-failed) | [3](xterm-modified-keys/urxvt.md#tests-unsupported) | [2](xterm-modified-keys/urxvt.md#tests-inconclusive) | 0 |
| [WezTerm](xterm-modified-keys/wezterm.md) | [4/11](xterm-modified-keys/wezterm.md) | [2](xterm-modified-keys/wezterm.md#tests-failed) | [5](xterm-modified-keys/wezterm.md#tests-unsupported) | 0 | 0 |
| [WezTerm (kitty keys)](xterm-modified-keys/wezterm-kitty-keyboard.md) | [4/11](xterm-modified-keys/wezterm-kitty-keyboard.md) | [2](xterm-modified-keys/wezterm-kitty-keyboard.md#tests-failed) | [5](xterm-modified-keys/wezterm-kitty-keyboard.md#tests-unsupported) | 0 | 0 |
| [xterm](xterm-modified-keys/xterm.md) | [11/11](xterm-modified-keys/xterm.md) | 0 | 0 | 0 | 0 |
| [xterm VT102](xterm-modified-keys/xterm-102.md) | [11/11](xterm-modified-keys/xterm-102.md) | 0 | 0 | 0 | 0 |
| [xterm VT220](xterm-modified-keys/xterm-220.md) | [11/11](xterm-modified-keys/xterm-220.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (8-bit)](xterm-modified-keys/xterm-220-8bit.md) | [11/11](xterm-modified-keys/xterm-220-8bit.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (German)](xterm-modified-keys/xterm-220-nrcs.md) | [11/11](xterm-modified-keys/xterm-220-nrcs.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (UDK)](xterm-modified-keys/xterm-220-udk.md) | [11/11](xterm-modified-keys/xterm-220-udk.md) | 0 | 0 | 0 | 0 |
| [xterm VT320](xterm-modified-keys/xterm-320.md) | [11/11](xterm-modified-keys/xterm-320.md) | 0 | 0 | 0 | 0 |
| [xterm VT420](xterm-modified-keys/xterm-420.md) | [11/11](xterm-modified-keys/xterm-420.md) | 0 | 0 | 0 | 0 |
| [xterm VT520](xterm-modified-keys/xterm-520.md) | [11/11](xterm-modified-keys/xterm-520.md) | 0 | 0 | 0 | 0 |
| [xterm VT525](xterm-modified-keys/xterm-525.md) | [11/11](xterm-modified-keys/xterm-525.md) | 0 | 0 | 0 | 0 |

The total includes unsupported, blocked and inconclusive tests. Unsupported applies to the requested feature or report. A blocked test lacked a prerequisite, confirmed input or a usable run. An inconclusive test ran without enough evidence for a verdict. Tests that do not apply to a configuration are excluded.

<details><summary>Compare whole behaviours from direct runs</summary>

A behaviour can involve several tests. This table groups them by behaviour and shows runs made for this standard. The totals above also count identical tests that the same terminal ran for other standards.

Each row is one behaviour that the XTerm keyboard encoding extensions (modifyOtherKeys, formatOtherKeys, PC-style keys) scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). Every cell comes from that column's own scorecard; nothing is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has no result on that behaviour scorecard. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [Alacritty](../../results/alacritty/xterm-modified-keys.card.md) | [common-term · cross-checks only](../../results/common-term/xterm-modified-keys.card.md) | [contour](../../results/contour/xterm-modified-keys.card.md) | [foot](../../results/foot/xterm-modified-keys.card.md) | [Ghostty](../../results/ghostty/xterm-modified-keys.card.md) | [libghostty-vt](../../results/ghostty-vt/xterm-modified-keys.card.md) | [kitty](../../results/kitty/xterm-modified-keys.card.md) | [rio](../../results/rio/xterm-modified-keys.card.md) | [st](../../results/st/xterm-modified-keys.card.md) | [VT100 (emulated)](../../results/terminal-simulator-vt100/xterm-modified-keys.card.md) | [tmux in xterm](../../results/tmux-in-xterm/xterm-modified-keys.card.md) | [rxvt-unicode](../../results/urxvt/xterm-modified-keys.card.md) | [WezTerm](../../results/wezterm/xterm-modified-keys.card.md) | [wezterm-kitty-keyboard](../../results/wezterm-kitty-keyboard/xterm-modified-keys.card.md) | [xterm](../../results/xterm/xterm-modified-keys.card.md) | [xterm VT102](../../results/xterm-102/xterm-modified-keys.card.md) | [xterm VT220](../../results/xterm-220/xterm-modified-keys.card.md) | [xterm VT220 (8-bit)](../../results/xterm-220-8bit/xterm-modified-keys.card.md) | [xterm VT220 (German)](../../results/xterm-220-nrcs/xterm-modified-keys.card.md) | [xterm VT220 (UDK)](../../results/xterm-220-udk/xterm-modified-keys.card.md) | [xterm VT320](../../results/xterm-320/xterm-modified-keys.card.md) | [xterm VT420](../../results/xterm-420/xterm-modified-keys.card.md) | [xterm VT520](../../results/xterm-520/xterm-modified-keys.card.md) | [xterm VT525](../../results/xterm-525/xterm-modified-keys.card.md) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [Spelling out Control-1](../xterm-modified-keys/encoding/modify-other-keys-level-one/README.md) <sub>`xterm-modified-keys/encoding/modify-other-keys-level-one`</sub> | [❌](../../results/alacritty/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-one) | [❌](../../results/common-term/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-one) | [❌](../../results/contour/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-one) | [✅](../../results/foot/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-one) | [❌](../../results/ghostty/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-one) | [❌](../../results/ghostty-vt/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-one) | [❌](../../results/kitty/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-one) | [❌](../../results/rio/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-one) | [❌](../../results/st/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-one) | [❌](../../results/terminal-simulator-vt100/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-one) | [❌](../../results/tmux-in-xterm/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-one) | [❌](../../results/urxvt/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-one) | [✅](../../results/wezterm/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-one) | [✅](../../results/wezterm-kitty-keyboard/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-one) | [✅](../../results/xterm/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-one) | [✅](../../results/xterm-102/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-one) | [✅](../../results/xterm-220/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-one) | [✅](../../results/xterm-220-8bit/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-one) | [✅](../../results/xterm-220-nrcs/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-one) | [✅](../../results/xterm-220-udk/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-one) | [✅](../../results/xterm-320/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-one) | [✅](../../results/xterm-420/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-one) | [✅](../../results/xterm-520/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-one) | [✅](../../results/xterm-525/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-one) |
| [Telling Control-Space apart from a zero byte](../xterm-modified-keys/encoding/modify-other-keys-level-two/README.md) <sub>`xterm-modified-keys/encoding/modify-other-keys-level-two`</sub> | [❌](../../results/alacritty/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-two) | [❌](../../results/common-term/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-two) | [✅](../../results/contour/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-two) | [✅](../../results/foot/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-two) | [✅](../../results/ghostty/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-two) | [❌](../../results/ghostty-vt/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-two) | [❌](../../results/kitty/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-two) | [❌](../../results/rio/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-two) | [❌](../../results/st/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-two) | [❌](../../results/terminal-simulator-vt100/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-two) | [❌](../../results/tmux-in-xterm/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-two) | [❌](../../results/urxvt/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-two) | [✅](../../results/wezterm/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-two) | [✅](../../results/wezterm-kitty-keyboard/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-two) | [✅](../../results/xterm/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-two) | [✅](../../results/xterm-102/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-two) | [✅](../../results/xterm-220/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-two) | [✅](../../results/xterm-220-8bit/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-two) | [✅](../../results/xterm-220-nrcs/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-two) | [✅](../../results/xterm-220-udk/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-two) | [✅](../../results/xterm-320/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-two) | [✅](../../results/xterm-420/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-two) | [✅](../../results/xterm-520/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-two) | [✅](../../results/xterm-525/xterm-modified-keys.card.md#xterm-modified-keys-encoding-modify-other-keys-level-two) |
| [Changing the spelling of Control-1](../xterm-modified-keys/encoding/format-other-keys-selects-csi-u/README.md) <sub>`xterm-modified-keys/encoding/format-other-keys-selects-csi-u`</sub> | [❌](../../results/alacritty/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | [❌](../../results/common-term/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | [❌](../../results/contour/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | [❌](../../results/foot/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | [❌](../../results/ghostty/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | [❌](../../results/ghostty-vt/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | [❌](../../results/kitty/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | [❌](../../results/rio/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | [❌](../../results/st/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | [❌](../../results/terminal-simulator-vt100/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | [❌](../../results/tmux-in-xterm/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | [❌](../../results/urxvt/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | [❌](../../results/wezterm/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | [❌](../../results/wezterm-kitty-keyboard/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | [✅](../../results/xterm/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | [✅](../../results/xterm-102/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | [✅](../../results/xterm-220/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | [✅](../../results/xterm-220-8bit/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | [✅](../../results/xterm-220-nrcs/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | [✅](../../results/xterm-220-udk/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | [✅](../../results/xterm-320/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | [✅](../../results/xterm-420/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | [✅](../../results/xterm-520/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) | [✅](../../results/xterm-525/xterm-modified-keys.card.md#xterm-modified-keys-encoding-format-other-keys-selects-csi-u) |
| [Asking the keyboard to report Ctrl and Alt combinations in full](../xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys/README.md) <sub>`xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys`</sub> | [🚫](../../results/alacritty/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | [🚫](../../results/common-term/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | [🚫](../../results/contour/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | [❌](../../results/foot/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | [🚫](../../results/ghostty/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | [🚫](../../results/ghostty-vt/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | [🚫](../../results/kitty/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | [🚫](../../results/rio/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | [🚫](../../results/st/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | [🚫](../../results/terminal-simulator-vt100/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | [🚫](../../results/tmux-in-xterm/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | [🚫](../../results/urxvt/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | [🚫](../../results/wezterm/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | [🚫](../../results/wezterm-kitty-keyboard/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | [✅](../../results/xterm/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | [✅](../../results/xterm-102/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | [✅](../../results/xterm-220/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | [✅](../../results/xterm-220-8bit/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | [✅](../../results/xterm-220-nrcs/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | [✅](../../results/xterm-220-udk/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | [✅](../../results/xterm-320/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | [✅](../../results/xterm-420/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | [✅](../../results/xterm-520/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | [✅](../../results/xterm-525/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) |
| [Asking for the keyboard setting through the general settings report](../xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss/README.md) <sub>`xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss`</sub> | [❔ not checked yet](../../results/alacritty/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | [🚫](../../results/common-term/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | [❔ not checked yet](../../results/contour/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | [🚫](../../results/foot/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | [❔ cannot be checked here](../../results/ghostty/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | [❔ cannot be checked here](../../results/ghostty-vt/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | [🚫](../../results/kitty/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | [❔ not checked yet](../../results/rio/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | [❔ not checked yet](../../results/st/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | [❔ not checked yet](../../results/terminal-simulator-vt100/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | [🚫](../../results/tmux-in-xterm/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | [❔ not checked yet](../../results/urxvt/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | [🚫](../../results/wezterm/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | [🚫](../../results/wezterm-kitty-keyboard/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | [✅](../../results/xterm/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | [✅](../../results/xterm-102/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | [✅](../../results/xterm-220/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | [✅](../../results/xterm-220-8bit/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | [✅](../../results/xterm-220-nrcs/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | [✅](../../results/xterm-220-udk/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | [✅](../../results/xterm-320/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | [✅](../../results/xterm-420/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | [✅](../../results/xterm-520/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | [✅](../../results/xterm-525/xterm-modified-keys.card.md#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) |
| gave a definite result | 4 of 5 | 5 of 5 | 4 of 5 | 5 of 5 | 4 of 5 | 4 of 5 | 5 of 5 | 4 of 5 | 4 of 5 | 4 of 5 | 5 of 5 | 4 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 |

See also: [the behaviours of XTerm keyboard encoding extensions (modifyOtherKeys, formatOtherKeys, PC-style keys)](../README.md#xterm-modified-keys) · [overview](../../README.md) · [test coverage](../coverage.md)

</details>
