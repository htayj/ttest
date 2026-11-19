# How rxvt-unicode in an isolated X11 window did against rxvt-unicode (urxvt) own extensions

rxvt-unicode running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

1 behaviour was scored: 1 unobservable.

<sub>ttest scorecard · terminal `urxvt` 9.31 · standard `rxvt-unicode` · run `2026-11-17T092449Z-cd18`</sub>

Scope: declared claim.

Capture: URXVT; 12 pt; renderer X11 Xft; grid (24 80); crop (0 0 800 456); environment 5c2b9ef86acdab989c91098a1dbe5fa210ecf2a56edc123b5fec54439beaf534.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❔ unobservable | [Printing the displayed page](#dec-vt102-printer-mc-zero-prints-screen) | The program writes SCREEN at the top of an otherwise blank 24-row page and requests a screen print. |

<a id="dec-vt102-printer-mc-zero-prints-screen"></a>

## ❔ Printing the displayed page

The program writes SCREEN at the top of an otherwise blank 24-row page and requests a screen print. The printer sink should receive the displayed text and line endings.

**What you should see:** SCREEN stays at the top of the page. Below the explanation, Observed escaped bytes shows SCREEN followed by 24 line feeds from the xterm sink. Those line feeds are distinct from the raw carriage-return/line-feed pair in printer-controller mode.

![Printing the displayed page on rxvt-unicode in an isolated X11 window (test demo)](urxvt-lowmem-draft-11.lisp.evidence/2026-11-17T092449Z-cd18/1/1/captures/dec-vt102-printer-mc-zero-prints-screen--demo.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: this could not be checked: printer byte observation is unavailable

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt102/printer/mc-zero-prints-screen/README.md)

<sub>`dec-vt102/printer/mc-zero-prints-screen` · status draft · tests `dec-vt102/printer/mc-zero-prints-screen#demo` ❔</sub>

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
| rxvt-unicode | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| rxvt-unicode (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| rxvt-unicode | — | 0% (0/1) | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| rxvt-unicode (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt102 (own) | — | 0% (0/1) | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |

### Probe

| | |
|---|---|
| run | `2026-11-17T092449Z-cd18` |
| backend | `tty` |
| nixpkgs | `d5cc6833999746cffdfe0598f7bc801a57b887a9` |
| catalog | `uncommitted` |
| device attributes (DA1) | `?1;2c` |
| secondary device attributes (DA2) | `>85;95;0c` |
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
