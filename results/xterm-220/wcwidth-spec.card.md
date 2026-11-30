# How xterm acting as a VT220 did against wcwidth specification (python-wcwidth, measured by ucs-detect)

xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT220 (decTerminalID 220), in an 80×24 window. It stands in for a real VT220, which ttest cannot run.

The newest results recorded outcomes for 12 behaviours: 8 pass, 4 fail.

<sub>Verification of the rules themselves: 12 draft.</sub>

<sub>ttest scorecard · terminal `xterm-220` 412 · standard `wcwidth-spec`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 12 behaviours in [wcwidth specification (python-wcwidth, measured by ucs-detect)](../../library/README.md#wcwidth-spec).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Soft hyphen keeps a printable cell](#wcwidth-spec-width-exceptions) | The ruler starts at the sample's left edge. |
| ✅ pass | [Hangul joining pieces share their base cells](#wcwidth-spec-width-hangul) | The ruler starts at the sample's left edge. |
| ✅ pass | [Indic conjuncts have a two-cell measurement cap](#wcwidth-spec-width-indic) | The ruler starts at the sample's left edge. |
| ✅ pass | [Combining marks add no cells](#wcwidth-spec-width-marks) | The ruler starts at the sample's left edge. |
| ❌ fail | [Skin-tone modifiers attach only to eligible bases](#wcwidth-spec-width-modifiers) | The ruler starts at the sample's left edge. |
| ✅ pass | [Narrow printable samples take one cell](#wcwidth-spec-width-narrow) | The ruler starts at the sample's left edge. |
| ✅ pass | [Regional indicators pair into two-cell flags](#wcwidth-spec-width-regional) | The ruler starts at the sample's left edge. |
| ❌ fail | [Isolated spacing marks have zero measured advance](#wcwidth-spec-width-spacing-marks) | The ruler starts at the sample's left edge. |
| ✅ pass | [Text-style selectors can narrow eligible symbols](#wcwidth-spec-width-vs15) | The ruler starts at the sample's left edge. |
| ❌ fail | [Emoji-style selectors widen eligible narrow symbols](#wcwidth-spec-width-vs16) | The ruler starts at the sample's left edge. |
| ✅ pass | [Wide printable samples take two cells](#wcwidth-spec-width-wide) | The ruler starts at the sample's left edge. |
| ❌ fail | [Joined emoji occupy one two-cell cluster](#wcwidth-spec-width-zwj) | The ruler starts at the sample's left edge. |

## Bounded Unicode width samples

Compared against Unicode 18.0.0; terminal Unicode version unknown. 12 selected standard/sample pairs, 286 eligible manifest samples, 44 oracle-only exclusions; 512 candidate budget. This is not exhaustive Unicode compliance. Agreement is among observed selected samples; observability is among selected samples. Core and wcwidth expectations are counted separately.

| standard | category | sample agreement | observed |
|---|---|---|---|
| wcwidth-spec | ASCII | 1/1 | 1/1 |
| wcwidth-spec | EAW:F | 1/1 | 1/1 |
| wcwidth-spec | GC:Cf | 1/1 | 1/1 |
| wcwidth-spec | GC:Mc | 0/1 | 1/1 |
| wcwidth-spec | boundary | 1/1 | 1/1 |
| wcwidth-spec | emoji-zwj | 0/1 | 1/1 |
| wcwidth-spec | hangul | 1/1 | 1/1 |
| wcwidth-spec | indic | 1/1 | 1/1 |
| wcwidth-spec | modifier | 0/1 | 1/1 |
| wcwidth-spec | multiple-marks | 1/1 | 1/1 |
| wcwidth-spec | regional-indicator | 1/1 | 1/1 |
| wcwidth-spec | variation | 1/2 | 2/2 |

<a id="wcwidth-spec-width-exceptions"></a>

## ✅ Soft hyphen keeps a printable cell

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Soft hyphen keeps a printable cell on xterm acting as a VT220 (test demo)](pairs/2026-11-17T170900Z-7077/run.lisp.evidence/2026-11-17T170900Z-7077/1/1/captures/wcwidth-spec-width-exceptions--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/wcwidth-spec/width/exceptions/README.md)

<sub>`wcwidth-spec/width/exceptions` · status draft · tests `wcwidth-spec/width/exceptions#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T170900Z-7077`, primary cold run of a paired acquisition, recorded 2026-11-17T17:09:00Z, level limit 2.
- Terminal `xterm-220 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 97f9d8035c7f5342d95ca861139a80348e1ea42b2cfc489e419da50a835dd00c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-hangul"></a>

## ✅ Hangul joining pieces share their base cells

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Hangul joining pieces share their base cells on xterm acting as a VT220 (test demo)](pairs/2026-11-17T171125Z-35a2/run.lisp.evidence/2026-11-17T171125Z-35a2/1/1/captures/wcwidth-spec-width-hangul--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/wcwidth-spec/width/hangul/README.md)

<sub>`wcwidth-spec/width/hangul` · status draft · tests `wcwidth-spec/width/hangul#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T171125Z-35a2`, primary cold run of a paired acquisition, recorded 2026-11-17T17:11:25Z, level limit 2.
- Terminal `xterm-220 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 97f9d8035c7f5342d95ca861139a80348e1ea42b2cfc489e419da50a835dd00c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-indic"></a>

## ✅ Indic conjuncts have a two-cell measurement cap

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Indic conjuncts have a two-cell measurement cap on xterm acting as a VT220 (test demo)](pairs/2026-11-17T171458Z-1f84/run.lisp.evidence/2026-11-17T171458Z-1f84/1/1/captures/wcwidth-spec-width-indic--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/wcwidth-spec/width/indic/README.md)

<sub>`wcwidth-spec/width/indic` · status draft · tests `wcwidth-spec/width/indic#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T171458Z-1f84`, primary cold run of a paired acquisition, recorded 2026-11-17T17:14:58Z, level limit 2.
- Terminal `xterm-220 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 97f9d8035c7f5342d95ca861139a80348e1ea42b2cfc489e419da50a835dd00c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-marks"></a>

## ✅ Combining marks add no cells

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Combining marks add no cells on xterm acting as a VT220 (test demo)](pairs/2026-11-17T173058Z-53d8/run.lisp.evidence/2026-11-17T173058Z-53d8/1/1/captures/wcwidth-spec-width-marks--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/wcwidth-spec/width/marks/README.md)

<sub>`wcwidth-spec/width/marks` · status draft · tests `wcwidth-spec/width/marks#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T173058Z-53d8`, primary cold run of a paired acquisition, recorded 2026-11-17T17:30:58Z, level limit 2.
- Terminal `xterm-220 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 97f9d8035c7f5342d95ca861139a80348e1ea42b2cfc489e419da50a835dd00c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-modifiers"></a>

## ❌ Skin-tone modifiers attach only to eligible bases

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Skin-tone modifiers attach only to eligible bases on xterm acting as a VT220 (test demo)](pairs/2026-11-17T173300Z-555f/run.lisp.evidence/2026-11-17T173300Z-555f/1/1/captures/wcwidth-spec-width-modifiers--demo.png)

**What went wrong**

- Test *demo*: expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/modifiers/README.md)

<sub>`wcwidth-spec/width/modifiers` · status draft · tests `wcwidth-spec/width/modifiers#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T173300Z-555f`, primary cold run of a paired acquisition, recorded 2026-11-17T17:33:00Z, level limit 2.
- Terminal `xterm-220 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 97f9d8035c7f5342d95ca861139a80348e1ea42b2cfc489e419da50a835dd00c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-narrow"></a>

## ✅ Narrow printable samples take one cell

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Narrow printable samples take one cell on xterm acting as a VT220 (test demo)](pairs/2026-11-17T183727Z-2db4/run.lisp.evidence/2026-11-17T183727Z-2db4/1/1/captures/wcwidth-spec-width-narrow--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/wcwidth-spec/width/narrow/README.md)

<sub>`wcwidth-spec/width/narrow` · status draft · tests `wcwidth-spec/width/narrow#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T183727Z-2db4`, primary cold run of a paired acquisition, recorded 2026-11-17T18:37:27Z, level limit 2.
- Terminal `xterm-220 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 97f9d8035c7f5342d95ca861139a80348e1ea42b2cfc489e419da50a835dd00c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-regional"></a>

## ✅ Regional indicators pair into two-cell flags

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Regional indicators pair into two-cell flags on xterm acting as a VT220 (test demo)](pairs/2026-11-17T183957Z-8728/run.lisp.evidence/2026-11-17T183957Z-8728/1/1/captures/wcwidth-spec-width-regional--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/wcwidth-spec/width/regional/README.md)

<sub>`wcwidth-spec/width/regional` · status draft · tests `wcwidth-spec/width/regional#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T183957Z-8728`, primary cold run of a paired acquisition, recorded 2026-11-17T18:39:57Z, level limit 2.
- Terminal `xterm-220 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 97f9d8035c7f5342d95ca861139a80348e1ea42b2cfc489e419da50a835dd00c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-spacing-marks"></a>

## ❌ Isolated spacing marks have zero measured advance

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Isolated spacing marks have zero measured advance on xterm acting as a VT220 (test demo)](pairs/2026-11-17T184531Z-2176/run.lisp.evidence/2026-11-17T184531Z-2176/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png)

**What went wrong**

- Test *demo*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/spacing-marks/README.md)

<sub>`wcwidth-spec/width/spacing-marks` · status draft · tests `wcwidth-spec/width/spacing-marks#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T184531Z-2176`, primary cold run of a paired acquisition, recorded 2026-11-17T18:45:31Z, level limit 2.
- Terminal `xterm-220 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 97f9d8035c7f5342d95ca861139a80348e1ea42b2cfc489e419da50a835dd00c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-vs15"></a>

## ✅ Text-style selectors can narrow eligible symbols

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

*No screenshot was captured for this behaviour in this run.*

[Compare with the original](../../library/wcwidth-spec/width/vs15/README.md)

<sub>`wcwidth-spec/width/vs15` · status draft · tests `wcwidth-spec/width/vs15#u01f600-00fe0e` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T184732Z-4661`, primary cold run of a paired acquisition, recorded 2026-11-17T18:47:32Z, level limit 2.
- Terminal `xterm-220 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 97f9d8035c7f5342d95ca861139a80348e1ea42b2cfc489e419da50a835dd00c.

</details>

<a id="wcwidth-spec-width-vs16"></a>

## ❌ Emoji-style selectors widen eligible narrow symbols

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Emoji-style selectors widen eligible narrow symbols on xterm acting as a VT220 (test demo)](pairs/2026-11-17T184956Z-9a5a/run.lisp.evidence/2026-11-17T184956Z-9a5a/1/1/captures/wcwidth-spec-width-vs16--demo.png)

**What went wrong**

- Test *demo*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/vs16/README.md)

<sub>`wcwidth-spec/width/vs16` · status draft · tests `wcwidth-spec/width/vs16#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T184956Z-9a5a`, primary cold run of a paired acquisition, recorded 2026-11-17T18:49:56Z, level limit 2.
- Terminal `xterm-220 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 97f9d8035c7f5342d95ca861139a80348e1ea42b2cfc489e419da50a835dd00c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-wide"></a>

## ✅ Wide printable samples take two cells

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Wide printable samples take two cells on xterm acting as a VT220 (test demo)](pairs/2026-11-17T190747Z-ddce/run.lisp.evidence/2026-11-17T190747Z-ddce/1/1/captures/wcwidth-spec-width-wide--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/wcwidth-spec/width/wide/README.md)

<sub>`wcwidth-spec/width/wide` · status draft · tests `wcwidth-spec/width/wide#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T190747Z-ddce`, primary cold run of a paired acquisition, recorded 2026-11-17T19:07:47Z, level limit 2.
- Terminal `xterm-220 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 97f9d8035c7f5342d95ca861139a80348e1ea42b2cfc489e419da50a835dd00c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-zwj"></a>

## ❌ Joined emoji occupy one two-cell cluster

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Joined emoji occupy one two-cell cluster on xterm acting as a VT220 (test demo)](pairs/2026-11-17T190839Z-2acd/run.lisp.evidence/2026-11-17T190839Z-2acd/1/1/captures/wcwidth-spec-width-zwj--demo.png)

**What went wrong**

- Test *demo*: expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/zwj/README.md)

<sub>`wcwidth-spec/width/zwj` · status draft · tests `wcwidth-spec/width/zwj#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T190839Z-2acd`, primary cold run of a paired acquisition, recorded 2026-11-17T19:08:39Z, level limit 2.
- Terminal `xterm-220 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 97f9d8035c7f5342d95ca861139a80348e1ea42b2cfc489e419da50a835dd00c.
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
| wcwidth-spec | 66.7% (8/12) | 100% (12/12) | 12 | 8 | 4 | 0 | 0 | 0 | 0 | 0 |
| wcwidth-spec (own) | 66.7% (8/12) | 100% (12/12) | 12 | 8 | 4 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| wcwidth-spec | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| wcwidth-spec (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-11-17T190839Z-2acd`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-17T190747Z-ddce`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-17T184956Z-9a5a`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-17T184732Z-4661`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-17T184531Z-2176`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-17T183957Z-8728`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-17T183727Z-2db4`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-17T173300Z-555f`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-17T173058Z-53d8`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-17T171458Z-1f84`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-17T171125Z-35a2`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-17T170900Z-7077`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.

</details>
