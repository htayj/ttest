# How xterm acting as a VT420 did against wcwidth specification (python-wcwidth, measured by ucs-detect)

xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT420 (decTerminalID 420), in an 80×24 window. It stands in for a real VT420, and it is also the reference for xterm's own features and for reading the screen back with checksums.

The newest results recorded outcomes for 12 behaviours: 4 pass, 8 fail.

<sub>Verification of the rules themselves: 12 draft.</sub>

<sub>ttest scorecard · terminal `xterm-420` 412 · standard `wcwidth-spec`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 12 behaviours in [wcwidth specification (python-wcwidth, measured by ucs-detect)](../../library/README.md#wcwidth-spec).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Soft hyphen keeps a printable cell](#wcwidth-spec-width-exceptions) | The ruler starts at the sample's left edge. |
| ✅ pass | [Hangul joining pieces share their base cells](#wcwidth-spec-width-hangul) | The ruler starts at the sample's left edge. |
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
| wcwidth-spec | regional-indicator | 2/4 | 4/4 |
| wcwidth-spec | variation | 7/10 | 10/10 |

<a id="wcwidth-spec-width-exceptions"></a>

## ✅ Soft hyphen keeps a printable cell

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Soft hyphen keeps a printable cell on xterm acting as a VT420 (test demo)](../media/f4/f4a79662d64137365b46f6e188e557b9dcc897da9f57c909056c9ea438809af9.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/wcwidth-spec/width/exceptions/README.md)

<sub>`wcwidth-spec/width/exceptions` · status draft · tests `wcwidth-spec/width/exceptions#u0000ad` ✅, `wcwidth-spec/width/exceptions#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T135418Z-0e6b`, single session with resets between cases, recorded 2026-12-19T13:54:18Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 8d9d8a613121af90d46f8af9ddb70a6ec7328772e02f7592b8fed9be1985a947.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-hangul"></a>

## ✅ Hangul joining pieces share their base cells

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Hangul joining pieces share their base cells on xterm acting as a VT420 (test demo)](../media/b5/b587a86199b431b23cdb6ba3066ef8bd0d0378738cd7e03b3f97a1699844bcbe.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/wcwidth-spec/width/hangul/README.md)

<sub>`wcwidth-spec/width/hangul` · status draft · tests `wcwidth-spec/width/hangul#u001100-001161-0011a8` ✅, `wcwidth-spec/width/hangul#u00115f` ✅, `wcwidth-spec/width/hangul#u001160` ✅, `wcwidth-spec/width/hangul#u0011ff` ✅, `wcwidth-spec/width/hangul#u00d7b0` ✅, `wcwidth-spec/width/hangul#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T135418Z-0e6b`, single session with resets between cases, recorded 2026-12-19T13:54:18Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 8d9d8a613121af90d46f8af9ddb70a6ec7328772e02f7592b8fed9be1985a947.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-indic"></a>

## ✅ Indic conjuncts have a two-cell measurement cap

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Indic conjuncts have a two-cell measurement cap on xterm acting as a VT420 (test demo)](../media/0b/0b44256c59559cdb262a6329dcabe3b177b24048c5332706b9526615c18d6e05.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/wcwidth-spec/width/indic/README.md)

<sub>`wcwidth-spec/width/indic` · status draft · tests `wcwidth-spec/width/indic#u000915-00093c-00093e` ✅, `wcwidth-spec/width/indic#u000915-00093c-00094d-00200d-000937` ✅, `wcwidth-spec/width/indic#u000915-00093e` ✅, `wcwidth-spec/width/indic#u000915-00094d-000937` ✅, `wcwidth-spec/width/indic#u000915-00094d-00200c-000937` ✅, `wcwidth-spec/width/indic#u000b95-000bcd-000b95` ✅, `wcwidth-spec/width/indic#u000c95-000ccd-000c95` ✅, `wcwidth-spec/width/indic#u000d9a-000dca-000d9a` ✅, `wcwidth-spec/width/indic#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T135418Z-0e6b`, single session with resets between cases, recorded 2026-12-19T13:54:18Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 8d9d8a613121af90d46f8af9ddb70a6ec7328772e02f7592b8fed9be1985a947.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-marks"></a>

## ❌ Combining marks add no cells

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Combining marks add no cells on xterm acting as a VT420 (test demo)](../media/5e/5e754783437064ac746dba832b07e1c09fa2beefef73c14e9b1991c97b07e393.png)

