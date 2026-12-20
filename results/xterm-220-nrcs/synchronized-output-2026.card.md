# How xterm requesting an eight-bit German VT220 dialect did against Synchronized output (DEC private mode 2026)

xterm identifying as a VT220 with UTF-8 disabled and the German keyboard dialect requested. This is a diagnostic configuration for national alphabets, not proof that the dialect works or the correct letters are drawn. It is a modern stand-in, not DEC firmware.

The newest results recorded outcomes for 3 behaviours: 3 fail.

<sub>Verification of the rules themselves: 3 draft.</sub>

<sub>ttest scorecard · terminal `xterm-220-nrcs` 412 · standard `synchronized-output-2026`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 3 behaviours in [Synchronized output (DEC private mode 2026)](../../library/README.md#synchronized-output-2026).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Remembering the screen-update switch](#synchronized-output-2026-modes-sync-mode-is-stored) | Programs can briefly hold visible updates while drawing. |
| ❌ fail | [Drawing commands still run while updates are held](#synchronized-output-2026-reports-sync-keeps-parser-running) | Holding the visible picture must not stop the terminal reading drawing instructions or answering questions. |
| ❌ fail | [Hold keeps WAIT; explicit release shows DONE](#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | A program can finish drawing a replacement picture before showing it. |

<a id="synchronized-output-2026-modes-sync-mode-is-stored"></a>

## ❌ Remembering the screen-update switch

Programs can briefly hold visible updates while drawing. This example turns that switch on and off, then displays the reported off state.

**What you should see:** The terminal answer should say the switch is reset (2), matching Correct answer. The scored check also asks while the switch is set.

![Remembering the screen-update switch on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/41/4159f0cb21e4f4ef6e3c5c2407303d06da1e9bbaaaaac7c40382c45e5774b643.png)

**What went wrong**

- Test *stored*: expected the terminal to report mode `?2026` as set; it said it does not recognise that mode
- Test *demo*: expected the terminal to report mode `?2026` as set; it said it does not recognise that mode

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/synchronized-output-2026/modes/sync-mode-is-stored/README.md)

<sub>`synchronized-output-2026/modes/sync-mode-is-stored` · status draft · tests `synchronized-output-2026/modes/sync-mode-is-stored#stored` ❌, `synchronized-output-2026/modes/sync-mode-is-stored#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120012Z-91cd`, single session with resets between cases, recorded 2026-12-19T12:00:12Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Exact check for test `synchronized-output-2026/modes/sync-mode-is-stored#stored`: expected `(:MODE (:DEC 2026) :SET)`; observed `(:MODE (:DEC 2026) :NOT-RECOGNISED 0)`
- Exact check for test `synchronized-output-2026/modes/sync-mode-is-stored#demo`: expected `(:MODE (:DEC 2026) :SET)`; observed `(:MODE (:DEC 2026) :NOT-RECOGNISED 0)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="synchronized-output-2026-reports-sync-keeps-parser-running"></a>

## ❌ Drawing commands still run while updates are held

Holding the visible picture must not stop the terminal reading drawing instructions or answering questions. Three letters advance the cursor three places before updates are released.

**What you should see:** ABC appears on row 5 after release. Terminal answered should report row 5, column 13; that answer was collected before the hold was released.

![Drawing commands still run while updates are held on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/58/58b0981aa0d30c5c054db4baf673ad0042300ac42ff1adf9fafc23f7cc1873df.png)

**What went wrong**

- Test *cpr-during-hold*: expected the terminal to report mode `?2026` as set; it said it does not recognise that mode
- Test *demo*: expected the terminal to report mode `?2026` as set; it said it does not recognise that mode

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/synchronized-output-2026/reports/sync-keeps-parser-running/README.md)

<sub>`synchronized-output-2026/reports/sync-keeps-parser-running` · status draft · tests `synchronized-output-2026/reports/sync-keeps-parser-running#cpr-during-hold` ❌, `synchronized-output-2026/reports/sync-keeps-parser-running#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120012Z-91cd`, single session with resets between cases, recorded 2026-12-19T12:00:12Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Exact check for test `synchronized-output-2026/reports/sync-keeps-parser-running#cpr-during-hold`: expected `(:MODE (:DEC 2026) :SET)`; observed `(:MODE (:DEC 2026) :NOT-RECOGNISED 0)`
- Exact check for test `synchronized-output-2026/reports/sync-keeps-parser-running#demo`: expected `(:MODE (:DEC 2026) :SET)`; observed `(:MODE (:DEC 2026) :NOT-RECOGNISED 0)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="synchronized-output-2026-rendering-sync-holds-until-explicit-release"></a>

## ❌ Hold keeps WAIT; explicit release shows DONE

A program can finish drawing a replacement picture before showing it. This demo replaces a red WAIT patch with green DONE while a short hold is active, then explicitly releases the hold.

**What you should see:** The before image and held animation should show red WAIT. After explicit release, green DONE should appear in the released animation. Read actual capture timestamps; early change is an observation, not a claim about a universal timeout.

![Hold keeps WAIT; explicit release shows DONE on xterm requesting an eight-bit German VT220 dialect (test held-frame)](../media/32/3225e8e503ce30a6086c64aa98abc9c19add536ebc241f9f0a07d9e3e7be36a9.gif)

*No change seen during 0.2 seconds (target region).*

![Hold keeps WAIT; explicit release shows DONE on xterm requesting an eight-bit German VT220 dialect (test held-frame)](../media/32/3225e8e503ce30a6086c64aa98abc9c19add536ebc241f9f0a07d9e3e7be36a9.gif)

*No change seen during 0.2 seconds (target region).*

![Hold keeps WAIT; explicit release shows DONE on xterm requesting an eight-bit German VT220 dialect (test held-frame)](../media/2c/2c3947ea4fa55ca9dc4baa90bf06f6d7af72e432f055ca261f01db6960865248.png)

![Hold keeps WAIT; explicit release shows DONE on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/82/82bd5d8cab2d0c70398c7bceb73bdfe8e6af0a94b6b4f354f9a0974b862aaa0d.gif)

*No change seen during 0.2 seconds (target region).*

![Hold keeps WAIT; explicit release shows DONE on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/c1/c1f1a3cb956bebbbe3570959dc00f74ac9e608aa87dde7fdff8b26f48612cd10.gif)

*No change seen during 0.2 seconds (target region).*

![Hold keeps WAIT; explicit release shows DONE on xterm requesting an eight-bit German VT220 dialect (test demo)](../media/2c/2c3947ea4fa55ca9dc4baa90bf06f6d7af72e432f055ca261f01db6960865248.png)

**What went wrong**

- Test *held-frame*: expected the terminal to report mode `?2026` as reset; it said it does not recognise that mode
- Test *demo*: expected the terminal to report mode `?2026` as reset; it said it does not recognise that mode

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/synchronized-output-2026/rendering/sync-holds-until-explicit-release/README.md)

<sub>`synchronized-output-2026/rendering/sync-holds-until-explicit-release` · status draft · tests `synchronized-output-2026/rendering/sync-holds-until-explicit-release#held-frame` ❌, `synchronized-output-2026/rendering/sync-holds-until-explicit-release#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T120012Z-91cd`, single session with resets between cases, recorded 2026-12-19T12:00:12Z.
- Terminal `xterm-220-nrcs 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 10bca0a0fbfee90a68c4f1f8f321191fc33a7a504553414ae881bd2d5e10eff2.
- Exact check for test `synchronized-output-2026/rendering/sync-holds-until-explicit-release#held-frame`: expected `(:MODE (:DEC 2026) :RESET)`; observed `(:MODE (:DEC 2026) :NOT-RECOGNISED 0)`
- Exact check for test `synchronized-output-2026/rendering/sync-holds-until-explicit-release#demo`: expected `(:MODE (:DEC 2026) :RESET)`; observed `(:MODE (:DEC 2026) :NOT-RECOGNISED 0)`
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
| synchronized-output-2026 | — (0/3, n<10) | 100% (3/3) | 3 | 0 | 3 | 0 | 0 | 0 | 0 | 0 |
| synchronized-output-2026 (own) | — (0/3, n<10) | 100% (3/3) | 3 | 0 | 3 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| synchronized-output-2026 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| synchronized-output-2026 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T120012Z-91cd`: single session with resets between cases · no level limit · 3 behaviours
- device attributes (DA1): `?62;1;2;6;9;15;16;22;28;29c`
- secondary device attributes (DA2): `>1;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints, with bold, underline, blink, reverse and invisible. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.

</details>
