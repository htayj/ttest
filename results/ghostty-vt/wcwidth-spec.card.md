# How libghostty-vt, Ghostty's terminal library (no window) did against wcwidth specification (python-wcwidth, measured by ucs-detect)

The terminal-emulation library from the Ghostty project, driven directly by ttest with no window and no tty. It is not the Ghostty application, so these results say nothing about Ghostty itself. Its pictures are drawn by ttest from the library's screen contents, not screenshots.

The newest results recorded outcomes for 12 behaviours: 3 pass, 9 fail.

<sub>Verification of the rules themselves: 12 draft.</sub>

<sub>ttest scorecard · terminal `ghostty-vt` 0.1.0-unstable-2026-08-06 · standard `wcwidth-spec`</sub>

This card covers all 12 behaviours in [wcwidth specification (python-wcwidth, measured by ucs-detect)](../../library/README.md#wcwidth-spec).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Soft hyphen keeps a printable cell](#wcwidth-spec-width-exceptions) | The ruler starts at the sample's left edge. |
| ❌ fail | [Hangul joining pieces share their base cells](#wcwidth-spec-width-hangul) | The ruler starts at the sample's left edge. |
| ✅ pass | [Indic conjuncts have a two-cell measurement cap](#wcwidth-spec-width-indic) | The ruler starts at the sample's left edge. |
| ❌ fail | [Combining marks add no cells](#wcwidth-spec-width-marks) | The ruler starts at the sample's left edge. |
| ❌ fail | [Skin-tone modifiers attach only to eligible bases](#wcwidth-spec-width-modifiers) | The ruler starts at the sample's left edge. |
| ✅ pass | [Narrow printable samples take one cell](#wcwidth-spec-width-narrow) | The ruler starts at the sample's left edge. |
| ❌ fail | [Regional indicators pair into two-cell flags](#wcwidth-spec-width-regional) | The ruler starts at the sample's left edge. |
| ❌ fail | [Isolated spacing marks have zero measured advance](#wcwidth-spec-width-spacing-marks) | The ruler starts at the sample's left edge. |
| ❌ fail | [Text-style selectors can narrow eligible symbols](#wcwidth-spec-width-vs15) | The ruler starts at the sample's left edge. |
| ❌ fail | [Emoji-style selectors widen eligible narrow symbols](#wcwidth-spec-width-vs16) | The ruler starts at the sample's left edge. |
| ❌ fail | [Wide printable samples take two cells](#wcwidth-spec-width-wide) | The ruler starts at the sample's left edge. |
| ❌ fail | [Joined emoji occupy one two-cell cluster](#wcwidth-spec-width-zwj) | The ruler starts at the sample's left edge. |

## Bounded Unicode width samples

Compared against Unicode 18.0.0; terminal Unicode version unknown. 286 selected standard/sample pairs, 286 eligible manifest samples, 44 oracle-only exclusions; 512 candidate budget. This is not exhaustive Unicode compliance. Agreement is among observed selected samples; observability is among selected samples. Core and wcwidth expectations are counted separately.

| standard | category | sample agreement | observed |
|---|---|---|---|
| wcwidth-spec | ASCII | 95/95 | 95/95 |
| wcwidth-spec | Age:18.0 | 9/12 | 12/12 |
| wcwidth-spec | Default\_Ignorable\_Code\_Point | 1/1 | 1/1 |
| wcwidth-spec | EAW:A | 12/12 | 12/12 |
| wcwidth-spec | EAW:F | 12/12 | 12/12 |
| wcwidth-spec | EAW:H | 11/11 | 11/11 |
| wcwidth-spec | EAW:N | 12/12 | 12/12 |
| wcwidth-spec | EAW:Na | 12/12 | 12/12 |
| wcwidth-spec | EAW:W | 11/11 | 11/11 |
| wcwidth-spec | Emoji-18.0 | 0/9 | 9/9 |
| wcwidth-spec | Emoji\_Modifier | 2/2 | 2/2 |
| wcwidth-spec | Emoji\_Modifier\_Base | 12/12 | 12/12 |
| wcwidth-spec | GC:Cf | 1/1 | 1/1 |
| wcwidth-spec | GC:Mc | 0/12 | 12/12 |
| wcwidth-spec | GC:Me | 9/9 | 9/9 |
| wcwidth-spec | GC:Mn | 12/12 | 12/12 |
| wcwidth-spec | ISC:Consonant | 12/12 | 12/12 |
| wcwidth-spec | ISC:Virama | 11/12 | 12/12 |
| wcwidth-spec | base-mark | 1/1 | 1/1 |
| wcwidth-spec | boundary | 10/11 | 11/11 |
| wcwidth-spec | emoji-zwj | 0/1 | 1/1 |
| wcwidth-spec | hangul | 1/1 | 1/1 |
| wcwidth-spec | indic | 8/8 | 8/8 |
| wcwidth-spec | isolated-mark | 1/1 | 1/1 |
| wcwidth-spec | modifier | 0/1 | 1/1 |
| wcwidth-spec | modifier-without-base | 1/1 | 1/1 |
| wcwidth-spec | multiple-marks | 1/1 | 1/1 |
| wcwidth-spec | regional-indicator | 1/4 | 4/4 |
| wcwidth-spec | variation | 7/10 | 10/10 |

<a id="wcwidth-spec-width-exceptions"></a>

## ✅ Soft hyphen keeps a printable cell

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Soft hyphen keeps a printable cell on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-19T004349Z-0c11/wcwidth-spec.lisp.evidence/wcwidth-spec/width/exceptions--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 11, column 1
+--------------------------------------------------------------------------------+
|Soft hyphen keeps a printable cell                                              |
|                                                                                |
|U+00AD                                                                          |
|                                                                                |
|Expected advance: 1 cells; expected cursor: row 10 col 11                       |
|                                                                                |
|                                                                                |
|                                                                                |
|         0123456789ABCDEF                                                       |
|         ­                                                                      |
|                                                                                |
|                                                                                |
|Observed advance: 1 cells; mode 2027: 2                                         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/wcwidth-spec/width/exceptions/README.md)

<sub>`wcwidth-spec/width/exceptions` · status draft · tests `wcwidth-spec/width/exceptions#u0000ad` ✅, `wcwidth-spec/width/exceptions#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-19T004349Z-0c11`, reference run, recorded 2026-11-19T00:43:49Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a71e93659d214ab482bdb508ce48159185eabf9`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-hangul"></a>

## ❌ Hangul joining pieces share their base cells

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Hangul joining pieces share their base cells on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-19T004349Z-0c11/wcwidth-spec.lisp.evidence/wcwidth-spec/width/hangul--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 11, column 1
+--------------------------------------------------------------------------------+
|Hangul joining pieces share their base cells                                    |
|                                                                                |
|U+1100 U+1161 U+11A8                                                            |
|                                                                                |
|Expected advance: 2 cells; expected cursor: row 10 col 12                       |
|                                                                                |
|                                                                                |
|                                                                                |
|         0123456789ABCDEF                                                       |
|         각                                                                     |
|                                                                                |
|                                                                                |
|Observed advance: 2 cells; mode 2027: 2                                         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *u00115f*: expected Expected advance: 2 cells; Observed advance: 0 cells; mode 2027: 2

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/hangul/README.md)

<sub>`wcwidth-spec/width/hangul` · status draft · tests `wcwidth-spec/width/hangul#u001100-001161-0011a8` ✅, `wcwidth-spec/width/hangul#u00115f` ❌, `wcwidth-spec/width/hangul#u001160` ✅, `wcwidth-spec/width/hangul#u0011ff` ✅, `wcwidth-spec/width/hangul#u00d7b0` ✅, `wcwidth-spec/width/hangul#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-19T004349Z-0c11`, reference run, recorded 2026-11-19T00:43:49Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a71e93659d214ab482bdb508ce48159185eabf9`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-indic"></a>

## ✅ Indic conjuncts have a two-cell measurement cap

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Indic conjuncts have a two-cell measurement cap on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-19T004349Z-0c11/wcwidth-spec.lisp.evidence/wcwidth-spec/width/indic--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 11, column 1
+--------------------------------------------------------------------------------+
|Indic conjuncts have a two-cell measurement cap                                 |
|                                                                                |
|U+0915 U+094D U+0937                                                            |
|                                                                                |
|Expected advance: 2 cells; expected cursor: row 10 col 12                       |
|                                                                                |
|                                                                                |
|                                                                                |
|         0123456789ABCDEF                                                       |
|         क्ष                                                                     |
|                                                                                |
|                                                                                |
|Observed advance: 2 cells; mode 2027: 2                                         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/wcwidth-spec/width/indic/README.md)

<sub>`wcwidth-spec/width/indic` · status draft · tests `wcwidth-spec/width/indic#u000915-00093c-00093e` ✅, `wcwidth-spec/width/indic#u000915-00093c-00094d-00200d-000937` ✅, `wcwidth-spec/width/indic#u000915-00093e` ✅, `wcwidth-spec/width/indic#u000915-00094d-000937` ✅, `wcwidth-spec/width/indic#u000915-00094d-00200c-000937` ✅, `wcwidth-spec/width/indic#u000b95-000bcd-000b95` ✅, `wcwidth-spec/width/indic#u000c95-000ccd-000c95` ✅, `wcwidth-spec/width/indic#u000d9a-000dca-000d9a` ✅, `wcwidth-spec/width/indic#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-19T004349Z-0c11`, reference run, recorded 2026-11-19T00:43:49Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a71e93659d214ab482bdb508ce48159185eabf9`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-marks"></a>

## ❌ Combining marks add no cells

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Combining marks add no cells on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-19T004349Z-0c11/wcwidth-spec.lisp.evidence/wcwidth-spec/width/marks--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 11, column 1
+--------------------------------------------------------------------------------+
|Combining marks add no cells                                                    |
|                                                                                |
|U+0061 U+0301 U+0308                                                            |
|                                                                                |
|Expected advance: 1 cells; expected cursor: row 10 col 11                       |
|                                                                                |
|                                                                                |
|                                                                                |
|         0123456789ABCDEF                                                       |
|         á̈                                                                      |
|                                                                                |
|                                                                                |
|Observed advance: 1 cells; mode 2027: 2                                         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *u001ade*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2
- Test *u001aec*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2
- Test *u011df0*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/marks/README.md)

<sub>`wcwidth-spec/width/marks` · status draft · tests `wcwidth-spec/width/marks#latin-combining-acute` ✅, `wcwidth-spec/width/marks#u000061-000301-000308` ✅, `wcwidth-spec/width/marks#u000301` ✅, `wcwidth-spec/width/marks#u000488` ✅, `wcwidth-spec/width/marks#u000489` ✅, `wcwidth-spec/width/marks#u000670` ✅, `wcwidth-spec/width/marks#u0009cd` ✅, `wcwidth-spec/width/marks#u000acd` ✅, `wcwidth-spec/width/marks#u000b63` ✅, `wcwidth-spec/width/marks#u000bcd` ✅, `wcwidth-spec/width/marks#u000c4d` ✅, `wcwidth-spec/width/marks#u000d41` ✅, `wcwidth-spec/width/marks#u000d4d` ✅, `wcwidth-spec/width/marks#u001074` ✅, `wcwidth-spec/width/marks#u001086` ✅, `wcwidth-spec/width/marks#u001752` ✅, `wcwidth-spec/width/marks#u001abe` ✅, `wcwidth-spec/width/marks#u001ade` ❌, `wcwidth-spec/width/marks#u001aec` ❌, `wcwidth-spec/width/marks#u001b73` ✅, `wcwidth-spec/width/marks#u001dff` ✅, `wcwidth-spec/width/marks#u0020dd` ✅, `wcwidth-spec/width/marks#u0020e0` ✅, `wcwidth-spec/width/marks#u0020e2` ✅, `wcwidth-spec/width/marks#u0020e4` ✅, `wcwidth-spec/width/marks#u00a670` ✅, `wcwidth-spec/width/marks#u00a672` ✅, `wcwidth-spec/width/marks#u00a8c4` ✅, `wcwidth-spec/width/marks#u010a06` ✅, `wcwidth-spec/width/marks#u011046` ✅, `wcwidth-spec/width/marks#u0110b9` ✅, `wcwidth-spec/width/marks#u011301` ✅, `wcwidth-spec/width/marks#u011442` ✅, `wcwidth-spec/width/marks#u0114c2` ✅, `wcwidth-spec/width/marks#u011839` ✅, `wcwidth-spec/width/marks#u011cb2` ✅, `wcwidth-spec/width/marks#u011df0` ❌, `wcwidth-spec/width/marks#u01da3b` ✅, `wcwidth-spec/width/marks#u01e08f` ✅, `wcwidth-spec/width/marks#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-19T004349Z-0c11`, reference run, recorded 2026-11-19T00:43:49Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a71e93659d214ab482bdb508ce48159185eabf9`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-modifiers"></a>

## ❌ Skin-tone modifiers attach only to eligible bases

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Skin-tone modifiers attach only to eligible bases on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-19T004349Z-0c11/wcwidth-spec.lisp.evidence/wcwidth-spec/width/modifiers--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 11, column 1
+--------------------------------------------------------------------------------+
|Skin-tone modifiers attach only to eligible bases                               |
|                                                                                |
|U+1F44D U+1F3FB                                                                 |
|                                                                                |
|Expected advance: 2 cells; expected cursor: row 10 col 12                       |
|                                                                                |
|                                                                                |
|                                                                                |
|         0123456789ABCDEF                                                       |
|         👍🏻                                                                   |
|                                                                                |
|                                                                                |
|Observed advance: 4 cells; mode 2027: 2                                         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *u01f44d-01f3fb*: expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2
- Test *demo*: expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/modifiers/README.md)

<sub>`wcwidth-spec/width/modifiers` · status draft · tests `wcwidth-spec/width/modifiers#u000041-01f3fb` ✅, `wcwidth-spec/width/modifiers#u01f3fb` ✅, `wcwidth-spec/width/modifiers#u01f3ff` ✅, `wcwidth-spec/width/modifiers#u01f44d-01f3fb` ❌, `wcwidth-spec/width/modifiers#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-19T004349Z-0c11`, reference run, recorded 2026-11-19T00:43:49Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a71e93659d214ab482bdb508ce48159185eabf9`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-narrow"></a>

## ✅ Narrow printable samples take one cell

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Narrow printable samples take one cell on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-19T004349Z-0c11/wcwidth-spec.lisp.evidence/wcwidth-spec/width/narrow--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 11, column 1
+--------------------------------------------------------------------------------+
|Narrow printable samples take one cell                                          |
|                                                                                |
|U+0041                                                                          |
|                                                                                |
|Expected advance: 1 cells; expected cursor: row 10 col 11                       |
|                                                                                |
|                                                                                |
|                                                                                |
|         0123456789ABCDEF                                                       |
|         A                                                                      |
|                                                                                |
|                                                                                |
|Observed advance: 1 cells; mode 2027: 2                                         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/wcwidth-spec/width/narrow/README.md)

<sub>`wcwidth-spec/width/narrow` · status draft · tests `wcwidth-spec/width/narrow#u000020` ✅, `wcwidth-spec/width/narrow#u000021` ✅, `wcwidth-spec/width/narrow#u000022` ✅, `wcwidth-spec/width/narrow#u000023` ✅, `wcwidth-spec/width/narrow#u000024` ✅, `wcwidth-spec/width/narrow#u000025` ✅, `wcwidth-spec/width/narrow#u000026` ✅, `wcwidth-spec/width/narrow#u000027` ✅, `wcwidth-spec/width/narrow#u000028` ✅, `wcwidth-spec/width/narrow#u000029` ✅, `wcwidth-spec/width/narrow#u00002a` ✅, `wcwidth-spec/width/narrow#u00002b` ✅, `wcwidth-spec/width/narrow#u00002c` ✅, `wcwidth-spec/width/narrow#u00002d` ✅, `wcwidth-spec/width/narrow#u00002e` ✅, `wcwidth-spec/width/narrow#u00002f` ✅, `wcwidth-spec/width/narrow#u000030` ✅, `wcwidth-spec/width/narrow#u000031` ✅, `wcwidth-spec/width/narrow#u000032` ✅, `wcwidth-spec/width/narrow#u000033` ✅, `wcwidth-spec/width/narrow#u000034` ✅, `wcwidth-spec/width/narrow#u000035` ✅, `wcwidth-spec/width/narrow#u000036` ✅, `wcwidth-spec/width/narrow#u000037` ✅, `wcwidth-spec/width/narrow#u000038` ✅, `wcwidth-spec/width/narrow#u000039` ✅, `wcwidth-spec/width/narrow#u00003a` ✅, `wcwidth-spec/width/narrow#u00003b` ✅, `wcwidth-spec/width/narrow#u00003c` ✅, `wcwidth-spec/width/narrow#u00003d` ✅, `wcwidth-spec/width/narrow#u00003e` ✅, `wcwidth-spec/width/narrow#u00003f` ✅, `wcwidth-spec/width/narrow#u000040` ✅, `wcwidth-spec/width/narrow#u000041` ✅, `wcwidth-spec/width/narrow#u000042` ✅, `wcwidth-spec/width/narrow#u000043` ✅, `wcwidth-spec/width/narrow#u000044` ✅, `wcwidth-spec/width/narrow#u000045` ✅, `wcwidth-spec/width/narrow#u000046` ✅, `wcwidth-spec/width/narrow#u000047` ✅, `wcwidth-spec/width/narrow#u000048` ✅, `wcwidth-spec/width/narrow#u000049` ✅, `wcwidth-spec/width/narrow#u00004a` ✅, `wcwidth-spec/width/narrow#u00004b` ✅, `wcwidth-spec/width/narrow#u00004c` ✅, `wcwidth-spec/width/narrow#u00004d` ✅, `wcwidth-spec/width/narrow#u00004e` ✅, `wcwidth-spec/width/narrow#u00004f` ✅, `wcwidth-spec/width/narrow#u000050` ✅, `wcwidth-spec/width/narrow#u000051` ✅, `wcwidth-spec/width/narrow#u000052` ✅, `wcwidth-spec/width/narrow#u000053` ✅, `wcwidth-spec/width/narrow#u000054` ✅, `wcwidth-spec/width/narrow#u000055` ✅, `wcwidth-spec/width/narrow#u000056` ✅, `wcwidth-spec/width/narrow#u000057` ✅, `wcwidth-spec/width/narrow#u000058` ✅, `wcwidth-spec/width/narrow#u000059` ✅, `wcwidth-spec/width/narrow#u00005a` ✅, `wcwidth-spec/width/narrow#u00005b` ✅, `wcwidth-spec/width/narrow#u00005c` ✅, `wcwidth-spec/width/narrow#u00005d` ✅, `wcwidth-spec/width/narrow#u00005e` ✅, `wcwidth-spec/width/narrow#u00005f` ✅, `wcwidth-spec/width/narrow#u000060` ✅, `wcwidth-spec/width/narrow#u000061` ✅, `wcwidth-spec/width/narrow#u000062` ✅, `wcwidth-spec/width/narrow#u000063` ✅, `wcwidth-spec/width/narrow#u000064` ✅, `wcwidth-spec/width/narrow#u000065` ✅, `wcwidth-spec/width/narrow#u000066` ✅, `wcwidth-spec/width/narrow#u000067` ✅, `wcwidth-spec/width/narrow#u000068` ✅, `wcwidth-spec/width/narrow#u000069` ✅, `wcwidth-spec/width/narrow#u00006a` ✅, `wcwidth-spec/width/narrow#u00006b` ✅, `wcwidth-spec/width/narrow#u00006c` ✅, `wcwidth-spec/width/narrow#u00006d` ✅, `wcwidth-spec/width/narrow#u00006e` ✅, `wcwidth-spec/width/narrow#u00006f` ✅, `wcwidth-spec/width/narrow#u000070` ✅, `wcwidth-spec/width/narrow#u000071` ✅, `wcwidth-spec/width/narrow#u000072` ✅, `wcwidth-spec/width/narrow#u000073` ✅, `wcwidth-spec/width/narrow#u000074` ✅, `wcwidth-spec/width/narrow#u000075` ✅, `wcwidth-spec/width/narrow#u000076` ✅, `wcwidth-spec/width/narrow#u000077` ✅, `wcwidth-spec/width/narrow#u000078` ✅, `wcwidth-spec/width/narrow#u000079` ✅, `wcwidth-spec/width/narrow#u00007a` ✅, `wcwidth-spec/width/narrow#u00007b` ✅, `wcwidth-spec/width/narrow#u00007c` ✅, `wcwidth-spec/width/narrow#u00007d` ✅, `wcwidth-spec/width/narrow#u00007e` ✅, `wcwidth-spec/width/narrow#u0000a0` ✅, `wcwidth-spec/width/narrow#u0000aa` ✅, `wcwidth-spec/width/narrow#u0000b0` ✅, `wcwidth-spec/width/narrow#u0000b8` ✅, `wcwidth-spec/width/narrow#u000142` ✅, `wcwidth-spec/width/narrow#u0001cd` ✅, `wcwidth-spec/width/narrow#u0003b1` ✅, `wcwidth-spec/width/narrow#u00058c` ✅, `wcwidth-spec/width/narrow#u0009dd` ✅, `wcwidth-spec/width/narrow#u000a2a` ✅, `wcwidth-spec/width/narrow#u000a33` ✅, `wcwidth-spec/width/narrow#u000a36` ✅, `wcwidth-spec/width/narrow#u000db3` ✅, `wcwidth-spec/width/narrow#u000e45` ✅, `wcwidth-spec/width/narrow#u00108e` ✅, `wcwidth-spec/width/narrow#u001a4c` ✅, `wcwidth-spec/width/narrow#u001b33` ✅, `wcwidth-spec/width/narrow#u00201d` ✅, `wcwidth-spec/width/narrow#u002033` ✅, `wcwidth-spec/width/narrow#u0020c4` ✅, `wcwidth-spec/width/narrow#u002135` ✅, `wcwidth-spec/width/narrow#u002206` ✅, `wcwidth-spec/width/narrow#u00249c` ✅, `wcwidth-spec/width/narrow#u002596` ✅, `wcwidth-spec/width/narrow#u0025c1` ✅, `wcwidth-spec/width/narrow#u0025cb` ✅, `wcwidth-spec/width/narrow#u002642` ✅, `wcwidth-spec/width/narrow#u00270d` ✅, `wcwidth-spec/width/narrow#u0027e8` ✅, `wcwidth-spec/width/narrow#u0027ed` ✅, `wcwidth-spec/width/narrow#u002986` ✅, `wcwidth-spec/width/narrow#u00a7dd` ✅, `wcwidth-spec/width/narrow#u00ab6c` ✅, `wcwidth-spec/width/narrow#u00abd0` ✅, `wcwidth-spec/width/narrow#u00ff64` ✅, `wcwidth-spec/width/narrow#u00ff66` ✅, `wcwidth-spec/width/narrow#u00ff6f` ✅, `wcwidth-spec/width/narrow#u00ff71` ✅, `wcwidth-spec/width/narrow#u00ff9f` ✅, `wcwidth-spec/width/narrow#u00ffd2` ✅, `wcwidth-spec/width/narrow#u00ffd7` ✅, `wcwidth-spec/width/narrow#u00ffda` ✅, `wcwidth-spec/width/narrow#u00ffe8` ✅, `wcwidth-spec/width/narrow#u00ffed` ✅, `wcwidth-spec/width/narrow#u00ffee` ✅, `wcwidth-spec/width/narrow#u010ec9` ✅, `wcwidth-spec/width/narrow#u011172` ✅, `wcwidth-spec/width/narrow#u011a83` ✅, `wcwidth-spec/width/narrow#u01247f` ✅, `wcwidth-spec/width/narrow#u012550` ✅, `wcwidth-spec/width/narrow#u016100` ✅, `wcwidth-spec/width/narrow#u016800` ✅, `wcwidth-spec/width/narrow#u01cec0` ✅, `wcwidth-spec/width/narrow#u01d74e` ✅, `wcwidth-spec/width/narrow#u01e12c` ✅, `wcwidth-spec/width/narrow#u01f093` ✅, `wcwidth-spec/width/narrow#u01f18d` ✅, `wcwidth-spec/width/narrow#u01f3cb` ✅, `wcwidth-spec/width/narrow#u01f67f` ✅, `wcwidth-spec/width/narrow#u01f7f1` ✅, `wcwidth-spec/width/narrow#u01f7ff` ✅, `wcwidth-spec/width/narrow#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-19T004349Z-0c11`, reference run, recorded 2026-11-19T00:43:49Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a71e93659d214ab482bdb508ce48159185eabf9`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-regional"></a>

## ❌ Regional indicators pair into two-cell flags

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Regional indicators pair into two-cell flags on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-19T004349Z-0c11/wcwidth-spec.lisp.evidence/wcwidth-spec/width/regional--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 11, column 1
+--------------------------------------------------------------------------------+
|Regional indicators pair into two-cell flags                                    |
|                                                                                |
|U+1F1E6 U+1F1E7                                                                 |
|                                                                                |
|Expected advance: 2 cells; expected cursor: row 10 col 12                       |
|                                                                                |
|                                                                                |
|                                                                                |
|         0123456789ABCDEF                                                       |
|         🇦🇧                                                                   |
|                                                                                |
|                                                                                |
|Observed advance: 4 cells; mode 2027: 2                                         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *u01f1e6-01f1e7*: expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2
- Test *u01f1e6-01f1e7-01f1e8*: expected Expected advance: 4 cells; Observed advance: 6 cells; mode 2027: 2
- Test *u01f1e6-01f1e7-01f1e8-01f1e9*: expected Expected advance: 4 cells; Observed advance: 8 cells; mode 2027: 2
- Test *demo*: expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/regional/README.md)

<sub>`wcwidth-spec/width/regional` · status draft · tests `wcwidth-spec/width/regional#u01f1e6` ✅, `wcwidth-spec/width/regional#u01f1e6-01f1e7` ❌, `wcwidth-spec/width/regional#u01f1e6-01f1e7-01f1e8` ❌, `wcwidth-spec/width/regional#u01f1e6-01f1e7-01f1e8-01f1e9` ❌, `wcwidth-spec/width/regional#u01f1ff` ✅, `wcwidth-spec/width/regional#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-19T004349Z-0c11`, reference run, recorded 2026-11-19T00:43:49Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a71e93659d214ab482bdb508ce48159185eabf9`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-spacing-marks"></a>

## ❌ Isolated spacing marks have zero measured advance

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Isolated spacing marks have zero measured advance on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-19T004349Z-0c11/wcwidth-spec.lisp.evidence/wcwidth-spec/width/spacing-marks--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 11, column 1
+--------------------------------------------------------------------------------+
|Isolated spacing marks have zero measured advance                               |
|                                                                                |
|U+093B                                                                          |
|                                                                                |
|Expected advance: 0 cells; expected cursor: row 10 col 10                       |
|                                                                                |
|                                                                                |
|                                                                                |
|         0123456789ABCDEF                                                       |
|         ऻ                                                                      |
|                                                                                |
|                                                                                |
|Observed advance: 1 cells; mode 2027: 2                                         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *u00093b*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2
- Test *u000c44*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2
- Test *u000d02*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2
- Test *u00102c*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2
- Test *u001ba7*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2
- Test *u00a952*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2
- Test *u00aaee*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2
- Test *u00abe9*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2
- Test *u011002*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2
- Test *u011082*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2
- Test *u0110b7*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2
- Test *u0116b6*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2
- Test *u0119d1*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2
- Test *demo*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/spacing-marks/README.md)

<sub>`wcwidth-spec/width/spacing-marks` · status draft · tests `wcwidth-spec/width/spacing-marks#u00093b` ❌, `wcwidth-spec/width/spacing-marks#u000c44` ❌, `wcwidth-spec/width/spacing-marks#u000d02` ❌, `wcwidth-spec/width/spacing-marks#u00102c` ❌, `wcwidth-spec/width/spacing-marks#u001ba7` ❌, `wcwidth-spec/width/spacing-marks#u00a952` ❌, `wcwidth-spec/width/spacing-marks#u00aaee` ❌, `wcwidth-spec/width/spacing-marks#u00abe9` ❌, `wcwidth-spec/width/spacing-marks#u011002` ❌, `wcwidth-spec/width/spacing-marks#u011082` ❌, `wcwidth-spec/width/spacing-marks#u0110b7` ❌, `wcwidth-spec/width/spacing-marks#u0116b6` ❌, `wcwidth-spec/width/spacing-marks#u0119d1` ❌, `wcwidth-spec/width/spacing-marks#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-19T004349Z-0c11`, reference run, recorded 2026-11-19T00:43:49Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a71e93659d214ab482bdb508ce48159185eabf9`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-vs15"></a>

## ❌ Text-style selectors can narrow eligible symbols

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Text-style selectors can narrow eligible symbols on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-19T004349Z-0c11/wcwidth-spec.lisp.evidence/wcwidth-spec/width/vs15--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 11, column 1
+--------------------------------------------------------------------------------+
|Text-style selectors can narrow eligible symbols                                |
|                                                                                |
|U+231A U+FE0E                                                                   |
|                                                                                |
|Expected advance: 1 cells; expected cursor: row 10 col 11                       |
|                                                                                |
|                                                                                |
|                                                                                |
|         0123456789ABCDEF                                                       |
|         ⌚︎                                                                     |
|                                                                                |
|                                                                                |
|Observed advance: 2 cells; mode 2027: 2                                         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *u00231a-00fe0e*: expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 2
- Test *demo*: expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 2

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/vs15/README.md)

<sub>`wcwidth-spec/width/vs15` · status draft · tests `wcwidth-spec/width/vs15#u000041-00fe0e` ✅, `wcwidth-spec/width/vs15#u00231a-00fe0e` ❌, `wcwidth-spec/width/vs15#u00263a-00fe0e` ✅, `wcwidth-spec/width/vs15#u002764-00fe0e` ✅, `wcwidth-spec/width/vs15#u01f600-00fe0e` ✅, `wcwidth-spec/width/vs15#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-19T004349Z-0c11`, reference run, recorded 2026-11-19T00:43:49Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a71e93659d214ab482bdb508ce48159185eabf9`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-vs16"></a>

## ❌ Emoji-style selectors widen eligible narrow symbols

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Emoji-style selectors widen eligible narrow symbols on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-19T004349Z-0c11/wcwidth-spec.lisp.evidence/wcwidth-spec/width/vs16--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 11, column 1
+--------------------------------------------------------------------------------+
|Emoji-style selectors widen eligible narrow symbols                             |
|                                                                                |
|U+2764 U+FE0F                                                                   |
|                                                                                |
|Expected advance: 2 cells; expected cursor: row 10 col 12                       |
|                                                                                |
|                                                                                |
|                                                                                |
|         0123456789ABCDEF                                                       |
|         ❤️                                                                      |
|                                                                                |
|                                                                                |
|Observed advance: 1 cells; mode 2027: 2                                         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *u00263a-00fe0f*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2
- Test *u002764-00fe0f*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2
- Test *demo*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/vs16/README.md)

<sub>`wcwidth-spec/width/vs16` · status draft · tests `wcwidth-spec/width/vs16#u000041-00fe0f` ✅, `wcwidth-spec/width/vs16#u00231a-00fe0f` ✅, `wcwidth-spec/width/vs16#u00263a-00fe0f` ❌, `wcwidth-spec/width/vs16#u002764-00fe0f` ❌, `wcwidth-spec/width/vs16#u01f600-00fe0f` ✅, `wcwidth-spec/width/vs16#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-19T004349Z-0c11`, reference run, recorded 2026-11-19T00:43:49Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a71e93659d214ab482bdb508ce48159185eabf9`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-wide"></a>

## ❌ Wide printable samples take two cells

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Wide printable samples take two cells on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-19T004349Z-0c11/wcwidth-spec.lisp.evidence/wcwidth-spec/width/wide--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 11, column 1
+--------------------------------------------------------------------------------+
|Wide printable samples take two cells                                           |
|                                                                                |
|U+FF21                                                                          |
|                                                                                |
|Expected advance: 2 cells; expected cursor: row 10 col 12                       |
|                                                                                |
|                                                                                |
|                                                                                |
|         0123456789ABCDEF                                                       |
|         Ａ                                                                     |
|                                                                                |
|                                                                                |
|Observed advance: 2 cells; mode 2027: 2                                         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *u01f6d9*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2
- Test *u01fa8b*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2
- Test *u01fa8c*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2
- Test *u01fa8d*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2
- Test *u01facc*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2
- Test *u01fadd*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2
- Test *u01faeb*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2
- Test *u01faf9*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2
- Test *u01fafa*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/wide/README.md)

<sub>`wcwidth-spec/width/wide` · status draft · tests `wcwidth-spec/width/wide#u00274e` ✅, `wcwidth-spec/width/wide#u003015` ✅, `wcwidth-spec/width/wide#u0031ef` ✅, `wcwidth-spec/width/wide#u00a016` ✅, `wcwidth-spec/width/wide#u00ff05` ✅, `wcwidth-spec/width/wide#u00ff0d` ✅, `wcwidth-spec/width/wide#u00ff1f` ✅, `wcwidth-spec/width/wide#u00ff21` ✅, `wcwidth-spec/width/wide#u00ff3d` ✅, `wcwidth-spec/width/wide#u00ff41` ✅, `wcwidth-spec/width/wide#u00ff5a` ✅, `wcwidth-spec/width/wide#u00ff5c` ✅, `wcwidth-spec/width/wide#u00ff5d` ✅, `wcwidth-spec/width/wide#u00ffe2` ✅, `wcwidth-spec/width/wide#u00ffe3` ✅, `wcwidth-spec/width/wide#u00ffe6` ✅, `wcwidth-spec/width/wide#u018d80` ✅, `wcwidth-spec/width/wide#u01aff0` ✅, `wcwidth-spec/width/wide#u01aff5` ✅, `wcwidth-spec/width/wide#u01d300` ✅, `wcwidth-spec/width/wide#u01f248` ✅, `wcwidth-spec/width/wide#u01f3c4` ✅, `wcwidth-spec/width/wide#u01f3c7` ✅, `wcwidth-spec/width/wide#u01f48f` ✅, `wcwidth-spec/width/wide#u01f54b` ✅, `wcwidth-spec/width/wide#u01f595` ✅, `wcwidth-spec/width/wide#u01f645` ✅, `wcwidth-spec/width/wide#u01f6a3` ✅, `wcwidth-spec/width/wide#u01f6b4` ✅, `wcwidth-spec/width/wide#u01f6d8` ✅, `wcwidth-spec/width/wide#u01f6d9` ❌, `wcwidth-spec/width/wide#u01f919` ✅, `wcwidth-spec/width/wide#u01f939` ✅, `wcwidth-spec/width/wide#u01f945` ✅, `wcwidth-spec/width/wide#u01f9b9` ✅, `wcwidth-spec/width/wide#u01fa8b` ❌, `wcwidth-spec/width/wide#u01fa8c` ❌, `wcwidth-spec/width/wide#u01fa8d` ❌, `wcwidth-spec/width/wide#u01facc` ❌, `wcwidth-spec/width/wide#u01fadd` ❌, `wcwidth-spec/width/wide#u01fae8` ✅, `wcwidth-spec/width/wide#u01faeb` ❌, `wcwidth-spec/width/wide#u01faf9` ❌, `wcwidth-spec/width/wide#u01fafa` ❌, `wcwidth-spec/width/wide#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-19T004349Z-0c11`, reference run, recorded 2026-11-19T00:43:49Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a71e93659d214ab482bdb508ce48159185eabf9`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-zwj"></a>

## ❌ Joined emoji occupy one two-cell cluster

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Joined emoji occupy one two-cell cluster on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-19T004349Z-0c11/wcwidth-spec.lisp.evidence/wcwidth-spec/width/zwj--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 11, column 1
+--------------------------------------------------------------------------------+
|Joined emoji occupy one two-cell cluster                                        |
|                                                                                |
|U+1F469 U+200D U+1F4BB                                                          |
|                                                                                |
|Expected advance: 2 cells; expected cursor: row 10 col 12                       |
|                                                                                |
|                                                                                |
|                                                                                |
|         0123456789ABCDEF                                                       |
|         👩‍💻                                                                   |
|                                                                                |
|                                                                                |
|Observed advance: 4 cells; mode 2027: 2                                         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *u01f469-00200d-01f4bb*: expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2
- Test *demo*: expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/zwj/README.md)

<sub>`wcwidth-spec/width/zwj` · status draft · tests `wcwidth-spec/width/zwj#u01f469-00200d-01f4bb` ❌, `wcwidth-spec/width/zwj#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-19T004349Z-0c11`, reference run, recorded 2026-11-19T00:43:49Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `2a71e93659d214ab482bdb508ce48159185eabf9`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **measured set** counts every behaviour whose rule can be scored: verified rules, rules still being verified, rules awaiting re-verification and drafts. A measurement records what the terminal did, not how recently the rule was checked. Results for a rule that is disputed or unsettled are shown but never scored. The **verified-only set** counts only the behaviours whose rule is verified today.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| wcwidth-spec | 25% (3/12) | 100% (12/12) | 12 | 3 | 9 | 0 | 0 | 0 | 0 | 0 |
| wcwidth-spec (own) | 25% (3/12) | 100% (12/12) | 12 | 3 | 9 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| wcwidth-spec | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| wcwidth-spec (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-11-19T004349Z-0c11`: reference run · no level limit · 12 behaviours
- device attributes (DA1): `?62;22c`
- secondary device attributes (DA2): `>1;0;0c`
- version (XTVERSION): `libghostty`
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- ttest reads the screen contents straight from the terminal library, so screen-content checks need no report from the terminal.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.

</details>
