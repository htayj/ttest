# How common-term in an isolated X11 window did against Synchronized output (DEC private mode 2026)

common-term, a Common Lisp terminal, running on a private display with its built-in Terminus bitmap font, its own colour palette and its CPU renderer. Screenshots are its own output. common-term declares no standard, so every result here is a cross-check. Asked for its primary device attributes (DA1) it answers CSI ? 1 ; 2 c, which reads as a VT100 with the Advanced Video Option; asked for its secondary device attributes (DA2) it answers CSI &gt; 1 ; 10 ; 0 c, whose first parameter xterm's table reads as a VT220-class terminal. The two replies disagree; both are shown and neither is treated as a claim. Colours are scored as common-term draws them. When asked for its colours it reports different values (it draws dark red as aa0000 but reports 800000, and draws its default text colour as aaaaaa but reports ffffff); the reported values are recorded separately as a finding. The protocol roster does not cover the full DEC or ECMA suites. The separate ECMA-48 cross-check covers cursor-position reports only. The same person owns and maintains ttest and common-term.

The newest results recorded outcomes for 3 behaviours: 1 pass, 2 fail.

<sub>Verification of the rules themselves: 3 draft.</sub>

<sub>ttest scorecard · terminal `common-term` 0-unstable-2026-11-24-8bfc651 · standard `synchronized-output-2026`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 3 behaviours in [Synchronized output (DEC private mode 2026)](../../library/README.md#synchronized-output-2026).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Remembering the screen-update switch](#synchronized-output-2026-modes-sync-mode-is-stored) | Programs can briefly hold visible updates while drawing. |
| ❌ fail | [Drawing commands still run while updates are held](#synchronized-output-2026-reports-sync-keeps-parser-running) | Holding the visible picture must not stop the terminal reading drawing instructions or answering questions. |
| ✅ pass (animation not verified) | [Hold keeps WAIT; explicit release shows DONE](#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | A program can finish drawing a replacement picture before showing it. |

<a id="synchronized-output-2026-modes-sync-mode-is-stored"></a>

## ❌ Remembering the screen-update switch

Programs can briefly hold visible updates while drawing. This example turns that switch on and off, then displays the reported off state.

**What you should see:** The terminal answer should say the switch is reset (2), matching Correct answer. The scored check also asks while the switch is set.

![Remembering the screen-update switch on common-term in an isolated X11 window (test demo)](pairs/2026-11-25T033100Z-0546/run.lisp.evidence/2026-11-25T033100Z-0546/1/2/captures/synchronized-output-2026-modes-sync-mode-is-stored--demo.png)

**What went wrong**

- Test *stored*: expected the terminal to report mode `?2026` as set; it said the mode is reset
- Test *demo*: expected the terminal to report mode `?2026` as set; it said the mode is reset

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/synchronized-output-2026/modes/sync-mode-is-stored/README.md)

<sub>`synchronized-output-2026/modes/sync-mode-is-stored` · status draft · tests `synchronized-output-2026/modes/sync-mode-is-stored#stored` ❌, `synchronized-output-2026/modes/sync-mode-is-stored#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T033100Z-0546`, primary cold run of a paired acquisition, recorded 2026-11-25T03:31:00Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Exact check for test `synchronized-output-2026/modes/sync-mode-is-stored#stored`: expected `(:MODE (:DEC 2026) :SET)`; observed `(:MODE (:DEC 2026) :RESET 2)`
- Exact check for test `synchronized-output-2026/modes/sync-mode-is-stored#demo`: expected `(:MODE (:DEC 2026) :SET)`; observed `(:MODE (:DEC 2026) :RESET 2)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="synchronized-output-2026-reports-sync-keeps-parser-running"></a>

## ❌ Drawing commands still run while updates are held

Holding the visible picture must not stop the terminal reading drawing instructions or answering questions. Three letters advance the cursor three places before updates are released.

**What you should see:** ABC appears on row 5 after release. Terminal answered should report row 5, column 13; that answer was collected before the hold was released.

![Drawing commands still run while updates are held on common-term in an isolated X11 window (test demo)](pairs/2026-11-25T033100Z-0546/run.lisp.evidence/2026-11-25T033100Z-0546/1/4/captures/synchronized-output-2026-reports-sync-keeps-parser-running--demo.png)

**What went wrong**

- Test *cpr-during-hold*: expected the terminal to report mode `?2026` as set; it said the mode is reset
- Test *demo*: expected the terminal to report mode `?2026` as set; it said the mode is reset

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/synchronized-output-2026/reports/sync-keeps-parser-running/README.md)

<sub>`synchronized-output-2026/reports/sync-keeps-parser-running` · status draft · tests `synchronized-output-2026/reports/sync-keeps-parser-running#cpr-during-hold` ❌, `synchronized-output-2026/reports/sync-keeps-parser-running#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T033100Z-0546`, primary cold run of a paired acquisition, recorded 2026-11-25T03:31:00Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Exact check for test `synchronized-output-2026/reports/sync-keeps-parser-running#cpr-during-hold`: expected `(:MODE (:DEC 2026) :SET)`; observed `(:MODE (:DEC 2026) :RESET 2)`
- Exact check for test `synchronized-output-2026/reports/sync-keeps-parser-running#demo`: expected `(:MODE (:DEC 2026) :SET)`; observed `(:MODE (:DEC 2026) :RESET 2)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="synchronized-output-2026-rendering-sync-holds-until-explicit-release"></a>

## ✅ (animation not verified) Hold keeps WAIT; explicit release shows DONE

A program can finish drawing a replacement picture before showing it. This demo replaces a red WAIT patch with green DONE while a short hold is active, then explicitly releases the hold.

**What you should see:** The before image and held animation should show red WAIT. After explicit release, green DONE should appear in the released animation. Read actual capture timestamps; early change is an observation, not a claim about a universal timeout.

![Hold keeps WAIT; explicit release shows DONE on common-term in an isolated X11 window (test held-frame)](pairs/2026-11-25T033100Z-0546/run.lisp.evidence/2026-11-25T033100Z-0546/1/5/captures/synchronized-output-2026-rendering-sync-holds-until-explicit-release--held-frame-held.gif)

*No change seen during 0.1 seconds (target region).*

![Hold keeps WAIT; explicit release shows DONE on common-term in an isolated X11 window (test held-frame)](pairs/2026-11-25T033100Z-0546/run.lisp.evidence/2026-11-25T033100Z-0546/1/5/captures/synchronized-output-2026-rendering-sync-holds-until-explicit-release--held-frame-released.gif)

*No change seen during 0.1 seconds (target region).*

![Hold keeps WAIT; explicit release shows DONE on common-term in an isolated X11 window (test held-frame)](pairs/2026-11-25T033100Z-0546/run.lisp.evidence/2026-11-25T033100Z-0546/1/5/captures/synchronized-output-2026-rendering-sync-holds-until-explicit-release--held-frame-before.png)

![Hold keeps WAIT; explicit release shows DONE on common-term in an isolated X11 window (test demo)](pairs/2026-11-25T033100Z-0546/run.lisp.evidence/2026-11-25T033100Z-0546/1/6/captures/synchronized-output-2026-rendering-sync-holds-until-explicit-release--demo-held.gif)

*No change seen during 0.1 seconds (target region).*

![Hold keeps WAIT; explicit release shows DONE on common-term in an isolated X11 window (test demo)](pairs/2026-11-25T033100Z-0546/run.lisp.evidence/2026-11-25T033100Z-0546/1/6/captures/synchronized-output-2026-rendering-sync-holds-until-explicit-release--demo-released.gif)

*No change seen during 0.1 seconds (target region).*

![Hold keeps WAIT; explicit release shows DONE on common-term in an isolated X11 window (test demo)](pairs/2026-11-25T033100Z-0546/run.lisp.evidence/2026-11-25T033100Z-0546/1/6/captures/synchronized-output-2026-rendering-sync-holds-until-explicit-release--demo-before.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/synchronized-output-2026/rendering/sync-holds-until-explicit-release/README.md)

<sub>`synchronized-output-2026/rendering/sync-holds-until-explicit-release` · status draft · tests `synchronized-output-2026/rendering/sync-holds-until-explicit-release#held-frame` ✅, `synchronized-output-2026/rendering/sync-holds-until-explicit-release#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T033100Z-0546`, primary cold run of a paired acquisition, recorded 2026-11-25T03:31:00Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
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

The first row scores the behaviours measured in this cross-check. The (own) rows retain the counts but show no score or coverage percentage because the terminal declares no claim here.

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| synchronized-output-2026 | — (1/3, n<10) | 100% (3/3) | 3 | 1 | 2 | 0 | 0 | 0 | 0 | 0 |
| synchronized-output-2026 (own) | — | — | 3 | 1 | 2 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| synchronized-output-2026 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| synchronized-output-2026 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-11-25T033100Z-0546`: primary cold run of a paired acquisition · no level limit · 3 behaviours
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `nerimux lispterm/nerimux-0.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level inferred from DA1 (not a declared claim): Level 1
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

### Known-gap ratchet

The ratchet compares recorded outcomes, not just terminal defects. An unobservable case can differ from its expected outcome because a prerequisite failed; a missing case was not in this selection. Neither is a measured change in terminal behaviour.

No mismatches.

Prerequisite-blocked: 0. These cases did not execute; they are neither passes nor measured terminal failures.
