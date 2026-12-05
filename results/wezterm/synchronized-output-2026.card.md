# How WezTerm in an isolated X11 window did against Synchronized output (DEC private mode 2026)

WezTerm running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 2 behaviours: 2 unobservable. Of the unobservable ones: 2 not checked yet.

<sub>Verification of the rules themselves: 2 draft.</sub>

<sub>ttest scorecard · terminal `wezterm` 0-unstable-2026-11-08 · standard `synchronized-output-2026`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 2 of the 3 behaviours in [Synchronized output (DEC private mode 2026)](../../library/README.md#synchronized-output-2026). The other one has not been run on WezTerm in an isolated X11 window for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❔ not checked yet | [Remembering the screen-update switch](#synchronized-output-2026-modes-sync-mode-is-stored) | Programs can briefly hold visible updates while drawing.<br>*The terminal did not answer a question the test needed to check this. This WezTerm version defers the mode query and delivery check during the hold. A reply after release cannot establish what happened while updates were held.* |
| ❔ not checked yet | [Drawing commands still run while updates are held](#synchronized-output-2026-reports-sync-keeps-parser-running) | Holding the visible picture must not stop the terminal reading drawing instructions or answering questions.<br>*The terminal did not answer a question the test needed to check this. This WezTerm version defers the mode query and delivery check during the hold. A reply after release cannot establish what happened while updates were held.* |

<a id="synchronized-output-2026-modes-sync-mode-is-stored"></a>

## ❔ Remembering the screen-update switch

Programs can briefly hold visible updates while drawing. This example turns that switch on and off, then displays the reported off state.

**What you should see:** The terminal answer should say the switch is reset (2), matching Correct answer. The scored check also asks while the switch is set.

![Remembering the screen-update switch on WezTerm in an isolated X11 window (test demo)](pairs/2026-11-28T081608Z-26f3/run.lisp.evidence/2026-11-28T081608Z-26f3/1/2/captures/synchronized-output-2026-modes-sync-mode-is-stored--demo.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *stored*: the terminal did not answer a question the test needed to check this
- Test *demo*: This WezTerm version defers the mode query and delivery check during the hold. A reply after release cannot establish what happened while updates were held.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/synchronized-output-2026/modes/sync-mode-is-stored/README.md)

<sub>`synchronized-output-2026/modes/sync-mode-is-stored` · status draft · tests `synchronized-output-2026/modes/sync-mode-is-stored#stored` ❔, `synchronized-output-2026/modes/sync-mode-is-stored#demo` –</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T081608Z-26f3`, primary cold run of a paired acquisition, recorded 2026-11-28T08:16:08Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `8226774b5ce5c4f6a361d6e71099f1aea887d812`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment ee2217ba94f3f94bbad2c34e7bbe7ce853cd8d2d109a93884f896db10b916a58.
- Note from test `synchronized-output-2026/modes/sync-mode-is-stored#stored`: DECRQM not answered
- Note from test `synchronized-output-2026/modes/sync-mode-is-stored#demo`: DECRQM not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="synchronized-output-2026-reports-sync-keeps-parser-running"></a>

## ❔ Drawing commands still run while updates are held

Holding the visible picture must not stop the terminal reading drawing instructions or answering questions. Three letters advance the cursor three places before updates are released.

**What you should see:** ABC appears on row 5 after release. Terminal answered should report row 5, column 13; that answer was collected before the hold was released.

![Drawing commands still run while updates are held on WezTerm in an isolated X11 window (test demo)](pairs/2026-11-28T081608Z-26f3/run.lisp.evidence/2026-11-28T081608Z-26f3/1/4/captures/synchronized-output-2026-reports-sync-keeps-parser-running--demo.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *cpr-during-hold*: the terminal did not answer a question the test needed to check this
- Test *demo*: This WezTerm version defers the mode query and delivery check during the hold. A reply after release cannot establish what happened while updates were held.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/synchronized-output-2026/reports/sync-keeps-parser-running/README.md)

<sub>`synchronized-output-2026/reports/sync-keeps-parser-running` · status draft · tests `synchronized-output-2026/reports/sync-keeps-parser-running#cpr-during-hold` ❔, `synchronized-output-2026/reports/sync-keeps-parser-running#demo` –</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T081608Z-26f3`, primary cold run of a paired acquisition, recorded 2026-11-28T08:16:08Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `8226774b5ce5c4f6a361d6e71099f1aea887d812`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment ee2217ba94f3f94bbad2c34e7bbe7ce853cd8d2d109a93884f896db10b916a58.
- Note from test `synchronized-output-2026/reports/sync-keeps-parser-running#cpr-during-hold`: DECRQM not answered
- Note from test `synchronized-output-2026/reports/sync-keeps-parser-running#demo`: DECRQM not answered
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
| synchronized-output-2026 | — | 0% (0/2) | 2 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| synchronized-output-2026 (own) | — | 0% (0/2) | 2 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| synchronized-output-2026 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| synchronized-output-2026 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-11-28T081608Z-26f3`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.

</details>
