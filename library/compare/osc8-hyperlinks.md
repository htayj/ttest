# OSC 8 hyperlinks

[About](#about) · [Behaviours](#behaviours) · [Results for 24 terminals](#results)

<a id="about"></a>

## About

OSC 8 gives a word or a line of text a link destination. The words on the screen can be as short as “build log” even when the address is several lines long.

### History

GNOME Terminal and iTerm2 introduced explicit hyperlinks in the spring of 2017. In GNOME Terminal the work went into VTE, the component that handles terminal emulation. The opening command supplies the destination. A second command with an empty destination ends the link.

### Why it matters

A terminal that looks for addresses in visible text may lose part of a link at a line break. It also has no way to guess that a short issue number refers to a particular project. With OSC 8 the application supplies the full address.

### In use today

A compiler can link a file name to a source location. The tests check the destination stored on individual cells, including what happens when ordinary text replaces a linked character.

### References

- [Hyperlinks in terminal emulators](https://gist.github.com/egmontkob/eb114294efbcd5adb1944c9f3cb5feda)

<a id="behaviours"></a>

## Tested behaviours

The tests cover 5 behaviours. Captures come from passing runs. Illustrations show the expected screen or the messages exchanged.

<a id="from-osc8-hyperlinks"></a>

### Defined in OSC 8 hyperlinks

[Hyperlinked cells](#from-osc8-hyperlinks-area-cells) · [Escape parsing](#from-osc8-hyperlinks-area-parser)

<a id="from-osc8-hyperlinks-area-cells"></a>

#### Hyperlinked cells

- [Closing a link twice leaves ordinary text](#b-osc8-hyperlinks-cells-close-already-closed)
- [Switching directly to a different link](#b-osc8-hyperlinks-cells-direct-switch-changes-target)
- [A link stops before the next letter](#b-osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor)
- [Replacing a letter removes its old link](#b-osc8-hyperlinks-cells-overwrite-clears-link)

<a id="b-osc8-hyperlinks-cells-close-already-closed"></a>

##### [Closing a link twice leaves ordinary text](../osc8-hyperlinks/cells/close-already-closed/README.md)

The demo closes the link setting twice, then prints X. X should be ordinary text, with no stored destination.

**In practice.** A log formatter can end every row with the same close command. It needn’t remember whether that row contained a link.

**Expected result.** The first cell on row 6 contains X and has no destination.

```
X → no link
```

**Illustration.** The test reads the destination stored with X, even when the terminal draws all letters in the same style.

![Correct result for “Closing a link twice leaves ordinary text”](../../results/media/02/02622f529166d941cc75796e152c82ba3bcb165902add745d9fe8147f8495341.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](osc8-hyperlinks/_tests-1.md#c-7f91b9871d70)

<a id="b-osc8-hyperlinks-cells-direct-switch-changes-target"></a>

##### [Switching directly to a different link](../osc8-hyperlinks/cells/direct-switch-changes-target/README.md)

The demo prints A with one destination, changes directly to a second destination and prints B, then closes the link setting.

**In practice.** A file listing can give neighbouring names different destinations. Starting a link for the second name ends the first link.

**Expected result.** Row 6 reads AB. The first cell keeps its original address and the second gets the new one.

```
A → https://example.invalid/a
B → https://example.invalid/b
```

**Illustration.** The letters can look alike on screen. The test reads the address attached to each cell without opening either link.

![Correct result for “Switching directly to a different link”](../../results/media/54/54f3709b1fe689c0c25d1c3df417fb426e368685d5f3ff35a8ad1eb78979f82d.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](osc8-hyperlinks/_tests-1.md#c-4b36aa55f8de)

<a id="b-osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor"></a>

##### [A link stops before the next letter](../osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor/README.md)

The demo prints a linked A, closes the link setting, and prints B immediately next to it. A points to the reserved example address and B has no link.

**In practice.** A compiler can make the file name clickable and leave the comma immediately after it as ordinary punctuation.

**Expected result.** Row 6 reads AB. Only A carries a link.

```
A → https://example.invalid/a
B → no link
```

**Illustration.** The arrow shows where the link leads. The test reads the two cells separately.

![Correct result for “A link stops before the next letter”](../../results/media/87/87fbf3e4a042c20e2b9b1bdc3b541c62574a67345369ab7d3a7d5d53d44290a1.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](osc8-hyperlinks/_tests-1.md#c-e16fe92098bf)

<a id="b-osc8-hyperlinks-cells-overwrite-clears-link"></a>

##### [Replacing a letter removes its old link](../osc8-hyperlinks/cells/overwrite-clears-link/README.md)

The demo paints linked AB, closes the link setting, moves back over A and replaces it with an ordinary X. B is left untouched.

**In practice.** A build monitor replaces a link to the error log with “Build passed”. Clicking the new message should do nothing.

**Expected result.** Row 6 now reads XB. B still leads to the original address.

```
X → no link
B → https://example.invalid/a
```

**Illustration.** Both letters started with the same destination. Replacing A clears the link in that cell alone.

![Correct result for “Replacing a letter removes its old link”](../../results/media/9f/9fa9f0451756598a58f8625988646578a30ec26e5fb0e11aa83bb39c9b34de37.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](osc8-hyperlinks/_tests-1.md#c-851c58aa7883)

<a id="from-osc8-hyperlinks-area-parser"></a>

#### Escape parsing

<a id="b-osc8-hyperlinks-parser-st-keeps-control-text-invisible"></a>

##### [Link instructions stay invisible](../osc8-hyperlinks/parser/st-keeps-control-text-invisible/README.md)

The demo writes A, asks for a link on B, then closes the link setting and writes C. The address and the invisible instructions must not appear as extra text, even if the terminal ignores the link request.

**In practice.** A compiler can keep a diagnostic legible on a terminal that understands the control string but offers no way to open a link. Only the file name should appear.

**Expected result.** Row 6 must start with ABC followed by blank space. The expected line below also says ABC. This picture checks visible text only; it cannot show whether B has a stored link.

![Correct result for “Link instructions stay invisible”](../../results/media/94/94979dd59264f4233629dc8488bff5995f6eae7f42b63a159047a11f3def43b0.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](osc8-hyperlinks/_tests-1.md#c-e30352e2d932)

<a id="results"></a>

## Results

**[Compare individual tests](osc8-hyperlinks/_tests-1.md)** · [All targets](../../README.md). Select a terminal for its results or a count to see those tests.

| Terminal | Passed / applicable | Failed | Unsupported | Inconclusive | Blocked |
|---|--:|--:|--:|--:|--:|
| [Alacritty](osc8-hyperlinks/alacritty.md) | [10/10](osc8-hyperlinks/alacritty.md) | 0 | 0 | 0 | 0 |
| [common-term (cross-check)](osc8-hyperlinks/common-term.md) | [10/10](osc8-hyperlinks/common-term.md) | 0 | 0 | 0 | 0 |
| [contour](osc8-hyperlinks/contour.md) | [10/10](osc8-hyperlinks/contour.md) | 0 | 0 | 0 | 0 |
| [foot](osc8-hyperlinks/foot.md) | [10/10](osc8-hyperlinks/foot.md) | 0 | 0 | 0 | 0 |
| [Ghostty](osc8-hyperlinks/ghostty.md) | [10/10](osc8-hyperlinks/ghostty.md) | 0 | 0 | 0 | 0 |
| [libghostty-vt (engine)](osc8-hyperlinks/ghostty-vt.md) | [10/10](osc8-hyperlinks/ghostty-vt.md) | 0 | 0 | 0 | 0 |
| [kitty](osc8-hyperlinks/kitty.md) | [10/10](osc8-hyperlinks/kitty.md) | 0 | 0 | 0 | 0 |
| [rio](osc8-hyperlinks/rio.md) | [10/10](osc8-hyperlinks/rio.md) | 0 | 0 | 0 | 0 |
| [st](osc8-hyperlinks/st.md) | [2/10](osc8-hyperlinks/st.md) | 0 | [8](osc8-hyperlinks/st.md#tests-unsupported) | 0 | 0 |
| [VT100 (emulated)](osc8-hyperlinks/terminal-simulator-vt100.md) | [0/10](osc8-hyperlinks/terminal-simulator-vt100.md) | [2](osc8-hyperlinks/terminal-simulator-vt100.md#tests-failed) | [8](osc8-hyperlinks/terminal-simulator-vt100.md#tests-unsupported) | 0 | 0 |
| [tmux in xterm](osc8-hyperlinks/tmux-in-xterm.md) | [10/10](osc8-hyperlinks/tmux-in-xterm.md) | 0 | 0 | 0 | 0 |
| [rxvt-unicode](osc8-hyperlinks/urxvt.md) | [2/10](osc8-hyperlinks/urxvt.md) | 0 | [8](osc8-hyperlinks/urxvt.md#tests-unsupported) | 0 | 0 |
| [WezTerm](osc8-hyperlinks/wezterm.md) | [10/10](osc8-hyperlinks/wezterm.md) | 0 | 0 | 0 | 0 |
| [WezTerm (kitty keys)](osc8-hyperlinks/wezterm-kitty-keyboard.md) | [10/10](osc8-hyperlinks/wezterm-kitty-keyboard.md) | 0 | 0 | 0 | 0 |
| [xterm](osc8-hyperlinks/xterm.md) | [2/10](osc8-hyperlinks/xterm.md) | 0 | [8](osc8-hyperlinks/xterm.md#tests-unsupported) | 0 | 0 |
| [xterm VT102](osc8-hyperlinks/xterm-102.md) | [2/10](osc8-hyperlinks/xterm-102.md) | 0 | [8](osc8-hyperlinks/xterm-102.md#tests-unsupported) | 0 | 0 |
| [xterm VT220](osc8-hyperlinks/xterm-220.md) | [2/10](osc8-hyperlinks/xterm-220.md) | 0 | [8](osc8-hyperlinks/xterm-220.md#tests-unsupported) | 0 | 0 |
| [xterm VT220 (8-bit)](osc8-hyperlinks/xterm-220-8bit.md) | [2/10](osc8-hyperlinks/xterm-220-8bit.md) | 0 | [8](osc8-hyperlinks/xterm-220-8bit.md#tests-unsupported) | 0 | 0 |
| [xterm VT220 (German)](osc8-hyperlinks/xterm-220-nrcs.md) | [2/10](osc8-hyperlinks/xterm-220-nrcs.md) | 0 | [8](osc8-hyperlinks/xterm-220-nrcs.md#tests-unsupported) | 0 | 0 |
| [xterm VT220 (UDK)](osc8-hyperlinks/xterm-220-udk.md) | [2/10](osc8-hyperlinks/xterm-220-udk.md) | 0 | [8](osc8-hyperlinks/xterm-220-udk.md#tests-unsupported) | 0 | 0 |
| [xterm VT320](osc8-hyperlinks/xterm-320.md) | [2/10](osc8-hyperlinks/xterm-320.md) | 0 | [8](osc8-hyperlinks/xterm-320.md#tests-unsupported) | 0 | 0 |
| [xterm VT420](osc8-hyperlinks/xterm-420.md) | [2/10](osc8-hyperlinks/xterm-420.md) | 0 | [8](osc8-hyperlinks/xterm-420.md#tests-unsupported) | 0 | 0 |
| [xterm VT520](osc8-hyperlinks/xterm-520.md) | [2/10](osc8-hyperlinks/xterm-520.md) | 0 | [8](osc8-hyperlinks/xterm-520.md#tests-unsupported) | 0 | 0 |
| [xterm VT525](osc8-hyperlinks/xterm-525.md) | [2/10](osc8-hyperlinks/xterm-525.md) | 0 | [8](osc8-hyperlinks/xterm-525.md#tests-unsupported) | 0 | 0 |

The total includes unsupported, blocked and inconclusive tests. Unsupported applies to the requested feature or report. A blocked test lacked a prerequisite, confirmed input or a usable run. An inconclusive test ran without enough evidence for a verdict. Tests that do not apply to a configuration are excluded.

<details><summary>Compare whole behaviours from direct runs</summary>

A behaviour can involve several tests. This table groups them by behaviour and shows runs made for this standard. The totals above also count identical tests that the same terminal ran for other standards.

Each row is one behaviour that the OSC 8 hyperlinks scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). Every cell comes from that column's own scorecard; nothing is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has no result on that behaviour scorecard. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [Alacritty](../../results/alacritty/osc8-hyperlinks.card.md) | [common-term · cross-checks only](../../results/common-term/osc8-hyperlinks.card.md) | [contour](../../results/contour/osc8-hyperlinks.card.md) | [foot](../../results/foot/osc8-hyperlinks.card.md) | [Ghostty](../../results/ghostty/osc8-hyperlinks.card.md) | [libghostty-vt](../../results/ghostty-vt/osc8-hyperlinks.card.md) | [kitty](../../results/kitty/osc8-hyperlinks.card.md) | [rio](../../results/rio/osc8-hyperlinks.card.md) | [st](../../results/st/osc8-hyperlinks.card.md) | [VT100 (emulated)](../../results/terminal-simulator-vt100/osc8-hyperlinks.card.md) | [tmux in xterm](../../results/tmux-in-xterm/osc8-hyperlinks.card.md) | [rxvt-unicode](../../results/urxvt/osc8-hyperlinks.card.md) | [WezTerm](../../results/wezterm/osc8-hyperlinks.card.md) | [wezterm-kitty-keyboard](../../results/wezterm-kitty-keyboard/osc8-hyperlinks.card.md) | [xterm](../../results/xterm/osc8-hyperlinks.card.md) | [xterm VT102](../../results/xterm-102/osc8-hyperlinks.card.md) | [xterm VT220](../../results/xterm-220/osc8-hyperlinks.card.md) | [xterm VT220 (8-bit)](../../results/xterm-220-8bit/osc8-hyperlinks.card.md) | [xterm VT220 (German)](../../results/xterm-220-nrcs/osc8-hyperlinks.card.md) | [xterm VT220 (UDK)](../../results/xterm-220-udk/osc8-hyperlinks.card.md) | [xterm VT320](../../results/xterm-320/osc8-hyperlinks.card.md) | [xterm VT420](../../results/xterm-420/osc8-hyperlinks.card.md) | [xterm VT520](../../results/xterm-520/osc8-hyperlinks.card.md) | [xterm VT525](../../results/xterm-525/osc8-hyperlinks.card.md) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [Closing a link twice leaves ordinary text](../osc8-hyperlinks/cells/close-already-closed/README.md) <sub>`osc8-hyperlinks/cells/close-already-closed`</sub> | [✅](../../results/alacritty/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) | [✅](../../results/common-term/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) | [✅](../../results/contour/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) | [✅](../../results/foot/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) | [✅](../../results/ghostty/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) | [✅](../../results/ghostty-vt/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) | [✅](../../results/kitty/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) | [✅](../../results/rio/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) | [🚫](../../results/st/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) | [🚫](../../results/terminal-simulator-vt100/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) | [✅](../../results/tmux-in-xterm/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) | [🚫](../../results/urxvt/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) | [✅](../../results/wezterm/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) | [✅](../../results/wezterm-kitty-keyboard/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) | [🚫](../../results/xterm/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) | [🚫](../../results/xterm-102/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) | [🚫](../../results/xterm-220/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) | [🚫](../../results/xterm-220-8bit/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) | [🚫](../../results/xterm-220-nrcs/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) | [🚫](../../results/xterm-220-udk/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) | [🚫](../../results/xterm-320/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) | [🚫](../../results/xterm-420/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) | [🚫](../../results/xterm-520/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) | [🚫](../../results/xterm-525/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-close-already-closed) |
| [Switching directly to a different link](../osc8-hyperlinks/cells/direct-switch-changes-target/README.md) <sub>`osc8-hyperlinks/cells/direct-switch-changes-target`</sub> | [✅](../../results/alacritty/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) | [✅](../../results/common-term/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) | [✅](../../results/contour/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) | [✅](../../results/foot/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) | [✅](../../results/ghostty/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) | [✅](../../results/ghostty-vt/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) | [✅](../../results/kitty/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) | [✅](../../results/rio/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) | [🚫](../../results/st/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) | [🚫](../../results/terminal-simulator-vt100/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) | [✅](../../results/tmux-in-xterm/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) | [🚫](../../results/urxvt/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) | [✅](../../results/wezterm/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) | [✅](../../results/wezterm-kitty-keyboard/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) | [🚫](../../results/xterm/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) | [🚫](../../results/xterm-102/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) | [🚫](../../results/xterm-220/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) | [🚫](../../results/xterm-220-8bit/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) | [🚫](../../results/xterm-220-nrcs/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) | [🚫](../../results/xterm-220-udk/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) | [🚫](../../results/xterm-320/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) | [🚫](../../results/xterm-420/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) | [🚫](../../results/xterm-520/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) | [🚫](../../results/xterm-525/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-direct-switch-changes-target) |
| [A link stops before the next letter](../osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor/README.md) <sub>`osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor`</sub> | [✅](../../results/alacritty/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | [✅](../../results/common-term/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | [✅](../../results/contour/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | [✅](../../results/foot/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | [✅](../../results/ghostty/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | [✅](../../results/ghostty-vt/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | [✅](../../results/kitty/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | [✅](../../results/rio/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | [🚫](../../results/st/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | [🚫](../../results/terminal-simulator-vt100/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | [✅](../../results/tmux-in-xterm/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | [🚫](../../results/urxvt/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | [✅](../../results/wezterm/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | [✅](../../results/wezterm-kitty-keyboard/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | [🚫](../../results/xterm/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | [🚫](../../results/xterm-102/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | [🚫](../../results/xterm-220/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | [🚫](../../results/xterm-220-8bit/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | [🚫](../../results/xterm-220-nrcs/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | [🚫](../../results/xterm-220-udk/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | [🚫](../../results/xterm-320/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | [🚫](../../results/xterm-420/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | [🚫](../../results/xterm-520/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) | [🚫](../../results/xterm-525/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor) |
| [Replacing a letter removes its old link](../osc8-hyperlinks/cells/overwrite-clears-link/README.md) <sub>`osc8-hyperlinks/cells/overwrite-clears-link`</sub> | [✅](../../results/alacritty/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) | [✅](../../results/common-term/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) | [✅](../../results/contour/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) | [✅](../../results/foot/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) | [✅](../../results/ghostty/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) | [✅](../../results/ghostty-vt/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) | [✅](../../results/kitty/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) | [✅](../../results/rio/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) | [🚫](../../results/st/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) | [🚫](../../results/terminal-simulator-vt100/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) | [✅](../../results/tmux-in-xterm/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) | [🚫](../../results/urxvt/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) | [✅](../../results/wezterm/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) | [✅](../../results/wezterm-kitty-keyboard/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) | [🚫](../../results/xterm/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) | [🚫](../../results/xterm-102/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) | [🚫](../../results/xterm-220/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) | [🚫](../../results/xterm-220-8bit/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) | [🚫](../../results/xterm-220-nrcs/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) | [🚫](../../results/xterm-220-udk/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) | [🚫](../../results/xterm-320/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) | [🚫](../../results/xterm-420/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) | [🚫](../../results/xterm-520/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) | [🚫](../../results/xterm-525/osc8-hyperlinks.card.md#osc8-hyperlinks-cells-overwrite-clears-link) |
| [Link instructions stay invisible](../osc8-hyperlinks/parser/st-keeps-control-text-invisible/README.md) <sub>`osc8-hyperlinks/parser/st-keeps-control-text-invisible`</sub> | [✅](../../results/alacritty/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | [✅](../../results/common-term/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | [✅](../../results/contour/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | [✅](../../results/foot/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | [✅](../../results/ghostty/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | [✅](../../results/ghostty-vt/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | [✅](../../results/kitty/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | [✅](../../results/rio/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | [✅](../../results/st/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | [❌](../../results/terminal-simulator-vt100/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | [✅](../../results/tmux-in-xterm/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | [✅](../../results/urxvt/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | [✅](../../results/wezterm/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | [✅](../../results/wezterm-kitty-keyboard/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | [✅](../../results/xterm/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | [✅](../../results/xterm-102/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | [✅](../../results/xterm-220/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | [✅](../../results/xterm-220-8bit/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | [✅](../../results/xterm-220-nrcs/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | [✅](../../results/xterm-220-udk/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | [✅](../../results/xterm-320/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | [✅](../../results/xterm-420/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | [✅](../../results/xterm-520/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) | [✅](../../results/xterm-525/osc8-hyperlinks.card.md#osc8-hyperlinks-parser-st-keeps-control-text-invisible) |
| gave a definite result | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 |

See also: [the behaviours of OSC 8 hyperlinks](../README.md#osc8-hyperlinks) · [overview](../../README.md) · [test coverage](../coverage.md)

</details>