**What went wrong**

- Test *u001ade*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0
- Test *u001aec*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0
- Test *u011df0*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/marks/README.md)

<sub>`wcwidth-spec/width/marks` · status draft · tests `wcwidth-spec/width/marks#latin-combining-acute` ✅, `wcwidth-spec/width/marks#u000061-000301-000308` ✅, `wcwidth-spec/width/marks#u000301` ✅, `wcwidth-spec/width/marks#u000488` ✅, `wcwidth-spec/width/marks#u000489` ✅, `wcwidth-spec/width/marks#u000670` ✅, `wcwidth-spec/width/marks#u0009cd` ✅, `wcwidth-spec/width/marks#u000acd` ✅, `wcwidth-spec/width/marks#u000b63` ✅, `wcwidth-spec/width/marks#u000bcd` ✅, `wcwidth-spec/width/marks#u000c4d` ✅, `wcwidth-spec/width/marks#u000d41` ✅, `wcwidth-spec/width/marks#u000d4d` ✅, `wcwidth-spec/width/marks#u001074` ✅, `wcwidth-spec/width/marks#u001086` ✅, `wcwidth-spec/width/marks#u001752` ✅, `wcwidth-spec/width/marks#u001abe` ✅, `wcwidth-spec/width/marks#u001ade` ❌, `wcwidth-spec/width/marks#u001aec` ❌, `wcwidth-spec/width/marks#u001b73` ✅, `wcwidth-spec/width/marks#u001dff` ✅, `wcwidth-spec/width/marks#u0020dd` ✅, `wcwidth-spec/width/marks#u0020e0` ✅, `wcwidth-spec/width/marks#u0020e2` ✅, `wcwidth-spec/width/marks#u0020e4` ✅, `wcwidth-spec/width/marks#u00a670` ✅, `wcwidth-spec/width/marks#u00a672` ✅, `wcwidth-spec/width/marks#u00a8c4` ✅, `wcwidth-spec/width/marks#u010a06` ✅, `wcwidth-spec/width/marks#u011046` ✅, `wcwidth-spec/width/marks#u0110b9` ✅, `wcwidth-spec/width/marks#u011301` ✅, `wcwidth-spec/width/marks#u011442` ✅, `wcwidth-spec/width/marks#u0114c2` ✅, `wcwidth-spec/width/marks#u011839` ✅, `wcwidth-spec/width/marks#u011cb2` ✅, `wcwidth-spec/width/marks#u011df0` ❌, `wcwidth-spec/width/marks#u01da3b` ✅, `wcwidth-spec/width/marks#u01e08f` ✅, `wcwidth-spec/width/marks#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T135418Z-0e6b`, single session with resets between cases, recorded 2026-12-19T13:54:18Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 8d9d8a613121af90d46f8af9ddb70a6ec7328772e02f7592b8fed9be1985a947.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-modifiers"></a>

## ❌ Skin-tone modifiers attach only to eligible bases

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Skin-tone modifiers attach only to eligible bases on xterm acting as a VT420 (test demo)](../media/cb/cbb6e8d0509ff06a897286f941a6053f68b26b1e5044cdda7e7e4614af2187b4.png)

**What went wrong**

- Test *u01f44d-01f3fb*: expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0
- Test *demo*: expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/modifiers/README.md)

<sub>`wcwidth-spec/width/modifiers` · status draft · tests `wcwidth-spec/width/modifiers#u000041-01f3fb` ✅, `wcwidth-spec/width/modifiers#u01f3fb` ✅, `wcwidth-spec/width/modifiers#u01f3ff` ✅, `wcwidth-spec/width/modifiers#u01f44d-01f3fb` ❌, `wcwidth-spec/width/modifiers#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T135418Z-0e6b`, single session with resets between cases, recorded 2026-12-19T13:54:18Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 8d9d8a613121af90d46f8af9ddb70a6ec7328772e02f7592b8fed9be1985a947.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-narrow"></a>

## ✅ Narrow printable samples take one cell

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Narrow printable samples take one cell on xterm acting as a VT420 (test demo)](../media/a3/a3da43ff067d651245008221c90a2424d77fedd21ee5317bdd71763b5dfbbd78.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/wcwidth-spec/width/narrow/README.md)

