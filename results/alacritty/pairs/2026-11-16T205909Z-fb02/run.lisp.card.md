# How Alacritty in an isolated X11 window did against XTerm keyboard encoding extensions (modifyOtherKeys, formatOtherKeys, PC-style keys)

Alacritty running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

1 behaviour was scored: 1 fail.

<sub>ttest scorecard · terminal `alacritty` 0.17.0 · standard `xterm-modified-keys` · run `2026-11-16T205909Z-fb02`</sub>

Scope: cross-check only; this terminal does not declare this claim.

Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid (24
                                                                                                    80); crop (0
                                                                                                               0
                                                                                                               800
                                                                                                               456); environment 9318f6762217a6a71c7bce79f7de0dd27cc0a6bb51305744ccbc4ad096dbdd1e.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Telling Control-Space apart from a zero byte](#xterm-modified-keys-encoding-modify-other-keys-level-two) | The program selects xterm keyboard level 2 and its usual report format. |

<a id="xterm-modified-keys-encoding-modify-other-keys-level-two"></a>

## ❌ Telling Control-Space apart from a zero byte

The program selects xterm keyboard level 2 and its usual report format. Holding Control while tapping Space now sends a report containing 32 for Space and 5 for Control, instead of its usual invisible zero byte. The screen compares that report with the bytes actually received. This is xterm modifyOtherKeys, not the kitty keyboard protocol.

**What you should see:** Each Gesture line names a real injected action. Expected escaped bytes and Observed escaped bytes below it should match exactly, including spaces shown as 0x20. ESC is the invisible escape byte; + separates reports and is not an extra byte. (empty capture) means silence during the bounded observation.

![Telling Control-Space apart from a zero byte on Alacritty in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-16T205909Z-fb02/1/1/captures/xterm-modified-keys-encoding-modify-other-keys-level-two--demo.png)

**What went wrong**

- Test *demo*: expected `(:INPUT (:BYTES 27 91 50 55 59 53 59 51 50 126))`; input bytes `0x00 (fail) [hex: 00] (gui)`

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/xterm-modified-keys/encoding/modify-other-keys-level-two/README.md)

<sub>`xterm-modified-keys/encoding/modify-other-keys-level-two` · status draft · tests `xterm-modified-keys/encoding/modify-other-keys-level-two#demo` ❌</sub>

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
| xterm-modified-keys | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-modified-keys (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-modified-keys | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| xterm-modified-keys (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |

### Probe

| | |
|---|---|
| run | `2026-11-16T205909Z-fb02` |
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
