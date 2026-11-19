# How foot on an isolated Wayland display did against Synchronized output (DEC private mode 2026)

foot running in a private headless sway display, with an 80-column, 24-row text area and fixed DejaVu Sans Mono fonts. Keys and primary-selection paste are delivered through Wayland; screenshots show the text area without window borders.

1 behaviour was scored: 1 pass.

<sub>ttest scorecard · terminal `foot` 1.28.0 · standard `synchronized-output-2026` · run `2026-11-17T135330Z-5b9e`</sub>

Scope: cross-check only; this terminal does not declare this claim.

Capture: FOOT; 12 pt; renderer CPU pixman; grid (24 80); crop (0 0 800 456); environment 8662a9b05e7b9be52310de39384ee4c8e838df113cbc5e2ff5f17867100a2228.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Drawing commands still run while updates are held](#synchronized-output-2026-reports-sync-keeps-parser-running) | Holding the visible picture must not stop the terminal reading drawing instructions or answering questions. |

<a id="synchronized-output-2026-reports-sync-keeps-parser-running"></a>

## ✅ Drawing commands still run while updates are held

Holding the visible picture must not stop the terminal reading drawing instructions or answering questions. Three letters advance the cursor three places before updates are released.

**What you should see:** ABC appears on row 5 after release. Terminal answered should report row 5, column 13; that answer was collected before the hold was released.

![Drawing commands still run while updates are held on foot on an isolated Wayland display (test demo)](run.lisp.evidence/2026-11-17T135330Z-5b9e/1/1/captures/synchronized-output-2026-reports-sync-keeps-parser-running--demo.png)

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/synchronized-output-2026/reports/sync-keeps-parser-running/README.md)

<sub>`synchronized-output-2026/reports/sync-keeps-parser-running` · status draft · tests `synchronized-output-2026/reports/sync-keeps-parser-running#demo` ✅</sub>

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
| synchronized-output-2026 | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| synchronized-output-2026 (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |

### Probe

| | |
|---|---|
| run | `2026-11-17T135330Z-5b9e` |
| backend | `tty` |
| nixpkgs | `d5cc6833999746cffdfe0598f7bc801a57b887a9` |
| catalog | `uncommitted` |
| device attributes (DA1) | `?62;4;22;28;52c` |
| secondary device attributes (DA2) | `>1;012800;0c` |
| version (XTVERSION) | `foot(1.28.0)` |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level claimed on the wire | Level 2 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:answered` |
| cursor and tab-stop report (DECRQPSR) | `:unanswered` |
| xterm policy (OSC 60/61) | `nil` |
| screen checksum (DECRQCRA) | `:unanswered` |

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