<sub>`wcwidth-spec/width/narrow` · status draft · tests `wcwidth-spec/width/narrow#u000020` ✅, `wcwidth-spec/width/narrow#u000021` ✅, `wcwidth-spec/width/narrow#u000022` ✅, `wcwidth-spec/width/narrow#u000023` ✅, `wcwidth-spec/width/narrow#u000024` ✅, `wcwidth-spec/width/narrow#u000025` ✅, `wcwidth-spec/width/narrow#u000026` ✅, `wcwidth-spec/width/narrow#u000027` ✅, `wcwidth-spec/width/narrow#u000028` ✅, `wcwidth-spec/width/narrow#u000029` ✅, `wcwidth-spec/width/narrow#u00002a` ✅, `wcwidth-spec/width/narrow#u00002b` ✅, `wcwidth-spec/width/narrow#u00002c` ✅, `wcwidth-spec/width/narrow#u00002d` ✅, `wcwidth-spec/width/narrow#u00002e` ✅, `wcwidth-spec/width/narrow#u00002f` ✅, `wcwidth-spec/width/narrow#u000030` ✅, `wcwidth-spec/width/narrow#u000031` ✅, `wcwidth-spec/width/narrow#u000032` ✅, `wcwidth-spec/width/narrow#u000033` ✅, `wcwidth-spec/width/narrow#u000034` ✅, `wcwidth-spec/width/narrow#u000035` ✅, `wcwidth-spec/width/narrow#u000036` ✅, `wcwidth-spec/width/narrow#u000037` ✅, `wcwidth-spec/width/narrow#u000038` ✅, `wcwidth-spec/width/narrow#u000039` ✅, `wcwidth-spec/width/narrow#u00003a` ✅, `wcwidth-spec/width/narrow#u00003b` ✅, `wcwidth-spec/width/narrow#u00003c` ✅, `wcwidth-spec/width/narrow#u00003d` ✅, `wcwidth-spec/width/narrow#u00003e` ✅, `wcwidth-spec/width/narrow#u00003f` ✅, `wcwidth-spec/width/narrow#u000040` ✅, `wcwidth-spec/width/narrow#u000041` ✅, `wcwidth-spec/width/narrow#u000042` ✅, `wcwidth-spec/width/narrow#u000043` ✅, `wcwidth-spec/width/narrow#u000044` ✅, `wcwidth-spec/width/narrow#u000045` ✅, `wcwidth-spec/width/narrow#u000046` ✅, `wcwidth-spec/width/narrow#u000047` ✅, `wcwidth-spec/width/narrow#u000048` ✅, `wcwidth-spec/width/narrow#u000049` ✅, `wcwidth-spec/width/narrow#u00004a` ✅, `wcwidth-spec/width/narrow#u00004b` ✅, `wcwidth-spec/width/narrow#u00004c` ✅, `wcwidth-spec/width/narrow#u00004d` ✅, `wcwidth-spec/width/narrow#u00004e` ✅, `wcwidth-spec/width/narrow#u00004f` ✅, `wcwidth-spec/width/narrow#u000050` ✅, `wcwidth-spec/width/narrow#u000051` ✅, `wcwidth-spec/width/narrow#u000052` ✅, `wcwidth-spec/width/narrow#u000053` ✅, `wcwidth-spec/width/narrow#u000054` ✅, `wcwidth-spec/width/narrow#u000055` ✅, `wcwidth-spec/width/narrow#u000056` ✅, `wcwidth-spec/width/narrow#u000057` ✅, `wcwidth-spec/width/narrow#u000058` ✅, `wcwidth-spec/width/narrow#u000059` ✅, `wcwidth-spec/width/narrow#u00005a` ✅, `wcwidth-spec/width/narrow#u00005b` ✅, `wcwidth-spec/width/narrow#u00005c` ✅, `wcwidth-spec/width/narrow#u00005d` ✅, `wcwidth-spec/width/narrow#u00005e` ✅, `wcwidth-spec/width/narrow#u00005f` ✅, `wcwidth-spec/width/narrow#u000060` ✅, `wcwidth-spec/width/narrow#u000061` ✅, `wcwidth-spec/width/narrow#u000062` ✅, `wcwidth-spec/width/narrow#u000063` ✅, `wcwidth-spec/width/narrow#u000064` ✅, `wcwidth-spec/width/narrow#u000065` ✅, `wcwidth-spec/width/narrow#u000066` ✅, `wcwidth-spec/width/narrow#u000067` ✅, `wcwidth-spec/width/narrow#u000068` ✅, `wcwidth-spec/width/narrow#u000069` ✅, `wcwidth-spec/width/narrow#u00006a` ✅, `wcwidth-spec/width/narrow#u00006b` ✅, `wcwidth-spec/width/narrow#u00006c` ✅, `wcwidth-spec/width/narrow#u00006d` ✅, `wcwidth-spec/width/narrow#u00006e` ✅, `wcwidth-spec/width/narrow#u00006f` ✅, `wcwidth-spec/width/narrow#u000070` ✅, `wcwidth-spec/width/narrow#u000071` ✅, `wcwidth-spec/width/narrow#u000072` ✅, `wcwidth-spec/width/narrow#u000073` ✅, `wcwidth-spec/width/narrow#u000074` ✅, `wcwidth-spec/width/narrow#u000075` ✅, `wcwidth-spec/width/narrow#u000076` ✅, `wcwidth-spec/width/narrow#u000077` ✅, `wcwidth-spec/width/narrow#u000078` ✅, `wcwidth-spec/width/narrow#u000079` ✅, `wcwidth-spec/width/narrow#u00007a` ✅, `wcwidth-spec/width/narrow#u00007b` ✅, `wcwidth-spec/width/narrow#u00007c` ✅, `wcwidth-spec/width/narrow#u00007d` ✅, `wcwidth-spec/width/narrow#u00007e` ✅, `wcwidth-spec/width/narrow#u0000a0` ✅, `wcwidth-spec/width/narrow#u0000aa` ✅, `wcwidth-spec/width/narrow#u0000b0` ✅, `wcwidth-spec/width/narrow#u0000b8` ✅, `wcwidth-spec/width/narrow#u000142` ✅, `wcwidth-spec/width/narrow#u0001cd` ✅, `wcwidth-spec/width/narrow#u0003b1` ✅, `wcwidth-spec/width/narrow#u00058c` ✅, `wcwidth-spec/width/narrow#u0009dd` ✅, `wcwidth-spec/width/narrow#u000a2a` ✅, `wcwidth-spec/width/narrow#u000a33` ✅, `wcwidth-spec/width/narrow#u000a36` ✅, `wcwidth-spec/width/narrow#u000db3` ✅, `wcwidth-spec/width/narrow#u000e45` ✅, `wcwidth-spec/width/narrow#u00108e` ✅, `wcwidth-spec/width/narrow#u001a4c` ✅, `wcwidth-spec/width/narrow#u001b33` ✅, `wcwidth-spec/width/narrow#u00201d` ✅, `wcwidth-spec/width/narrow#u002033` ✅, `wcwidth-spec/width/narrow#u0020c4` ✅, `wcwidth-spec/width/narrow#u002135` ✅, `wcwidth-spec/width/narrow#u002206` ✅, `wcwidth-spec/width/narrow#u00249c` ✅, `wcwidth-spec/width/narrow#u002596` ✅, `wcwidth-spec/width/narrow#u0025c1` ✅, `wcwidth-spec/width/narrow#u0025cb` ✅, `wcwidth-spec/width/narrow#u002642` ✅, `wcwidth-spec/width/narrow#u00270d` ✅, `wcwidth-spec/width/narrow#u0027e8` ✅, `wcwidth-spec/width/narrow#u0027ed` ✅, `wcwidth-spec/width/narrow#u002986` ✅, `wcwidth-spec/width/narrow#u00a7dd` ✅, `wcwidth-spec/width/narrow#u00ab6c` ✅, `wcwidth-spec/width/narrow#u00abd0` ✅, `wcwidth-spec/width/narrow#u00ff64` ✅, `wcwidth-spec/width/narrow#u00ff66` ✅, `wcwidth-spec/width/narrow#u00ff6f` ✅, `wcwidth-spec/width/narrow#u00ff71` ✅, `wcwidth-spec/width/narrow#u00ff9f` ✅, `wcwidth-spec/width/narrow#u00ffd2` ✅, `wcwidth-spec/width/narrow#u00ffd7` ✅, `wcwidth-spec/width/narrow#u00ffda` ✅, `wcwidth-spec/width/narrow#u00ffe8` ✅, `wcwidth-spec/width/narrow#u00ffed` ✅, `wcwidth-spec/width/narrow#u00ffee` ✅, `wcwidth-spec/width/narrow#u010ec9` ✅, `wcwidth-spec/width/narrow#u011172` ✅, `wcwidth-spec/width/narrow#u011a83` ✅, `wcwidth-spec/width/narrow#u01247f` ✅, `wcwidth-spec/width/narrow#u012550` ✅, `wcwidth-spec/width/narrow#u016100` ✅, `wcwidth-spec/width/narrow#u016800` ✅, `wcwidth-spec/width/narrow#u01cec0` ✅, `wcwidth-spec/width/narrow#u01d74e` ✅, `wcwidth-spec/width/narrow#u01e12c` ✅, `wcwidth-spec/width/narrow#u01f093` ✅, `wcwidth-spec/width/narrow#u01f18d` ✅, `wcwidth-spec/width/narrow#u01f3cb` ✅, `wcwidth-spec/width/narrow#u01f67f` ✅, `wcwidth-spec/width/narrow#u01f7f1` ✅, `wcwidth-spec/width/narrow#u01f7ff` ✅, `wcwidth-spec/width/narrow#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T142313Z-ed97`, single session with resets between cases, recorded 2026-12-19T14:23:13Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 2d05e26fcf89bf7bce3c1fd11541ece95549d992cfb60d043ddce1ca3afcc29a.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-regional"></a>

