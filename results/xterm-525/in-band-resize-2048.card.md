# How xterm acting as a colour VT525 did against In-band window resize notifications (DEC 2048)

xterm set to identify itself as a DEC VT525, the colour member of the VT520 family, in an 80×24 window. It stands in for a real VT525, which ttest cannot run. Screen checksum requests are disabled.

The newest results recorded outcomes for 5 behaviours: 5 fail.

<sub>Verification of the rules themselves: 5 draft.</sub>

<sub>ttest scorecard · terminal `xterm-525` 412 · standard `in-band-resize-2048`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 5 behaviours in [In-band window resize notifications (DEC 2048)](../../library/README.md#in-band-resize-2048).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Remembering the resize-report switch](#in-band-resize-2048-modes-resize-mode-is-stored) | Programs can ask for automatic messages whenever the window size changes. |
| ❌ fail | [Turning size messages on sends the current size](#in-band-resize-2048-reports-resize-enable-notifies) | A program should learn the current window size as soon as it requests automatic size messages. |
| ❌ fail | [Turning size messages on again sends another message](#in-band-resize-2048-reports-resize-reenable-notifies) | Asking again for size messages should send the current size again, even though the switch is already on. |
| ❌ fail | [Resizing the window sends its completed new size](#in-band-resize-2048-reports-resize-completion-notifies) | When a window is resized from outside, the program should receive its new usable size after the terminal has applied the change. |
| ❌ fail | [Turning size messages off stops automatic updates](#in-band-resize-2048-reports-resize-reset-suppresses) | Turning automatic messages off should stop size-change messages, not stop the terminal answering questions. |

<a id="in-band-resize-2048-modes-resize-mode-is-stored"></a>

## ❌ Remembering the resize-report switch

Programs can ask for automatic messages whenever the window size changes. This example turns that switch on and off and displays the reported off state.

**What you should see:** Terminal answered should say reset (2), matching Correct answer. The initial size message is collected separately before the switch is queried.

![Remembering the resize-report switch on xterm acting as a colour VT525 (test demo)](pairs/2026-11-18T195552Z-4101/run.lisp.evidence/2026-11-18T195552Z-4101/1/1/captures/in-band-resize-2048-modes-resize-mode-is-stored--demo.png)

**What went wrong**

- Test *demo*: expected the terminal to report mode `?2048` as set; it said it does not recognise that mode

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/in-band-resize-2048/modes/resize-mode-is-stored/README.md)

<sub>`in-band-resize-2048/modes/resize-mode-is-stored` · status draft · tests `in-band-resize-2048/modes/resize-mode-is-stored#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T195552Z-4101`, primary cold run of a paired acquisition, recorded 2026-11-18T19:55:52Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 1471036fa528d63589c9092439ba951cb75bd139a145d2db3d7bdaa1cfd2beac.
- Exact check for test `in-band-resize-2048/modes/resize-mode-is-stored#demo`: expected `(:MODE (:DEC 2048) :SET)`; observed `(:MODE (:DEC 2048) :NOT-RECOGNISED 0)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="in-band-resize-2048-reports-resize-enable-notifies"></a>

## ❌ Turning size messages on sends the current size

A program should learn the current window size as soon as it requests automatic size messages. This demo enables messages in a 24-row, 80-column window.

**What you should see:** The fixed Gesture label names the action. Expected escaped bytes describes the size message; H and W mean independently measured text height and width in pixels, not the window padding. Observed escaped bytes should show the actual message, with escape written visibly.

![Turning size messages on sends the current size on xterm acting as a colour VT525 (test demo)](pairs/2026-11-18T195644Z-2423/run.lisp.evidence/2026-11-18T195644Z-2423/1/1/captures/in-band-resize-2048-reports-resize-enable-notifies--demo.png)

**What went wrong**

- Test *demo*: expected the terminal to send a size report of 24 rows by 80 columns with the window's pixel size; it sent nothing

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/in-band-resize-2048/reports/resize-enable-notifies/README.md)

<sub>`in-band-resize-2048/reports/resize-enable-notifies` · status draft · tests `in-band-resize-2048/reports/resize-enable-notifies#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T195644Z-2423`, primary cold run of a paired acquisition, recorded 2026-11-18T19:56:44Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 1471036fa528d63589c9092439ba951cb75bd139a145d2db3d7bdaa1cfd2beac.
- Exact check for test `in-band-resize-2048/reports/resize-enable-notifies#demo`: expected `(:INPUT (:RESIZE-REPORT 24 80 :PIXELS :MEASURED))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="in-band-resize-2048-reports-resize-reenable-notifies"></a>

## ❌ Turning size messages on again sends another message

Asking again for size messages should send the current size again, even though the switch is already on. This demo enables the switch, requests it again, and displays the second request's captured input. An absent first message is checked by a separate rule.

**What you should see:** The fixed Gesture label names the action. Expected escaped bytes describes the size message; H and W mean independently measured text height and width in pixels, not the window padding. Observed escaped bytes should show the actual message, with escape written visibly.

![Turning size messages on again sends another message on xterm acting as a colour VT525 (test demo)](pairs/2026-11-18T195734Z-1d68/run.lisp.evidence/2026-11-18T195734Z-1d68/1/1/captures/in-band-resize-2048-reports-resize-reenable-notifies--demo.png)

**What went wrong**

- Test *demo*: expected the terminal to send a size report of 24 rows by 80 columns with the window's pixel size; it sent nothing

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/in-band-resize-2048/reports/resize-reenable-notifies/README.md)

<sub>`in-band-resize-2048/reports/resize-reenable-notifies` · status draft · tests `in-band-resize-2048/reports/resize-reenable-notifies#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T195734Z-1d68`, primary cold run of a paired acquisition, recorded 2026-11-18T19:57:34Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 1471036fa528d63589c9092439ba951cb75bd139a145d2db3d7bdaa1cfd2beac.
- Exact check for test `in-band-resize-2048/reports/resize-reenable-notifies#demo`: expected `(:INPUT (:RESIZE-REPORT 24 80 :PIXELS :MEASURED))`; input bytes `(empty capture) (fail) [hex: ] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="in-band-resize-2048-reports-resize-completion-notifies"></a>

## ❌ Resizing the window sends its completed new size

When a window is resized from outside, the program should receive its new usable size after the terminal has applied the change. This demo changes the actual window from 24 by 80 to 30 by 100, records that size, and takes a resized picture. A second picture shows the original window size restored, with the captured message still visible.

**What you should see:** The fixed Gesture label names the action. Expected escaped bytes describes the size message; H and W mean independently measured text height and width in pixels, not the window padding. Observed escaped bytes should show the actual message, with escape written visibly.

![Resizing the window sends its completed new size on xterm acting as a colour VT525 (test demo)](pairs/2026-11-18T195827Z-09de/run.lisp.evidence/2026-11-18T195827Z-09de/1/1/captures/in-band-resize-2048-reports-resize-completion-notifies--demo-resized.png)

![Resizing the window sends its completed new size on xterm acting as a colour VT525 (test demo)](pairs/2026-11-18T195827Z-09de/run.lisp.evidence/2026-11-18T195827Z-09de/1/1/captures/in-band-resize-2048-reports-resize-completion-notifies--demo-restored.png)

**What went wrong**

- Test *demo*: expected the terminal to report mode `?2048` as set; it said it does not recognise that mode

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/in-band-resize-2048/reports/resize-completion-notifies/README.md)

<sub>`in-band-resize-2048/reports/resize-completion-notifies` · status draft · tests `in-band-resize-2048/reports/resize-completion-notifies#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T195827Z-09de`, primary cold run of a paired acquisition, recorded 2026-11-18T19:58:27Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 1471036fa528d63589c9092439ba951cb75bd139a145d2db3d7bdaa1cfd2beac.
- Exact check for test `in-band-resize-2048/reports/resize-completion-notifies#demo`: expected `(:MODE (:DEC 2048) :SET)`; observed `(:MODE (:DEC 2048) :NOT-RECOGNISED 0)`
- Picture check for snapshot resized: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot restored: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="in-band-resize-2048-reports-resize-reset-suppresses"></a>

## ❌ Turning size messages off stops automatic updates

Turning automatic messages off should stop size-change messages, not stop the terminal answering questions. This demo resizes the actual window with messages off, listens briefly for silence, then separately checks cursor reporting. The resized picture shows the larger window; the restored picture shows the original size again. Both retain the empty-input observation and the separate cursor answer.

**What you should see:** Expected escaped bytes says empty; Observed escaped bytes should show an empty capture, not a size message. The separately labelled channel-health answer should report row 12, column 7.

![Turning size messages off stops automatic updates on xterm acting as a colour VT525 (test demo)](pairs/2026-11-18T195924Z-d7ae/run.lisp.evidence/2026-11-18T195924Z-d7ae/1/1/captures/in-band-resize-2048-reports-resize-reset-suppresses--demo-resized.png)

![Turning size messages off stops automatic updates on xterm acting as a colour VT525 (test demo)](pairs/2026-11-18T195924Z-d7ae/run.lisp.evidence/2026-11-18T195924Z-d7ae/1/1/captures/in-band-resize-2048-reports-resize-reset-suppresses--demo-restored.png)

**What went wrong**

- Test *demo*: expected the terminal to report mode `?2048` as set; it said it does not recognise that mode

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/in-band-resize-2048/reports/resize-reset-suppresses/README.md)

<sub>`in-band-resize-2048/reports/resize-reset-suppresses` · status draft · tests `in-band-resize-2048/reports/resize-reset-suppresses#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-18T195924Z-d7ae`, primary cold run of a paired acquisition, recorded 2026-11-18T19:59:24Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 1471036fa528d63589c9092439ba951cb75bd139a145d2db3d7bdaa1cfd2beac.
- Exact check for test `in-band-resize-2048/reports/resize-reset-suppresses#demo`: expected `(:MODE (:DEC 2048) :SET)`; observed `(:MODE (:DEC 2048) :NOT-RECOGNISED 0)`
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
| in-band-resize-2048 | — (0/5, n<10) | 100% (5/5) | 5 | 0 | 5 | 0 | 0 | 0 | 0 | 0 |
| in-band-resize-2048 (own) | — (0/5, n<10) | 100% (5/5) | 5 | 0 | 5 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| in-band-resize-2048 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| in-band-resize-2048 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-11-18T195924Z-d7ae`: primary cold run of a paired acquisition · level limit 5 · 1 behaviour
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
- Run `2026-11-18T195827Z-09de`: primary cold run of a paired acquisition · level limit 5 · 1 behaviour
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
- Run `2026-11-18T195734Z-1d68`: primary cold run of a paired acquisition · level limit 5 · 1 behaviour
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
- Run `2026-11-18T195644Z-2423`: primary cold run of a paired acquisition · level limit 5 · 1 behaviour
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
- Run `2026-11-18T195552Z-4101`: primary cold run of a paired acquisition · level limit 5 · 1 behaviour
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
