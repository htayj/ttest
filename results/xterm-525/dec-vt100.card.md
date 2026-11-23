# How xterm acting as a colour VT525 did against DEC VT100 (strict; AVO optional)

xterm set to identify itself as a DEC VT525, the colour member of the VT520 family, in an 80×24 window. It stands in for a real VT525, which ttest cannot run. Screen checksum requests are disabled.

The newest results recorded outcomes for 1 behaviour: 1 pass.

<sub>ttest scorecard · terminal `xterm-525` 412 · standard `dec-vt100`</sub>

Scope: declared claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Arrow keys switch their reports](#dec-vt100-keyboard-decckm-selects-cursor-encoding) | The four arrow keys send cursor movements in normal mode and application reports in application mode. |

<a id="dec-vt100-keyboard-decckm-selects-cursor-encoding"></a>

## ✅ Arrow keys switch their reports

The four arrow keys send cursor movements in normal mode and application reports in application mode. The demo taps Up, Down, Right and Left in that order in each mode.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Arrow keys switch their reports on xterm acting as a colour VT525 (test demo)](pairs/2026-11-16T202102Z-63b8/run.lisp.evidence/2026-11-16T202102Z-63b8/1/1/captures/dec-vt100-keyboard-decckm-selects-cursor-encoding--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/keyboard/decckm-selects-cursor-encoding/README.md)

<sub>`dec-vt100/keyboard/decckm-selects-cursor-encoding` · status draft · tests `dec-vt100/keyboard/decckm-selects-cursor-encoding#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T202102Z-63b8`, primary cold run of a paired acquisition, recorded 2026-11-16T20:21:02Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 3296ce697e93d22e64946ff4db259ba7230eca18cda575c1b4d1bb218e5de7ef.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **headline set** counts only behaviours whose sources have been checked and verified; the **provisional set** also counts behaviours still being verified, so it is less certain. Neither set counts behaviours awaiting re-verification.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

### Headline set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt100 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt100 | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-11-16T202102Z-63b8`: primary cold run of a paired acquisition · level limit 5 · 1 behaviour
- device attributes (DA1): `?65;1;2;6;9;15;16;17;18;21;22;28;29c`
- secondary device attributes (DA2): `>65;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:refused`
- level limit (--max-level): `5`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal refuses DECRQCRA checksums by its own policy, so checks that needed the screen contents count as refused by policy.
- This run was limited to what a genuine DEC Level 5 terminal can answer (--max-level 5), whatever this terminal answers beyond that.

</details>
