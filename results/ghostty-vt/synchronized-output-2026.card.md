# How libghostty-vt, Ghostty's terminal library (no window) did against Synchronized output (DEC private mode 2026)

The terminal-emulation library from the Ghostty project, driven directly by ttest with no window and no tty. It is not the Ghostty application, so these results say nothing about Ghostty itself. Its pictures are drawn by ttest from the library's screen contents, not screenshots.

The newest results recorded outcomes for 3 behaviours: 3 pass.

<sub>Verification of the rules themselves: 3 draft.</sub>

<sub>ttest scorecard · terminal `ghostty-vt` 0.1.0-unstable-2026-08-06 · standard `synchronized-output-2026`</sub>

This card covers all 3 behaviours in [Synchronized output (DEC private mode 2026)](../../library/README.md#synchronized-output-2026).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Remembering the screen-update switch](#synchronized-output-2026-modes-sync-mode-is-stored) | Programs can briefly hold visible updates while drawing. |
| ✅ pass | [Drawing commands still run while updates are held](#synchronized-output-2026-reports-sync-keeps-parser-running) | Holding the visible picture must not stop the terminal reading drawing instructions or answering questions. |
| ✅ pass | [Hold keeps WAIT; explicit release shows DONE](#synchronized-output-2026-rendering-sync-holds-until-explicit-release) | A program can finish drawing a replacement picture before showing it. |

<a id="synchronized-output-2026-modes-sync-mode-is-stored"></a>

## ✅ Remembering the screen-update switch

Programs can briefly hold visible updates while drawing. This example turns that switch on and off, then displays the reported off state.

**What you should see:** The terminal answer should say the switch is reset (2), matching Correct answer. The scored check also asks while the switch is set.

![Remembering the screen-update switch on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/e3/e325181d2de96077f07bc28bacf569733eca7c173ad2bf0c8e7568470f65b05b.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 6, column 52
+--------------------------------------------------------------------------------+
|Remembering the screen-update switch                                            |
|                                                                                |
|The update hold was enabled and then explicitly disabled.                       |
|                                                                                |
|Correct answer:      DECRQM says ?2026 is reset (2)                             |
|Terminal answered:   DECRQM says ?2026 is reset (2)                             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/synchronized-output-2026/modes/sync-mode-is-stored/README.md)

<sub>`synchronized-output-2026/modes/sync-mode-is-stored` · status draft · tests `synchronized-output-2026/modes/sync-mode-is-stored#stored` ✅, `synchronized-output-2026/modes/sync-mode-is-stored#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T093833Z-f300`, reference run, recorded 2026-12-19T09:38:33Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="synchronized-output-2026-reports-sync-keeps-parser-running"></a>

## ✅ Drawing commands still run while updates are held

Holding the visible picture must not stop the terminal reading drawing instructions or answering questions. Three letters advance the cursor three places before updates are released.

**What you should see:** ABC appears on row 5 after release. Terminal answered should report row 5, column 13; that answer was collected before the hold was released.

![Drawing commands still run while updates are held on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/2e/2e5147438da61cb3b7180df3c4a5074064250ca98b18f7f503f643c9427edc03.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 8, column 38
+--------------------------------------------------------------------------------+
|Drawing commands still run while updates are held                               |
|                                                                                |
|ABC is drawn at row 5, column 10 while the visible picture is held.             |
|                                                                                |
|         ABC                                                                    |
|                                                                                |
|Correct answer:      row 5, column 13                                           |
|Terminal answered:   row 5, column 13                                           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/synchronized-output-2026/reports/sync-keeps-parser-running/README.md)

<sub>`synchronized-output-2026/reports/sync-keeps-parser-running` · status draft · tests `synchronized-output-2026/reports/sync-keeps-parser-running#cpr-during-hold` ✅, `synchronized-output-2026/reports/sync-keeps-parser-running#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T093833Z-f300`, reference run, recorded 2026-12-19T09:38:33Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="synchronized-output-2026-rendering-sync-holds-until-explicit-release"></a>

## ✅ Hold keeps WAIT; explicit release shows DONE

A program can finish drawing a replacement picture before showing it. This demo replaces a red WAIT patch with green DONE while a short hold is active, then explicitly releases the hold.

**What you should see:** The before image and held animation should show red WAIT. After explicit release, green DONE should appear in the released animation. Read actual capture timestamps; early change is an observation, not a claim about a universal timeout.

No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.; No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.

No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.; No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.

![Hold keeps WAIT; explicit release shows DONE on libghostty-vt, Ghostty's terminal library (no window) (test held-frame)](../media/0b/0b1c1b6b3bd67380fb5f1bacd4d3a1e54ce97d3afb374b3de397da2ceece18cb.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

![Hold keeps WAIT; explicit release shows DONE on libghostty-vt, Ghostty's terminal library (no window) (test held-frame)](../media/e8/e898f16fd834803043772dd59e59734bc41613f8d19e611a7740f4635e992978.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

![Hold keeps WAIT; explicit release shows DONE on libghostty-vt, Ghostty's terminal library (no window) (test held-frame)](../media/e8/e898f16fd834803043772dd59e59734bc41613f8d19e611a7740f4635e992978.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test held-frame)</summary>

```
24 rows x 80 columns; cursor at row 5, column 5
+--------------------------------------------------------------------------------+
|Hold keeps WAIT; explicit release shows DONE                                    |
|                                                                                |
|Before / held / released captures show the same labelled patch.                 |
|                                                                                |
|WAIT                                                                            |
|                                                                                |
|Short sampling window only; no universal timeout is asserted.                   |
|                                                                                |
|Pixel meaning needs review; mode-state success is not visual proof.             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

<details><summary>The screen as text (test held-frame)</summary>

```
24 rows x 80 columns; cursor at row 5, column 5
+--------------------------------------------------------------------------------+
|Hold keeps WAIT; explicit release shows DONE                                    |
|                                                                                |
|Before / held / released captures show the same labelled patch.                 |
|                                                                                |
|DONE                                                                            |
|                                                                                |
|Short sampling window only; no universal timeout is asserted.                   |
|                                                                                |
|Pixel meaning needs review; mode-state success is not visual proof.             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

<details><summary>The screen as text (test held-frame)</summary>

```
24 rows x 80 columns; cursor at row 5, column 5
+--------------------------------------------------------------------------------+
|Hold keeps WAIT; explicit release shows DONE                                    |
|                                                                                |
|Before / held / released captures show the same labelled patch.                 |
|                                                                                |
|DONE                                                                            |
|                                                                                |
|Short sampling window only; no universal timeout is asserted.                   |
|                                                                                |
|Pixel meaning needs review; mode-state success is not visual proof.             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

![Hold keeps WAIT; explicit release shows DONE on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/0b/0b1c1b6b3bd67380fb5f1bacd4d3a1e54ce97d3afb374b3de397da2ceece18cb.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

![Hold keeps WAIT; explicit release shows DONE on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/e8/e898f16fd834803043772dd59e59734bc41613f8d19e611a7740f4635e992978.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

![Hold keeps WAIT; explicit release shows DONE on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/e8/e898f16fd834803043772dd59e59734bc41613f8d19e611a7740f4635e992978.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 5, column 5
+--------------------------------------------------------------------------------+
|Hold keeps WAIT; explicit release shows DONE                                    |
|                                                                                |
|Before / held / released captures show the same labelled patch.                 |
|                                                                                |
|WAIT                                                                            |
|                                                                                |
|Short sampling window only; no universal timeout is asserted.                   |
|                                                                                |
|Pixel meaning needs review; mode-state success is not visual proof.             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 5, column 5
+--------------------------------------------------------------------------------+
|Hold keeps WAIT; explicit release shows DONE                                    |
|                                                                                |
|Before / held / released captures show the same labelled patch.                 |
|                                                                                |
|DONE                                                                            |
|                                                                                |
|Short sampling window only; no universal timeout is asserted.                   |
|                                                                                |
|Pixel meaning needs review; mode-state success is not visual proof.             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 5, column 5
+--------------------------------------------------------------------------------+
|Hold keeps WAIT; explicit release shows DONE                                    |
|                                                                                |
|Before / held / released captures show the same labelled patch.                 |
|                                                                                |
|DONE                                                                            |
|                                                                                |
|Short sampling window only; no universal timeout is asserted.                   |
|                                                                                |
|Pixel meaning needs review; mode-state success is not visual proof.             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/synchronized-output-2026/rendering/sync-holds-until-explicit-release/README.md)

<sub>`synchronized-output-2026/rendering/sync-holds-until-explicit-release` · status draft · tests `synchronized-output-2026/rendering/sync-holds-until-explicit-release#held-frame` ✅, `synchronized-output-2026/rendering/sync-holds-until-explicit-release#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T093833Z-f300`, reference run, recorded 2026-12-19T09:38:33Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Legacy capture: rendering environment unpinned.
- Note from test `synchronized-output-2026/rendering/sync-holds-until-explicit-release#held-frame`: No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.; No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.
- Note from test `synchronized-output-2026/rendering/sync-holds-until-explicit-release#demo`: No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.; No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.
- Picture check for snapshot before: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot held: visual-unconfirmed (No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.).
- Picture check for snapshot released: visual-unconfirmed (No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.).
- Picture check for snapshot before: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot held: visual-unconfirmed (No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.).
- Picture check for snapshot released: visual-unconfirmed (No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.).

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

- Run `2026-12-19T093833Z-f300`: reference run · no level limit · 3 behaviours
- device attributes (DA1): `?62;22c`
- secondary device attributes (DA2): `>1;0;0c`
- version (XTVERSION): `libghostty`
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- ttest reads the screen contents straight from the terminal library, so screen-content checks need no report from the terminal.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.

</details>
