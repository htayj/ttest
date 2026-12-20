# How Ghostty GUI in an isolated X11 window did against wcwidth specification (python-wcwidth, measured by ucs-detect)

Ghostty GUI running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 12 behaviours: 5 pass, 7 fail.

<sub>Verification of the rules themselves: 12 draft.</sub>

<sub>ttest scorecard · terminal `ghostty` 1.4.0 · standard `wcwidth-spec`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 12 behaviours in [wcwidth specification (python-wcwidth, measured by ucs-detect)](../../library/README.md#wcwidth-spec).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Soft hyphen keeps a printable cell](#wcwidth-spec-width-exceptions) | The ruler starts at the sample's left edge. |
| ❌ fail | [Hangul joining pieces share their base cells](#wcwidth-spec-width-hangul) | The ruler starts at the sample's left edge. |
| ✅ pass | [Indic conjuncts have a two-cell measurement cap](#wcwidth-spec-width-indic) | The ruler starts at the sample's left edge. |
| ✅ pass | [Combining marks add no cells](#wcwidth-spec-width-marks) | The ruler starts at the sample's left edge. |
| ❌ fail | [Skin-tone modifiers attach only to eligible bases](#wcwidth-spec-width-modifiers) | The ruler starts at the sample's left edge. |
| ✅ pass | [Narrow printable samples take one cell](#wcwidth-spec-width-narrow) | The ruler starts at the sample's left edge. |
| ❌ fail | [Regional indicators pair into two-cell flags](#wcwidth-spec-width-regional) | The ruler starts at the sample's left edge. |
| ❌ fail | [Isolated spacing marks have zero measured advance](#wcwidth-spec-width-spacing-marks) | The ruler starts at the sample's left edge. |
| ❌ fail | [Text-style selectors can narrow eligible symbols](#wcwidth-spec-width-vs15) | The ruler starts at the sample's left edge. |
| ❌ fail | [Emoji-style selectors widen eligible narrow symbols](#wcwidth-spec-width-vs16) | The ruler starts at the sample's left edge. |
| ✅ pass | [Wide printable samples take two cells](#wcwidth-spec-width-wide) | The ruler starts at the sample's left edge. |
| ❌ fail | [Joined emoji occupy one two-cell cluster](#wcwidth-spec-width-zwj) | The ruler starts at the sample's left edge. |

## Bounded Unicode width samples

Compared against Unicode 18.0.0; terminal Unicode version unknown. 286 selected standard/sample pairs, 286 eligible manifest samples, 44 oracle-only exclusions; 512 candidate budget. This is not exhaustive Unicode compliance. Agreement is among observed selected samples; observability is among selected samples. Core and wcwidth expectations are counted separately.

| standard | category | sample agreement | observed |
|---|---|---|---|
| wcwidth-spec | ASCII | 95/95 | 95/95 |
| wcwidth-spec | Age:18.0 | 12/12 | 12/12 |
| wcwidth-spec | Default\_Ignorable\_Code\_Point | 1/1 | 1/1 |
| wcwidth-spec | EAW:A | 12/12 | 12/12 |
| wcwidth-spec | EAW:F | 12/12 | 12/12 |
| wcwidth-spec | EAW:H | 11/11 | 11/11 |
| wcwidth-spec | EAW:N | 12/12 | 12/12 |
| wcwidth-spec | EAW:Na | 12/12 | 12/12 |
| wcwidth-spec | EAW:W | 11/11 | 11/11 |
| wcwidth-spec | Emoji-18.0 | 9/9 | 9/9 |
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

![Soft hyphen keeps a printable cell on Ghostty GUI in an isolated X11 window (test demo)](../media/d8/d8ae2d4c1cc242f7e393ea2888dd907e2aa0969a1af7f08253d2db819c18e95e.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/wcwidth-spec/width/exceptions/README.md)

<sub>`wcwidth-spec/width/exceptions` · status draft · tests `wcwidth-spec/width/exceptions#demo` ✅, `wcwidth-spec/width/exceptions#u0000ad` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T191542Z-0119`, primary cold run of a paired acquisition, recorded 2026-11-20T19:15:42Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment ba2551bfd37ba87ce459e69b3f227fa1fe7d2a8cb3b62e986b7401b561763c4b.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-hangul"></a>

## ❌ Hangul joining pieces share their base cells

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Hangul joining pieces share their base cells on Ghostty GUI in an isolated X11 window (test demo)](../media/d3/d333d0a7c2f12fd445571f6caded43dc18650e946143b1c7348166cef4075df0.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *u00115f*: expected Expected advance: 2 cells; Observed advance: 0 cells; mode 2027: 2

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/hangul/README.md)

<sub>`wcwidth-spec/width/hangul` · status draft · tests `wcwidth-spec/width/hangul#demo` ✅, `wcwidth-spec/width/hangul#u001100-001161-0011a8` ✅, `wcwidth-spec/width/hangul#u00115f` ❌, `wcwidth-spec/width/hangul#u001160` ✅, `wcwidth-spec/width/hangul#u0011ff` ✅, `wcwidth-spec/width/hangul#u00d7b0` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T191542Z-0119`, primary cold run of a paired acquisition, recorded 2026-11-20T19:15:42Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment ba2551bfd37ba87ce459e69b3f227fa1fe7d2a8cb3b62e986b7401b561763c4b.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-indic"></a>

## ✅ Indic conjuncts have a two-cell measurement cap

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Indic conjuncts have a two-cell measurement cap on Ghostty GUI in an isolated X11 window (test demo)](../media/f3/f3d0eddf310dcf9e4ac19c304f661260920b6010db336bce69730d0557fc351e.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/wcwidth-spec/width/indic/README.md)

<sub>`wcwidth-spec/width/indic` · status draft · tests `wcwidth-spec/width/indic#demo` ✅, `wcwidth-spec/width/indic#u000915-00093c-00093e` ✅, `wcwidth-spec/width/indic#u000915-00093c-00094d-00200d-000937` ✅, `wcwidth-spec/width/indic#u000915-00093e` ✅, `wcwidth-spec/width/indic#u000915-00094d-000937` ✅, `wcwidth-spec/width/indic#u000915-00094d-00200c-000937` ✅, `wcwidth-spec/width/indic#u000b95-000bcd-000b95` ✅, `wcwidth-spec/width/indic#u000c95-000ccd-000c95` ✅, `wcwidth-spec/width/indic#u000d9a-000dca-000d9a` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T191542Z-0119`, primary cold run of a paired acquisition, recorded 2026-11-20T19:15:42Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment ba2551bfd37ba87ce459e69b3f227fa1fe7d2a8cb3b62e986b7401b561763c4b.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-marks"></a>

## ✅ Combining marks add no cells

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Combining marks add no cells on Ghostty GUI in an isolated X11 window (test demo)](../media/6d/6dcc3659f1627309c0aebdff469c110ae6ea8ddbeb6845c58c23e7875d18685f.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/wcwidth-spec/width/marks/README.md)

<sub>`wcwidth-spec/width/marks` · status draft · tests `wcwidth-spec/width/marks#demo` ✅, `wcwidth-spec/width/marks#latin-combining-acute` ✅, `wcwidth-spec/width/marks#u000061-000301-000308` ✅, `wcwidth-spec/width/marks#u000301` ✅, `wcwidth-spec/width/marks#u000488` ✅, `wcwidth-spec/width/marks#u000489` ✅, `wcwidth-spec/width/marks#u000670` ✅, `wcwidth-spec/width/marks#u0009cd` ✅, `wcwidth-spec/width/marks#u000acd` ✅, `wcwidth-spec/width/marks#u000b63` ✅, `wcwidth-spec/width/marks#u000bcd` ✅, `wcwidth-spec/width/marks#u000c4d` ✅, `wcwidth-spec/width/marks#u000d41` ✅, `wcwidth-spec/width/marks#u000d4d` ✅, `wcwidth-spec/width/marks#u001074` ✅, `wcwidth-spec/width/marks#u001086` ✅, `wcwidth-spec/width/marks#u001752` ✅, `wcwidth-spec/width/marks#u001abe` ✅, `wcwidth-spec/width/marks#u001ade` ✅, `wcwidth-spec/width/marks#u001aec` ✅, `wcwidth-spec/width/marks#u001b73` ✅, `wcwidth-spec/width/marks#u001dff` ✅, `wcwidth-spec/width/marks#u0020dd` ✅, `wcwidth-spec/width/marks#u0020e0` ✅, `wcwidth-spec/width/marks#u0020e2` ✅, `wcwidth-spec/width/marks#u0020e4` ✅, `wcwidth-spec/width/marks#u00a670` ✅, `wcwidth-spec/width/marks#u00a672` ✅, `wcwidth-spec/width/marks#u00a8c4` ✅, `wcwidth-spec/width/marks#u010a06` ✅, `wcwidth-spec/width/marks#u011046` ✅, `wcwidth-spec/width/marks#u0110b9` ✅, `wcwidth-spec/width/marks#u011301` ✅, `wcwidth-spec/width/marks#u011442` ✅, `wcwidth-spec/width/marks#u0114c2` ✅, `wcwidth-spec/width/marks#u011839` ✅, `wcwidth-spec/width/marks#u011cb2` ✅, `wcwidth-spec/width/marks#u011df0` ✅, `wcwidth-spec/width/marks#u01da3b` ✅, `wcwidth-spec/width/marks#u01e08f` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T191542Z-0119`, primary cold run of a paired acquisition, recorded 2026-11-20T19:15:42Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment ba2551bfd37ba87ce459e69b3f227fa1fe7d2a8cb3b62e986b7401b561763c4b.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-modifiers"></a>

## ❌ Skin-tone modifiers attach only to eligible bases

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Skin-tone modifiers attach only to eligible bases on Ghostty GUI in an isolated X11 window (test demo)](../media/65/659dbf7e588d0c1ce68d5f07764a1cd0c1a7567f02cc86c30640146f6e7670a7.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2
- Test *u01f44d-01f3fb*: expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/modifiers/README.md)

<sub>`wcwidth-spec/width/modifiers` · status draft · tests `wcwidth-spec/width/modifiers#demo` ❌, `wcwidth-spec/width/modifiers#u000041-01f3fb` ✅, `wcwidth-spec/width/modifiers#u01f3fb` ✅, `wcwidth-spec/width/modifiers#u01f3ff` ✅, `wcwidth-spec/width/modifiers#u01f44d-01f3fb` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T191542Z-0119`, primary cold run of a paired acquisition, recorded 2026-11-20T19:15:42Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment ba2551bfd37ba87ce459e69b3f227fa1fe7d2a8cb3b62e986b7401b561763c4b.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-narrow"></a>

## ✅ Narrow printable samples take one cell

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Narrow printable samples take one cell on Ghostty GUI in an isolated X11 window (test demo)](../media/57/57322c8a3aebc79601a0da3a4897050ab5830dd91bc66e544d7dcc865bae9be7.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/wcwidth-spec/width/narrow/README.md)

<sub>`wcwidth-spec/width/narrow` · status draft · tests `wcwidth-spec/width/narrow#demo` ✅, `wcwidth-spec/width/narrow#u000020` ✅, `wcwidth-spec/width/narrow#u000021` ✅, `wcwidth-spec/width/narrow#u000022` ✅, `wcwidth-spec/width/narrow#u000023` ✅, `wcwidth-spec/width/narrow#u000024` ✅, `wcwidth-spec/width/narrow#u000025` ✅, `wcwidth-spec/width/narrow#u000026` ✅, `wcwidth-spec/width/narrow#u000027` ✅, `wcwidth-spec/width/narrow#u000028` ✅, `wcwidth-spec/width/narrow#u000029` ✅, `wcwidth-spec/width/narrow#u00002a` ✅, `wcwidth-spec/width/narrow#u00002b` ✅, `wcwidth-spec/width/narrow#u00002c` ✅, `wcwidth-spec/width/narrow#u00002d` ✅, `wcwidth-spec/width/narrow#u00002e` ✅, `wcwidth-spec/width/narrow#u00002f` ✅, `wcwidth-spec/width/narrow#u000030` ✅, `wcwidth-spec/width/narrow#u000031` ✅, `wcwidth-spec/width/narrow#u000032` ✅, `wcwidth-spec/width/narrow#u000033` ✅, `wcwidth-spec/width/narrow#u000034` ✅, `wcwidth-spec/width/narrow#u000035` ✅, `wcwidth-spec/width/narrow#u000036` ✅, `wcwidth-spec/width/narrow#u000037` ✅, `wcwidth-spec/width/narrow#u000038` ✅, `wcwidth-spec/width/narrow#u000039` ✅, `wcwidth-spec/width/narrow#u00003a` ✅, `wcwidth-spec/width/narrow#u00003b` ✅, `wcwidth-spec/width/narrow#u00003c` ✅, `wcwidth-spec/width/narrow#u00003d` ✅, `wcwidth-spec/width/narrow#u00003e` ✅, `wcwidth-spec/width/narrow#u00003f` ✅, `wcwidth-spec/width/narrow#u000040` ✅, `wcwidth-spec/width/narrow#u000041` ✅, `wcwidth-spec/width/narrow#u000042` ✅, `wcwidth-spec/width/narrow#u000043` ✅, `wcwidth-spec/width/narrow#u000044` ✅, `wcwidth-spec/width/narrow#u000045` ✅, `wcwidth-spec/width/narrow#u000046` ✅, `wcwidth-spec/width/narrow#u000047` ✅, `wcwidth-spec/width/narrow#u000048` ✅, `wcwidth-spec/width/narrow#u000049` ✅, `wcwidth-spec/width/narrow#u00004a` ✅, `wcwidth-spec/width/narrow#u00004b` ✅, `wcwidth-spec/width/narrow#u00004c` ✅, `wcwidth-spec/width/narrow#u00004d` ✅, `wcwidth-spec/width/narrow#u00004e` ✅, `wcwidth-spec/width/narrow#u00004f` ✅, `wcwidth-spec/width/narrow#u000050` ✅, `wcwidth-spec/width/narrow#u000051` ✅, `wcwidth-spec/width/narrow#u000052` ✅, `wcwidth-spec/width/narrow#u000053` ✅, `wcwidth-spec/width/narrow#u000054` ✅, `wcwidth-spec/width/narrow#u000055` ✅, `wcwidth-spec/width/narrow#u000056` ✅, `wcwidth-spec/width/narrow#u000057` ✅, `wcwidth-spec/width/narrow#u000058` ✅, `wcwidth-spec/width/narrow#u000059` ✅, `wcwidth-spec/width/narrow#u00005a` ✅, `wcwidth-spec/width/narrow#u00005b` ✅, `wcwidth-spec/width/narrow#u00005c` ✅, `wcwidth-spec/width/narrow#u00005d` ✅, `wcwidth-spec/width/narrow#u00005e` ✅, `wcwidth-spec/width/narrow#u00005f` ✅, `wcwidth-spec/width/narrow#u000060` ✅, `wcwidth-spec/width/narrow#u000061` ✅, `wcwidth-spec/width/narrow#u000062` ✅, `wcwidth-spec/width/narrow#u000063` ✅, `wcwidth-spec/width/narrow#u000064` ✅, `wcwidth-spec/width/narrow#u000065` ✅, `wcwidth-spec/width/narrow#u000066` ✅, `wcwidth-spec/width/narrow#u000067` ✅, `wcwidth-spec/width/narrow#u000068` ✅, `wcwidth-spec/width/narrow#u000069` ✅, `wcwidth-spec/width/narrow#u00006a` ✅, `wcwidth-spec/width/narrow#u00006b` ✅, `wcwidth-spec/width/narrow#u00006c` ✅, `wcwidth-spec/width/narrow#u00006d` ✅, `wcwidth-spec/width/narrow#u00006e` ✅, `wcwidth-spec/width/narrow#u00006f` ✅, `wcwidth-spec/width/narrow#u000070` ✅, `wcwidth-spec/width/narrow#u000071` ✅, `wcwidth-spec/width/narrow#u000072` ✅, `wcwidth-spec/width/narrow#u000073` ✅, `wcwidth-spec/width/narrow#u000074` ✅, `wcwidth-spec/width/narrow#u000075` ✅, `wcwidth-spec/width/narrow#u000076` ✅, `wcwidth-spec/width/narrow#u000077` ✅, `wcwidth-spec/width/narrow#u000078` ✅, `wcwidth-spec/width/narrow#u000079` ✅, `wcwidth-spec/width/narrow#u00007a` ✅, `wcwidth-spec/width/narrow#u00007b` ✅, `wcwidth-spec/width/narrow#u00007c` ✅, `wcwidth-spec/width/narrow#u00007d` ✅, `wcwidth-spec/width/narrow#u00007e` ✅, `wcwidth-spec/width/narrow#u0000a0` ✅, `wcwidth-spec/width/narrow#u0000aa` ✅, `wcwidth-spec/width/narrow#u0000b0` ✅, `wcwidth-spec/width/narrow#u0000b8` ✅, `wcwidth-spec/width/narrow#u000142` ✅, `wcwidth-spec/width/narrow#u0001cd` ✅, `wcwidth-spec/width/narrow#u0003b1` ✅, `wcwidth-spec/width/narrow#u00058c` ✅, `wcwidth-spec/width/narrow#u0009dd` ✅, `wcwidth-spec/width/narrow#u000a2a` ✅, `wcwidth-spec/width/narrow#u000a33` ✅, `wcwidth-spec/width/narrow#u000a36` ✅, `wcwidth-spec/width/narrow#u000db3` ✅, `wcwidth-spec/width/narrow#u000e45` ✅, `wcwidth-spec/width/narrow#u00108e` ✅, `wcwidth-spec/width/narrow#u001a4c` ✅, `wcwidth-spec/width/narrow#u001b33` ✅, `wcwidth-spec/width/narrow#u00201d` ✅, `wcwidth-spec/width/narrow#u002033` ✅, `wcwidth-spec/width/narrow#u0020c4` ✅, `wcwidth-spec/width/narrow#u002135` ✅, `wcwidth-spec/width/narrow#u002206` ✅, `wcwidth-spec/width/narrow#u00249c` ✅, `wcwidth-spec/width/narrow#u002596` ✅, `wcwidth-spec/width/narrow#u0025c1` ✅, `wcwidth-spec/width/narrow#u0025cb` ✅, `wcwidth-spec/width/narrow#u002642` ✅, `wcwidth-spec/width/narrow#u00270d` ✅, `wcwidth-spec/width/narrow#u0027e8` ✅, `wcwidth-spec/width/narrow#u0027ed` ✅, `wcwidth-spec/width/narrow#u002986` ✅, `wcwidth-spec/width/narrow#u00a7dd` ✅, `wcwidth-spec/width/narrow#u00ab6c` ✅, `wcwidth-spec/width/narrow#u00abd0` ✅, `wcwidth-spec/width/narrow#u00ff64` ✅, `wcwidth-spec/width/narrow#u00ff66` ✅, `wcwidth-spec/width/narrow#u00ff6f` ✅, `wcwidth-spec/width/narrow#u00ff71` ✅, `wcwidth-spec/width/narrow#u00ff9f` ✅, `wcwidth-spec/width/narrow#u00ffd2` ✅, `wcwidth-spec/width/narrow#u00ffd7` ✅, `wcwidth-spec/width/narrow#u00ffda` ✅, `wcwidth-spec/width/narrow#u00ffe8` ✅, `wcwidth-spec/width/narrow#u00ffed` ✅, `wcwidth-spec/width/narrow#u00ffee` ✅, `wcwidth-spec/width/narrow#u010ec9` ✅, `wcwidth-spec/width/narrow#u011172` ✅, `wcwidth-spec/width/narrow#u011a83` ✅, `wcwidth-spec/width/narrow#u01247f` ✅, `wcwidth-spec/width/narrow#u012550` ✅, `wcwidth-spec/width/narrow#u016100` ✅, `wcwidth-spec/width/narrow#u016800` ✅, `wcwidth-spec/width/narrow#u01cec0` ✅, `wcwidth-spec/width/narrow#u01d74e` ✅, `wcwidth-spec/width/narrow#u01e12c` ✅, `wcwidth-spec/width/narrow#u01f093` ✅, `wcwidth-spec/width/narrow#u01f18d` ✅, `wcwidth-spec/width/narrow#u01f3cb` ✅, `wcwidth-spec/width/narrow#u01f67f` ✅, `wcwidth-spec/width/narrow#u01f7f1` ✅, `wcwidth-spec/width/narrow#u01f7ff` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T191542Z-0119`, primary cold run of a paired acquisition, recorded 2026-11-20T19:15:42Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment ba2551bfd37ba87ce459e69b3f227fa1fe7d2a8cb3b62e986b7401b561763c4b.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-regional"></a>

## ❌ Regional indicators pair into two-cell flags

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Regional indicators pair into two-cell flags on Ghostty GUI in an isolated X11 window (test demo)](../media/f7/f72a4494ae12d6c375960d18bc2ee93c9e7cc407ab49b5598b0cfd67b07971f0.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2
- Test *u01f1e6-01f1e7*: expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2
- Test *u01f1e6-01f1e7-01f1e8*: expected Expected advance: 4 cells; Observed advance: 6 cells; mode 2027: 2
- Test *u01f1e6-01f1e7-01f1e8-01f1e9*: expected Expected advance: 4 cells; Observed advance: 8 cells; mode 2027: 2

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/regional/README.md)

<sub>`wcwidth-spec/width/regional` · status draft · tests `wcwidth-spec/width/regional#demo` ❌, `wcwidth-spec/width/regional#u01f1e6` ✅, `wcwidth-spec/width/regional#u01f1e6-01f1e7` ❌, `wcwidth-spec/width/regional#u01f1e6-01f1e7-01f1e8` ❌, `wcwidth-spec/width/regional#u01f1e6-01f1e7-01f1e8-01f1e9` ❌, `wcwidth-spec/width/regional#u01f1ff` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T191542Z-0119`, primary cold run of a paired acquisition, recorded 2026-11-20T19:15:42Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment ba2551bfd37ba87ce459e69b3f227fa1fe7d2a8cb3b62e986b7401b561763c4b.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-spacing-marks"></a>

## ❌ Isolated spacing marks have zero measured advance

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Isolated spacing marks have zero measured advance on Ghostty GUI in an isolated X11 window (test demo)](../media/15/150192aefd4981ac88e38f3f093e31a986924cfd32a4521a927ed3b5375db8f4.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2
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

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/spacing-marks/README.md)

<sub>`wcwidth-spec/width/spacing-marks` · status draft · tests `wcwidth-spec/width/spacing-marks#demo` ❌, `wcwidth-spec/width/spacing-marks#u00093b` ❌, `wcwidth-spec/width/spacing-marks#u000c44` ❌, `wcwidth-spec/width/spacing-marks#u000d02` ❌, `wcwidth-spec/width/spacing-marks#u00102c` ❌, `wcwidth-spec/width/spacing-marks#u001ba7` ❌, `wcwidth-spec/width/spacing-marks#u00a952` ❌, `wcwidth-spec/width/spacing-marks#u00aaee` ❌, `wcwidth-spec/width/spacing-marks#u00abe9` ❌, `wcwidth-spec/width/spacing-marks#u011002` ❌, `wcwidth-spec/width/spacing-marks#u011082` ❌, `wcwidth-spec/width/spacing-marks#u0110b7` ❌, `wcwidth-spec/width/spacing-marks#u0116b6` ❌, `wcwidth-spec/width/spacing-marks#u0119d1` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T191542Z-0119`, primary cold run of a paired acquisition, recorded 2026-11-20T19:15:42Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment ba2551bfd37ba87ce459e69b3f227fa1fe7d2a8cb3b62e986b7401b561763c4b.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-vs15"></a>

## ❌ Text-style selectors can narrow eligible symbols

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Text-style selectors can narrow eligible symbols on Ghostty GUI in an isolated X11 window (test demo)](../media/b3/b3d7866d6c8207d262ea835ef91aa267be3eeac5dc88c45ce5b82d92878be1d3.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 2
- Test *u00231a-00fe0e*: expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 2

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/vs15/README.md)

<sub>`wcwidth-spec/width/vs15` · status draft · tests `wcwidth-spec/width/vs15#demo` ❌, `wcwidth-spec/width/vs15#u000041-00fe0e` ✅, `wcwidth-spec/width/vs15#u00231a-00fe0e` ❌, `wcwidth-spec/width/vs15#u00263a-00fe0e` ✅, `wcwidth-spec/width/vs15#u002764-00fe0e` ✅, `wcwidth-spec/width/vs15#u01f600-00fe0e` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T191542Z-0119`, primary cold run of a paired acquisition, recorded 2026-11-20T19:15:42Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment ba2551bfd37ba87ce459e69b3f227fa1fe7d2a8cb3b62e986b7401b561763c4b.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-vs16"></a>

## ❌ Emoji-style selectors widen eligible narrow symbols

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Emoji-style selectors widen eligible narrow symbols on Ghostty GUI in an isolated X11 window (test demo)](../media/9d/9dc8a80fbf66040a65ceaba0a32f9adb5b59f85ebf1c9524ab7d026959472c71.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2
- Test *u00263a-00fe0f*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2
- Test *u002764-00fe0f*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/vs16/README.md)

<sub>`wcwidth-spec/width/vs16` · status draft · tests `wcwidth-spec/width/vs16#demo` ❌, `wcwidth-spec/width/vs16#u000041-00fe0f` ✅, `wcwidth-spec/width/vs16#u00231a-00fe0f` ✅, `wcwidth-spec/width/vs16#u00263a-00fe0f` ❌, `wcwidth-spec/width/vs16#u002764-00fe0f` ❌, `wcwidth-spec/width/vs16#u01f600-00fe0f` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T191542Z-0119`, primary cold run of a paired acquisition, recorded 2026-11-20T19:15:42Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment ba2551bfd37ba87ce459e69b3f227fa1fe7d2a8cb3b62e986b7401b561763c4b.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-wide"></a>

## ✅ Wide printable samples take two cells

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Wide printable samples take two cells on Ghostty GUI in an isolated X11 window (test demo)](../media/2a/2ae89e2853322e5501a63ee0a56e7cd6ea2d2cd34471db335fcb180fbe4ed2b3.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/wcwidth-spec/width/wide/README.md)

<sub>`wcwidth-spec/width/wide` · status draft · tests `wcwidth-spec/width/wide#demo` ✅, `wcwidth-spec/width/wide#u00274e` ✅, `wcwidth-spec/width/wide#u003015` ✅, `wcwidth-spec/width/wide#u0031ef` ✅, `wcwidth-spec/width/wide#u00a016` ✅, `wcwidth-spec/width/wide#u00ff05` ✅, `wcwidth-spec/width/wide#u00ff0d` ✅, `wcwidth-spec/width/wide#u00ff1f` ✅, `wcwidth-spec/width/wide#u00ff21` ✅, `wcwidth-spec/width/wide#u00ff3d` ✅, `wcwidth-spec/width/wide#u00ff41` ✅, `wcwidth-spec/width/wide#u00ff5a` ✅, `wcwidth-spec/width/wide#u00ff5c` ✅, `wcwidth-spec/width/wide#u00ff5d` ✅, `wcwidth-spec/width/wide#u00ffe2` ✅, `wcwidth-spec/width/wide#u00ffe3` ✅, `wcwidth-spec/width/wide#u00ffe6` ✅, `wcwidth-spec/width/wide#u018d80` ✅, `wcwidth-spec/width/wide#u01aff0` ✅, `wcwidth-spec/width/wide#u01aff5` ✅, `wcwidth-spec/width/wide#u01d300` ✅, `wcwidth-spec/width/wide#u01f248` ✅, `wcwidth-spec/width/wide#u01f3c4` ✅, `wcwidth-spec/width/wide#u01f3c7` ✅, `wcwidth-spec/width/wide#u01f48f` ✅, `wcwidth-spec/width/wide#u01f54b` ✅, `wcwidth-spec/width/wide#u01f595` ✅, `wcwidth-spec/width/wide#u01f645` ✅, `wcwidth-spec/width/wide#u01f6a3` ✅, `wcwidth-spec/width/wide#u01f6b4` ✅, `wcwidth-spec/width/wide#u01f6d8` ✅, `wcwidth-spec/width/wide#u01f6d9` ✅, `wcwidth-spec/width/wide#u01f919` ✅, `wcwidth-spec/width/wide#u01f939` ✅, `wcwidth-spec/width/wide#u01f945` ✅, `wcwidth-spec/width/wide#u01f9b9` ✅, `wcwidth-spec/width/wide#u01fa8b` ✅, `wcwidth-spec/width/wide#u01fa8c` ✅, `wcwidth-spec/width/wide#u01fa8d` ✅, `wcwidth-spec/width/wide#u01facc` ✅, `wcwidth-spec/width/wide#u01fadd` ✅, `wcwidth-spec/width/wide#u01fae8` ✅, `wcwidth-spec/width/wide#u01faeb` ✅, `wcwidth-spec/width/wide#u01faf9` ✅, `wcwidth-spec/width/wide#u01fafa` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T191542Z-0119`, primary cold run of a paired acquisition, recorded 2026-11-20T19:15:42Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment ba2551bfd37ba87ce459e69b3f227fa1fe7d2a8cb3b62e986b7401b561763c4b.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-zwj"></a>

## ❌ Joined emoji occupy one two-cell cluster

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Joined emoji occupy one two-cell cluster on Ghostty GUI in an isolated X11 window (test demo)](../media/d2/d21453b3e4f509dfc2517f6893515323a5fbc410a4d4fd93ed2974baafd7ff90.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2
- Test *u01f469-00200d-01f4bb*: expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/zwj/README.md)

<sub>`wcwidth-spec/width/zwj` · status draft · tests `wcwidth-spec/width/zwj#demo` ❌, `wcwidth-spec/width/zwj#u01f469-00200d-01f4bb` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T191542Z-0119`, primary cold run of a paired acquisition, recorded 2026-11-20T19:15:42Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment ba2551bfd37ba87ce459e69b3f227fa1fe7d2a8cb3b62e986b7401b561763c4b.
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
| wcwidth-spec | 41.7% (5/12) | 100% (12/12) | 12 | 5 | 7 | 0 | 0 | 0 | 0 | 0 |
| wcwidth-spec (own) | 41.7% (5/12) | 100% (12/12) | 12 | 5 | 7 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| wcwidth-spec | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| wcwidth-spec (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-11-20T191542Z-0119`: primary cold run of a paired acquisition · no level limit · 12 behaviours
- device attributes (DA1): `?62;22;52c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `ghostty 1.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-11-17T142240Z-137e`: primary cold run of a paired acquisition · no level limit · 12 behaviours
- device attributes (DA1): `?62;22;52c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `ghostty 1.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.

</details>
