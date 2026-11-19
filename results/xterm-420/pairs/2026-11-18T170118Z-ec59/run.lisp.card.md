# How xterm acting as a VT420 did against XTerm keyboard encoding extensions (modifyOtherKeys, formatOtherKeys, PC-style keys)

xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT420 (decTerminalID 420), in an 80×24 window. It stands in for a real VT420, and it is also the reference for xterm's own features and for reading the screen back with checksums.

1 behaviour was scored: 1 pass.

<sub>ttest scorecard · terminal `xterm-420` 412 · standard `xterm-modified-keys` · run `2026-11-18T170118Z-ec59`</sub>

Scope: declared claim.

Capture: XTERM; 12 pt; renderer X11 Xft; grid (24 80); crop (0 0 800 456); environment bf3b8f3d1ac159e5ea991673983162b08f9a7191375501807410e34a69c7714a.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Asking for the keyboard setting through the general settings report](#xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss) | Besides its own question for the extended keyboard setting, xterm also answers it through the general "report a setting" mechanism that DEC terminals use for their own settings. |

<a id="xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss"></a>

## ✅ Asking for the keyboard setting through the general settings report

Besides its own question for the extended keyboard setting, xterm also answers it through the general "report a setting" mechanism that DEC terminals use for their own settings. Programs that already use that mechanism can read the keyboard setting the same way.

**What you should see:** The extended keyboard setting (number 4) was set to level 2, then requested through the general settings report. The line "Terminal answered:" must read DECRQSS "&gt;4m" answered "&gt;4;2m" (flag 1), like the line "Correct answer:" above it. "answered nothing" means the terminal does not know this setting; "(no answer)" means it does not answer settings reports at all.

![Asking for the keyboard setting through the general settings report on xterm acting as a VT420 (test demo)](run.lisp.evidence/2026-11-18T170118Z-ec59/1/1/captures/xterm-modified-keys-modes-xtqmodkeys-answers-through-decrqss--demo.png)

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss/README.md)

<sub>`xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss` · status verified · tests `xterm-modified-keys/modes/xtqmodkeys-answers-through-decrqss#demo` ✅</sub>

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
| xterm-modified-keys | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-modified-keys (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-modified-keys | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-modified-keys (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |

### Probe

| | |
|---|---|
| run | `2026-11-18T170118Z-ec59` |
| backend | `tty` |
| nixpkgs | `d5cc6833999746cffdfe0598f7bc801a57b887a9` |
| catalog | `uncommitted` |
| device attributes (DA1) | `?64;1;2;6;9;15;16;17;18;21;22;28;29c` |
| secondary device attributes (DA2) | `>41;412;0c` |
| version (XTVERSION) | `XTerm(412)` |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level claimed on the wire | Level 4 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:answered` |
| cursor and tab-stop report (DECRQPSR) | `:answered` |
| xterm policy (OSC 60/61) | `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))` |
| screen checksum (DECRQCRA) | `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)` |
| level limit (--max-level) | `4` |

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- This run was limited to what a genuine DEC Level 4 terminal can answer (--max-level 4), whatever this terminal answers beyond that.

<sub>Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.</sub>
