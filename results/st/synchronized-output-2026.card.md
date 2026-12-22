# How st in an isolated X11 window did against Synchronized output (DEC private mode 2026)

st running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 3 behaviours: 3 unsupported.

<sub>Verification of the rules themselves: 3 draft.</sub>

<sub>ttest scorecard · terminal `st` 0.9.3 · standard `synchronized-output-2026`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 3 behaviours in [Synchronized output (DEC private mode 2026)](../../library/README.md#synchronized-output-2026).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| 🚫 unsupported | [Remembering the screen-update switch](#synchronized-output-2026-modes-sync-mode-is-stored) | Programs can briefly hold visible updates while drawing. |
| 🚫 unsupported | [Drawing commands still run while updates are held](#synchronized-output-2026-reports-sync-keeps-parser-running) | Holding the visible picture must not stop the terminal reading drawing instructions or answering questions. |
| 🚫 unsupported | [Hold keeps WAIT; explicit release shows DONE](#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | A program can finish drawing a replacement picture before showing it. |

<a id="synchronized-output-2026-modes-sync-mode-is-stored"></a>

## 🚫 Remembering the screen-update switch

Programs can briefly hold visible updates while drawing. This example turns that switch on and off, then displays the reported off state.

**What you should see:** The terminal answer should say the switch is reset (2), matching Correct answer. The scored check also asks while the switch is set.

![Remembering the screen-update switch on st in an isolated X11 window (test demo)](../media/88/88b244b26e1ec4c1f915cd37dec0b66b11cc57d11c7b95e4234502ee91643485.png)

**What went wrong**

- Test *stored*: The terminal answered the delivery check. Neither the probe nor the mode 2026 query received a mode report. The synchronized output specification defines this as unsupported.
- Test *demo*: The terminal answered the delivery check. Neither the probe nor the mode 2026 query received a mode report. The synchronized output specification defines this as unsupported.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/synchronized-output-2026/modes/sync-mode-is-stored/README.md)

<sub>`synchronized-output-2026/modes/sync-mode-is-stored` · status draft · tests `synchronized-output-2026/modes/sync-mode-is-stored#stored` 🚫, `synchronized-output-2026/modes/sync-mode-is-stored#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141454Z-7765`, single session with resets between cases, recorded 2026-12-19T14:14:54Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 066dc5687627b9afe2f7f78835376dc558c5e04394a377cabc617ba744f8ac22.
- Note from test `synchronized-output-2026/modes/sync-mode-is-stored#stored`: The terminal answered the delivery check. Neither the probe nor the mode 2026 query received a mode report. The synchronized output specification defines this as unsupported.
- Note from test `synchronized-output-2026/modes/sync-mode-is-stored#demo`: The terminal answered the delivery check. Neither the probe nor the mode 2026 query received a mode report. The synchronized output specification defines this as unsupported.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="synchronized-output-2026-reports-sync-keeps-parser-running"></a>

## 🚫 Drawing commands still run while updates are held

Holding the visible picture must not stop the terminal reading drawing instructions or answering questions. Three letters advance the cursor three places before updates are released.

**What you should see:** ABC appears on row 5 after release. Terminal answered should report row 5, column 13; that answer was collected before the hold was released.

![Drawing commands still run while updates are held on st in an isolated X11 window (test demo)](../media/dc/dc7b9696f0b13f5a99e1a6ca81ebaba41172966e4e65dd2c2b8ed4feee8c6416.png)

**What went wrong**

- Test *cpr-during-hold*: The terminal answered the delivery check. Neither the probe nor the mode 2026 query received a mode report. The synchronized output specification defines this as unsupported.
- Test *demo*: The terminal answered the delivery check. Neither the probe nor the mode 2026 query received a mode report. The synchronized output specification defines this as unsupported.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/synchronized-output-2026/reports/sync-keeps-parser-running/README.md)

<sub>`synchronized-output-2026/reports/sync-keeps-parser-running` · status draft · tests `synchronized-output-2026/reports/sync-keeps-parser-running#cpr-during-hold` 🚫, `synchronized-output-2026/reports/sync-keeps-parser-running#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141454Z-7765`, single session with resets between cases, recorded 2026-12-19T14:14:54Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 066dc5687627b9afe2f7f78835376dc558c5e04394a377cabc617ba744f8ac22.
- Note from test `synchronized-output-2026/reports/sync-keeps-parser-running#cpr-during-hold`: The terminal answered the delivery check. Neither the probe nor the mode 2026 query received a mode report. The synchronized output specification defines this as unsupported.
- Note from test `synchronized-output-2026/reports/sync-keeps-parser-running#demo`: The terminal answered the delivery check. Neither the probe nor the mode 2026 query received a mode report. The synchronized output specification defines this as unsupported.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="synchronized-output-2026-rendering-sync-holds-until-explicit-release"></a>

## 🚫 Hold keeps WAIT; explicit release shows DONE

A program can finish drawing a replacement picture before showing it. This demo replaces a red WAIT patch with green DONE while a short hold is active, then explicitly releases the hold.

**What you should see:** The before image and held animation should show red WAIT. After explicit release, green DONE should appear in the released animation. Read actual capture timestamps; early change is an observation, not a claim about a universal timeout.

![Hold keeps WAIT; explicit release shows DONE on st in an isolated X11 window (test held-frame)](../media/79/796b88b409d9c9213eae64fd4d8499b247fd21110b1b88bd01b1181997bf36cb.gif)

*No change seen during 0.2 seconds (target region).*

![Hold keeps WAIT; explicit release shows DONE on st in an isolated X11 window (test held-frame)](../media/b4/b4f1bce3134fcb3af5f37111e442411808df5e9bab904d93c63af302f0e1cad1.gif)

*No change seen during 0.2 seconds (target region).*

![Hold keeps WAIT; explicit release shows DONE on st in an isolated X11 window (test held-frame)](../media/0d/0d0ce4e07b840746b11badc8fff03acefee6e6849699d23957ec8bb419a0f9e8.png)

![Hold keeps WAIT; explicit release shows DONE on st in an isolated X11 window (test demo)](../media/85/8583aa566a6e8ac4d34b6add9148ab0bf706d7a95b475d3db61eff113283576e.gif)

*No change seen during 0.2 seconds (target region).*

![Hold keeps WAIT; explicit release shows DONE on st in an isolated X11 window (test demo)](../media/96/969e45c1c92019e3bc11e2a2d81b0a3b25f674eee79931458420fa3f728463b8.gif)

*No change seen during 0.2 seconds (target region).*

![Hold keeps WAIT; explicit release shows DONE on st in an isolated X11 window (test demo)](../media/0d/0d0ce4e07b840746b11badc8fff03acefee6e6849699d23957ec8bb419a0f9e8.png)

**What went wrong**

- Test *held-frame*: The terminal answered the delivery check. Neither the probe nor the mode 2026 query received a mode report. The synchronized output specification defines this as unsupported.
- Test *demo*: The terminal answered the delivery check. Neither the probe nor the mode 2026 query received a mode report. The synchronized output specification defines this as unsupported.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/synchronized-output-2026/rendering/sync-holds-until-explicit-release/README.md)

