# How xterm acting as an eight-bit VT220 did against wcwidth specification (python-wcwidth, measured by ucs-detect)

xterm set to identify itself as a DEC VT220, in an 80×24 window, with UTF-8 disabled so raw eight-bit control bytes work. It stands in for a real VT220, which ttest cannot run.

The newest results recorded outcomes for 1 behaviour: 1 not-applicable.

<sub>Verification of the rules themselves: 1 draft.</sub>

<sub>ttest scorecard · terminal `xterm-220-8bit` 412 · standard `wcwidth-spec`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 1 of the 12 behaviours in [wcwidth specification (python-wcwidth, measured by ucs-detect)](../../library/README.md#wcwidth-spec). The other 11 have not been run on xterm acting as an eight-bit VT220 for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ➖ not-applicable | [Text-style selectors can narrow eligible symbols](#wcwidth-spec-width-vs15) | The ruler starts at the sample's left edge. |

## Bounded Unicode width samples

Compared against Unicode 18.0.0; terminal Unicode version unknown. 5 selected standard/sample pairs, 286 eligible manifest samples, 44 oracle-only exclusions; 512 candidate budget. This is not exhaustive Unicode compliance. Agreement is among observed selected samples; observability is among selected samples. Core and wcwidth expectations are counted separately.

| standard | category | sample agreement | observed |
|---|---|---|---|
| wcwidth-spec | variation | 0/0 | 0/5 |

<a id="wcwidth-spec-width-vs15"></a>

## ➖ Text-style selectors can narrow eligible symbols

The ruler starts at the sample's left edge. The line below contains the listed codepoints, including any invisible marks. The expected line gives the pinned algorithm's cell count; the observed line gives the measured cell advance after printing. A missing glyph does not change this numerical check.

**What you should see:** Read the fixed 0-to-F ruler above the sample and the codepoint label. Observed advance should equal Expected advance. Blank or missing-glyph boxes are possible.

*No screenshot was captured for this behaviour in this run.*

[Compare with the original](../../library/wcwidth-spec/width/vs15/README.md)

<sub>`wcwidth-spec/width/vs15` · status draft · tests `wcwidth-spec/width/vs15#u000041-00fe0e` ➖, `wcwidth-spec/width/vs15#u00231a-00fe0e` ➖, `wcwidth-spec/width/vs15#u00263a-00fe0e` ➖, `wcwidth-spec/width/vs15#u002764-00fe0e` ➖, `wcwidth-spec/width/vs15#u01f600-00fe0e` ➖, `wcwidth-spec/width/vs15#demo` ➖</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T075939Z-f714`, primary cold run of a paired acquisition, recorded 2026-11-28T07:59:39Z, level limit 2.
- Terminal `xterm-220-8bit 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `8226774b5ce5c4f6a361d6e71099f1aea887d812`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 3a2017116a992ba98aae090af4508fb2255abd1459529653da6c2a72fef06605.
- Note from test `wcwidth-spec/width/vs15#u000041-00fe0e`: requires UTF-8 input; subject is configured for eight-bit input
- Note from test `wcwidth-spec/width/vs15#u00231a-00fe0e`: requires UTF-8 input; subject is configured for eight-bit input
- Note from test `wcwidth-spec/width/vs15#u00263a-00fe0e`: requires UTF-8 input; subject is configured for eight-bit input
- Note from test `wcwidth-spec/width/vs15#u002764-00fe0e`: requires UTF-8 input; subject is configured for eight-bit input
- Note from test `wcwidth-spec/width/vs15#u01f600-00fe0e`: requires UTF-8 input; subject is configured for eight-bit input
- Note from test `wcwidth-spec/width/vs15#demo`: requires UTF-8 input; subject is configured for eight-bit input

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
| wcwidth-spec | — | — | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 0 |
| wcwidth-spec (own) | — | — | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| wcwidth-spec | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| wcwidth-spec (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-11-28T075939Z-f714`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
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