## ❌ Regional indicators pair into two-cell flags

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Regional indicators pair into two-cell flags on xterm acting as a VT420 (test demo)](../media/a1/a16a8bbc88da3c86641a89f225d00aa0ea9bc0a2dfbb59d14458eb16e27116b9.png)

**What went wrong**

- Test *u01f1e6*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0
- Test *u01f1e6-01f1e7-01f1e8*: expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: 0
- Test *u01f1ff*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/regional/README.md)

<sub>`wcwidth-spec/width/regional` · status draft · tests `wcwidth-spec/width/regional#u01f1e6` ❌, `wcwidth-spec/width/regional#u01f1e6-01f1e7` ✅, `wcwidth-spec/width/regional#u01f1e6-01f1e7-01f1e8` ❌, `wcwidth-spec/width/regional#u01f1e6-01f1e7-01f1e8-01f1e9` ✅, `wcwidth-spec/width/regional#u01f1ff` ❌, `wcwidth-spec/width/regional#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T142319Z-9501`, single session with resets between cases, recorded 2026-12-19T14:23:19Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 2d05e26fcf89bf7bce3c1fd11541ece95549d992cfb60d043ddce1ca3afcc29a.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-spacing-marks"></a>

## ❌ Isolated spacing marks have zero measured advance

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Isolated spacing marks have zero measured advance on xterm acting as a VT420 (test demo)](../media/20/20d88473096703d4f8aad431ec9a6217e0e6ababcc5cfbc883b9f16bf03db278.png)

