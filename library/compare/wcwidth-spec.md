# wcwidth specification (python-wcwidth, measured by ucs-detect)

[About](#about) · [Behaviours](#behaviours) · [Results for 24 terminals](#results)

<a id="about"></a>

## About

A program drawing a table needs to know how many columns each string will occupy. These tests use the width rules published by the Python wcwidth project.

### History

POSIX defines wcwidth for a single wide character. Markus Kuhn’s Unicode implementation helped spread the use of lookup tables for terminal widths. The Python project also documents rules for strings, including combining marks, variation selectors and emoji sequences.

### Why it matters

One character can span two columns, and adding a combining mark may use no extra columns at all. An application that counts the letters in a file name can easily put the next column of the listing in the wrong place.

### In use today

The tests measure cursor movement. A font can show a box for a missing character and still give the right reading. Compare the watch symbol with a text presentation selector here and in Terminal Unicode Core. The two specifications assign it different widths.

### References

- [wcwidth specification](https://wcwidth.readthedocs.io/en/latest/specs.html)
- [Markus Kuhn’s wcwidth](https://www.cl.cam.ac.uk/~mgk25/ucs/wcwidth.c)

<a id="behaviours"></a>

## Tested behaviours

The tests cover 12 behaviours. Captures come from passing runs. Illustrations show the expected screen or the messages exchanged.

<a id="from-wcwidth-spec"></a>

### Defined in wcwidth specification (python-wcwidth, measured by ucs-detect)

- [Soft hyphen keeps a printable cell](#b-wcwidth-spec-width-exceptions)
- [Hangul joining pieces share their base cells](#b-wcwidth-spec-width-hangul)
- [Indic conjuncts have a two-cell measurement cap](#b-wcwidth-spec-width-indic)
- [Combining marks add no cells](#b-wcwidth-spec-width-marks)
- [Skin-tone modifiers attach only to eligible bases](#b-wcwidth-spec-width-modifiers)
- [Narrow printable samples take one cell](#b-wcwidth-spec-width-narrow)
- [Regional indicators pair into two-cell flags](#b-wcwidth-spec-width-regional)
- [Isolated spacing marks have zero measured advance](#b-wcwidth-spec-width-spacing-marks)
- [Text-style selectors can narrow eligible symbols](#b-wcwidth-spec-width-vs15)
- [Emoji-style selectors widen eligible narrow symbols](#b-wcwidth-spec-width-vs16)
- [Wide printable samples take two cells](#b-wcwidth-spec-width-wide)
- [Joined emoji occupy one two-cell cluster](#b-wcwidth-spec-width-zwj)

<a id="b-wcwidth-spec-width-exceptions"></a>

#### [Soft hyphen keeps a printable cell](../wcwidth-spec/width/exceptions/README.md)

The program prints a soft hyphen (U+00AD).

**In practice.** In text copied from a manual, a soft hyphen can be hard to spot. An editor following this convention still leaves room for one cell when it places the cursor.

**Expected result.** The cursor advances 1 cell to column 11.

```
Before  [10] 11  12
After    10 [11] 12
```

**Illustration.** Brackets mark the two cursor readings on row 10. The program then moves the cursor to print the result.

![Correct result for “Soft hyphen keeps a printable cell”](../../results/media/51/512e9df6646e8232836e9bc58d43c70a6ef22462ba6017cb00dd772166a66bae.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](wcwidth-spec/_tests-1.md#c-0a198597b368)

<a id="b-wcwidth-spec-width-hangul"></a>

#### [Hangul joining pieces share their base cells](../wcwidth-spec/width/hangul/README.md)

The program prints a Hangul syllable written as three separate letters (U+1100 U+1161 U+11A8).

**In practice.** A file list can line up the sizes of Korean files even when a name stores the parts of a Hangul syllable separately.

**Expected result.** The cursor advances 2 cells to column 12.

```
Before  [10] 11  12
After    10  11 [12]
```

**Illustration.** Brackets mark the two cursor readings on row 10. The program then moves the cursor to print the result.

![Correct result for “Hangul joining pieces share their base cells”](../../results/media/76/760d25196dfee64d8b1767974ab19145b33867f92bd7c25f6d2112b809709cf0.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 6 tests](wcwidth-spec/_tests-1.md#c-d23b8ef5e145)

<a id="b-wcwidth-spec-width-indic"></a>

#### [Indic conjuncts have a two-cell measurement cap](../wcwidth-spec/width/indic/README.md)

The program prints two Devanagari consonants joined by a virama (U+0915 U+094D U+0937).

**In practice.** If a table formatter and terminal count a group of joined Devanagari consonants differently, the next column starts in the wrong place.

**Expected result.** The cursor advances 2 cells to column 12.

```
Before  [10] 11  12
After    10  11 [12]
```

**Illustration.** Brackets mark the two cursor readings on row 10. The program then moves the cursor to print the result.

![Correct result for “Indic conjuncts have a two-cell measurement cap”](../../results/media/c2/c214460a154ab85e8d8de1295003f4be5131a46033cab25d9e028478b42c4b24.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 9 tests](wcwidth-spec/_tests-1.md#c-cf8cb81743fd)

<a id="b-wcwidth-spec-width-marks"></a>

#### [Combining marks add no cells](../wcwidth-spec/width/marks/README.md)

The program prints a lower-case a followed by an acute accent and a diaeresis (U+0061 U+0301 U+0308).

**In practice.** In a column headed “café”, an accent added to the final e needs no space of its own. The heading still fits in four cells.

**Expected result.** The cursor advances 1 cell to column 11.

```
Before  [10] 11  12
After    10 [11] 12
```

**Illustration.** Brackets mark the two cursor readings on row 10. The program then moves the cursor to print the result.

![Correct result for “Combining marks add no cells”](../../results/media/ae/ae93594fef470f2b8b3a047f84567d3836845a0cfc8979c8b067414ad53ecd9a.png)

*Passing demo on **foot on an isolated Wayland display**.*

[Compare terminals on 40 tests](wcwidth-spec/_tests-1.md#c-71e6f08a28f2)

<a id="b-wcwidth-spec-width-modifiers"></a>

#### [Skin-tone modifiers attach only to eligible bases](../wcwidth-spec/width/modifiers/README.md)

The program prints a thumbs-up sign with a light skin tone (U+1F44D U+1F3FB).

**In practice.** A chat window showing a thumbs-up followed by a skin-tone modifier aligns the timestamp after the message by counting the pair together as two cells.

**Expected result.** The cursor advances 2 cells to column 12.

```
Before  [10] 11  12
After    10  11 [12]
```

**Illustration.** Brackets mark the two cursor readings on row 10. The program then moves the cursor to print the result.

![Correct result for “Skin-tone modifiers attach only to eligible bases”](../../results/media/e8/e8a55a08aad9e16e9badd1c4dab9b476a6d303ef3ce2f77731f8dbb772baac21.png)

*Passing demo on **tmux inside xterm**.*

[Compare terminals on 5 tests](wcwidth-spec/_tests-1.md#c-b5642acc2ccc)

<a id="b-wcwidth-spec-width-narrow"></a>

#### [Narrow printable samples take one cell](../wcwidth-spec/width/narrow/README.md)

The program prints a capital A (U+0041).

**In practice.** Every aligned column in a file listing or process table relies on plain Latin, Greek, and Cyrillic letters advancing the cursor by one cell each.

**Expected result.** The cursor advances 1 cell to column 11.

```
Before  [10] 11  12
After    10 [11] 12
```

**Illustration.** Brackets mark the two cursor readings on row 10. The program then moves the cursor to print the result.

![Correct result for “Narrow printable samples take one cell”](../../results/media/c9/c9aed09693df8935207e1795e4fb401bf310723d47669a734127f43c5611d3f0.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 157 tests](wcwidth-spec/_tests-1.md#c-f4d025f25551)

<a id="b-wcwidth-spec-width-regional"></a>

#### [Regional indicators pair into two-cell flags](../wcwidth-spec/width/regional/README.md)

The program prints the regional indicator letters A and B (U+1F1E6 U+1F1E7).

**In practice.** A country selector can reserve two cells per flag and start every country name in the same column.

**Expected result.** The cursor advances 2 cells to column 12.

```
Before  [10] 11  12
After    10  11 [12]
```

**Illustration.** Brackets mark the two cursor readings on row 10. The program then moves the cursor to print the result.

![Correct result for “Regional indicators pair into two-cell flags”](../../results/media/7a/7a372290bfe72488176339b9ebd283d2de5c1ad6a9eb859810058939d61ec7e7.png)

*Passing demo on **Contour in an isolated X11 window**.*

[Compare terminals on 6 tests](wcwidth-spec/_tests-1.md#c-016f79f1261a)

<a id="b-wcwidth-spec-width-spacing-marks"></a>

#### [Isolated spacing marks have zero measured advance](../wcwidth-spec/width/spacing-marks/README.md)

The program prints a Devanagari vowel sign on its own (U+093B).

**In practice.** An editor handling a vowel sign on its own needs to know whether it advances the cursor before placing the next letter.

**Expected result.** The cursor stays in column 10.

```
Before  [10] 11  12
After   [10] 11  12
```

**Illustration.** Brackets mark the two cursor readings on row 10. The program then moves the cursor to print the result.

![Correct result for “Isolated spacing marks have zero measured advance”](../../results/media/6f/6f70a99c2d8bbfdb3877b787c3af409bfe9f1ab4e0e6b8ff09ce86cf824ffd17.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 14 tests](wcwidth-spec/_tests-1.md#c-281914531b14)

<a id="b-wcwidth-spec-width-vs15"></a>

#### [Text-style selectors can narrow eligible symbols](../wcwidth-spec/width/vs15/README.md)

The program prints a watch with a selector requesting text presentation (U+231A U+FE0E).

**In practice.** A narrow status bar can use the text form of the watch symbol and reserve one cell for it under this convention.

**Expected result.** The cursor advances 1 cell to column 11.

```
Before  [10] 11  12
After    10 [11] 12
```

**Illustration.** Brackets mark the two cursor readings on row 10. The program then moves the cursor to print the result.

[Compare terminals on 6 tests](wcwidth-spec/_tests-1.md#c-f57067b61cd3)

<a id="b-wcwidth-spec-width-vs16"></a>

#### [Emoji-style selectors widen eligible narrow symbols](../wcwidth-spec/width/vs16/README.md)

The program prints a heart with a selector requesting emoji presentation (U+2764 U+FE0F).

**In practice.** A shell prompt adding an emoji-style selector after a heart or warning sign keeps the typing cursor aligned when both prompt and terminal widen the symbol to two cells.

**Expected result.** The cursor advances 2 cells to column 12.

```
Before  [10] 11  12
After    10  11 [12]
```

**Illustration.** Brackets mark the two cursor readings on row 10. The program then moves the cursor to print the result.

![Correct result for “Emoji-style selectors widen eligible narrow symbols”](../../results/media/78/78f72301b069517217c136387e78d4a1ff2c63447c138aa81a6f4508848c1ef5.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 6 tests](wcwidth-spec/_tests-1.md#c-fa734376812b)

<a id="b-wcwidth-spec-width-wide"></a>

#### [Wide printable samples take two cells](../wcwidth-spec/width/wide/README.md)

The program prints a fullwidth capital A (U+FF21).

**In practice.** Side-by-side panes showing Chinese, Japanese, or Korean log lines keep their vertical divider straight because each wide character spans two cells.

**Expected result.** The cursor advances 2 cells to column 12.

```
Before  [10] 11  12
After    10  11 [12]
```

**Illustration.** Brackets mark the two cursor readings on row 10. The program then moves the cursor to print the result.

![Correct result for “Wide printable samples take two cells”](../../results/media/05/053fa40a1c786f8e85e3ac0571597ca3e75cb7723577fcbeee7b4dd060657a0b.png)

*Passing demo on **foot on an isolated Wayland display**.*

[Compare terminals on 29 tests](wcwidth-spec/_tests-1.md#c-d3fedc7e0f2f) · [Next 16 tests](wcwidth-spec/_tests-2.md#c-ef4595de2ed6)

<a id="b-wcwidth-spec-width-zwj"></a>

#### [Joined emoji occupy one two-cell cluster](../wcwidth-spec/width/zwj/README.md)

The program prints a woman and a laptop linked by a zero-width joiner (U+1F469 U+200D U+1F4BB).

**In practice.** A directory showing a family emoji beside a name can leave two cells for the whole sequence, however many people the symbol depicts.

**Expected result.** The cursor advances 2 cells to column 12.

```
Before  [10] 11  12
After    10  11 [12]
```

**Illustration.** Brackets mark the two cursor readings on row 10. The program then moves the cursor to print the result.

![Correct result for “Joined emoji occupy one two-cell cluster”](../../results/media/4b/4bf1fc687b86cf0eb4000ab595da44f1aba6d6e023c2c0d087891134de3961ae.png)

*Passing demo on **kitty in an isolated X11 window**.*

[Compare terminals on 2 tests](wcwidth-spec/_tests-2.md#c-f468459a6457)

<a id="results"></a>

## Results

**[Compare individual tests](wcwidth-spec/_tests-1.md)** · [All targets](../../README.md). Select a terminal for its results or a count to see those tests.

| Terminal | Passed / applicable | Failed | Unsupported | Inconclusive | Blocked |
|---|--:|--:|--:|--:|--:|
| [Alacritty](wcwidth-spec/alacritty.md) | [258/298](wcwidth-spec/alacritty.md) | [40](wcwidth-spec/alacritty.md#tests-failed) | 0 | 0 | 0 |
| [common-term (cross-check)](wcwidth-spec/common-term.md) | [255/298](wcwidth-spec/common-term.md) | [43](wcwidth-spec/common-term.md#tests-failed) | 0 | 0 | 0 |
| [contour](wcwidth-spec/contour.md) | [275/298](wcwidth-spec/contour.md) | [23](wcwidth-spec/contour.md#tests-failed) | 0 | 0 | 0 |
| [foot](wcwidth-spec/foot.md) | [279/298](wcwidth-spec/foot.md) | [19](wcwidth-spec/foot.md#tests-failed) | 0 | 0 | 0 |
| [Ghostty](wcwidth-spec/ghostty.md) | [270/298](wcwidth-spec/ghostty.md) | [28](wcwidth-spec/ghostty.md#tests-failed) | 0 | 0 | 0 |
| [libghostty-vt (engine)](wcwidth-spec/ghostty-vt.md) | [258/298](wcwidth-spec/ghostty-vt.md) | [40](wcwidth-spec/ghostty-vt.md#tests-failed) | 0 | 0 | 0 |
| [kitty](wcwidth-spec/kitty.md) | [270/298](wcwidth-spec/kitty.md) | [28](wcwidth-spec/kitty.md#tests-failed) | 0 | 0 | 0 |
| [rio](wcwidth-spec/rio.md) | [259/298](wcwidth-spec/rio.md) | [39](wcwidth-spec/rio.md#tests-failed) | 0 | 0 | 0 |
| [st](wcwidth-spec/st.md) | [260/298](wcwidth-spec/st.md) | [38](wcwidth-spec/st.md#tests-failed) | 0 | 0 | 0 |
| [VT100 (emulated)](wcwidth-spec/terminal-simulator-vt100.md) | [n/a](wcwidth-spec/terminal-simulator-vt100.md) | 0 | 0 | 0 | 0 |
| [tmux in xterm](wcwidth-spec/tmux-in-xterm.md) | [287/298](wcwidth-spec/tmux-in-xterm.md) | [11](wcwidth-spec/tmux-in-xterm.md#tests-failed) | 0 | 0 | 0 |
| [rxvt-unicode](wcwidth-spec/urxvt.md) | [260/298](wcwidth-spec/urxvt.md) | [38](wcwidth-spec/urxvt.md#tests-failed) | 0 | 0 | 0 |
| [WezTerm](wcwidth-spec/wezterm.md) | [271/298](wcwidth-spec/wezterm.md) | [27](wcwidth-spec/wezterm.md#tests-failed) | 0 | 0 | 0 |
| [WezTerm (kitty keys)](wcwidth-spec/wezterm-kitty-keyboard.md) | [271/298](wcwidth-spec/wezterm-kitty-keyboard.md) | [27](wcwidth-spec/wezterm-kitty-keyboard.md#tests-failed) | 0 | 0 | 0 |
| [xterm](wcwidth-spec/xterm.md) | [260/298](wcwidth-spec/xterm.md) | [38](wcwidth-spec/xterm.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT102](wcwidth-spec/xterm-102.md) | [260/298](wcwidth-spec/xterm-102.md) | [38](wcwidth-spec/xterm-102.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT220](wcwidth-spec/xterm-220.md) | [260/298](wcwidth-spec/xterm-220.md) | [38](wcwidth-spec/xterm-220.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT220 (8-bit)](wcwidth-spec/xterm-220-8bit.md) | [n/a](wcwidth-spec/xterm-220-8bit.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (German)](wcwidth-spec/xterm-220-nrcs.md) | [n/a](wcwidth-spec/xterm-220-nrcs.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (UDK)](wcwidth-spec/xterm-220-udk.md) | [260/298](wcwidth-spec/xterm-220-udk.md) | [38](wcwidth-spec/xterm-220-udk.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT320](wcwidth-spec/xterm-320.md) | [260/298](wcwidth-spec/xterm-320.md) | [38](wcwidth-spec/xterm-320.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT420](wcwidth-spec/xterm-420.md) | [260/298](wcwidth-spec/xterm-420.md) | [38](wcwidth-spec/xterm-420.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT520](wcwidth-spec/xterm-520.md) | [260/298](wcwidth-spec/xterm-520.md) | [38](wcwidth-spec/xterm-520.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT525](wcwidth-spec/xterm-525.md) | [260/298](wcwidth-spec/xterm-525.md) | [38](wcwidth-spec/xterm-525.md#tests-failed) | 0 | 0 | 0 |

The total includes unsupported, blocked and inconclusive tests. Unsupported applies to the requested feature or report. A blocked test lacked a prerequisite, confirmed input or a usable run. An inconclusive test ran without enough evidence for a verdict. Tests that do not apply to a configuration are excluded.

<details><summary>Compare whole behaviours from direct runs</summary>

A behaviour can involve several tests. This table groups them by behaviour and shows runs made for this standard. The totals above also count identical tests that the same terminal ran for other standards.

Each row is one behaviour that the wcwidth specification (python-wcwidth, measured by ucs-detect) scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). Every cell comes from that column's own scorecard; nothing is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has no result on that behaviour scorecard. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [Alacritty](../../results/alacritty/wcwidth-spec.card.md) | [common-term · cross-checks only](../../results/common-term/wcwidth-spec.card.md) | [contour](../../results/contour/wcwidth-spec.card.md) | [foot](../../results/foot/wcwidth-spec.card.md) | [Ghostty](../../results/ghostty/wcwidth-spec.card.md) | [libghostty-vt](../../results/ghostty-vt/wcwidth-spec.card.md) | [kitty](../../results/kitty/wcwidth-spec.card.md) | [rio](../../results/rio/wcwidth-spec.card.md) | [st](../../results/st/wcwidth-spec.card.md) | [tmux in xterm](../../results/tmux-in-xterm/wcwidth-spec.card.md) | [rxvt-unicode](../../results/urxvt/wcwidth-spec.card.md) | [WezTerm](../../results/wezterm/wcwidth-spec.card.md) | [wezterm-kitty-keyboard](../../results/wezterm-kitty-keyboard/wcwidth-spec.card.md) | [xterm](../../results/xterm/wcwidth-spec.card.md) | [xterm VT102](../../results/xterm-102/wcwidth-spec.card.md) | [xterm VT220](../../results/xterm-220/wcwidth-spec.card.md) | [xterm VT220 (UDK)](../../results/xterm-220-udk/wcwidth-spec.card.md) | [xterm VT320](../../results/xterm-320/wcwidth-spec.card.md) | [xterm VT420](../../results/xterm-420/wcwidth-spec.card.md) | [xterm VT520](../../results/xterm-520/wcwidth-spec.card.md) | [xterm VT525](../../results/xterm-525/wcwidth-spec.card.md) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [Soft hyphen keeps a printable cell](../wcwidth-spec/width/exceptions/README.md) <sub>`wcwidth-spec/width/exceptions`</sub> | [❌](../../results/alacritty/wcwidth-spec.card.md#wcwidth-spec-width-exceptions) | [✅](../../results/common-term/wcwidth-spec.card.md#wcwidth-spec-width-exceptions) | [✅](../../results/contour/wcwidth-spec.card.md#wcwidth-spec-width-exceptions) | [✅](../../results/foot/wcwidth-spec.card.md#wcwidth-spec-width-exceptions) | [✅](../../results/ghostty/wcwidth-spec.card.md#wcwidth-spec-width-exceptions) | [✅](../../results/ghostty-vt/wcwidth-spec.card.md#wcwidth-spec-width-exceptions) | [❌](../../results/kitty/wcwidth-spec.card.md#wcwidth-spec-width-exceptions) | [✅](../../results/rio/wcwidth-spec.card.md#wcwidth-spec-width-exceptions) | [✅](../../results/st/wcwidth-spec.card.md#wcwidth-spec-width-exceptions) | [✅](../../results/tmux-in-xterm/wcwidth-spec.card.md#wcwidth-spec-width-exceptions) | [✅](../../results/urxvt/wcwidth-spec.card.md#wcwidth-spec-width-exceptions) | [❌](../../results/wezterm/wcwidth-spec.card.md#wcwidth-spec-width-exceptions) | [❌](../../results/wezterm-kitty-keyboard/wcwidth-spec.card.md#wcwidth-spec-width-exceptions) | [✅](../../results/xterm/wcwidth-spec.card.md#wcwidth-spec-width-exceptions) | [✅](../../results/xterm-102/wcwidth-spec.card.md#wcwidth-spec-width-exceptions) | [✅](../../results/xterm-220/wcwidth-spec.card.md#wcwidth-spec-width-exceptions) | [✅](../../results/xterm-220-udk/wcwidth-spec.card.md#wcwidth-spec-width-exceptions) | [✅](../../results/xterm-320/wcwidth-spec.card.md#wcwidth-spec-width-exceptions) | [✅](../../results/xterm-420/wcwidth-spec.card.md#wcwidth-spec-width-exceptions) | [✅](../../results/xterm-520/wcwidth-spec.card.md#wcwidth-spec-width-exceptions) | [✅](../../results/xterm-525/wcwidth-spec.card.md#wcwidth-spec-width-exceptions) |
| [Hangul joining pieces share their base cells](../wcwidth-spec/width/hangul/README.md) <sub>`wcwidth-spec/width/hangul`</sub> | [✅](../../results/alacritty/wcwidth-spec.card.md#wcwidth-spec-width-hangul) | [❌](../../results/common-term/wcwidth-spec.card.md#wcwidth-spec-width-hangul) | [✅](../../results/contour/wcwidth-spec.card.md#wcwidth-spec-width-hangul) | [❌](../../results/foot/wcwidth-spec.card.md#wcwidth-spec-width-hangul) | [❌](../../results/ghostty/wcwidth-spec.card.md#wcwidth-spec-width-hangul) | [❌](../../results/ghostty-vt/wcwidth-spec.card.md#wcwidth-spec-width-hangul) | [❌](../../results/kitty/wcwidth-spec.card.md#wcwidth-spec-width-hangul) | [❌](../../results/rio/wcwidth-spec.card.md#wcwidth-spec-width-hangul) | [✅](../../results/st/wcwidth-spec.card.md#wcwidth-spec-width-hangul) | [✅](../../results/tmux-in-xterm/wcwidth-spec.card.md#wcwidth-spec-width-hangul) | [✅](../../results/urxvt/wcwidth-spec.card.md#wcwidth-spec-width-hangul) | [✅](../../results/wezterm/wcwidth-spec.card.md#wcwidth-spec-width-hangul) | [✅](../../results/wezterm-kitty-keyboard/wcwidth-spec.card.md#wcwidth-spec-width-hangul) | [✅](../../results/xterm/wcwidth-spec.card.md#wcwidth-spec-width-hangul) | [✅](../../results/xterm-102/wcwidth-spec.card.md#wcwidth-spec-width-hangul) | [✅](../../results/xterm-220/wcwidth-spec.card.md#wcwidth-spec-width-hangul) | [✅](../../results/xterm-220-udk/wcwidth-spec.card.md#wcwidth-spec-width-hangul) | [✅](../../results/xterm-320/wcwidth-spec.card.md#wcwidth-spec-width-hangul) | [✅](../../results/xterm-420/wcwidth-spec.card.md#wcwidth-spec-width-hangul) | [✅](../../results/xterm-520/wcwidth-spec.card.md#wcwidth-spec-width-hangul) | [✅](../../results/xterm-525/wcwidth-spec.card.md#wcwidth-spec-width-hangul) |
| [Indic conjuncts have a two-cell measurement cap](../wcwidth-spec/width/indic/README.md) <sub>`wcwidth-spec/width/indic`</sub> | [✅](../../results/alacritty/wcwidth-spec.card.md#wcwidth-spec-width-indic) | [✅](../../results/common-term/wcwidth-spec.card.md#wcwidth-spec-width-indic) | [❌](../../results/contour/wcwidth-spec.card.md#wcwidth-spec-width-indic) | [❌](../../results/foot/wcwidth-spec.card.md#wcwidth-spec-width-indic) | [✅](../../results/ghostty/wcwidth-spec.card.md#wcwidth-spec-width-indic) | [✅](../../results/ghostty-vt/wcwidth-spec.card.md#wcwidth-spec-width-indic) | [❌](../../results/kitty/wcwidth-spec.card.md#wcwidth-spec-width-indic) | [✅](../../results/rio/wcwidth-spec.card.md#wcwidth-spec-width-indic) | [✅](../../results/st/wcwidth-spec.card.md#wcwidth-spec-width-indic) | [❌](../../results/tmux-in-xterm/wcwidth-spec.card.md#wcwidth-spec-width-indic) | [✅](../../results/urxvt/wcwidth-spec.card.md#wcwidth-spec-width-indic) | [❌](../../results/wezterm/wcwidth-spec.card.md#wcwidth-spec-width-indic) | [❌](../../results/wezterm-kitty-keyboard/wcwidth-spec.card.md#wcwidth-spec-width-indic) | [✅](../../results/xterm/wcwidth-spec.card.md#wcwidth-spec-width-indic) | [✅](../../results/xterm-102/wcwidth-spec.card.md#wcwidth-spec-width-indic) | [✅](../../results/xterm-220/wcwidth-spec.card.md#wcwidth-spec-width-indic) | [✅](../../results/xterm-220-udk/wcwidth-spec.card.md#wcwidth-spec-width-indic) | [✅](../../results/xterm-320/wcwidth-spec.card.md#wcwidth-spec-width-indic) | [✅](../../results/xterm-420/wcwidth-spec.card.md#wcwidth-spec-width-indic) | [✅](../../results/xterm-520/wcwidth-spec.card.md#wcwidth-spec-width-indic) | [✅](../../results/xterm-525/wcwidth-spec.card.md#wcwidth-spec-width-indic) |
| [Combining marks add no cells](../wcwidth-spec/width/marks/README.md) <sub>`wcwidth-spec/width/marks`</sub> | [❌](../../results/alacritty/wcwidth-spec.card.md#wcwidth-spec-width-marks) | [❌](../../results/common-term/wcwidth-spec.card.md#wcwidth-spec-width-marks) | [❌](../../results/contour/wcwidth-spec.card.md#wcwidth-spec-width-marks) | [✅](../../results/foot/wcwidth-spec.card.md#wcwidth-spec-width-marks) | [✅](../../results/ghostty/wcwidth-spec.card.md#wcwidth-spec-width-marks) | [❌](../../results/ghostty-vt/wcwidth-spec.card.md#wcwidth-spec-width-marks) | [❌](../../results/kitty/wcwidth-spec.card.md#wcwidth-spec-width-marks) | [❌](../../results/rio/wcwidth-spec.card.md#wcwidth-spec-width-marks) | [❌](../../results/st/wcwidth-spec.card.md#wcwidth-spec-width-marks) | [✅](../../results/tmux-in-xterm/wcwidth-spec.card.md#wcwidth-spec-width-marks) | [❌](../../results/urxvt/wcwidth-spec.card.md#wcwidth-spec-width-marks) | [❌](../../results/wezterm/wcwidth-spec.card.md#wcwidth-spec-width-marks) | [❌](../../results/wezterm-kitty-keyboard/wcwidth-spec.card.md#wcwidth-spec-width-marks) | [❌](../../results/xterm/wcwidth-spec.card.md#wcwidth-spec-width-marks) | [❌](../../results/xterm-102/wcwidth-spec.card.md#wcwidth-spec-width-marks) | [❌](../../results/xterm-220/wcwidth-spec.card.md#wcwidth-spec-width-marks) | [❌](../../results/xterm-220-udk/wcwidth-spec.card.md#wcwidth-spec-width-marks) | [❌](../../results/xterm-320/wcwidth-spec.card.md#wcwidth-spec-width-marks) | [❌](../../results/xterm-420/wcwidth-spec.card.md#wcwidth-spec-width-marks) | [❌](../../results/xterm-520/wcwidth-spec.card.md#wcwidth-spec-width-marks) | [❌](../../results/xterm-525/wcwidth-spec.card.md#wcwidth-spec-width-marks) |
| [Skin-tone modifiers attach only to eligible bases](../wcwidth-spec/width/modifiers/README.md) <sub>`wcwidth-spec/width/modifiers`</sub> | [❌](../../results/alacritty/wcwidth-spec.card.md#wcwidth-spec-width-modifiers) | [❌](../../results/common-term/wcwidth-spec.card.md#wcwidth-spec-width-modifiers) | [❌](../../results/contour/wcwidth-spec.card.md#wcwidth-spec-width-modifiers) | [❌](../../results/foot/wcwidth-spec.card.md#wcwidth-spec-width-modifiers) | [❌](../../results/ghostty/wcwidth-spec.card.md#wcwidth-spec-width-modifiers) | [❌](../../results/ghostty-vt/wcwidth-spec.card.md#wcwidth-spec-width-modifiers) | [❌](../../results/kitty/wcwidth-spec.card.md#wcwidth-spec-width-modifiers) | [❌](../../results/rio/wcwidth-spec.card.md#wcwidth-spec-width-modifiers) | [❌](../../results/st/wcwidth-spec.card.md#wcwidth-spec-width-modifiers) | [✅](../../results/tmux-in-xterm/wcwidth-spec.card.md#wcwidth-spec-width-modifiers) | [❌](../../results/urxvt/wcwidth-spec.card.md#wcwidth-spec-width-modifiers) | [❌](../../results/wezterm/wcwidth-spec.card.md#wcwidth-spec-width-modifiers) | [❌](../../results/wezterm-kitty-keyboard/wcwidth-spec.card.md#wcwidth-spec-width-modifiers) | [❌](../../results/xterm/wcwidth-spec.card.md#wcwidth-spec-width-modifiers) | [❌](../../results/xterm-102/wcwidth-spec.card.md#wcwidth-spec-width-modifiers) | [❌](../../results/xterm-220/wcwidth-spec.card.md#wcwidth-spec-width-modifiers) | [❌](../../results/xterm-220-udk/wcwidth-spec.card.md#wcwidth-spec-width-modifiers) | [❌](../../results/xterm-320/wcwidth-spec.card.md#wcwidth-spec-width-modifiers) | [❌](../../results/xterm-420/wcwidth-spec.card.md#wcwidth-spec-width-modifiers) | [❌](../../results/xterm-520/wcwidth-spec.card.md#wcwidth-spec-width-modifiers) | [❌](../../results/xterm-525/wcwidth-spec.card.md#wcwidth-spec-width-modifiers) |
| [Narrow printable samples take one cell](../wcwidth-spec/width/narrow/README.md) <sub>`wcwidth-spec/width/narrow`</sub> | [❌](../../results/alacritty/wcwidth-spec.card.md#wcwidth-spec-width-narrow) | [✅](../../results/common-term/wcwidth-spec.card.md#wcwidth-spec-width-narrow) | [✅](../../results/contour/wcwidth-spec.card.md#wcwidth-spec-width-narrow) | [✅](../../results/foot/wcwidth-spec.card.md#wcwidth-spec-width-narrow) | [✅](../../results/ghostty/wcwidth-spec.card.md#wcwidth-spec-width-narrow) | [✅](../../results/ghostty-vt/wcwidth-spec.card.md#wcwidth-spec-width-narrow) | [❌](../../results/kitty/wcwidth-spec.card.md#wcwidth-spec-width-narrow) | [✅](../../results/rio/wcwidth-spec.card.md#wcwidth-spec-width-narrow) | [✅](../../results/st/wcwidth-spec.card.md#wcwidth-spec-width-narrow) | [❌](../../results/tmux-in-xterm/wcwidth-spec.card.md#wcwidth-spec-width-narrow) | [✅](../../results/urxvt/wcwidth-spec.card.md#wcwidth-spec-width-narrow) | [✅](../../results/wezterm/wcwidth-spec.card.md#wcwidth-spec-width-narrow) | [✅](../../results/wezterm-kitty-keyboard/wcwidth-spec.card.md#wcwidth-spec-width-narrow) | [✅](../../results/xterm/wcwidth-spec.card.md#wcwidth-spec-width-narrow) | [✅](../../results/xterm-102/wcwidth-spec.card.md#wcwidth-spec-width-narrow) | [✅](../../results/xterm-220/wcwidth-spec.card.md#wcwidth-spec-width-narrow) | [✅](../../results/xterm-220-udk/wcwidth-spec.card.md#wcwidth-spec-width-narrow) | [✅](../../results/xterm-320/wcwidth-spec.card.md#wcwidth-spec-width-narrow) | [✅](../../results/xterm-420/wcwidth-spec.card.md#wcwidth-spec-width-narrow) | [✅](../../results/xterm-520/wcwidth-spec.card.md#wcwidth-spec-width-narrow) | [✅](../../results/xterm-525/wcwidth-spec.card.md#wcwidth-spec-width-narrow) |
| [Regional indicators pair into two-cell flags](../wcwidth-spec/width/regional/README.md) <sub>`wcwidth-spec/width/regional`</sub> | [❌](../../results/alacritty/wcwidth-spec.card.md#wcwidth-spec-width-regional) | [❌](../../results/common-term/wcwidth-spec.card.md#wcwidth-spec-width-regional) | [✅](../../results/contour/wcwidth-spec.card.md#wcwidth-spec-width-regional) | [❌](../../results/foot/wcwidth-spec.card.md#wcwidth-spec-width-regional) | [❌](../../results/ghostty/wcwidth-spec.card.md#wcwidth-spec-width-regional) | [❌](../../results/ghostty-vt/wcwidth-spec.card.md#wcwidth-spec-width-regional) | [❌](../../results/kitty/wcwidth-spec.card.md#wcwidth-spec-width-regional) | [❌](../../results/rio/wcwidth-spec.card.md#wcwidth-spec-width-regional) | [❌](../../results/st/wcwidth-spec.card.md#wcwidth-spec-width-regional) | [❌](../../results/tmux-in-xterm/wcwidth-spec.card.md#wcwidth-spec-width-regional) | [❌](../../results/urxvt/wcwidth-spec.card.md#wcwidth-spec-width-regional) | [❌](../../results/wezterm/wcwidth-spec.card.md#wcwidth-spec-width-regional) | [❌](../../results/wezterm-kitty-keyboard/wcwidth-spec.card.md#wcwidth-spec-width-regional) | [❌](../../results/xterm/wcwidth-spec.card.md#wcwidth-spec-width-regional) | [❌](../../results/xterm-102/wcwidth-spec.card.md#wcwidth-spec-width-regional) | [❌](../../results/xterm-220/wcwidth-spec.card.md#wcwidth-spec-width-regional) | [❌](../../results/xterm-220-udk/wcwidth-spec.card.md#wcwidth-spec-width-regional) | [❌](../../results/xterm-320/wcwidth-spec.card.md#wcwidth-spec-width-regional) | [❌](../../results/xterm-420/wcwidth-spec.card.md#wcwidth-spec-width-regional) | [❌](../../results/xterm-520/wcwidth-spec.card.md#wcwidth-spec-width-regional) | [❌](../../results/xterm-525/wcwidth-spec.card.md#wcwidth-spec-width-regional) |
| [Isolated spacing marks have zero measured advance](../wcwidth-spec/width/spacing-marks/README.md) <sub>`wcwidth-spec/width/spacing-marks`</sub> | [❌](../../results/alacritty/wcwidth-spec.card.md#wcwidth-spec-width-spacing-marks) | [❌](../../results/common-term/wcwidth-spec.card.md#wcwidth-spec-width-spacing-marks) | [✅](../../results/contour/wcwidth-spec.card.md#wcwidth-spec-width-spacing-marks) | [✅](../../results/foot/wcwidth-spec.card.md#wcwidth-spec-width-spacing-marks) | [❌](../../results/ghostty/wcwidth-spec.card.md#wcwidth-spec-width-spacing-marks) | [❌](../../results/ghostty-vt/wcwidth-spec.card.md#wcwidth-spec-width-spacing-marks) | [✅](../../results/kitty/wcwidth-spec.card.md#wcwidth-spec-width-spacing-marks) | [❌](../../results/rio/wcwidth-spec.card.md#wcwidth-spec-width-spacing-marks) | [❌](../../results/st/wcwidth-spec.card.md#wcwidth-spec-width-spacing-marks) | [✅](../../results/tmux-in-xterm/wcwidth-spec.card.md#wcwidth-spec-width-spacing-marks) | [❌](../../results/urxvt/wcwidth-spec.card.md#wcwidth-spec-width-spacing-marks) | [✅](../../results/wezterm/wcwidth-spec.card.md#wcwidth-spec-width-spacing-marks) | [✅](../../results/wezterm-kitty-keyboard/wcwidth-spec.card.md#wcwidth-spec-width-spacing-marks) | [❌](../../results/xterm/wcwidth-spec.card.md#wcwidth-spec-width-spacing-marks) | [❌](../../results/xterm-102/wcwidth-spec.card.md#wcwidth-spec-width-spacing-marks) | [❌](../../results/xterm-220/wcwidth-spec.card.md#wcwidth-spec-width-spacing-marks) | [❌](../../results/xterm-220-udk/wcwidth-spec.card.md#wcwidth-spec-width-spacing-marks) | [❌](../../results/xterm-320/wcwidth-spec.card.md#wcwidth-spec-width-spacing-marks) | [❌](../../results/xterm-420/wcwidth-spec.card.md#wcwidth-spec-width-spacing-marks) | [❌](../../results/xterm-520/wcwidth-spec.card.md#wcwidth-spec-width-spacing-marks) | [❌](../../results/xterm-525/wcwidth-spec.card.md#wcwidth-spec-width-spacing-marks) |
| [Text-style selectors can narrow eligible symbols](../wcwidth-spec/width/vs15/README.md) <sub>`wcwidth-spec/width/vs15`</sub> | [❌](../../results/alacritty/wcwidth-spec.card.md#wcwidth-spec-width-vs15) | [❌](../../results/common-term/wcwidth-spec.card.md#wcwidth-spec-width-vs15) | [❌](../../results/contour/wcwidth-spec.card.md#wcwidth-spec-width-vs15) | [❌](../../results/foot/wcwidth-spec.card.md#wcwidth-spec-width-vs15) | [❌](../../results/ghostty/wcwidth-spec.card.md#wcwidth-spec-width-vs15) | [❌](../../results/ghostty-vt/wcwidth-spec.card.md#wcwidth-spec-width-vs15) | [❌](../../results/kitty/wcwidth-spec.card.md#wcwidth-spec-width-vs15) | [❌](../../results/rio/wcwidth-spec.card.md#wcwidth-spec-width-vs15) | [❌](../../results/st/wcwidth-spec.card.md#wcwidth-spec-width-vs15) | [❌](../../results/tmux-in-xterm/wcwidth-spec.card.md#wcwidth-spec-width-vs15) | [❌](../../results/urxvt/wcwidth-spec.card.md#wcwidth-spec-width-vs15) | [❌](../../results/wezterm/wcwidth-spec.card.md#wcwidth-spec-width-vs15) | [❌](../../results/wezterm-kitty-keyboard/wcwidth-spec.card.md#wcwidth-spec-width-vs15) | [❌](../../results/xterm/wcwidth-spec.card.md#wcwidth-spec-width-vs15) | [❌](../../results/xterm-102/wcwidth-spec.card.md#wcwidth-spec-width-vs15) | [❌](../../results/xterm-220/wcwidth-spec.card.md#wcwidth-spec-width-vs15) | [❌](../../results/xterm-220-udk/wcwidth-spec.card.md#wcwidth-spec-width-vs15) | [❌](../../results/xterm-320/wcwidth-spec.card.md#wcwidth-spec-width-vs15) | [❌](../../results/xterm-420/wcwidth-spec.card.md#wcwidth-spec-width-vs15) | [❌](../../results/xterm-520/wcwidth-spec.card.md#wcwidth-spec-width-vs15) | [❌](../../results/xterm-525/wcwidth-spec.card.md#wcwidth-spec-width-vs15) |
| [Emoji-style selectors widen eligible narrow symbols](../wcwidth-spec/width/vs16/README.md) <sub>`wcwidth-spec/width/vs16`</sub> | [❌](../../results/alacritty/wcwidth-spec.card.md#wcwidth-spec-width-vs16) | [❌](../../results/common-term/wcwidth-spec.card.md#wcwidth-spec-width-vs16) | [❌](../../results/contour/wcwidth-spec.card.md#wcwidth-spec-width-vs16) | [❌](../../results/foot/wcwidth-spec.card.md#wcwidth-spec-width-vs16) | [❌](../../results/ghostty/wcwidth-spec.card.md#wcwidth-spec-width-vs16) | [❌](../../results/ghostty-vt/wcwidth-spec.card.md#wcwidth-spec-width-vs16) | [✅](../../results/kitty/wcwidth-spec.card.md#wcwidth-spec-width-vs16) | [❌](../../results/rio/wcwidth-spec.card.md#wcwidth-spec-width-vs16) | [❌](../../results/st/wcwidth-spec.card.md#wcwidth-spec-width-vs16) | [❌](../../results/tmux-in-xterm/wcwidth-spec.card.md#wcwidth-spec-width-vs16) | [❌](../../results/urxvt/wcwidth-spec.card.md#wcwidth-spec-width-vs16) | [❌](../../results/wezterm/wcwidth-spec.card.md#wcwidth-spec-width-vs16) | [❌](../../results/wezterm-kitty-keyboard/wcwidth-spec.card.md#wcwidth-spec-width-vs16) | [❌](../../results/xterm/wcwidth-spec.card.md#wcwidth-spec-width-vs16) | [❌](../../results/xterm-102/wcwidth-spec.card.md#wcwidth-spec-width-vs16) | [❌](../../results/xterm-220/wcwidth-spec.card.md#wcwidth-spec-width-vs16) | [❌](../../results/xterm-220-udk/wcwidth-spec.card.md#wcwidth-spec-width-vs16) | [❌](../../results/xterm-320/wcwidth-spec.card.md#wcwidth-spec-width-vs16) | [❌](../../results/xterm-420/wcwidth-spec.card.md#wcwidth-spec-width-vs16) | [❌](../../results/xterm-520/wcwidth-spec.card.md#wcwidth-spec-width-vs16) | [❌](../../results/xterm-525/wcwidth-spec.card.md#wcwidth-spec-width-vs16) |
| [Wide printable samples take two cells](../wcwidth-spec/width/wide/README.md) <sub>`wcwidth-spec/width/wide`</sub> | [❌](../../results/alacritty/wcwidth-spec.card.md#wcwidth-spec-width-wide) | [❌](../../results/common-term/wcwidth-spec.card.md#wcwidth-spec-width-wide) | [❌](../../results/contour/wcwidth-spec.card.md#wcwidth-spec-width-wide) | [✅](../../results/foot/wcwidth-spec.card.md#wcwidth-spec-width-wide) | [✅](../../results/ghostty/wcwidth-spec.card.md#wcwidth-spec-width-wide) | [❌](../../results/ghostty-vt/wcwidth-spec.card.md#wcwidth-spec-width-wide) | [❌](../../results/kitty/wcwidth-spec.card.md#wcwidth-spec-width-wide) | [❌](../../results/rio/wcwidth-spec.card.md#wcwidth-spec-width-wide) | [❌](../../results/st/wcwidth-spec.card.md#wcwidth-spec-width-wide) | [✅](../../results/tmux-in-xterm/wcwidth-spec.card.md#wcwidth-spec-width-wide) | [❌](../../results/urxvt/wcwidth-spec.card.md#wcwidth-spec-width-wide) | [❌](../../results/wezterm/wcwidth-spec.card.md#wcwidth-spec-width-wide) | [❌](../../results/wezterm-kitty-keyboard/wcwidth-spec.card.md#wcwidth-spec-width-wide) | [❌](../../results/xterm/wcwidth-spec.card.md#wcwidth-spec-width-wide) | [❌](../../results/xterm-102/wcwidth-spec.card.md#wcwidth-spec-width-wide) | [❌](../../results/xterm-220/wcwidth-spec.card.md#wcwidth-spec-width-wide) | [❌](../../results/xterm-220-udk/wcwidth-spec.card.md#wcwidth-spec-width-wide) | [❌](../../results/xterm-320/wcwidth-spec.card.md#wcwidth-spec-width-wide) | [❌](../../results/xterm-420/wcwidth-spec.card.md#wcwidth-spec-width-wide) | [❌](../../results/xterm-520/wcwidth-spec.card.md#wcwidth-spec-width-wide) | [❌](../../results/xterm-525/wcwidth-spec.card.md#wcwidth-spec-width-wide) |
| [Joined emoji occupy one two-cell cluster](../wcwidth-spec/width/zwj/README.md) <sub>`wcwidth-spec/width/zwj`</sub> | [❌](../../results/alacritty/wcwidth-spec.card.md#wcwidth-spec-width-zwj) | [❌](../../results/common-term/wcwidth-spec.card.md#wcwidth-spec-width-zwj) | [✅](../../results/contour/wcwidth-spec.card.md#wcwidth-spec-width-zwj) | [❌](../../results/foot/wcwidth-spec.card.md#wcwidth-spec-width-zwj) | [❌](../../results/ghostty/wcwidth-spec.card.md#wcwidth-spec-width-zwj) | [❌](../../results/ghostty-vt/wcwidth-spec.card.md#wcwidth-spec-width-zwj) | [✅](../../results/kitty/wcwidth-spec.card.md#wcwidth-spec-width-zwj) | [❌](../../results/rio/wcwidth-spec.card.md#wcwidth-spec-width-zwj) | [❌](../../results/st/wcwidth-spec.card.md#wcwidth-spec-width-zwj) | [✅](../../results/tmux-in-xterm/wcwidth-spec.card.md#wcwidth-spec-width-zwj) | [❌](../../results/urxvt/wcwidth-spec.card.md#wcwidth-spec-width-zwj) | [✅](../../results/wezterm/wcwidth-spec.card.md#wcwidth-spec-width-zwj) | [✅](../../results/wezterm-kitty-keyboard/wcwidth-spec.card.md#wcwidth-spec-width-zwj) | [❌](../../results/xterm/wcwidth-spec.card.md#wcwidth-spec-width-zwj) | [❌](../../results/xterm-102/wcwidth-spec.card.md#wcwidth-spec-width-zwj) | [❌](../../results/xterm-220/wcwidth-spec.card.md#wcwidth-spec-width-zwj) | [❌](../../results/xterm-220-udk/wcwidth-spec.card.md#wcwidth-spec-width-zwj) | [❌](../../results/xterm-320/wcwidth-spec.card.md#wcwidth-spec-width-zwj) | [❌](../../results/xterm-420/wcwidth-spec.card.md#wcwidth-spec-width-zwj) | [❌](../../results/xterm-520/wcwidth-spec.card.md#wcwidth-spec-width-zwj) | [❌](../../results/xterm-525/wcwidth-spec.card.md#wcwidth-spec-width-zwj) |
| gave a definite result | 12 of 12 | 12 of 12 | 12 of 12 | 12 of 12 | 12 of 12 | 12 of 12 | 12 of 12 | 12 of 12 | 12 of 12 | 12 of 12 | 12 of 12 | 12 of 12 | 12 of 12 | 12 of 12 | 12 of 12 | 12 of 12 | 12 of 12 | 12 of 12 | 12 of 12 | 12 of 12 | 12 of 12 |

See also: [the behaviours of wcwidth specification (python-wcwidth, measured by ucs-detect)](../README.md#wcwidth-spec) · [overview](../../README.md) · [test coverage](../coverage.md)

</details>
