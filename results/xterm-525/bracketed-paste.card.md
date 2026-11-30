# How xterm acting as a colour VT525 did against Bracketed paste (DECSET 2004) and xterm readline paste modes

xterm set to identify itself as a DEC VT525, the colour member of the VT520 family, in an 80×24 window. It stands in for a real VT525, which ttest cannot run. Screen checksum requests are disabled.

The newest results recorded outcomes for 1 behaviour: 1 pass.

<sub>Verification of the rules themselves: 1 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `xterm-525` 412 · standard `bracketed-paste`</sub>

Scope: declared claim.

This card covers 1 of the 3 behaviours in [Bracketed paste (DECSET 2004) and xterm readline paste modes](../../library/README.md#bracketed-paste). The other 2 have not been run on xterm acting as a colour VT525 for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Asking to have pasted text marked as pasted](#bracketed-paste-modes-bracketed-paste-mode-is-stored) | Shells and editors can ask the terminal to mark text that is pasted, as opposed to typed, with an invisible code before and after it. |

<a id="bracketed-paste-modes-bracketed-paste-mode-is-stored"></a>

## ✅ Asking to have pasted text marked as pasted

Shells and editors can ask the terminal to mark text that is pasted, as opposed to typed, with an invisible code before and after it. The program can then insert pasted text as it is, instead of running each pasted line as a command or re-indenting it. Programs switch this on when they start and off when they exit.

**What you should see:** Marking of pasted text (setting 2004) was switched on, then the terminal was asked whether it is on. The line "Terminal answered:" must read "DECRQM says ?2004 is set (1)", like the line "Correct answer:" above it. "reset (2)" means the switch was ignored, "not recognised (0)" that the terminal has no such setting, and "(no answer)" that it cannot report settings at all.

![Asking to have pasted text marked as pasted on xterm acting as a colour VT525 (test demo)](pairs/2026-11-18T190558Z-f2ed/run.lisp.evidence/2026-11-18T190558Z-f2ed/1/1/captures/bracketed-paste-modes-bracketed-paste-mode-is-stored--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/bracketed-paste/modes/bracketed-paste-mode-is-stored/README.md)

<sub>`bracketed-paste/modes/bracketed-paste-mode-is-stored` · status Awaiting re-verification (recorded: verified) · tests `bracketed-paste/modes/bracketed-paste-mode-is-stored#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T190558Z-f2ed`, primary cold run of a paired acquisition, recorded 2026-11-18T19:05:58Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 1471036fa528d63589c9092439ba951cb75bd139a145d2db3d7bdaa1cfd2beac.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **measured set** counts every behaviour whose rule can be scored: verified rules, rules still being verified, rules awaiting re-verification and drafts. A measurement records what the terminal did, not how recently the rule was checked. Results for a rule that is disputed or unsettled are shown but never scored. The **verified-only set** counts only the behaviours whose rule is verified today.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| bracketed-paste | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| bracketed-paste (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| bracketed-paste | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| bracketed-paste (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-11-18T190558Z-f2ed`: primary cold run of a paired acquisition · level limit 5 · 1 behaviour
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