**What went wrong**

- Test *u00093b*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0
- Test *u000c44*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0
- Test *u000d02*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0
- Test *u00102c*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0
- Test *u001ba7*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0
- Test *u00a952*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0
- Test *u00aaee*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0
- Test *u00abe9*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0
- Test *u011002*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0
- Test *u011082*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0
- Test *u0110b7*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0
- Test *u0116b6*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0
- Test *u0119d1*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0
- Test *demo*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/spacing-marks/README.md)

<sub>`wcwidth-spec/width/spacing-marks` · status draft · tests `wcwidth-spec/width/spacing-marks#u00093b` ❌, `wcwidth-spec/width/spacing-marks#u000c44` ❌, `wcwidth-spec/width/spacing-marks#u000d02` ❌, `wcwidth-spec/width/spacing-marks#u00102c` ❌, `wcwidth-spec/width/spacing-marks#u001ba7` ❌, `wcwidth-spec/width/spacing-marks#u00a952` ❌, `wcwidth-spec/width/spacing-marks#u00aaee` ❌, `wcwidth-spec/width/spacing-marks#u00abe9` ❌, `wcwidth-spec/width/spacing-marks#u011002` ❌, `wcwidth-spec/width/spacing-marks#u011082` ❌, `wcwidth-spec/width/spacing-marks#u0110b7` ❌, `wcwidth-spec/width/spacing-marks#u0116b6` ❌, `wcwidth-spec/width/spacing-marks#u0119d1` ❌, `wcwidth-spec/width/spacing-marks#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T142319Z-9501`, single session with resets between cases, recorded 2026-12-19T14:23:19Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 2d05e26fcf89bf7bce3c1fd11541ece95549d992cfb60d043ddce1ca3afcc29a.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-vs15"></a>

