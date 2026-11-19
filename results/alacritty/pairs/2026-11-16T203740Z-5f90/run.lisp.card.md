# How Alacritty in an isolated X11 window did against wcwidth specification (python-wcwidth, measured by ucs-detect)

Alacritty running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

1 behaviour was scored: 1 fail.

<sub>ttest scorecard · terminal `alacritty` 0.17.0 · standard `wcwidth-spec` · run `2026-11-16T203740Z-5f90`</sub>

Scope: cross-check only; this terminal does not declare this claim.

Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid (24
                                                                                                    80); crop (0
                                                                                                               0
                                                                                                               800
                                                                                                               456); environment 9318f6762217a6a71c7bce79f7de0dd27cc0a6bb51305744ccbc4ad096dbdd1e.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Isolated spacing marks have zero measured advance](#wcwidth-spec-width-spacing-marks) | The ruler starts at the sample's left edge. |

## Bounded Unicode width samples

Compared against Unicode 18.0.0; terminal Unicode version unknown. 1 selected standard/sample pairs, 286 eligible manifest samples, 44 oracle-only exclusions; 512 candidate budget. This is not exhaustive Unicode compliance. Agreement is among observed selected samples; observability is among selected samples. Core and wcwidth expectations are counted separately.

| standard | category | sample agreement | observed |
|---|---|---|---|
| wcwidth-spec | GC:Mc | 0/1 | 1/1 |

<a id="wcwidth-spec-width-spacing-marks"></a>

## ❌ Isolated spacing marks have zero measured advance

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

![Isolated spacing marks have zero measured advance on Alacritty in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-16T203740Z-5f90/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png)

**What went wrong**

- Test *demo*: expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/wcwidth-spec/width/spacing-marks/README.md)

<sub>`wcwidth-spec/width/spacing-marks` · status draft · tests `wcwidth-spec/width/spacing-marks#demo` ❌</sub>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **headline set** counts only behaviours whose sources have been checked and verified; the **provisional set** also counts behaviours still being verified, so it is larger and less certain.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

### Headline set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| wcwidth-spec | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| wcwidth-spec (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| wcwidth-spec | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| wcwidth-spec (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |

### Probe

| | |
|---|---|
| run | `2026-11-16T203740Z-5f90` |
| backend | `tty` |
| nixpkgs | `d5cc6833999746cffdfe0598f7bc801a57b887a9` |
| catalog | `uncommitted` |
| device attributes (DA1) | `?6c` |
| secondary device attributes (DA2) | `>0;2600;1c` |
| version (XTVERSION) | — |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level claimed on the wire | Level 1 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:unanswered` |
| cursor and tab-stop report (DECRQPSR) | `:unanswered` |
| xterm policy (OSC 60/61) | `nil` |
| screen checksum (DECRQCRA) | `:unanswered` |

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