<sub>`synchronized-output-2026/rendering/sync-holds-until-explicit-release` · status draft · tests `synchronized-output-2026/rendering/sync-holds-until-explicit-release#held-frame` 🚫, `synchronized-output-2026/rendering/sync-holds-until-explicit-release#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141454Z-7765`, single session with resets between cases, recorded 2026-12-19T14:14:54Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 066dc5687627b9afe2f7f78835376dc558c5e04394a377cabc617ba744f8ac22.
- Note from test `synchronized-output-2026/rendering/sync-holds-until-explicit-release#held-frame`: The terminal answered the delivery check. Neither the probe nor the mode 2026 query received a mode report. The synchronized output specification defines this as unsupported.
- Note from test `synchronized-output-2026/rendering/sync-holds-until-explicit-release#demo`: The terminal answered the delivery check. Neither the probe nor the mode 2026 query received a mode report. The synchronized output specification defines this as unsupported.
- Picture check for snapshot before: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot held: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot released: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot before: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot held: visual-unconfirmed (capture has no reviewed regression comparison).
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
| synchronized-output-2026 | — (0/3, n<10) | 100% (3/3) | 3 | 0 | 0 | 0 | 3 | 0 | 0 | 0 |
| synchronized-output-2026 (own) | — (0/3, n<10) | 100% (3/3) | 3 | 0 | 0 | 0 | 3 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| synchronized-output-2026 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| synchronized-output-2026 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T141454Z-7765`: single session with resets between cases · no level limit · 3 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :text :attributes nil :rows 24 :dumps ("c573d73f0c30b96dba7a825b403265d7ffb2aeff68b365e47bd53aba10c8a8f7" "d6b1220615917165143db37782fc203ba60bc2c376d685b5f0be615f2bed0e02"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.

</details>
