# How xterm acting as a VT320 did against Synchronized output (DEC private mode 2026)

xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT320 (decTerminalID 320), in an 80×24 window. It stands in for a real VT320, which ttest cannot run.

1 behaviour was scored: 1 fail.

<sub>ttest scorecard · terminal `xterm-320` 412 · standard `synchronized-output-2026` · run `2026-11-18T150138Z-4fce`</sub>

Scope: cross-check only; this terminal does not declare this claim.

Capture: XTERM; 12 pt; renderer X11 Xft; grid (24 80); crop (0 0 800 456); environment 8c07119fe1cf2c5122537b4aa41bc95c75c3b9ac9ac9f3e99a908e05c9e6692d.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Hold keeps WAIT; explicit release shows DONE](#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | A program can finish drawing a replacement picture before showing it. |

<a id="synchronized-output-2026-rendering-sync-holds-until-explicit-release"></a>

## ❌ Hold keeps WAIT; explicit release shows DONE

A program can finish drawing a replacement picture before showing it. This demo replaces a red WAIT patch with green DONE while a short hold is active, then explicitly releases the hold.

**What you should see:** The before image and held animation should show red WAIT. After explicit release, green DONE should appear in the released animation. Read actual capture timestamps; early change is an observation, not a claim about a universal timeout.

![Hold keeps WAIT; explicit release shows DONE on xterm acting as a VT320 (test held-frame)](run.lisp.evidence/2026-11-18T150138Z-4fce/1/1/captures/synchronized-output-2026-rendering-sync-holds-until-explicit-release--held-frame-held.gif)

*No change seen during 0.1 seconds (target region).*

![Hold keeps WAIT; explicit release shows DONE on xterm acting as a VT320 (test held-frame)](run.lisp.evidence/2026-11-18T150138Z-4fce/1/1/captures/synchronized-output-2026-rendering-sync-holds-until-explicit-release--held-frame-released.gif)

*No change seen during 0.1 seconds (target region).*

![Hold keeps WAIT; explicit release shows DONE on xterm acting as a VT320 (test held-frame)](run.lisp.evidence/2026-11-18T150138Z-4fce/1/1/captures/synchronized-output-2026-rendering-sync-holds-until-explicit-release--held-frame-before.png)

**What went wrong**

- Test *held-frame*: expected `(:MODE (:DEC 2026) :RESET)`; `(:MODE (:DEC 2026) :NOT-RECOGNISED 0)`

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| before | visual-unconfirmed | capture has no reviewed regression comparison |
| held | visual-unconfirmed | capture has no reviewed regression comparison |
| released | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/synchronized-output-2026/rendering/sync-holds-until-explicit-release/README.md)

<sub>`synchronized-output-2026/rendering/sync-holds-until-explicit-release` · status draft · tests `synchronized-output-2026/rendering/sync-holds-until-explicit-release#held-frame` ❌</sub>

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
| synchronized-output-2026 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| synchronized-output-2026 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| synchronized-output-2026 | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| synchronized-output-2026 (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |

### Probe

| | |
|---|---|
| run | `2026-11-18T150138Z-4fce` |
| backend | `tty` |
| nixpkgs | `d5cc6833999746cffdfe0598f7bc801a57b887a9` |
| catalog | `uncommitted` |
| device attributes (DA1) | `?63;1;2;6;9;15;16;17;22;28;29c` |
| secondary device attributes (DA2) | `>24;412;0c` |
| version (XTVERSION) | `XTerm(412)` |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level claimed on the wire | Level 3 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:answered` |
| cursor and tab-stop report (DECRQPSR) | `:answered` |
| xterm policy (OSC 60/61) | `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))` |
| screen checksum (DECRQCRA) | `:unanswered` |
| level limit (--max-level) | `3` |

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 3 terminal can answer (--max-level 3), whatever this terminal answers beyond that.
