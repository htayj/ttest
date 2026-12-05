# How xterm with a VT220 programmable keyboard did against In-band window resize notifications (DEC 2048)

xterm identifying as a VT220 with its VT220 keyboard compatibility selected. Programs can load text into a shifted function key, then read that text when the key is pressed. This is a modern stand-in, not DEC firmware.

The newest results recorded outcomes for 5 behaviours: 2 fail, 3 unobservable. Of the unobservable ones: 3 not checked yet.

<sub>Verification of the rules themselves: 5 draft.</sub>

<sub>ttest scorecard · terminal `xterm-220-udk` 412 · standard `in-band-resize-2048`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 5 behaviours in [In-band window resize notifications (DEC 2048)](../../library/README.md#in-band-resize-2048).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❔ not checked yet | [Remembering the resize-report switch](#in-band-resize-2048-modes-resize-mode-is-stored) | Programs can ask for automatic messages whenever the window size changes.<br>*The terminal could not report the setting this test checks.* |
| ❌ fail | [Turning size messages on sends the current size](#in-band-resize-2048-reports-resize-enable-notifies) | A program should learn the current window size as soon as it requests automatic size messages. |
| ❌ fail | [Turning size messages on again sends another message](#in-band-resize-2048-reports-resize-reenable-notifies) | Asking again for size messages should send the current size again, even though the switch is already on. |
| ❔ not checked yet | [Resizing the window sends its completed new size](#in-band-resize-2048-reports-resize-completion-notifies) | When a window is resized from outside, the program should receive its new usable size after the terminal has applied the change.<br>*The terminal could not report the setting this test checks.* |
| ❔ not checked yet | [Turning size messages off stops automatic updates](#in-band-resize-2048-reports-resize-reset-suppresses) | Turning automatic messages off should stop size-change messages, not stop the terminal answering questions.<br>*The terminal could not report the setting this test checks.* |

<a id="in-band-resize-2048-modes-resize-mode-is-stored"></a>

## ❔ Remembering the resize-report switch

Programs can ask for automatic messages whenever the window size changes. This example turns that switch on and off and displays the reported off state.

**What you should see:** Terminal answered should say reset (2), matching Correct answer. The initial size message is collected separately before the switch is queried.

![Remembering the resize-report switch on xterm with a VT220 programmable keyboard (test demo)](pairs/2026-11-18T130848Z-f79a/run.lisp.evidence/2026-11-18T130848Z-f79a/1/1/captures/in-band-resize-2048-modes-resize-mode-is-stored--demo.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: the terminal could not report the setting this test checks

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/in-band-resize-2048/modes/resize-mode-is-stored/README.md)

<sub>`in-band-resize-2048/modes/resize-mode-is-stored` · status draft · tests `in-band-resize-2048/modes/resize-mode-is-stored#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T130848Z-f79a`, primary cold run of a paired acquisition, recorded 2026-11-18T13:08:48Z, level limit 2.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment a4c62a4823451fc1cd2045c52ccea837865a6c99fb9adafc2fe28e9f3346fc5e.
- Note from test `in-band-resize-2048/modes/resize-mode-is-stored#demo`: no route: needs one of :decrqm
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="in-band-resize-2048-reports-resize-enable-notifies"></a>

## ❌ Turning size messages on sends the current size

A program should learn the current window size as soon as it requests automatic size messages. This demo enables messages in a 24-row, 80-column window.

**What you should see:** The fixed Gesture label names the action. Expected escaped bytes describes the size message; H and W mean independently measured text height and width in pixels, not the window padding. Observed escaped bytes should show the actual message, with escape written visibly.

![Turning size messages on sends the current size on xterm with a VT220 programmable keyboard (test demo)](pairs/2026-11-18T130938Z-f9e0/run.lisp.evidence/2026-11-18T130938Z-f9e0/1/1/captures/in-band-resize-2048-reports-resize-enable-notifies--demo.png)

**What went wrong**

- Test *demo*: expected the terminal to send a size report of 24 rows by 80 columns with the window's pixel size; it sent nothing

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/in-band-resize-2048/reports/resize-enable-notifies/README.md)

<sub>`in-band-resize-2048/reports/resize-enable-notifies` · status draft · tests `in-band-resize-2048/reports/resize-enable-notifies#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T130938Z-f9e0`, primary cold run of a paired acquisition, recorded 2026-11-18T13:09:38Z, level limit 2.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment a4c62a4823451fc1cd2045c52ccea837865a6c99fb9adafc2fe28e9f3346fc5e.
- Exact check for test `in-band-resize-2048/reports/resize-enable-notifies#demo`: expected `(:INPUT (:RESIZE-REPORT 24 80 :PIXELS :MEASURED))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="in-band-resize-2048-reports-resize-reenable-notifies"></a>

## ❌ Turning size messages on again sends another message

Asking again for size messages should send the current size again, even though the switch is already on. This demo enables the switch, requests it again, and displays the second request's captured input. An absent first message is checked by a separate rule.

**What you should see:** The fixed Gesture label names the action. Expected escaped bytes describes the size message; H and W mean independently measured text height and width in pixels, not the window padding. Observed escaped bytes should show the actual message, with escape written visibly.

![Turning size messages on again sends another message on xterm with a VT220 programmable keyboard (test demo)](pairs/2026-11-18T131029Z-c774/run.lisp.evidence/2026-11-18T131029Z-c774/1/1/captures/in-band-resize-2048-reports-resize-reenable-notifies--demo.png)

**What went wrong**

- Test *demo*: expected the terminal to send a size report of 24 rows by 80 columns with the window's pixel size; it sent nothing

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/in-band-resize-2048/reports/resize-reenable-notifies/README.md)

<sub>`in-band-resize-2048/reports/resize-reenable-notifies` · status draft · tests `in-band-resize-2048/reports/resize-reenable-notifies#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T131029Z-c774`, primary cold run of a paired acquisition, recorded 2026-11-18T13:10:29Z, level limit 2.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment a4c62a4823451fc1cd2045c52ccea837865a6c99fb9adafc2fe28e9f3346fc5e.
- Exact check for test `in-band-resize-2048/reports/resize-reenable-notifies#demo`: expected `(:INPUT (:RESIZE-REPORT 24 80 :PIXELS :MEASURED))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="in-band-resize-2048-reports-resize-completion-notifies"></a>

## ❔ Resizing the window sends its completed new size

When a window is resized from outside, the program should receive its new usable size after the terminal has applied the change. This demo changes the actual window from 24 by 80 to 30 by 100, records that size, and takes a resized picture. A second picture shows the original window size restored, with the captured message still visible.

**What you should see:** The fixed Gesture label names the action. Expected escaped bytes describes the size message; H and W mean independently measured text height and width in pixels, not the window padding. Observed escaped bytes should show the actual message, with escape written visibly.

![Resizing the window sends its completed new size on xterm with a VT220 programmable keyboard (test demo)](pairs/2026-11-18T131120Z-85a6/run.lisp.evidence/2026-11-18T131120Z-85a6/1/1/captures/in-band-resize-2048-reports-resize-completion-notifies--demo-resized.png)

![Resizing the window sends its completed new size on xterm with a VT220 programmable keyboard (test demo)](pairs/2026-11-18T131120Z-85a6/run.lisp.evidence/2026-11-18T131120Z-85a6/1/1/captures/in-band-resize-2048-reports-resize-completion-notifies--demo-restored.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: the terminal could not report the setting this test checks

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/in-band-resize-2048/reports/resize-completion-notifies/README.md)

<sub>`in-band-resize-2048/reports/resize-completion-notifies` · status draft · tests `in-band-resize-2048/reports/resize-completion-notifies#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T131120Z-85a6`, primary cold run of a paired acquisition, recorded 2026-11-18T13:11:20Z, level limit 2.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment a4c62a4823451fc1cd2045c52ccea837865a6c99fb9adafc2fe28e9f3346fc5e.
- Note from test `in-band-resize-2048/reports/resize-completion-notifies#demo`: no route: needs one of :decrqm
- Picture check for snapshot resized: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot restored: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="in-band-resize-2048-reports-resize-reset-suppresses"></a>

## ❔ Turning size messages off stops automatic updates

Turning automatic messages off should stop size-change messages, not stop the terminal answering questions. This demo resizes the actual window with messages off, listens briefly for silence, then separately checks cursor reporting. The resized picture shows the larger window; the restored picture shows the original size again. Both retain the empty-input observation and the separate cursor answer.

**What you should see:** Expected escaped bytes says empty; Observed escaped bytes should show an empty capture, not a size message. The separately labelled channel-health answer should report row 12, column 7.

![Turning size messages off stops automatic updates on xterm with a VT220 programmable keyboard (test demo)](pairs/2026-11-18T131213Z-58bb/run.lisp.evidence/2026-11-18T131213Z-58bb/1/1/captures/in-band-resize-2048-reports-resize-reset-suppresses--demo-resized.png)

![Turning size messages off stops automatic updates on xterm with a VT220 programmable keyboard (test demo)](pairs/2026-11-18T131213Z-58bb/run.lisp.evidence/2026-11-18T131213Z-58bb/1/1/captures/in-band-resize-2048-reports-resize-reset-suppresses--demo-restored.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: the terminal could not report the setting this test checks

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/in-band-resize-2048/reports/resize-reset-suppresses/README.md)

<sub>`in-band-resize-2048/reports/resize-reset-suppresses` · status draft · tests `in-band-resize-2048/reports/resize-reset-suppresses#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T131213Z-58bb`, primary cold run of a paired acquisition, recorded 2026-11-18T13:12:13Z, level limit 2.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment a4c62a4823451fc1cd2045c52ccea837865a6c99fb9adafc2fe28e9f3346fc5e.
- Note from test `in-band-resize-2048/reports/resize-reset-suppresses#demo`: no route: needs one of :decrqm
- Picture check for snapshot resized: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot restored: visual-unconfirmed (capture has no reviewed regression comparison).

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
| in-band-resize-2048 | — (0/2, n<10) | 40% (2/5) | 5 | 0 | 2 | 0 | 0 | 3 | 0 | 0 |
| in-band-resize-2048 (own) | — (0/2, n<10) | 40% (2/5) | 5 | 0 | 2 | 0 | 0 | 3 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| in-band-resize-2048 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| in-band-resize-2048 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-11-18T131213Z-58bb`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;8;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-18T131120Z-85a6`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;8;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-18T131029Z-c774`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;8;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-18T130938Z-f9e0`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;8;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.
- Run `2026-11-18T130848Z-f79a`: primary cold run of a paired acquisition · level limit 2 · 1 behaviour
- device attributes (DA1): `?62;1;2;6;8;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- level limit (--max-level): `2`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 2, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 2, which has no such report, so setting checks used other routes or were not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- This run was limited to what a genuine DEC Level 2 terminal can answer (--max-level 2), whatever this terminal answers beyond that.

</details>
