# How Genuine VT100 firmware (emulated) did against Synchronized output (DEC private mode 2026)

terminal-simulator running DEC's original VT100 firmware on an emulated VT100 board, a base VT100 without the Advanced Video Option. It is an emulator, not the physical terminal, and its picture comes through a CRT effect, so it is slightly curved and glows. ttest uses it only as the original to compare with, never scores it as a product.

The newest results recorded outcomes for 3 behaviours: 3 unsupported.

<sub>Verification of the rules themselves: 3 draft.</sub>

<sub>ttest scorecard · terminal `terminal-simulator-vt100` 0-unstable-2024-03-03 · standard `synchronized-output-2026`</sub>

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

![Remembering the screen-update switch on Genuine VT100 firmware (emulated) (test demo)](../media/9f/9f1c1cccc91d35e718bdebfd0ecd6827095f34910c1b95354b4df9068a6e893b.png)

**What went wrong**

- Test *stored*: The terminal answered the delivery check. Neither the probe nor the mode 2026 query received a mode report. The synchronized output specification defines this as unsupported.
- Test *demo*: The terminal answered the delivery check. Neither the probe nor the mode 2026 query received a mode report. The synchronized output specification defines this as unsupported.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/synchronized-output-2026/modes/sync-mode-is-stored/README.md)

<sub>`synchronized-output-2026/modes/sync-mode-is-stored` · status draft · tests `synchronized-output-2026/modes/sync-mode-is-stored#stored` 🚫, `synchronized-output-2026/modes/sync-mode-is-stored#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T144028Z-8dce`, single session with resets between cases, recorded 2026-12-19T14:40:28Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `synchronized-output-2026/modes/sync-mode-is-stored#stored`: The terminal answered the delivery check. Neither the probe nor the mode 2026 query received a mode report. The synchronized output specification defines this as unsupported.
- Note from test `synchronized-output-2026/modes/sync-mode-is-stored#demo`: The terminal answered the delivery check. Neither the probe nor the mode 2026 query received a mode report. The synchronized output specification defines this as unsupported.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="synchronized-output-2026-reports-sync-keeps-parser-running"></a>

## 🚫 Drawing commands still run while updates are held

Holding the visible picture must not stop the terminal reading drawing instructions or answering questions. Three letters advance the cursor three places before updates are released.

**What you should see:** ABC appears on row 5 after release. Terminal answered should report row 5, column 13; that answer was collected before the hold was released.

![Drawing commands still run while updates are held on Genuine VT100 firmware (emulated) (test demo)](../media/36/36eccc0c5e736df54e3f37510df649cfcc36bbbe2c09a0d3c63a11f91ef67322.png)

**What went wrong**

- Test *cpr-during-hold*: The terminal answered the delivery check. Neither the probe nor the mode 2026 query received a mode report. The synchronized output specification defines this as unsupported.
- Test *demo*: The terminal answered the delivery check. Neither the probe nor the mode 2026 query received a mode report. The synchronized output specification defines this as unsupported.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/synchronized-output-2026/reports/sync-keeps-parser-running/README.md)

<sub>`synchronized-output-2026/reports/sync-keeps-parser-running` · status draft · tests `synchronized-output-2026/reports/sync-keeps-parser-running#cpr-during-hold` 🚫, `synchronized-output-2026/reports/sync-keeps-parser-running#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T144028Z-8dce`, single session with resets between cases, recorded 2026-12-19T14:40:28Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `synchronized-output-2026/reports/sync-keeps-parser-running#cpr-during-hold`: The terminal answered the delivery check. Neither the probe nor the mode 2026 query received a mode report. The synchronized output specification defines this as unsupported.
- Note from test `synchronized-output-2026/reports/sync-keeps-parser-running#demo`: The terminal answered the delivery check. Neither the probe nor the mode 2026 query received a mode report. The synchronized output specification defines this as unsupported.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="synchronized-output-2026-rendering-sync-holds-until-explicit-release"></a>

## 🚫 Hold keeps WAIT; explicit release shows DONE

A program can finish drawing a replacement picture before showing it. This demo replaces a red WAIT patch with green DONE while a short hold is active, then explicitly releases the hold.

**What you should see:** The before image and held animation should show red WAIT. After explicit release, green DONE should appear in the released animation. Read actual capture timestamps; early change is an observation, not a claim about a universal timeout.

![Hold keeps WAIT; explicit release shows DONE on Genuine VT100 firmware (emulated) (test held-frame)](../media/a3/a391423a237df7e7fbe0d5d9f6caa7b67dc7016505f4a7c7f210e25c9ad59560.gif)

*No change seen during 0.2 seconds (target region).*

![Hold keeps WAIT; explicit release shows DONE on Genuine VT100 firmware (emulated) (test held-frame)](../media/07/07aa4200a5c21917d65cffb79a5486a64506e2dc07ff85197f07f645c90a4e4c.gif)

*No change seen during 0.2 seconds (target region).*

![Hold keeps WAIT; explicit release shows DONE on Genuine VT100 firmware (emulated) (test held-frame)](../media/52/52b6e3034f9ef72b0382680eeae4a589d27ecffe3ea6fdefb8dcf021f9a5909b.png)

![Hold keeps WAIT; explicit release shows DONE on Genuine VT100 firmware (emulated) (test demo)](../media/d9/d93188d2d5833a29e4726f8023970d89ce6008d482f107e7197d06d6db444666.gif)

*No change seen during 0.2 seconds (target region).*

![Hold keeps WAIT; explicit release shows DONE on Genuine VT100 firmware (emulated) (test demo)](../media/2a/2aa9eba1585f26a71fc2fb1b0c54a01443cfc74d34391eb6ba30c01067e7e341.gif)

*No change seen during 0.2 seconds (target region).*

![Hold keeps WAIT; explicit release shows DONE on Genuine VT100 firmware (emulated) (test demo)](../media/52/52b6e3034f9ef72b0382680eeae4a589d27ecffe3ea6fdefb8dcf021f9a5909b.png)

**What went wrong**

- Test *held-frame*: The terminal answered the delivery check. Neither the probe nor the mode 2026 query received a mode report. The synchronized output specification defines this as unsupported.
- Test *demo*: The terminal answered the delivery check. Neither the probe nor the mode 2026 query received a mode report. The synchronized output specification defines this as unsupported.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/synchronized-output-2026/rendering/sync-holds-until-explicit-release/README.md)

<sub>`synchronized-output-2026/rendering/sync-holds-until-explicit-release` · status draft · tests `synchronized-output-2026/rendering/sync-holds-until-explicit-release#held-frame` 🚫, `synchronized-output-2026/rendering/sync-holds-until-explicit-release#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T144028Z-8dce`, single session with resets between cases, recorded 2026-12-19T14:40:28Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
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

- Run `2026-12-19T144028Z-8dce`: single session with resets between cases · no level limit · 3 behaviours
- device attributes (DA1): `?1;0c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.

</details>
