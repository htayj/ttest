# How WezTerm in an isolated X11 window did against Synchronized output (DEC private mode 2026)

WezTerm running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 3 behaviours: 1 pass, 2 unobservable. Of the unobservable ones: 2 cannot be checked here.

<sub>Verification of the rules themselves: 3 draft.</sub>

<sub>ttest scorecard · terminal `wezterm` 0-unstable-2026-11-08 · standard `synchronized-output-2026`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 3 behaviours in [Synchronized output (DEC private mode 2026)](../../library/README.md#synchronized-output-2026).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| – cannot be checked here | [Remembering the screen-update switch](#synchronized-output-2026-modes-sync-mode-is-stored) | Programs can briefly hold visible updates while drawing.<br>*WezTerm returned the mode report only after the screen update hold ended. The reply cannot establish the mode during the hold. This WezTerm version defers the mode query and delivery check during the hold. A reply after release cannot establish what happened while updates were held.* |
| – cannot be checked here | [Drawing commands still run while updates are held](#synchronized-output-2026-reports-sync-keeps-parser-running) | Holding the visible picture must not stop the terminal reading drawing instructions or answering questions.<br>*WezTerm returned the mode report only after the screen update hold ended. The reply cannot establish the mode during the hold. This WezTerm version defers the mode query and delivery check during the hold. A reply after release cannot establish what happened while updates were held.* |
| ✅ pass (animation not verified) | [Hold keeps WAIT; explicit release shows DONE](#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | A program can finish drawing a replacement picture before showing it. |

<a id="synchronized-output-2026-modes-sync-mode-is-stored"></a>

## – Remembering the screen-update switch

Programs can briefly hold visible updates while drawing. This example turns that switch on and off, then displays the reported off state.

**What you should see:** The terminal answer should say the switch is reset (2), matching Correct answer. The scored check also asks while the switch is set.

![Remembering the screen-update switch on WezTerm in an isolated X11 window (test demo)](../media/b7/b7db1392c7c96a5f45c6535dc73b3fc38fd94bc031af65065e2eb8d90e57f39f.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *stored*: WezTerm returned the mode report only after the screen update hold ended. The reply cannot establish the mode during the hold.
- Test *demo*: This WezTerm version defers the mode query and delivery check during the hold. A reply after release cannot establish what happened while updates were held.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/synchronized-output-2026/modes/sync-mode-is-stored/README.md)

<sub>`synchronized-output-2026/modes/sync-mode-is-stored` · status draft · tests `synchronized-output-2026/modes/sync-mode-is-stored#stored` –, `synchronized-output-2026/modes/sync-mode-is-stored#demo` –</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T081608Z-26f3`, primary cold run of a paired acquisition, recorded 2026-11-28T08:16:08Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `8226774b5ce5c4f6a361d6e71099f1aea887d812`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment ee2217ba94f3f94bbad2c34e7bbe7ce853cd8d2d109a93884f896db10b916a58.
- Note from test `synchronized-output-2026/modes/sync-mode-is-stored#stored`: DECRQM not answered
- Note from test `synchronized-output-2026/modes/sync-mode-is-stored#demo`: DECRQM not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="synchronized-output-2026-reports-sync-keeps-parser-running"></a>

## – Drawing commands still run while updates are held

Holding the visible picture must not stop the terminal reading drawing instructions or answering questions. Three letters advance the cursor three places before updates are released.

**What you should see:** ABC appears on row 5 after release. Terminal answered should report row 5, column 13; that answer was collected before the hold was released.

![Drawing commands still run while updates are held on WezTerm in an isolated X11 window (test demo)](../media/7a/7aede690a729b570bf951553cfc195f3d527312211d993c96d34dccecdb4920e.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *cpr-during-hold*: WezTerm returned the mode report only after the screen update hold ended. The reply cannot establish the mode during the hold.
- Test *demo*: This WezTerm version defers the mode query and delivery check during the hold. A reply after release cannot establish what happened while updates were held.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/synchronized-output-2026/reports/sync-keeps-parser-running/README.md)

<sub>`synchronized-output-2026/reports/sync-keeps-parser-running` · status draft · tests `synchronized-output-2026/reports/sync-keeps-parser-running#cpr-during-hold` –, `synchronized-output-2026/reports/sync-keeps-parser-running#demo` –</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T081608Z-26f3`, primary cold run of a paired acquisition, recorded 2026-11-28T08:16:08Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `8226774b5ce5c4f6a361d6e71099f1aea887d812`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment ee2217ba94f3f94bbad2c34e7bbe7ce853cd8d2d109a93884f896db10b916a58.
- Note from test `synchronized-output-2026/reports/sync-keeps-parser-running#cpr-during-hold`: DECRQM not answered
- Note from test `synchronized-output-2026/reports/sync-keeps-parser-running#demo`: DECRQM not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="synchronized-output-2026-rendering-sync-holds-until-explicit-release"></a>

## ✅ (animation not verified) Hold keeps WAIT; explicit release shows DONE

A program can finish drawing a replacement picture before showing it. This demo replaces a red WAIT patch with green DONE while a short hold is active, then explicitly releases the hold.

**What you should see:** The before image and held animation should show red WAIT. After explicit release, green DONE should appear in the released animation. Read actual capture timestamps; early change is an observation, not a claim about a universal timeout.

![Hold keeps WAIT; explicit release shows DONE on WezTerm in an isolated X11 window (test held-frame)](../media/9c/9cd020dcd7826e1c7c3efe1403d66a59b42b52d3e9c78e3bce6a16cd93517636.gif)

*No change seen during 0.2 seconds (target region).*

![Hold keeps WAIT; explicit release shows DONE on WezTerm in an isolated X11 window (test held-frame)](../media/32/3225e8e503ce30a6086c64aa98abc9c19add536ebc241f9f0a07d9e3e7be36a9.gif)

*No change seen during 0.2 seconds (target region).*

![Hold keeps WAIT; explicit release shows DONE on WezTerm in an isolated X11 window (test held-frame)](../media/2c/2c3947ea4fa55ca9dc4baa90bf06f6d7af72e432f055ca261f01db6960865248.png)

![Hold keeps WAIT; explicit release shows DONE on WezTerm in an isolated X11 window (test demo)](../media/9c/9cd020dcd7826e1c7c3efe1403d66a59b42b52d3e9c78e3bce6a16cd93517636.gif)

*No change seen during 0.2 seconds (target region).*

![Hold keeps WAIT; explicit release shows DONE on WezTerm in an isolated X11 window (test demo)](../media/32/3225e8e503ce30a6086c64aa98abc9c19add536ebc241f9f0a07d9e3e7be36a9.gif)

*No change seen during 0.2 seconds (target region).*

![Hold keeps WAIT; explicit release shows DONE on WezTerm in an isolated X11 window (test demo)](../media/2c/2c3947ea4fa55ca9dc4baa90bf06f6d7af72e432f055ca261f01db6960865248.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/synchronized-output-2026/rendering/sync-holds-until-explicit-release/README.md)

<sub>`synchronized-output-2026/rendering/sync-holds-until-explicit-release` · status draft · tests `synchronized-output-2026/rendering/sync-holds-until-explicit-release#held-frame` ✅, `synchronized-output-2026/rendering/sync-holds-until-explicit-release#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T114500Z-b8e7`, single session with resets between cases, recorded 2026-12-19T11:45:00Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 540cfc3aa86d9bbced4e5c4520202153d9a79aa0f4ceabb01e51e832637677ea.
- Note from test `synchronized-output-2026/rendering/sync-holds-until-explicit-release#held-frame`: Sampled before parser acknowledgement. Frame timing is unconfirmed.
- Note from test `synchronized-output-2026/rendering/sync-holds-until-explicit-release#demo`: Sampled before parser acknowledgement. Frame timing is unconfirmed.
- Picture check for snapshot before: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot held: visual-unconfirmed (Sampled before parser acknowledgement. Frame timing is unconfirmed.).
- Picture check for snapshot released: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot before: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot held: visual-unconfirmed (Sampled before parser acknowledgement. Frame timing is unconfirmed.).
- Picture check for snapshot released: visual-unconfirmed (capture has no reviewed regression comparison).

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
| synchronized-output-2026 | — (1/1, n<10) | 33.3% (1/3) | 3 | 1 | 0 | 0 | 0 | 2 | 0 | 0 |
| synchronized-output-2026 (own) | — (1/1, n<10) | 33.3% (1/3) | 3 | 1 | 0 | 0 | 0 | 2 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| synchronized-output-2026 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| synchronized-output-2026 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T114500Z-b8e7`: single session with resets between cases · no level limit · 1 behaviour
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