## ❌ Text-style selectors can narrow eligible symbols

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Text-style selectors can narrow eligible symbols on xterm acting as a VT420 (test demo)](../media/be/be34321945bf5fade205339c45a4a09d29d81a225463cddc024f78e981575f84.png)

**What went wrong**

- Test *u00231a-00fe0e*: expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0
- Test *demo*: expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/vs15/README.md)

<sub>`wcwidth-spec/width/vs15` · status draft · tests `wcwidth-spec/width/vs15#u000041-00fe0e` ✅, `wcwidth-spec/width/vs15#u00231a-00fe0e` ❌, `wcwidth-spec/width/vs15#u00263a-00fe0e` ✅, `wcwidth-spec/width/vs15#u002764-00fe0e` ✅, `wcwidth-spec/width/vs15#u01f600-00fe0e` ✅, `wcwidth-spec/width/vs15#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T142319Z-9501`, single session with resets between cases, recorded 2026-12-19T14:23:19Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 2d05e26fcf89bf7bce3c1fd11541ece95549d992cfb60d043ddce1ca3afcc29a.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-vs16"></a>

## ❌ Emoji-style selectors widen eligible narrow symbols

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Emoji-style selectors widen eligible narrow symbols on xterm acting as a VT420 (test demo)](../media/73/736bffede73724104d9c6aed6b54e57f4405949482b8bf9ff286eb425022a4e8.png)

**What went wrong**

- Test *u00263a-00fe0f*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0
- Test *u002764-00fe0f*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0
- Test *demo*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/vs16/README.md)

<sub>`wcwidth-spec/width/vs16` · status draft · tests `wcwidth-spec/width/vs16#u000041-00fe0f` ✅, `wcwidth-spec/width/vs16#u00231a-00fe0f` ✅, `wcwidth-spec/width/vs16#u00263a-00fe0f` ❌, `wcwidth-spec/width/vs16#u002764-00fe0f` ❌, `wcwidth-spec/width/vs16#u01f600-00fe0f` ✅, `wcwidth-spec/width/vs16#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T142319Z-9501`, single session with resets between cases, recorded 2026-12-19T14:23:19Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 2d05e26fcf89bf7bce3c1fd11541ece95549d992cfb60d043ddce1ca3afcc29a.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-wide"></a>

## ❌ Wide printable samples take two cells

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Wide printable samples take two cells on xterm acting as a VT420 (test demo)](../media/cd/cdde429947041203a54233d7b9652dd9a7465704efec73e6c6e49a654b892791.png)

**What went wrong**

- Test *u01f6d9*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0
- Test *u01fa8b*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0
- Test *u01fa8c*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0
- Test *u01fa8d*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0
- Test *u01facc*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0
- Test *u01fadd*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0
- Test *u01faeb*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0
- Test *u01faf9*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0
- Test *u01fafa*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/wide/README.md)

