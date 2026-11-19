# How st in an isolated X11 window did against XTerm keyboard encoding extensions (modifyOtherKeys, formatOtherKeys, PC-style keys)

st running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

1 behaviour was scored: 1 unsupported.

<sub>ttest scorecard · terminal `st` 0.9.3 · standard `xterm-modified-keys` · run `2026-11-16T220226Z-b4f6`</sub>

Scope: cross-check only; this terminal does not declare this claim.

Capture: ST; 12 pt; renderer X11 Xft; grid (24 80); crop (2 2 800 456); environment b82584715e6d6505dbb0af701d5dc7bfd89159b4bbb0f64e377cf8b7848f8dc5.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| 🚫 unsupported | [Asking the keyboard to report Ctrl and Alt combinations in full](#xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys) | Ordinarily a terminal cannot tell a program about some key combinations, such as Ctrl together with a digit or Ctrl+Shift+a letter. |

<a id="xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys"></a>

## 🚫 Asking the keyboard to report Ctrl and Alt combinations in full

Ordinarily a terminal cannot tell a program about some key combinations, such as Ctrl together with a digit or Ctrl+Shift+a letter. A program like an editor can switch on an extended keyboard setting that spells such combinations out, ask the terminal whether the setting is on, and switch it back to the default when it exits.

**What you should see:** The extended keyboard setting (number 4) was set to level 2 and the terminal was asked for it: the first "Terminal answered:" line must read ESC \[ &gt; 4 ; 2 m. Then the setting was returned to its default and asked for again: the second line must read ESC \[ &gt; 4 ; 0 m. Each must match the "Correct answer:" line above it. A 0 in the first answer means the setting was ignored; "(no answer)" means the terminal cannot report it.

![Asking the keyboard to report Ctrl and Alt combinations in full on st in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-16T220226Z-b4f6/1/1/captures/xterm-modified-keys-modes-xtmodkeys-sets-modify-other-keys--demo.png)

**What went wrong**

- Test *demo*: the terminal did not answer at all, so it does not support this

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys/README.md)

<sub>`xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys` · status verified · tests `xterm-modified-keys/modes/xtmodkeys-sets-modify-other-keys#demo` 🚫</sub>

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
| xterm-modified-keys | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| xterm-modified-keys (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-modified-keys | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| xterm-modified-keys (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |

### Probe

| | |
|---|---|
| run | `2026-11-16T220226Z-b4f6` |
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
