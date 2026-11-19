# How Isolated xterm dialect probe did against Xterm dialect admission fixture

A real modified key is read before, during and after national mode.

1 behaviour was scored: 1 fail.

<sub>ttest scorecard · terminal `xterm-220-nrcs` · standard `dialect-fixture` · run `2026-11-16T183839Z-d223`</sub>

Scope: declared claim.

Capture: XTERM; 12 pt; renderer X11 Xft; grid (24 80); crop (0 0 800 456); environment 1335fd92862d16fd466a7d690b05847b91f4cc461c71ec91f18bfb8c48d37844.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Read the configured keyboard dialect](#dialect-fixture-input-german) | The same real key is pressed three times, with national mode off, on, then off. |

<a id="dialect-fixture-input-german"></a>

## ❌ Read the configured keyboard dialect

The same real key is pressed three times, with national mode off, on, then off. This checks input translation, not the appearance of letters.

**What you should see:** Three observed lines: 0xC4 before, \[ in national mode, and 0xC4 after. Each is collected from the terminal.

![Read the configured keyboard dialect on Isolated xterm dialect probe (test demo)](dialect-german.lisp.evidence/2026-11-16T183839Z-d223/1/1/captures/dialect-fixture-input-german--demo.png)

**What went wrong**

- Test *demo*: expected `(:INPUT (:BYTES 91))`; input bytes `D (fail) [hex: 44] (gui)`

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dialect-fixture/input/german/README.md)

<sub>`dialect-fixture/input/german` · status draft · tests `dialect-fixture/input/german#demo` ❌</sub>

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
| dialect-fixture | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dialect-fixture (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dialect-fixture | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| dialect-fixture (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |

### Probe

| | |
|---|---|
| run | `2026-11-16T183839Z-d223` |
| backend | `tty` |
| nixpkgs | — |
| catalog | `uncommitted` |
| device attributes (DA1) | `?62;1;2;6;9;15;16;22;28;29c` |
| secondary device attributes (DA2) | `>1;412;0c` |
| version (XTVERSION) | `XTerm(412)` |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level claimed on the wire | Level 2 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:answered` |
| cursor and tab-stop report (DECRQPSR) | `:unanswered` |
| xterm policy (OSC 60/61) | `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))` |
| screen checksum (DECRQCRA) | `:unanswered` |

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
