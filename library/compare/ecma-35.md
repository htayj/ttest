# ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)

[About](#about) · [Behaviours](#behaviours) · [Results for 24 terminals](#results)

<a id="about"></a>

## About

ECMA-35 lets the same character code draw a letter in one part of a screen and a piece of a border in another. The sender tells the terminal which character set to use.

### History

Ecma first published the standard in December 1971. The sixth edition, published in December 1994, matches ISO/IEC 2022:1994. DEC used the scheme on the VT100 for national characters and line drawing.

### Why it matters

A seven-bit connection has little room for extra symbols. A program can assign character sets to slots called G0 to G3. It can then select a set for a run of text or borrow one character from another set.

### In use today

Terminal menus still use DEC Special Graphics. In that set the letter q draws a horizontal line. If an application exits without switching back, the next shell prompt may contain pieces of a box.

### References

- [ECMA-35, 6th edition](https://ecma-international.org/publications-and-standards/standards/ecma-35/)

<a id="behaviours"></a>

## Tested behaviours

The tests cover 8 behaviours. Captures come from passing runs. Illustrations show the expected screen or the messages exchanged.

<a id="from-ecma-35"></a>

### Defined in ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)

[Designating character sets](#from-ecma-35-area-designation) · [Invoking character sets](#from-ecma-35-area-invocation)

<a id="from-ecma-35-area-designation"></a>

#### Designating character sets

- [Switching the main character set](#b-ecma-35-designation-scs-into-g0-takes-effect-at-once)
- [Loading the second character set does not switch to it](#b-ecma-35-designation-scs-into-g1-waits-for-shift-out)
- [Flipping between the two character sets](#b-ecma-35-designation-locking-shifts-invoke-g0-and-g1)
- [Switching sets does not forget what was loaded](#b-ecma-35-designation-designation-survives-locking-shifts)

<a id="b-ecma-35-designation-scs-into-g0-takes-effect-at-once"></a>

##### [Switching the main character set](../ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md)

A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. A program can put a different set into G0, such as the DEC line-drawing set, and the very next characters it sends are shown from that set; putting ASCII back returns to ordinary letters.

**In practice.** A simple box-drawing routine loads the line-drawing set straight into G0, sends lowercase letters to paint a top border, and loads ASCII back for the text inside.

**Expected result.** Row 6 shows a horizontal line of line-drawing segments followed by the word ascii in ordinary letters: the line was written as the letter q after the line-drawing set was put into G0, and ascii after ASCII was put back. When the switch is ignored, row 6 reads qqqqqqqqqqascii; when it is not undone, the word ascii is garbled into line pieces.

![Correct result for “Switching the main character set”](../ecma-35/designation/scs-into-g0-takes-effect-at-once/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](ecma-35/_tests-1.md#c-ff75b1102146)

<a id="b-ecma-35-designation-scs-into-g1-waits-for-shift-out"></a>

##### [Loading the second character set does not switch to it](../ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md)

The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. Loading it changes nothing on its own; the terminal switches to it only when the program sends the "shift out" control. Programs load G1 once at start-up and then flip between the two sets cheaply.

**In practice.** A full-screen program preloads line-drawing pieces into slot G1 during startup while plain startup text continues printing normally from G0.

**Expected result.** Row 6 reads qqqqqqqqqq in ordinary letters: the line-drawing set was loaded into G1 just before, but no shift was sent. Row 8 shows a horizontal line: the same q's written after the shift-out control. When loading G1 switches sets immediately, row 6 is a line too; when shift-out is ignored, row 8 shows q's.

![Correct result for “Loading the second character set does not switch to it”](../ecma-35/designation/scs-into-g1-waits-for-shift-out/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](ecma-35/_tests-1.md#c-01872c2c9c20)

<a id="b-ecma-35-designation-locking-shifts-invoke-g0-and-g1"></a>

##### [Flipping between the two character sets](../ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md)

With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. The switch stays in effect for every following character, so a program can draw a whole frame and then return to text with two single-byte controls.

**In practice.** Once slot G1 holds line-drawing pieces, a file manager flips between vertical frame bars and filenames using one shift-out byte and one shift-in byte per span.

**Expected result.** Row 6 alternates: a short line, the word text, another short line, the word text. Each line was written as q's after shift-out and each word after shift-in, with line drawing in G1 and ASCII in G0. When the shifts are ignored, the row reads qqqqtextqqqqtext; when shift-in does not switch back, the words are garbled into line pieces.

![Correct result for “Flipping between the two character sets”](../ecma-35/designation/locking-shifts-invoke-g0-and-g1/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](ecma-35/_tests-1.md#c-54472988558f)

<a id="b-ecma-35-designation-designation-survives-locking-shifts"></a>

##### [Switching sets does not forget what was loaded](../ecma-35/designation/designation-survives-locking-shifts/README.md)

Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. Programs load the set once and rely on it staying loaded.

**In practice.** A monitor can alternate between a chart and its labels on every refresh. It only has to load the line-drawing set once.

**Expected result.** Rows 6, 7 and 8 each show a short horizontal line: each was written as q's after a shift-out, with shift-ins and shift-outs in between but the line-drawing set loaded into G1 only once, before row 6. Row 10 reads qqqq in ordinary letters: ASCII was loaded into G1 before it. When a shift forgets the loaded set, rows 7 and 8 show q's.

![Correct result for “Switching sets does not forget what was loaded”](../ecma-35/designation/designation-survives-locking-shifts/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](ecma-35/_tests-1.md#c-78b367af22ef)

<a id="from-ecma-35-area-invocation"></a>

#### Invoking character sets

- [Using character slot G2 until switching back](#b-ecma-35-invocation-ls2-invokes-g2-until-shift-in)
- [Using character slot G2 for just one character](#b-ecma-35-invocation-ss2-invokes-g2-for-one-character)
- [Using character slot G3 until switching back](#b-ecma-35-invocation-ls3-invokes-g3-until-shift-in)
- [Using character slot G3 for just one character](#b-ecma-35-invocation-ss3-invokes-g3-for-one-character)

<a id="b-ecma-35-invocation-ls2-invokes-g2-until-shift-in"></a>

##### [Using character slot G2 until switching back](../ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md)

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**In practice.** A multilingual form keeping plain ASCII in G0 and box pieces in G1 can load accented letters into G2 and switch to G2 across a whole paragraph.

**Expected result.** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Correct result for “Using character slot G2 until switching back”](../../results/media/3d/3d4d718e40e7ef47142fc68949cd947d86680fd6888ba9a063c5578c726abdb8.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](ecma-35/_tests-1.md#c-065f05b8decc)

<a id="b-ecma-35-invocation-ss2-invokes-g2-for-one-character"></a>

##### [Using character slot G2 for just one character](../ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md)

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**In practice.** With ordinary text selected in G0, a program can borrow one accented letter from G2. The following letter comes from G0 automatically.

**Expected result.** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Correct result for “Using character slot G2 for just one character”](../../results/media/5d/5d83b3c4c62873ade3e4d8696af5ed2a30c3d3dad2b11c697d402c868a6b4bfc.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](ecma-35/_tests-1.md#c-0df31221b3aa)

<a id="b-ecma-35-invocation-ls3-invokes-g3-until-shift-in"></a>

##### [Using character slot G3 until switching back](../ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md)

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**In practice.** A technical display holding a custom symbol set in G3 can switch to G3 across a circuit diagram while keeping G0, G1, and G2 undisturbed.

**Expected result.** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Correct result for “Using character slot G3 until switching back”](../../results/media/a9/a93986ca805a516f26610093d238936a9426c5df0b5c880fdeed35152e1e2bcb.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](ecma-35/_tests-1.md#c-4aa269e54b14)

<a id="b-ecma-35-invocation-ss3-invokes-g3-for-one-character"></a>

##### [Using character slot G3 for just one character](../ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md)

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**In practice.** Printing one special currency or maths symbol from G3 inside plain text takes a single shift before that byte and needs no restore sequence afterwards.

**Expected result.** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Correct result for “Using character slot G3 for just one character”](../../results/media/ea/ea4c5d5d4e6d80bffca8a81feb6410934c4af2b8bad1654f72aaa7c4209d2f21.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](ecma-35/_tests-1.md#c-586597420c0b)

<a id="results"></a>

## Results

**[Compare individual tests](ecma-35/_tests-1.md)** · [All targets](../../README.md). Select a terminal for its results or a count to see those tests.

| Terminal | Passed / applicable | Failed | Unsupported | Inconclusive | Blocked |
|---|--:|--:|--:|--:|--:|
| [Alacritty](ecma-35/alacritty.md) | [12/20](ecma-35/alacritty.md) | [8](ecma-35/alacritty.md#tests-failed) | 0 | 0 | 0 |
| [common-term (cross-check)](ecma-35/common-term.md) | [20/20](ecma-35/common-term.md) | 0 | 0 | 0 | 0 |
| [contour](ecma-35/contour.md) | [20/20](ecma-35/contour.md) | 0 | 0 | 0 | 0 |
| [foot](ecma-35/foot.md) | [20/20](ecma-35/foot.md) | 0 | 0 | 0 | 0 |
| [Ghostty](ecma-35/ghostty.md) | [20/20](ecma-35/ghostty.md) | 0 | 0 | 0 | 0 |
| [libghostty-vt (engine)](ecma-35/ghostty-vt.md) | [20/20](ecma-35/ghostty-vt.md) | 0 | 0 | 0 | 0 |
| [kitty](ecma-35/kitty.md) | [12/20](ecma-35/kitty.md) | [8](ecma-35/kitty.md#tests-failed) | 0 | 0 | 0 |
| [rio](ecma-35/rio.md) | [12/20](ecma-35/rio.md) | [8](ecma-35/rio.md#tests-failed) | 0 | 0 | 0 |
| [st](ecma-35/st.md) | [16/20](ecma-35/st.md) | [4](ecma-35/st.md#tests-failed) | 0 | 0 | 0 |
| [VT100 (emulated)](ecma-35/terminal-simulator-vt100.md) | [12/20](ecma-35/terminal-simulator-vt100.md) | [8](ecma-35/terminal-simulator-vt100.md#tests-failed) | 0 | 0 | 0 |
| [tmux in xterm](ecma-35/tmux-in-xterm.md) | [12/20](ecma-35/tmux-in-xterm.md) | [8](ecma-35/tmux-in-xterm.md#tests-failed) | 0 | 0 | 0 |
| [rxvt-unicode](ecma-35/urxvt.md) | [16/20](ecma-35/urxvt.md) | [4](ecma-35/urxvt.md#tests-failed) | 0 | 0 | 0 |
| [WezTerm](ecma-35/wezterm.md) | [12/20](ecma-35/wezterm.md) | [8](ecma-35/wezterm.md#tests-failed) | 0 | 0 | 0 |
| [WezTerm (kitty keys)](ecma-35/wezterm-kitty-keyboard.md) | [12/20](ecma-35/wezterm-kitty-keyboard.md) | [8](ecma-35/wezterm-kitty-keyboard.md#tests-failed) | 0 | 0 | 0 |
| [xterm](ecma-35/xterm.md) | [20/20](ecma-35/xterm.md) | 0 | 0 | 0 | 0 |
| [xterm VT102](ecma-35/xterm-102.md) | [12/20](ecma-35/xterm-102.md) | [8](ecma-35/xterm-102.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT220](ecma-35/xterm-220.md) | [20/20](ecma-35/xterm-220.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (8-bit)](ecma-35/xterm-220-8bit.md) | [20/20](ecma-35/xterm-220-8bit.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (German)](ecma-35/xterm-220-nrcs.md) | [20/20](ecma-35/xterm-220-nrcs.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (UDK)](ecma-35/xterm-220-udk.md) | [20/20](ecma-35/xterm-220-udk.md) | 0 | 0 | 0 | 0 |
| [xterm VT320](ecma-35/xterm-320.md) | [20/20](ecma-35/xterm-320.md) | 0 | 0 | 0 | 0 |
| [xterm VT420](ecma-35/xterm-420.md) | [20/20](ecma-35/xterm-420.md) | 0 | 0 | 0 | 0 |
| [xterm VT520](ecma-35/xterm-520.md) | [20/20](ecma-35/xterm-520.md) | 0 | 0 | 0 | 0 |
| [xterm VT525](ecma-35/xterm-525.md) | [20/20](ecma-35/xterm-525.md) | 0 | 0 | 0 | 0 |

The total includes unsupported, blocked and inconclusive tests. Unsupported applies to the requested feature or report. A blocked test lacked a prerequisite, confirmed input or a usable run. An inconclusive test ran without enough evidence for a verdict. Tests that do not apply to a configuration are excluded.

<details><summary>Compare whole behaviours from direct runs</summary>

A behaviour can involve several tests. This table groups them by behaviour and shows runs made for this standard. The totals above also count identical tests that the same terminal ran for other standards.

Each row is one behaviour that the ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition) scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). Every cell comes from that column's own scorecard; nothing is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has no result on that behaviour scorecard. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [Alacritty](../../results/alacritty/ecma-35.card.md) | [common-term · cross-checks only](../../results/common-term/ecma-35.card.md) | [contour](../../results/contour/ecma-35.card.md) | [foot](../../results/foot/ecma-35.card.md) | [Ghostty](../../results/ghostty/ecma-35.card.md) | [libghostty-vt](../../results/ghostty-vt/ecma-35.card.md) | [kitty](../../results/kitty/ecma-35.card.md) | [rio](../../results/rio/ecma-35.card.md) | [st](../../results/st/ecma-35.card.md) | [VT100 (emulated)](../../results/terminal-simulator-vt100/ecma-35.card.md) | [tmux in xterm](../../results/tmux-in-xterm/ecma-35.card.md) | [rxvt-unicode](../../results/urxvt/ecma-35.card.md) | [WezTerm](../../results/wezterm/ecma-35.card.md) | [wezterm-kitty-keyboard](../../results/wezterm-kitty-keyboard/ecma-35.card.md) | [xterm](../../results/xterm/ecma-35.card.md) | [xterm VT102](../../results/xterm-102/ecma-35.card.md) | [xterm VT220](../../results/xterm-220/ecma-35.card.md) | [xterm VT220 (8-bit)](../../results/xterm-220-8bit/ecma-35.card.md) | [xterm VT220 (German)](../../results/xterm-220-nrcs/ecma-35.card.md) | [xterm VT220 (UDK)](../../results/xterm-220-udk/ecma-35.card.md) | [xterm VT320](../../results/xterm-320/ecma-35.card.md) | [xterm VT420](../../results/xterm-420/ecma-35.card.md) | [xterm VT520](../../results/xterm-520/ecma-35.card.md) | [xterm VT525](../../results/xterm-525/ecma-35.card.md) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [Switching the main character set](../ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md) <sub>`ecma-35/designation/scs-into-g0-takes-effect-at-once`</sub> | [❔ not every required step measured](../../results/alacritty/ecma-35.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/common-term/ecma-35.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/contour/ecma-35.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [❔ not every required step measured](../../results/foot/ecma-35.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/ghostty/ecma-35.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/ghostty-vt/ecma-35.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [❔ not every required step measured](../../results/kitty/ecma-35.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/rio/ecma-35.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/st/ecma-35.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/tmux-in-xterm/ecma-35.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/urxvt/ecma-35.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [❔ not every required step measured](../../results/wezterm/ecma-35.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/wezterm-kitty-keyboard/ecma-35.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) |  | [❔ not every required step measured](../../results/xterm-102/ecma-35.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) |  | [❔ not every required step measured](../../results/xterm-220-8bit/ecma-35.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/xterm-220-nrcs/ecma-35.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) | [✅](../../results/xterm-220-udk/ecma-35.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) |  |  |  | [✅](../../results/xterm-525/ecma-35.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) |
| [Loading the second character set does not switch to it](../ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md) <sub>`ecma-35/designation/scs-into-g1-waits-for-shift-out`</sub> | [❔ not every required step measured](../../results/alacritty/ecma-35.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) | [✅](../../results/common-term/ecma-35.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) | [✅](../../results/contour/ecma-35.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) | [❔ not every required step measured](../../results/foot/ecma-35.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) | [✅](../../results/ghostty/ecma-35.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) | [✅](../../results/ghostty-vt/ecma-35.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) | [❔ not every required step measured](../../results/kitty/ecma-35.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) | [✅](../../results/rio/ecma-35.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) | [✅](../../results/st/ecma-35.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) | [✅](../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) | [✅](../../results/tmux-in-xterm/ecma-35.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) | [✅](../../results/urxvt/ecma-35.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) | [❔ not every required step measured](../../results/wezterm/ecma-35.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) | [✅](../../results/wezterm-kitty-keyboard/ecma-35.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) |  | [❔ not every required step measured](../../results/xterm-102/ecma-35.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) |  | [❔ not every required step measured](../../results/xterm-220-8bit/ecma-35.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) | [✅](../../results/xterm-220-nrcs/ecma-35.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) | [✅](../../results/xterm-220-udk/ecma-35.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) |  | [❔ not every required step measured](../../results/xterm-420/ecma-35.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) |  | [✅](../../results/xterm-525/ecma-35.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) |
| [Flipping between the two character sets](../ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md) <sub>`ecma-35/designation/locking-shifts-invoke-g0-and-g1`</sub> | [❔ not every required step measured](../../results/alacritty/ecma-35.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/common-term/ecma-35.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/contour/ecma-35.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [❔ not every required step measured](../../results/foot/ecma-35.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/ghostty/ecma-35.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/ghostty-vt/ecma-35.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [❔ not every required step measured](../../results/kitty/ecma-35.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/rio/ecma-35.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/st/ecma-35.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/tmux-in-xterm/ecma-35.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/urxvt/ecma-35.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [❔ not every required step measured](../../results/wezterm/ecma-35.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/wezterm-kitty-keyboard/ecma-35.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) |  | [❔ not every required step measured](../../results/xterm-102/ecma-35.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) |  | [❔ not every required step measured](../../results/xterm-220-8bit/ecma-35.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/xterm-220-nrcs/ecma-35.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | [✅](../../results/xterm-220-udk/ecma-35.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) |  | [❔ not every required step measured](../../results/xterm-420/ecma-35.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) |  | [✅](../../results/xterm-525/ecma-35.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) |
| [Switching sets does not forget what was loaded](../ecma-35/designation/designation-survives-locking-shifts/README.md) <sub>`ecma-35/designation/designation-survives-locking-shifts`</sub> | [❔ not every required step measured](../../results/alacritty/ecma-35.card.md#ecma-35-designation-designation-survives-locking-shifts) | [✅](../../results/common-term/ecma-35.card.md#ecma-35-designation-designation-survives-locking-shifts) | [✅](../../results/contour/ecma-35.card.md#ecma-35-designation-designation-survives-locking-shifts) | [❔ not every required step measured](../../results/foot/ecma-35.card.md#ecma-35-designation-designation-survives-locking-shifts) | [✅](../../results/ghostty/ecma-35.card.md#ecma-35-designation-designation-survives-locking-shifts) | [✅](../../results/ghostty-vt/ecma-35.card.md#ecma-35-designation-designation-survives-locking-shifts) | [❔ not every required step measured](../../results/kitty/ecma-35.card.md#ecma-35-designation-designation-survives-locking-shifts) | [✅](../../results/rio/ecma-35.card.md#ecma-35-designation-designation-survives-locking-shifts) | [✅](../../results/st/ecma-35.card.md#ecma-35-designation-designation-survives-locking-shifts) | [✅](../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-designation-designation-survives-locking-shifts) | [✅](../../results/tmux-in-xterm/ecma-35.card.md#ecma-35-designation-designation-survives-locking-shifts) | [✅](../../results/urxvt/ecma-35.card.md#ecma-35-designation-designation-survives-locking-shifts) | [❔ not every required step measured](../../results/wezterm/ecma-35.card.md#ecma-35-designation-designation-survives-locking-shifts) | [✅](../../results/wezterm-kitty-keyboard/ecma-35.card.md#ecma-35-designation-designation-survives-locking-shifts) |  | [❔ not every required step measured](../../results/xterm-102/ecma-35.card.md#ecma-35-designation-designation-survives-locking-shifts) |  | [❔ not every required step measured](../../results/xterm-220-8bit/ecma-35.card.md#ecma-35-designation-designation-survives-locking-shifts) | [✅](../../results/xterm-220-nrcs/ecma-35.card.md#ecma-35-designation-designation-survives-locking-shifts) | [✅](../../results/xterm-220-udk/ecma-35.card.md#ecma-35-designation-designation-survives-locking-shifts) |  | [❔ not every required step measured](../../results/xterm-420/ecma-35.card.md#ecma-35-designation-designation-survives-locking-shifts) |  | [✅](../../results/xterm-525/ecma-35.card.md#ecma-35-designation-designation-survives-locking-shifts) |
| [Using character slot G2 until switching back](../ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md) <sub>`ecma-35/invocation/ls2-invokes-g2-until-shift-in`</sub> | [❌](../../results/alacritty/ecma-35.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | [✅](../../results/common-term/ecma-35.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | [✅](../../results/contour/ecma-35.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | [❔ not every required step measured](../../results/foot/ecma-35.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | [✅](../../results/ghostty/ecma-35.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | [✅](../../results/ghostty-vt/ecma-35.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | [❌](../../results/kitty/ecma-35.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | [❌](../../results/rio/ecma-35.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | [✅](../../results/st/ecma-35.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | [❌](../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | [❌](../../results/tmux-in-xterm/ecma-35.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | [✅](../../results/urxvt/ecma-35.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | [❌](../../results/wezterm/ecma-35.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | [❌](../../results/wezterm-kitty-keyboard/ecma-35.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | [✅](../../results/xterm/ecma-35.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | [❌](../../results/xterm-102/ecma-35.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | [✅](../../results/xterm-220/ecma-35.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | [✅](../../results/xterm-220-8bit/ecma-35.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | [✅](../../results/xterm-220-nrcs/ecma-35.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | [✅](../../results/xterm-220-udk/ecma-35.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | [✅](../../results/xterm-320/ecma-35.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) |  | [✅](../../results/xterm-520/ecma-35.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | [✅](../../results/xterm-525/ecma-35.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) |
| [Using character slot G2 for just one character](../ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md) <sub>`ecma-35/invocation/ss2-invokes-g2-for-one-character`</sub> | [❌](../../results/alacritty/ecma-35.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) | [✅](../../results/common-term/ecma-35.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) | [✅](../../results/contour/ecma-35.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) | [❔ not every required step measured](../../results/foot/ecma-35.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) | [✅](../../results/ghostty/ecma-35.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) | [✅](../../results/ghostty-vt/ecma-35.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) | [❌](../../results/kitty/ecma-35.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) | [❌](../../results/rio/ecma-35.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) | [❌](../../results/st/ecma-35.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) | [❌](../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) | [❌](../../results/tmux-in-xterm/ecma-35.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) | [❌](../../results/urxvt/ecma-35.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) | [❌](../../results/wezterm/ecma-35.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) | [❌](../../results/wezterm-kitty-keyboard/ecma-35.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) | [✅](../../results/xterm/ecma-35.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) | [❌](../../results/xterm-102/ecma-35.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) | [✅](../../results/xterm-220/ecma-35.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) | [✅](../../results/xterm-220-8bit/ecma-35.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) | [✅](../../results/xterm-220-nrcs/ecma-35.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) | [✅](../../results/xterm-220-udk/ecma-35.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) | [✅](../../results/xterm-320/ecma-35.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) |  | [✅](../../results/xterm-520/ecma-35.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) | [✅](../../results/xterm-525/ecma-35.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) |
| [Using character slot G3 until switching back](../ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md) <sub>`ecma-35/invocation/ls3-invokes-g3-until-shift-in`</sub> | [❌](../../results/alacritty/ecma-35.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | [✅](../../results/common-term/ecma-35.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | [✅](../../results/contour/ecma-35.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | [❔ not every required step measured](../../results/foot/ecma-35.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | [✅](../../results/ghostty/ecma-35.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | [✅](../../results/ghostty-vt/ecma-35.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | [❌](../../results/kitty/ecma-35.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | [❌](../../results/rio/ecma-35.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | [✅](../../results/st/ecma-35.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | [❌](../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | [❌](../../results/tmux-in-xterm/ecma-35.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | [✅](../../results/urxvt/ecma-35.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | [❌](../../results/wezterm/ecma-35.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | [❌](../../results/wezterm-kitty-keyboard/ecma-35.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | [✅](../../results/xterm/ecma-35.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | [❌](../../results/xterm-102/ecma-35.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | [✅](../../results/xterm-220/ecma-35.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | [✅](../../results/xterm-220-8bit/ecma-35.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | [✅](../../results/xterm-220-nrcs/ecma-35.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | [✅](../../results/xterm-220-udk/ecma-35.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | [✅](../../results/xterm-320/ecma-35.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) |  | [✅](../../results/xterm-520/ecma-35.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | [✅](../../results/xterm-525/ecma-35.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) |
| [Using character slot G3 for just one character](../ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md) <sub>`ecma-35/invocation/ss3-invokes-g3-for-one-character`</sub> | [❌](../../results/alacritty/ecma-35.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) | [✅](../../results/common-term/ecma-35.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) | [✅](../../results/contour/ecma-35.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) | [❔ not every required step measured](../../results/foot/ecma-35.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) | [✅](../../results/ghostty/ecma-35.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) | [✅](../../results/ghostty-vt/ecma-35.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) | [❌](../../results/kitty/ecma-35.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) | [❌](../../results/rio/ecma-35.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) | [❌](../../results/st/ecma-35.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) | [❌](../../results/terminal-simulator-vt100/ecma-35.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) | [❌](../../results/tmux-in-xterm/ecma-35.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) | [❌](../../results/urxvt/ecma-35.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) | [❌](../../results/wezterm/ecma-35.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) | [❌](../../results/wezterm-kitty-keyboard/ecma-35.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) | [✅](../../results/xterm/ecma-35.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) | [❌](../../results/xterm-102/ecma-35.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) | [✅](../../results/xterm-220/ecma-35.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) | [✅](../../results/xterm-220-8bit/ecma-35.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) | [✅](../../results/xterm-220-nrcs/ecma-35.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) | [✅](../../results/xterm-220-udk/ecma-35.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) | [✅](../../results/xterm-320/ecma-35.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) |  | [✅](../../results/xterm-520/ecma-35.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) | [✅](../../results/xterm-525/ecma-35.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) |
| gave a definite result | 4 of 8 | 8 of 8 | 8 of 8 | 0 of 8 | 8 of 8 | 8 of 8 | 4 of 8 | 8 of 8 | 8 of 8 | 8 of 8 | 8 of 8 | 8 of 8 | 4 of 8 | 8 of 8 | 4 of 8 | 4 of 8 | 4 of 8 | 4 of 8 | 8 of 8 | 8 of 8 | 4 of 8 | 0 of 8 | 4 of 8 | 8 of 8 |

See also: [the behaviours of ECMA-35 / ISO/IEC 2022 Character Code Structure and Extension Techniques (6th edition)](../README.md#ecma-35) · [overview](../../README.md) · [test coverage](../coverage.md)

</details>
