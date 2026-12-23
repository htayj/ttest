# XTerm identification and state queries (XTGETTCAP, XTVERSION, XTREPORTSGR, XTCHECKSUM)

[About](#about) · [Behaviours](#behaviours) · [Results for 24 terminals](#results)

<a id="about"></a>

## About

These queries let a program ask a running terminal for its name, version, capabilities or current screen attributes.

### History

In 2000 xterm added a command called XTGETTCAP so an application could ask the terminal for information such as the number of colours it supports. Later additions included reports on the text attributes shared by a rectangle of cells and a version query, XTVERSION, in April 2020.

### Why it matters

A remote computer may have an old terminal description or none at all. Asking for the byte sequence assigned to a particular key can give an application a more useful answer than a name such as xterm-256color.

### In use today

The tests include an unknown capability as well as a known one. A negative reply tells the caller that the terminal understood the question and had no value to give.

### References

- [xterm change log](https://invisible-island.net/xterm/xterm.log.html)
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.html)

<a id="behaviours"></a>

## Tested behaviours

The tests cover 5 behaviours. Captures come from passing runs. Illustrations show the expected screen or the messages exchanged.

<a id="from-xterm-queries"></a>

### Defined in XTerm identification and state queries (XTGETTCAP, XTVERSION, XTREPORTSGR, XTCHECKSUM)

[Checksums](#from-xterm-queries-area-checksum) · [Queries](#from-xterm-queries-area-queries)

<a id="from-xterm-queries-area-checksum"></a>

#### Checksums

<a id="b-xterm-queries-checksum-xtchecksum-bit-one-stops-negation"></a>

##### [Switching how the screen checksum is worked out](../xterm-queries/checksum/xtchecksum-bit-one-stops-negation/README.md)

A terminal can add up the character codes in a rectangle of the screen and report the total, a checksum that test programs use to check what is on the screen. By default xterm reports the total turned negative, as DEC's VT420 did; a program can ask for the plain total instead and switch back afterwards. Programs that compare checksums across terminals need to know which way the total is reported.

**In practice.** A test program that adds up character codes itself can compare the total directly with xterm’s reply once it switches off the usual minus sign.

**Expected result.** An A was written on row 15 and the terminal was asked three times for the checksum of that one cell. First the default, which must read ESC P 1 ! ~ F F B F ESC \\ (the negative total); then, after switching to the plain total, ESC P 2 ! ~ 0 0 4 1 ESC \\ (41 is the code of A); then, after switching back, ESC P 3 ! ~ F F B F ESC \\ again. Each "Terminal answered:" line must match the "Correct answer:" line above it. The same number in all three answers means the switch did nothing; "(no answer)" means the terminal does not report checksums at all.

![Correct result for “Switching how the screen checksum is worked out”](../xterm-queries/checksum/xtchecksum-bit-one-stops-negation/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 2 tests](xterm-queries/_tests-1.md#c-15df344c3c3a)

<a id="from-xterm-queries-area-queries"></a>

#### Queries

- [Asking the terminal for its name and version](#b-xterm-queries-queries-xtversion-reports-name-and-version)
- [Asking the terminal for one of its capabilities by name](#b-xterm-queries-queries-xtgettcap-answers-known-capability)
- [Being told plainly that a capability is unknown](#b-xterm-queries-queries-xtgettcap-rejects-unknown-capability)
- [Asking which text styles a stretch of the screen has](#b-xterm-queries-queries-xtreportsgr-reports-common-attributes)

<a id="b-xterm-queries-queries-xtversion-reports-name-and-version"></a>

##### [Asking the terminal for its name and version](../xterm-queries/queries/xtversion-reports-name-and-version/README.md)

A program can ask the terminal which program it is and which version it runs, and the terminal answers with a short coded reply that spells out its name, for example XTerm(412). Editors and terminal libraries use the answer to switch features on or to work around a bug in one particular version, which the older device-identification replies cannot tell apart.

**In practice.** Over a remote connection where the environment variable says only a generic terminal type, a multiplexer asks the terminal for its exact program name and version number.

**Expected result.** The terminal was asked for its name and version. The line "Terminal answered:" shows the reply character by character: it starts with ESC P &gt; |, then comes the terminal's name and version, and it ends with ESC \\. xterm 412 answers ESC P &gt; | X T e r m ( 4 1 2 ) ESC \\, the same as the line "Correct answer:" above it. Another terminal names itself instead, but the reply must still start with ESC P &gt; | and end with ESC \\. "(no answer)" means the terminal does not support the question.

![Correct result for “Asking the terminal for its name and version”](../xterm-queries/queries/xtversion-reports-name-and-version/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 3 tests](xterm-queries/_tests-1.md#c-3474498655b4)

<a id="b-xterm-queries-queries-xtgettcap-answers-known-capability"></a>

##### [Asking the terminal for one of its capabilities by name](../xterm-queries/queries/xtgettcap-answers-known-capability/README.md)

Instead of trusting a database of terminal descriptions that may be out of date, a program can ask the terminal itself about a capability, such as how many colours it can show. The terminal answers with the capability's name and its value, both spelled as hexadecimal digits. Editors such as vim use this to learn what the terminal really supports.

**In practice.** A remote editor can use the colour count to choose between a simple eight-colour theme and one with several shades of grey for comments.

**Expected result.** The terminal was asked how many colours it has (the capability Co, sent as the hexadecimal digits 4 3 6 f). The line "Terminal answered:" must start like the line "Correct answer:" above it: ESC P 1 + r, the name 4 3 6 f again, then =. After the = comes the number of colours in hexadecimal digits; xterm with 256 colours sends 3 2 3 5 3 6, the digits of "256", and the reply ends with ESC \\. A reply starting ESC P 0 + r means the terminal claims not to know the name; "(no answer)" means it does not support the question.

![Correct result for “Asking the terminal for one of its capabilities by name”](../xterm-queries/queries/xtgettcap-answers-known-capability/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 3 tests](xterm-queries/_tests-1.md#c-c63bf6ff5468)

<a id="b-xterm-queries-queries-xtgettcap-rejects-unknown-capability"></a>

##### [Being told plainly that a capability is unknown](../xterm-queries/queries/xtgettcap-rejects-unknown-capability/README.md)

When a program asks the terminal about a capability it does not know, the terminal should say so with a short "invalid" reply rather than stay silent. A program that gets no reply has to wait for a timeout before it can go on, so a clear refusal keeps start-up fast.

**In practice.** Answering an unknown capability name promptly with a not-found reply lets a program send several capability questions at startup without waiting on a timeout.

**Expected result.** The terminal was asked about a capability called zz, which no terminal has (sent as the hexadecimal digits 7 a 7 a). The line "Terminal answered:" must read ESC P 0 + r ESC \\, like the line "Correct answer:" above it; the 0 after ESC P means "not known". A reply with 1 instead of 0 claims a capability that does not exist, and "(no answer)" means the terminal left the question unanswered.

![Correct result for “Being told plainly that a capability is unknown”](../xterm-queries/queries/xtgettcap-rejects-unknown-capability/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 2 tests](xterm-queries/_tests-1.md#c-44993203a015)

<a id="b-xterm-queries-queries-xtreportsgr-reports-common-attributes"></a>

##### [Asking which text styles a stretch of the screen has](../xterm-queries/queries/xtreportsgr-reports-common-attributes/README.md)

A program can ask the terminal which styles, such as bold or underline, are used by the text in a given rectangle of the screen. The answer lists only the styles that every character in the rectangle has in common. Test programs use it to check that text was drawn in the right style without looking at the screen.

**In practice.** An automated display check asks which text styles apply across a heading row to confirm every letter is bold and underlined without taking a screenshot.

**Expected result.** Row 5 holds AB in bold underlined letters followed by a plain C. The terminal was asked twice which styles the characters share. For A and B together the line "Terminal answered:" must read ESC \[ 0 ; 1 ; 4 m (bold is 1, underline is 4). For A, B and C together it must read ESC \[ 0 m, because the plain C shares no style with them. Each answer sits under its "Correct answer:" line; a different reply means the terminal reports styles the letters do not share, or misses ones they do.

![Correct result for “Asking which text styles a stretch of the screen has”](../xterm-queries/queries/xtreportsgr-reports-common-attributes/exemplar.png)

*Passing demo on **xterm acting as a VT420**.*

[Compare terminals on 3 tests](xterm-queries/_tests-1.md#c-ca9e0ed601cc)

<a id="results"></a>

## Results

**[Compare individual tests](xterm-queries/_tests-1.md)** · [All targets](../../README.md). Select a terminal for its results or a count to see those tests.

| Terminal | Passed / applicable | Failed | Unsupported | Inconclusive | Blocked |
|---|--:|--:|--:|--:|--:|
| [Alacritty](xterm-queries/alacritty.md) | [0/13](xterm-queries/alacritty.md) | 0 | [13](xterm-queries/alacritty.md#tests-unsupported) | 0 | 0 |
| [common-term (cross-check)](xterm-queries/common-term.md) | [5/13](xterm-queries/common-term.md) | [3](xterm-queries/common-term.md#tests-failed) | [5](xterm-queries/common-term.md#tests-unsupported) | 0 | 0 |
| [contour](xterm-queries/contour.md) | [7/13](xterm-queries/contour.md) | [3](xterm-queries/contour.md#tests-failed) | [3](xterm-queries/contour.md#tests-unsupported) | 0 | 0 |
| [foot](xterm-queries/foot.md) | [8/13](xterm-queries/foot.md) | 0 | [5](xterm-queries/foot.md#tests-unsupported) | 0 | 0 |
| [Ghostty](xterm-queries/ghostty.md) | [5/13](xterm-queries/ghostty.md) | [3](xterm-queries/ghostty.md#tests-failed) | [5](xterm-queries/ghostty.md#tests-unsupported) | 0 | 0 |
| [libghostty-vt (engine)](xterm-queries/ghostty-vt.md) | [3/13](xterm-queries/ghostty-vt.md) | 0 | [10](xterm-queries/ghostty-vt.md#tests-unsupported) | 0 | 0 |
| [kitty](xterm-queries/kitty.md) | [8/13](xterm-queries/kitty.md) | 0 | [5](xterm-queries/kitty.md#tests-unsupported) | 0 | 0 |
| [rio](xterm-queries/rio.md) | [5/13](xterm-queries/rio.md) | [3](xterm-queries/rio.md#tests-failed) | [5](xterm-queries/rio.md#tests-unsupported) | 0 | 0 |
| [st](xterm-queries/st.md) | [0/13](xterm-queries/st.md) | 0 | [13](xterm-queries/st.md#tests-unsupported) | 0 | 0 |
| [VT100 (emulated)](xterm-queries/terminal-simulator-vt100.md) | [0/13](xterm-queries/terminal-simulator-vt100.md) | 0 | [13](xterm-queries/terminal-simulator-vt100.md#tests-unsupported) | 0 | 0 |
| [tmux in xterm](xterm-queries/tmux-in-xterm.md) | [3/13](xterm-queries/tmux-in-xterm.md) | 0 | [10](xterm-queries/tmux-in-xterm.md#tests-unsupported) | 0 | 0 |
| [rxvt-unicode](xterm-queries/urxvt.md) | [0/13](xterm-queries/urxvt.md) | 0 | [13](xterm-queries/urxvt.md#tests-unsupported) | 0 | 0 |
| [WezTerm](xterm-queries/wezterm.md) | [5/13](xterm-queries/wezterm.md) | [3](xterm-queries/wezterm.md#tests-failed) | [5](xterm-queries/wezterm.md#tests-unsupported) | 0 | 0 |
| [WezTerm (kitty keys)](xterm-queries/wezterm-kitty-keyboard.md) | [5/13](xterm-queries/wezterm-kitty-keyboard.md) | [3](xterm-queries/wezterm-kitty-keyboard.md#tests-failed) | [5](xterm-queries/wezterm-kitty-keyboard.md#tests-unsupported) | 0 | 0 |
| [xterm](xterm-queries/xterm.md) | [13/13](xterm-queries/xterm.md) | 0 | 0 | 0 | 0 |
| [xterm VT102](xterm-queries/xterm-102.md) | [11/13](xterm-queries/xterm-102.md) | 0 | [2](xterm-queries/xterm-102.md#tests-unsupported) | 0 | 0 |
| [xterm VT220](xterm-queries/xterm-220.md) | [11/13](xterm-queries/xterm-220.md) | 0 | [2](xterm-queries/xterm-220.md#tests-unsupported) | 0 | 0 |
| [xterm VT220 (8-bit)](xterm-queries/xterm-220-8bit.md) | [11/13](xterm-queries/xterm-220-8bit.md) | 0 | [2](xterm-queries/xterm-220-8bit.md#tests-unsupported) | 0 | 0 |
| [xterm VT220 (German)](xterm-queries/xterm-220-nrcs.md) | [11/13](xterm-queries/xterm-220-nrcs.md) | 0 | [2](xterm-queries/xterm-220-nrcs.md#tests-unsupported) | 0 | 0 |
| [xterm VT220 (UDK)](xterm-queries/xterm-220-udk.md) | [11/13](xterm-queries/xterm-220-udk.md) | 0 | [2](xterm-queries/xterm-220-udk.md#tests-unsupported) | 0 | 0 |
| [xterm VT320](xterm-queries/xterm-320.md) | [11/13](xterm-queries/xterm-320.md) | 0 | [2](xterm-queries/xterm-320.md#tests-unsupported) | 0 | 0 |
| [xterm VT420](xterm-queries/xterm-420.md) | [13/13](xterm-queries/xterm-420.md) | 0 | 0 | 0 | 0 |
| [xterm VT520](xterm-queries/xterm-520.md) | [13/13](xterm-queries/xterm-520.md) | 0 | 0 | 0 | 0 |
| [xterm VT525](xterm-queries/xterm-525.md) | [11/13](xterm-queries/xterm-525.md) | 0 | [2](xterm-queries/xterm-525.md#tests-unsupported) | 0 | 0 |

The total includes unsupported, blocked and inconclusive tests. Unsupported applies to the requested feature or report. A blocked test lacked a prerequisite, confirmed input or a usable run. An inconclusive test ran without enough evidence for a verdict. Tests that do not apply to a configuration are excluded.

<details><summary>Compare whole behaviours from direct runs</summary>

A behaviour can involve several tests. This table groups them by behaviour and shows runs made for this standard. The totals above also count identical tests that the same terminal ran for other standards.

Each row is one behaviour that the XTerm identification and state queries (XTGETTCAP, XTVERSION, XTREPORTSGR, XTCHECKSUM) scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). Every cell comes from that column's own scorecard; nothing is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has no result on that behaviour scorecard. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [Alacritty](../../results/alacritty/xterm-queries.card.md) | [common-term · cross-checks only](../../results/common-term/xterm-queries.card.md) | [contour](../../results/contour/xterm-queries.card.md) | [foot](../../results/foot/xterm-queries.card.md) | [Ghostty](../../results/ghostty/xterm-queries.card.md) | [libghostty-vt](../../results/ghostty-vt/xterm-queries.card.md) | [kitty](../../results/kitty/xterm-queries.card.md) | [rio](../../results/rio/xterm-queries.card.md) | [st](../../results/st/xterm-queries.card.md) | [VT100 (emulated)](../../results/terminal-simulator-vt100/xterm-queries.card.md) | [tmux in xterm](../../results/tmux-in-xterm/xterm-queries.card.md) | [rxvt-unicode](../../results/urxvt/xterm-queries.card.md) | [WezTerm](../../results/wezterm/xterm-queries.card.md) | [wezterm-kitty-keyboard](../../results/wezterm-kitty-keyboard/xterm-queries.card.md) | [xterm](../../results/xterm/xterm-queries.card.md) | [xterm VT102](../../results/xterm-102/xterm-queries.card.md) | [xterm VT220](../../results/xterm-220/xterm-queries.card.md) | [xterm VT220 (8-bit)](../../results/xterm-220-8bit/xterm-queries.card.md) | [xterm VT220 (German)](../../results/xterm-220-nrcs/xterm-queries.card.md) | [xterm VT220 (UDK)](../../results/xterm-220-udk/xterm-queries.card.md) | [xterm VT320](../../results/xterm-320/xterm-queries.card.md) | [xterm VT420](../../results/xterm-420/xterm-queries.card.md) | [xterm VT520](../../results/xterm-520/xterm-queries.card.md) | [xterm VT525](../../results/xterm-525/xterm-queries.card.md) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [Switching how the screen checksum is worked out](../xterm-queries/checksum/xtchecksum-bit-one-stops-negation/README.md) <sub>`xterm-queries/checksum/xtchecksum-bit-one-stops-negation`</sub> | [🚫](../../results/alacritty/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | [🚫](../../results/common-term/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | [✅](../../results/contour/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | [🚫](../../results/foot/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | [✅](../../results/ghostty/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | [🚫](../../results/ghostty-vt/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | [🚫](../../results/kitty/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | [🚫](../../results/rio/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | [🚫](../../results/st/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | [🚫](../../results/terminal-simulator-vt100/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | [🚫](../../results/tmux-in-xterm/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | [🚫](../../results/urxvt/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | [🚫](../../results/wezterm/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | [🚫](../../results/wezterm-kitty-keyboard/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | [✅](../../results/xterm/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | [🚫](../../results/xterm-102/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | [🚫](../../results/xterm-220/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | [🚫](../../results/xterm-220-8bit/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | [🚫](../../results/xterm-220-nrcs/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | [🚫](../../results/xterm-220-udk/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | [🚫](../../results/xterm-320/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | [✅](../../results/xterm-420/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | [✅](../../results/xterm-520/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) | [🚫](../../results/xterm-525/xterm-queries.card.md#xterm-queries-checksum-xtchecksum-bit-one-stops-negation) |
| [Asking the terminal for its name and version](../xterm-queries/queries/xtversion-reports-name-and-version/README.md) <sub>`xterm-queries/queries/xtversion-reports-name-and-version`</sub> | [🚫](../../results/alacritty/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version) | [✅](../../results/common-term/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version) | [✅](../../results/contour/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version) | [✅](../../results/foot/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version) | [✅](../../results/ghostty/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version) | [✅](../../results/ghostty-vt/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version) | [✅](../../results/kitty/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version) | [✅](../../results/rio/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version) | [🚫](../../results/st/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version) | [🚫](../../results/terminal-simulator-vt100/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version) | [✅](../../results/tmux-in-xterm/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version) | [🚫](../../results/urxvt/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version) | [✅](../../results/wezterm/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version) | [✅](../../results/wezterm-kitty-keyboard/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version) | [✅](../../results/xterm/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version) | [✅](../../results/xterm-102/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version) | [✅](../../results/xterm-220/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version) | [✅](../../results/xterm-220-8bit/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version) | [✅](../../results/xterm-220-nrcs/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version) | [✅](../../results/xterm-220-udk/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version) | [✅](../../results/xterm-320/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version) | [✅](../../results/xterm-420/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version) | [✅](../../results/xterm-520/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version) | [✅](../../results/xterm-525/xterm-queries.card.md#xterm-queries-queries-xtversion-reports-name-and-version) |
| [Asking the terminal for one of its capabilities by name](../xterm-queries/queries/xtgettcap-answers-known-capability/README.md) <sub>`xterm-queries/queries/xtgettcap-answers-known-capability`</sub> | [🚫](../../results/alacritty/xterm-queries.card.md#xterm-queries-queries-xtgettcap-answers-known-capability) | [❌](../../results/common-term/xterm-queries.card.md#xterm-queries-queries-xtgettcap-answers-known-capability) | [❌](../../results/contour/xterm-queries.card.md#xterm-queries-queries-xtgettcap-answers-known-capability) | [✅](../../results/foot/xterm-queries.card.md#xterm-queries-queries-xtgettcap-answers-known-capability) | [❌](../../results/ghostty/xterm-queries.card.md#xterm-queries-queries-xtgettcap-answers-known-capability) | [🚫](../../results/ghostty-vt/xterm-queries.card.md#xterm-queries-queries-xtgettcap-answers-known-capability) | [✅](../../results/kitty/xterm-queries.card.md#xterm-queries-queries-xtgettcap-answers-known-capability) | [❌](../../results/rio/xterm-queries.card.md#xterm-queries-queries-xtgettcap-answers-known-capability) | [🚫](../../results/st/xterm-queries.card.md#xterm-queries-queries-xtgettcap-answers-known-capability) | [🚫](../../results/terminal-simulator-vt100/xterm-queries.card.md#xterm-queries-queries-xtgettcap-answers-known-capability) | [🚫](../../results/tmux-in-xterm/xterm-queries.card.md#xterm-queries-queries-xtgettcap-answers-known-capability) | [🚫](../../results/urxvt/xterm-queries.card.md#xterm-queries-queries-xtgettcap-answers-known-capability) | [❌](../../results/wezterm/xterm-queries.card.md#xterm-queries-queries-xtgettcap-answers-known-capability) | [❌](../../results/wezterm-kitty-keyboard/xterm-queries.card.md#xterm-queries-queries-xtgettcap-answers-known-capability) | [✅](../../results/xterm/xterm-queries.card.md#xterm-queries-queries-xtgettcap-answers-known-capability) | [✅](../../results/xterm-102/xterm-queries.card.md#xterm-queries-queries-xtgettcap-answers-known-capability) | [✅](../../results/xterm-220/xterm-queries.card.md#xterm-queries-queries-xtgettcap-answers-known-capability) | [✅](../../results/xterm-220-8bit/xterm-queries.card.md#xterm-queries-queries-xtgettcap-answers-known-capability) | [✅](../../results/xterm-220-nrcs/xterm-queries.card.md#xterm-queries-queries-xtgettcap-answers-known-capability) | [✅](../../results/xterm-220-udk/xterm-queries.card.md#xterm-queries-queries-xtgettcap-answers-known-capability) | [✅](../../results/xterm-320/xterm-queries.card.md#xterm-queries-queries-xtgettcap-answers-known-capability) | [✅](../../results/xterm-420/xterm-queries.card.md#xterm-queries-queries-xtgettcap-answers-known-capability) | [✅](../../results/xterm-520/xterm-queries.card.md#xterm-queries-queries-xtgettcap-answers-known-capability) | [✅](../../results/xterm-525/xterm-queries.card.md#xterm-queries-queries-xtgettcap-answers-known-capability) |
| [Being told plainly that a capability is unknown](../xterm-queries/queries/xtgettcap-rejects-unknown-capability/README.md) <sub>`xterm-queries/queries/xtgettcap-rejects-unknown-capability`</sub> | [🚫](../../results/alacritty/xterm-queries.card.md#xterm-queries-queries-xtgettcap-rejects-unknown-capability) | [✅](../../results/common-term/xterm-queries.card.md#xterm-queries-queries-xtgettcap-rejects-unknown-capability) | [✅](../../results/contour/xterm-queries.card.md#xterm-queries-queries-xtgettcap-rejects-unknown-capability) | [✅](../../results/foot/xterm-queries.card.md#xterm-queries-queries-xtgettcap-rejects-unknown-capability) | [🚫](../../results/ghostty/xterm-queries.card.md#xterm-queries-queries-xtgettcap-rejects-unknown-capability) | [🚫](../../results/ghostty-vt/xterm-queries.card.md#xterm-queries-queries-xtgettcap-rejects-unknown-capability) | [✅](../../results/kitty/xterm-queries.card.md#xterm-queries-queries-xtgettcap-rejects-unknown-capability) | [✅](../../results/rio/xterm-queries.card.md#xterm-queries-queries-xtgettcap-rejects-unknown-capability) | [🚫](../../results/st/xterm-queries.card.md#xterm-queries-queries-xtgettcap-rejects-unknown-capability) | [🚫](../../results/terminal-simulator-vt100/xterm-queries.card.md#xterm-queries-queries-xtgettcap-rejects-unknown-capability) | [🚫](../../results/tmux-in-xterm/xterm-queries.card.md#xterm-queries-queries-xtgettcap-rejects-unknown-capability) | [🚫](../../results/urxvt/xterm-queries.card.md#xterm-queries-queries-xtgettcap-rejects-unknown-capability) | [✅](../../results/wezterm/xterm-queries.card.md#xterm-queries-queries-xtgettcap-rejects-unknown-capability) | [✅](../../results/wezterm-kitty-keyboard/xterm-queries.card.md#xterm-queries-queries-xtgettcap-rejects-unknown-capability) | [✅](../../results/xterm/xterm-queries.card.md#xterm-queries-queries-xtgettcap-rejects-unknown-capability) | [✅](../../results/xterm-102/xterm-queries.card.md#xterm-queries-queries-xtgettcap-rejects-unknown-capability) | [✅](../../results/xterm-220/xterm-queries.card.md#xterm-queries-queries-xtgettcap-rejects-unknown-capability) | [✅](../../results/xterm-220-8bit/xterm-queries.card.md#xterm-queries-queries-xtgettcap-rejects-unknown-capability) | [✅](../../results/xterm-220-nrcs/xterm-queries.card.md#xterm-queries-queries-xtgettcap-rejects-unknown-capability) | [✅](../../results/xterm-220-udk/xterm-queries.card.md#xterm-queries-queries-xtgettcap-rejects-unknown-capability) | [✅](../../results/xterm-320/xterm-queries.card.md#xterm-queries-queries-xtgettcap-rejects-unknown-capability) | [✅](../../results/xterm-420/xterm-queries.card.md#xterm-queries-queries-xtgettcap-rejects-unknown-capability) | [✅](../../results/xterm-520/xterm-queries.card.md#xterm-queries-queries-xtgettcap-rejects-unknown-capability) | [✅](../../results/xterm-525/xterm-queries.card.md#xterm-queries-queries-xtgettcap-rejects-unknown-capability) |
| [Asking which text styles a stretch of the screen has](../xterm-queries/queries/xtreportsgr-reports-common-attributes/README.md) <sub>`xterm-queries/queries/xtreportsgr-reports-common-attributes`</sub> | [🚫](../../results/alacritty/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) | [🚫](../../results/common-term/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) | [🚫](../../results/contour/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) | [🚫](../../results/foot/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) | [🚫](../../results/ghostty/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) | [🚫](../../results/ghostty-vt/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) | [🚫](../../results/kitty/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) | [🚫](../../results/rio/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) | [🚫](../../results/st/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) | [🚫](../../results/terminal-simulator-vt100/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) | [🚫](../../results/tmux-in-xterm/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) | [🚫](../../results/urxvt/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) | [🚫](../../results/wezterm/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) | [🚫](../../results/wezterm-kitty-keyboard/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) | [✅](../../results/xterm/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) | [✅](../../results/xterm-102/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) | [✅](../../results/xterm-220/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) | [✅](../../results/xterm-220-8bit/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) | [✅](../../results/xterm-220-nrcs/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) | [✅](../../results/xterm-220-udk/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) | [✅](../../results/xterm-320/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) | [✅](../../results/xterm-420/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) | [✅](../../results/xterm-520/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) | [✅](../../results/xterm-525/xterm-queries.card.md#xterm-queries-queries-xtreportsgr-reports-common-attributes) |
| gave a definite result | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 | 5 of 5 |

See also: [the behaviours of XTerm identification and state queries (XTGETTCAP, XTVERSION, XTREPORTSGR, XTCHECKSUM)](../README.md#xterm-queries) · [overview](../../README.md) · [test coverage](../coverage.md)

</details>
