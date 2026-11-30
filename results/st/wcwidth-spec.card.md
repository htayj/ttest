# How st in an isolated X11 window did against wcwidth specification (python-wcwidth, measured by ucs-detect)

st running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 12 behaviours: 7 pass, 5 fail.

<sub>Verification of the rules themselves: 12 draft.</sub>

<sub>ttest scorecard · terminal `st` 0.9.3 · standard `wcwidth-spec`</sub>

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
| ❌ fail | [Text-style selectors can narrow eligible symbols](#wcwidth-spec-width-vs15) | The ruler starts at the sample's left edge. |
| ✅ pass | [Emoji-style selectors widen eligible narrow symbols](#wcwidth-spec-width-vs16) | The ruler starts at the sample's left edge. |
| ❌ fail | [Wide printable samples take two cells](#wcwidth-spec-width-wide) | The ruler starts at the sample's left edge. |
| ❌ fail | [Joined emoji occupy one two-cell cluster](#wcwidth-spec-width-zwj) | The ruler starts at the sample's left edge. |

## Bounded Unicode width samples

Compared against Unicode 18.0.0; terminal Unicode version unknown. 12 selected standard/sample pairs, 286 eligible manifest samples, 44 oracle-only exclusions; 512 candidate budget. This is not exhaustive Unicode compliance. Agreement is among observed selected samples; observability is among selected samples. Core and wcwidth expectations are counted separately.

| standard | category | sample agreement | observed |
|---|---|---|---|
| wcwidth-spec | Age:18.0 | 1/1 | 1/1 |
| wcwidth-spec | Default\_Ignorable\_Code\_Point | 1/1 | 1/1 |
| wcwidth-spec | Emoji-18.0 | 0/1 | 1/1 |
| wcwidth-spec | GC:Cf | 1/1 | 1/1 |
| wcwidth-spec | ISC:Virama | 0/1 | 1/1 |
| wcwidth-spec | boundary | 2/2 | 2/2 |
| wcwidth-spec | emoji-zwj | 0/1 | 1/1 |
| wcwidth-spec | indic | 1/1 | 1/1 |
| wcwidth-spec | modifier | 0/1 | 1/1 |
| wcwidth-spec | multiple-marks | 1/1 | 1/1 |
| wcwidth-spec | regional-indicator | 1/1 | 1/1 |
| wcwidth-spec | variation | 1/2 | 2/2 |

<a id="wcwidth-spec-width-exceptions"></a>

## ✅ Soft hyphen keeps a printable cell

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

*No screenshot was captured for this behaviour in this run.*

[Compare with the original](../../library/wcwidth-spec/width/exceptions/README.md)

<sub>`wcwidth-spec/width/exceptions` · status draft · tests `wcwidth-spec/width/exceptions#u0000ad` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T211511Z-6734`, primary cold run of a paired acquisition, recorded 2026-11-16T21:15:11Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.

</details>

<a id="wcwidth-spec-width-hangul"></a>

## ✅ Hangul joining pieces share their base cells

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

*No screenshot was captured for this behaviour in this run.*

[Compare with the original](../../library/wcwidth-spec/width/hangul/README.md)

<sub>`wcwidth-spec/width/hangul` · status draft · tests `wcwidth-spec/width/hangul#u001160` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T211538Z-cae8`, primary cold run of a paired acquisition, recorded 2026-11-16T21:15:38Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.

</details>

<a id="wcwidth-spec-width-indic"></a>

## ✅ Indic conjuncts have a two-cell measurement cap

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Indic conjuncts have a two-cell measurement cap on st in an isolated X11 window (test demo)](pairs/2026-11-16T211657Z-9b45/run.lisp.evidence/2026-11-16T211657Z-9b45/1/1/captures/wcwidth-spec-width-indic--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/wcwidth-spec/width/indic/README.md)

<sub>`wcwidth-spec/width/indic` · status draft · tests `wcwidth-spec/width/indic#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T211657Z-9b45`, primary cold run of a paired acquisition, recorded 2026-11-16T21:16:57Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-marks"></a>

## ✅ Combining marks add no cells

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Combining marks add no cells on st in an isolated X11 window (test demo)](pairs/2026-11-16T212108Z-8a64/run.lisp.evidence/2026-11-16T212108Z-8a64/1/1/captures/wcwidth-spec-width-marks--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/wcwidth-spec/width/marks/README.md)

<sub>`wcwidth-spec/width/marks` · status draft · tests `wcwidth-spec/width/marks#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T212108Z-8a64`, primary cold run of a paired acquisition, recorded 2026-11-16T21:21:08Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-modifiers"></a>

## ❌ Skin-tone modifiers attach only to eligible bases

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *u01f44d-01f3fb*: expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: UNKNOWN

[Compare with the original](../../library/wcwidth-spec/width/modifiers/README.md)

<sub>`wcwidth-spec/width/modifiers` · status draft · tests `wcwidth-spec/width/modifiers#u01f44d-01f3fb` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T212135Z-e5c0`, primary cold run of a paired acquisition, recorded 2026-11-16T21:21:35Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.

</details>

<a id="wcwidth-spec-width-narrow"></a>

## ✅ Narrow printable samples take one cell

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

*No screenshot was captured for this behaviour in this run.*

[Compare with the original](../../library/wcwidth-spec/width/narrow/README.md)

<sub>`wcwidth-spec/width/narrow` · status draft · tests `wcwidth-spec/width/narrow#u01f7f1` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T213815Z-0d63`, primary cold run of a paired acquisition, recorded 2026-11-16T21:38:15Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.

</details>

<a id="wcwidth-spec-width-regional"></a>

## ✅ Regional indicators pair into two-cell flags

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Regional indicators pair into two-cell flags on st in an isolated X11 window (test demo)](pairs/2026-11-16T213908Z-545e/run.lisp.evidence/2026-11-16T213908Z-545e/1/1/captures/wcwidth-spec-width-regional--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/wcwidth-spec/width/regional/README.md)

<sub>`wcwidth-spec/width/regional` · status draft · tests `wcwidth-spec/width/regional#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T213908Z-545e`, primary cold run of a paired acquisition, recorded 2026-11-16T21:39:08Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="wcwidth-spec-width-spacing-marks"></a>

## ❌ Isolated spacing marks have zero measured advance

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *u0116b6*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN

[Compare with the original](../../library/wcwidth-spec/width/spacing-marks/README.md)

<sub>`wcwidth-spec/width/spacing-marks` · status draft · tests `wcwidth-spec/width/spacing-marks#u0116b6` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T214028Z-7a35`, primary cold run of a paired acquisition, recorded 2026-11-16T21:40:28Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.

</details>

<a id="wcwidth-spec-width-vs15"></a>

## ❌ Text-style selectors can narrow eligible symbols

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *u00231a-00fe0e*: expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: UNKNOWN

[Compare with the original](../../library/wcwidth-spec/width/vs15/README.md)

<sub>`wcwidth-spec/width/vs15` · status draft · tests `wcwidth-spec/width/vs15#u00231a-00fe0e` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T214056Z-dbc8`, primary cold run of a paired acquisition, recorded 2026-11-16T21:40:56Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.

</details>

<a id="wcwidth-spec-width-vs16"></a>

## ✅ Emoji-style selectors widen eligible narrow symbols

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

*No screenshot was captured for this behaviour in this run.*

[Compare with the original](../../library/wcwidth-spec/width/vs16/README.md)

<sub>`wcwidth-spec/width/vs16` · status draft · tests `wcwidth-spec/width/vs16#u01f600-00fe0f` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T214155Z-b097`, primary cold run of a paired acquisition, recorded 2026-11-16T21:41:55Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.

</details>

<a id="wcwidth-spec-width-wide"></a>

## ❌ Wide printable samples take two cells

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *u01faf9*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN

[Compare with the original](../../library/wcwidth-spec/width/wide/README.md)

<sub>`wcwidth-spec/width/wide` · status draft · tests `wcwidth-spec/width/wide#u01faf9` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T214657Z-f177`, primary cold run of a paired acquisition, recorded 2026-11-16T21:46:57Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.

</details>

<a id="wcwidth-spec-width-zwj"></a>

## ❌ Joined emoji occupy one two-cell cluster

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Joined emoji occupy one two-cell cluster on st in an isolated X11 window (test demo)](pairs/2026-11-16T214725Z-d4f5/run.lisp.evidence/2026-11-16T214725Z-d4f5/1/1/captures/wcwidth-spec-width-zwj--demo.png)

**What went wrong**

- Test *demo*: expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: UNKNOWN

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/wcwidth-spec/width/zwj/README.md)

<sub>`wcwidth-spec/width/zwj` · status draft · tests `wcwidth-spec/width/zwj#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T214725Z-d4f5`, primary cold run of a paired acquisition, recorded 2026-11-16T21:47:25Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.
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
| wcwidth-spec | 58.3% (7/12) | 100% (12/12) | 12 | 7 | 5 | 0 | 0 | 0 | 0 | 0 |
| wcwidth-spec (own) | 58.3% (7/12) | 100% (12/12) | 12 | 7 | 5 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| wcwidth-spec | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| wcwidth-spec (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-11-16T214725Z-d4f5`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T214657Z-f177`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T214155Z-b097`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T214056Z-dbc8`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T214028Z-7a35`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T213908Z-545e`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T213815Z-0d63`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T212135Z-e5c0`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T212108Z-8a64`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T211657Z-9b45`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T211538Z-cae8`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-11-16T211511Z-6734`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.

</details>
