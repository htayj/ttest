# How foot on an isolated Wayland display did against Synchronized output (DEC private mode 2026)

foot running in a private headless sway display, with an 80-column, 24-row text area and fixed DejaVu Sans Mono fonts. Keys and primary-selection paste are delivered through Wayland; screenshots show the text area without window borders.

The newest results recorded outcomes for 3 behaviours: 3 pass.

<sub>Verification of the rules themselves: 3 draft.</sub>

<sub>ttest scorecard · terminal `foot` 1.28.0 · standard `synchronized-output-2026`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 3 behaviours in [Synchronized output (DEC private mode 2026)](../../library/README.md#synchronized-output-2026).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Remembering the screen-update switch](#synchronized-output-2026-modes-sync-mode-is-stored) | Programs can briefly hold visible updates while drawing. |
| ✅ pass | [Drawing commands still run while updates are held](#synchronized-output-2026-reports-sync-keeps-parser-running) | Holding the visible picture must not stop the terminal reading drawing instructions or answering questions. |
| ✅ pass (animation not verified) | [Hold keeps WAIT; explicit release shows DONE](#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | A program can finish drawing a replacement picture before showing it. |

<a id="synchronized-output-2026-modes-sync-mode-is-stored"></a>

## ✅ Remembering the screen-update switch

Programs can briefly hold visible updates while drawing. This example turns that switch on and off, then displays the reported off state.

**What you should see:** The terminal answer should say the switch is reset (2), matching Correct answer. The scored check also asks while the switch is set.

![Remembering the screen-update switch on foot on an isolated Wayland display (test demo)](../media/77/77325ed9f365bba8dc22917385412931a8c5594e22adb4db4afd9d6f22200ea9.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/synchronized-output-2026/modes/sync-mode-is-stored/README.md)

<sub>`synchronized-output-2026/modes/sync-mode-is-stored` · status draft · tests `synchronized-output-2026/modes/sync-mode-is-stored#demo` ✅, `synchronized-output-2026/modes/sync-mode-is-stored#stored` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T135207Z-9d18`, primary cold run of a paired acquisition, recorded 2026-11-17T13:52:07Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 8662a9b05e7b9be52310de39384ee4c8e838df113cbc5e2ff5f17867100a2228.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="synchronized-output-2026-reports-sync-keeps-parser-running"></a>

## ✅ Drawing commands still run while updates are held

Holding the visible picture must not stop the terminal reading drawing instructions or answering questions. Three letters advance the cursor three places before updates are released.

**What you should see:** ABC appears on row 5 after release. Terminal answered should report row 5, column 13; that answer was collected before the hold was released.

![Drawing commands still run while updates are held on foot on an isolated Wayland display (test demo)](../media/75/75edee614bf3c5b12299b8949f712f9afb80b69e9c1a3bb1c25e810eadb391fa.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/synchronized-output-2026/reports/sync-keeps-parser-running/README.md)

<sub>`synchronized-output-2026/reports/sync-keeps-parser-running` · status draft · tests `synchronized-output-2026/reports/sync-keeps-parser-running#demo` ✅, `synchronized-output-2026/reports/sync-keeps-parser-running#cpr-during-hold` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-17T135330Z-5b9e`, primary cold run of a paired acquisition, recorded 2026-11-17T13:53:30Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment 8662a9b05e7b9be52310de39384ee4c8e838df113cbc5e2ff5f17867100a2228.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="synchronized-output-2026-rendering-sync-holds-until-explicit-release"></a>

## ✅ (animation not verified) Hold keeps WAIT; explicit release shows DONE

A program can finish drawing a replacement picture before showing it. This demo replaces a red WAIT patch with green DONE while a short hold is active, then explicitly releases the hold.

**What you should see:** The before image and held animation should show red WAIT. After explicit release, green DONE should appear in the released animation. Read actual capture timestamps; early change is an observation, not a claim about a universal timeout.

![Hold keeps WAIT; explicit release shows DONE on foot on an isolated Wayland display (test held-frame)](../media/ca/cae659033a43b90ed061f609514399b6e78784e8503659e149009997c5e091af.gif)

*No change seen during 0.1 seconds (target region).*

![Hold keeps WAIT; explicit release shows DONE on foot on an isolated Wayland display (test held-frame)](../media/75/75681f03178fe74b2d0998a5e45068d99bf3b4c0bd55e9290a453e30f4f4d34d.gif)

*No change seen during 0.1 seconds (target region).*

![Hold keeps WAIT; explicit release shows DONE on foot on an isolated Wayland display (test held-frame)](../media/2b/2b21cb85509852ed1440074a8bb3e783fb42ef1d41ecacae1d387b8eb2dd0c02.png)

![Hold keeps WAIT; explicit release shows DONE on foot on an isolated Wayland display (test demo)](../media/8f/8f1fa9399ba0a69b07c393f286f9ca4bfc2a53217ccbada91bffabadfcbc4f42.gif)

*No change seen during 0.1 seconds (target region).*

![Hold keeps WAIT; explicit release shows DONE on foot on an isolated Wayland display (test demo)](../media/75/75681f03178fe74b2d0998a5e45068d99bf3b4c0bd55e9290a453e30f4f4d34d.gif)

*No change seen during 0.1 seconds (target region).*

![Hold keeps WAIT; explicit release shows DONE on foot on an isolated Wayland display (test demo)](../media/2b/2b21cb85509852ed1440074a8bb3e783fb42ef1d41ecacae1d387b8eb2dd0c02.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/synchronized-output-2026/rendering/sync-holds-until-explicit-release/README.md)

<sub>`synchronized-output-2026/rendering/sync-holds-until-explicit-release` · status draft · tests `synchronized-output-2026/rendering/sync-holds-until-explicit-release#held-frame` ✅, `synchronized-output-2026/rendering/sync-holds-until-explicit-release#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110427Z-bc97`, single session with resets between cases, recorded 2026-12-19T11:04:27Z.
- Terminal `foot 1.28.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: FOOT; 12 pt; renderer CPU pixman; grid 24 × 80; crop 0 0 800 456; environment cc8427e49ac9a924c1938f898eba4b2bc82837b891f3a45ee71159a35ca30b69.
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
| synchronized-output-2026 | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |
| synchronized-output-2026 (own) | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| synchronized-output-2026 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| synchronized-output-2026 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T110427Z-bc97`: single session with resets between cases · no level limit · 1 behaviour
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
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
- Run `2026-11-17T135330Z-5b9e`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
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
- Run `2026-11-17T135319Z-7a14`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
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
- Run `2026-11-17T135207Z-9d18`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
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
- Run `2026-11-17T135156Z-eb4d`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;4;22;28;52c`
- secondary device attributes (DA2): `>1;012800;0c`
- version (XTVERSION): `foot(1.28.0)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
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