<sub>`wcwidth-spec/width/wide` · status draft · tests `wcwidth-spec/width/wide#u00274e` ✅, `wcwidth-spec/width/wide#u003015` ✅, `wcwidth-spec/width/wide#u0031ef` ✅, `wcwidth-spec/width/wide#u00a016` ✅, `wcwidth-spec/width/wide#u00ff05` ✅, `wcwidth-spec/width/wide#u00ff0d` ✅, `wcwidth-spec/width/wide#u00ff1f` ✅, `wcwidth-spec/width/wide#u00ff21` ✅, `wcwidth-spec/width/wide#u00ff3d` ✅, `wcwidth-spec/width/wide#u00ff41` ✅, `wcwidth-spec/width/wide#u00ff5a` ✅, `wcwidth-spec/width/wide#u00ff5c` ✅, `wcwidth-spec/width/wide#u00ff5d` ✅, `wcwidth-spec/width/wide#u00ffe2` ✅, `wcwidth-spec/width/wide#u00ffe3` ✅, `wcwidth-spec/width/wide#u00ffe6` ✅, `wcwidth-spec/width/wide#u018d80` ✅, `wcwidth-spec/width/wide#u01aff0` ✅, `wcwidth-spec/width/wide#u01aff5` ✅, `wcwidth-spec/width/wide#u01d300` ✅, `wcwidth-spec/width/wide#u01f248` ✅, `wcwidth-spec/width/wide#u01f3c4` ✅, `wcwidth-spec/width/wide#u01f3c7` ✅, `wcwidth-spec/width/wide#u01f48f` ✅, `wcwidth-spec/width/wide#u01f54b` ✅, `wcwidth-spec/width/wide#u01f595` ✅, `wcwidth-spec/width/wide#u01f645` ✅, `wcwidth-spec/width/wide#u01f6a3` ✅, `wcwidth-spec/width/wide#u01f6b4` ✅, `wcwidth-spec/width/wide#u01f6d8` ✅, `wcwidth-spec/width/wide#u01f6d9` ❌, `wcwidth-spec/width/wide#u01f919` ✅, `wcwidth-spec/width/wide#u01f939` ✅, `wcwidth-spec/width/wide#u01f945` ✅, `wcwidth-spec/width/wide#u01f9b9` ✅, `wcwidth-spec/width/wide#u01fa8b` ❌, `wcwidth-spec/width/wide#u01fa8c` ❌, `wcwidth-spec/width/wide#u01fa8d` ❌, `wcwidth-spec/width/wide#u01facc` ❌, `wcwidth-spec/width/wide#u01fadd` ❌, `wcwidth-spec/width/wide#u01fae8` ✅, `wcwidth-spec/width/wide#u01faeb` ❌, `wcwidth-spec/width/wide#u01faf9` ❌, `wcwidth-spec/width/wide#u01fafa` ❌, `wcwidth-spec/width/wide#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T142325Z-aeac`, single session with resets between cases, recorded 2026-12-19T14:23:25Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 2d05e26fcf89bf7bce3c1fd11541ece95549d992cfb60d043ddce1ca3afcc29a.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-zwj"></a>

## ❌ Joined emoji occupy one two-cell cluster

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Joined emoji occupy one two-cell cluster on xterm acting as a VT420 (test demo)](../media/15/15fe901cf864bee03b9d8a9cd26a3cbf3283c4628a45e1a6cccc9f5969036900.png)

**What went wrong**

- Test *u01f469-00200d-01f4bb*: expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0
- Test *demo*: expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/zwj/README.md)

<sub>`wcwidth-spec/width/zwj` · status draft · tests `wcwidth-spec/width/zwj#u01f469-00200d-01f4bb` ❌, `wcwidth-spec/width/zwj#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T142325Z-aeac`, single session with resets between cases, recorded 2026-12-19T14:23:25Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 2d05e26fcf89bf7bce3c1fd11541ece95549d992cfb60d043ddce1ca3afcc29a.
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
| wcwidth-spec | 33.3% (4/12) | 100% (12/12) | 12 | 4 | 8 | 0 | 0 | 0 | 0 | 0 |
| wcwidth-spec (own) | 33.3% (4/12) | 100% (12/12) | 12 | 4 | 8 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| wcwidth-spec | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| wcwidth-spec (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T142325Z-aeac`: single session with resets between cases · no level limit · 2 behaviours
- device attributes (DA1): `?64;1;2;6;9;15;16;17;18;21;22;28;29c`
- secondary device attributes (DA2): `>41;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 4
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- screen print (Media Copy): `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints, with bold, underline, blink, reverse and invisible. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-12-19T142319Z-9501`: single session with resets between cases · no level limit · 4 behaviours
- device attributes (DA1): `?64;1;2;6;9;15;16;17;18;21;22;28;29c`
- secondary device attributes (DA2): `>41;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 4
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- screen print (Media Copy): `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints, with bold, underline, blink, reverse and invisible. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-12-19T142313Z-ed97`: single session with resets between cases · no level limit · 1 behaviour
- device attributes (DA1): `?64;1;2;6;9;15;16;17;18;21;22;28;29c`
- secondary device attributes (DA2): `>41;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 4
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- screen print (Media Copy): `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints, with bold, underline, blink, reverse and invisible. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-12-19T135418Z-0e6b`: single session with resets between cases · no level limit · 5 behaviours
- device attributes (DA1): `?64;1;2;6;9;15;16;17;18;21;22;28;29c`
- secondary device attributes (DA2): `>41;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 4
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- screen print (Media Copy): `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints, with bold, underline, blink, reverse and invisible. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.

</details>
