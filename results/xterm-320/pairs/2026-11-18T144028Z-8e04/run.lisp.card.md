# How xterm acting as a VT320 did against kitty comprehensive keyboard protocol (CSI u progressive enhancement)

xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT320 (decTerminalID 320), in an 80×24 window. It stands in for a real VT320, which ttest cannot run.

1 behaviour was scored: 1 unsupported.

<sub>ttest scorecard · terminal `xterm-320` 412 · standard `kitty-keyboard-protocol` · run `2026-11-18T144028Z-8e04`</sub>

Scope: cross-check only; this terminal does not declare this claim.

Capture: XTERM; 12 pt; renderer X11 Xft; grid (24 80); crop (0 0 800 456); environment 8c07119fe1cf2c5122537b4aa41bc95c75c3b9ac9ac9f3e99a908e05c9e6692d.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| 🚫 unsupported | [Turning off selected keyboard settings](#kitty-keyboard-protocol-keyboard-clear-selected-flags) | A program can turn off selected keyboard features without disturbing the others. |

<a id="kitty-keyboard-protocol-keyboard-clear-selected-flags"></a>

## 🚫 Turning off selected keyboard settings

A program can turn off selected keyboard features without disturbing the others. The demo enables all five features, then removes features 1 and 2; the remaining settings add up to 28.

**What you should see:** The Gesture line describes the settings exercise. Intermediate replies are checked in order. The final Observed escaped bytes line should match Expected escaped bytes: ESC \[ ? 2 8 u.

![Turning off selected keyboard settings on xterm acting as a VT320 (test demo)](run.lisp.evidence/2026-11-18T144028Z-8e04/1/1/captures/kitty-keyboard-protocol-keyboard-clear-selected-flags--demo.png)

**What went wrong**

- Test *demo*: the terminal did not answer at all, so it does not support this

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/kitty-keyboard-protocol/keyboard/clear-selected-flags/README.md)

<sub>`kitty-keyboard-protocol/keyboard/clear-selected-flags` · status verified · tests `kitty-keyboard-protocol/keyboard/clear-selected-flags#demo` 🚫</sub>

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
| kitty-keyboard-protocol | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-keyboard-protocol | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| kitty-keyboard-protocol (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |

### Probe

| | |
|---|---|
| run | `2026-11-18T144028Z-8e04` |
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
