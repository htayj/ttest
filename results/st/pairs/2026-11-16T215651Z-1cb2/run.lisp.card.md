# How st in an isolated X11 window did against In-band window resize notifications (DEC 2048)

st running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

1 behaviour was scored: 1 unobservable.

<sub>ttest scorecard · terminal `st` 0.9.3 · standard `in-band-resize-2048` · run `2026-11-16T215651Z-1cb2`</sub>

Scope: cross-check only; this terminal does not declare this claim.

Capture: ST; 12 pt; renderer X11 Xft; grid (24 80); crop (2 2 800 456); environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❔ unobservable | [Turning size messages off stops automatic updates](#in-band-resize-2048-reports-resize-reset-suppresses) | Turning automatic messages off should stop size-change messages, not stop the terminal answering questions. |

<a id="in-band-resize-2048-reports-resize-reset-suppresses"></a>

## ❔ Turning size messages off stops automatic updates

Turning automatic messages off should stop size-change messages, not stop the terminal answering questions. This demo resizes the actual window with messages off, listens briefly for silence, then separately checks cursor reporting. The resized picture shows the larger window; the restored picture shows the original size again. Both retain the empty-input observation and the separate cursor answer.

**What you should see:** Expected escaped bytes says empty; Observed escaped bytes should show an empty capture, not a size message. The separately labelled channel-health answer should report row 12, column 7.

![Turning size messages off stops automatic updates on st in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-16T215651Z-1cb2/1/1/captures/in-band-resize-2048-reports-resize-reset-suppresses--demo-resized.png)

![Turning size messages off stops automatic updates on st in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-16T215651Z-1cb2/1/1/captures/in-band-resize-2048-reports-resize-reset-suppresses--demo-restored.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: this could not be checked: no route: needs one of :decrqm

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| resized | visual-unconfirmed | capture has no reviewed regression comparison |
| restored | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/in-band-resize-2048/reports/resize-reset-suppresses/README.md)

<sub>`in-band-resize-2048/reports/resize-reset-suppresses` · status draft · tests `in-band-resize-2048/reports/resize-reset-suppresses#demo` ❔</sub>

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
| in-band-resize-2048 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| in-band-resize-2048 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| in-band-resize-2048 | — | 0% (0/1) | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| in-band-resize-2048 (own) | — | 0% (0/1) | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |

### Probe

| | |
|---|---|
| run | `2026-11-16T215651Z-1cb2` |
| backend | `tty` |
| nixpkgs | `d5cc6833999746cffdfe0598f7bc801a57b887a9` |
| catalog | `uncommitted` |
| device attributes (DA1) | `?6c` |
| secondary device attributes (DA2) | — |
| version (XTVERSION) | — |
| screen size | 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is |
| DEC level claimed on the wire | Level 1 |
| mode report (DECRQM) | `:unanswered` |
| setting report (DECRQSS) | `:unanswered` |
| cursor and tab-stop report (DECRQPSR) | `:unanswered` |
| xterm policy (OSC 60/61) | `nil` |
| screen checksum (DECRQCRA) | `:unanswered` |

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
