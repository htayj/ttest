# How common-term in an isolated X11 window did against Terminal Unicode Core (DEC mode 2027 grapheme clustering)

common-term, a Common Lisp terminal, running on a private display with its built-in Terminus bitmap font, its own colour palette and its CPU renderer. Screenshots are its own output. common-term declares no standard, so every result here is a cross-check. Asked for its primary device attributes (DA1) it answers CSI ? 1 ; 2 c, which reads as a VT100 with the Advanced Video Option; asked for its secondary device attributes (DA2) it answers CSI &gt; 1 ; 10 ; 0 c, whose first parameter xterm's table reads as a VT220-class terminal. The two replies disagree; both are shown and neither is treated as a claim. Colours are scored as common-term draws them. When asked for its colours it reports different values (it draws dark red as aa0000 but reports 800000, and draws its default text colour as aaaaaa but reports ffffff); the reported values are recorded separately as a finding. The protocol roster does not cover the full DEC or ECMA suites. The separate ECMA-48 cross-check covers cursor-position reports only. The same person owns and maintains ttest and common-term.

The newest results recorded outcomes for 7 behaviours: 2 fail, 5 unsupported.

<sub>Verification of the rules themselves: 7 draft.</sub>

<sub>ttest scorecard · terminal `common-term` 0-unstable-2026-11-24-8bfc651 · standard `terminal-unicode-core`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 7 behaviours in [Terminal Unicode Core (DEC mode 2027 grapheme clustering)](../../library/README.md#terminal-unicode-core).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| 🚫 unsupported | [Adding accents does not advance the cursor](#terminal-unicode-core-width-clusters) | With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. |
| ❌ fail | [The cluster switch reports off after disabling](#terminal-unicode-core-width-disable) | The program changes the cluster switch, asks the terminal for its state, and displays the answer. |
| ❌ fail | [The cluster switch reports on after enabling](#terminal-unicode-core-width-enable) | The program changes the cluster switch, asks the terminal for its state, and displays the answer. |
| 🚫 unsupported | [Moving back replaces a cluster instead of extending it](#terminal-unicode-core-width-overwrite) | With the cluster switch on, an accented a is drawn and the cursor is moved back to its start. |
| 🚫 unsupported | [Text presentation does not narrow a wide watch](#terminal-unicode-core-width-vs15) | With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. |
| 🚫 unsupported | [Emoji presentation expands a heart to two cells](#terminal-unicode-core-width-vs16) | With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. |
| 🚫 unsupported | [A joined emoji stays two cells wide](#terminal-unicode-core-width-zwj) | With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. |

## Bounded Unicode width samples

Compared against Unicode 18.0.0; terminal Unicode version unknown. 4 selected standard/sample pairs, 286 eligible manifest samples, 44 oracle-only exclusions; 512 candidate budget. This is not exhaustive Unicode compliance. Agreement is among observed selected samples; observability is among selected samples. Core and wcwidth expectations are counted separately.

| standard | category | sample agreement | observed |
|---|---|---|---|
| terminal-unicode-core | emoji-zwj | 0/0 | 0/1 |
| terminal-unicode-core | multiple-marks | 0/0 | 0/1 |
| terminal-unicode-core | variation | 0/0 | 0/2 |

<a id="terminal-unicode-core-width-clusters"></a>

## 🚫 Adding accents does not advance the cursor

With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. Expected advance is the number of occupied cells; Observed advance reports how many cells the complete sample moved the cursor. The codepoint line identifies invisible selectors and joiners.

**What you should see:** The sample begins under 0 on the ruler. Observed advance should equal Expected advance. Missing emoji artwork is not an advance failure.

*No screenshot was captured for this behaviour in this run.*

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: The terminal reported that it does not recognise mode ?2027 (DECRQM status 0).
- Test *scored*: The terminal reported that it does not recognise mode ?2027 (DECRQM status 0).

[Compare with the original](../../library/terminal-unicode-core/width/clusters/README.md)

<sub>`terminal-unicode-core/width/clusters` · status draft · tests `terminal-unicode-core/width/clusters#demo` 🚫, `terminal-unicode-core/width/clusters#scored` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T175134Z-ebac`, primary cold run of a paired acquisition, recorded 2026-12-19T17:51:34Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Note from test `terminal-unicode-core/width/clusters#demo`: detection: DECRQM says ?2027 is not recognised (0)
- Note from test `terminal-unicode-core/width/clusters#scored`: detection: DECRQM says ?2027 is not recognised (0)

</details>

<a id="terminal-unicode-core-width-disable"></a>

## ❌ The cluster switch reports off after disabling

The program changes the cluster switch, asks the terminal for its state, and displays the answer. This tests the switch report, not any text-rendering promise while the switch is off.

**What you should see:** The Observed state line should say ?2027 is reset (2).

![The cluster switch reports off after disabling on common-term in an isolated X11 window (test demo)](../media/f4/f4d991590b4f8d2d1ff8a9569821a98727e9b2039c58d2dca73ebe94a65d60d5.png)

**What went wrong**

- Test *scored*: expected the terminal to report mode `?2027` as set; it said it does not recognise that mode
- Test *demo*: expected the terminal to report mode `?2027` as set; it said it does not recognise that mode

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/terminal-unicode-core/width/disable/README.md)

<sub>`terminal-unicode-core/width/disable` · status draft · tests `terminal-unicode-core/width/disable#scored` ❌, `terminal-unicode-core/width/disable#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T035248Z-65c8`, primary cold run of a paired acquisition, recorded 2026-11-25T03:52:48Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Exact check for test `terminal-unicode-core/width/disable#scored`: expected `(:MODE (:DEC 2027) :SET)`; observed `(:MODE (:DEC 2027) :NOT-RECOGNISED 0)`
- Exact check for test `terminal-unicode-core/width/disable#demo`: expected `(:MODE (:DEC 2027) :SET)`; observed `(:MODE (:DEC 2027) :NOT-RECOGNISED 0)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="terminal-unicode-core-width-enable"></a>

## ❌ The cluster switch reports on after enabling

The program changes the cluster switch, asks the terminal for its state, and displays the answer. This tests the switch report, not any text-rendering promise while the switch is off.

**What you should see:** The Observed state line should say ?2027 is set (1).

![The cluster switch reports on after enabling on common-term in an isolated X11 window (test demo)](../media/46/46dcb8e5855531fea64185a95bf0ef997bbc246bfe2d3cbcf6cfbe1f1f88b33b.png)

**What went wrong**

- Test *scored*: expected the terminal to report mode `?2027` as set; it said it does not recognise that mode
- Test *demo*: expected the terminal to report mode `?2027` as set; it said it does not recognise that mode

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/terminal-unicode-core/width/enable/README.md)

<sub>`terminal-unicode-core/width/enable` · status draft · tests `terminal-unicode-core/width/enable#scored` ❌, `terminal-unicode-core/width/enable#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-25T035248Z-65c8`, primary cold run of a paired acquisition, recorded 2026-11-25T03:52:48Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4947165804588337fbdec8af0cd78240d7e4f6ec`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 7de3a990b5d12fe6570be92bdc4b294752fd8661b8e07af538e02cbb3b8db3b1.
- Exact check for test `terminal-unicode-core/width/enable#scored`: expected `(:MODE (:DEC 2027) :SET)`; observed `(:MODE (:DEC 2027) :NOT-RECOGNISED 0)`
- Exact check for test `terminal-unicode-core/width/enable#demo`: expected `(:MODE (:DEC 2027) :SET)`; observed `(:MODE (:DEC 2027) :NOT-RECOGNISED 0)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="terminal-unicode-core-width-overwrite"></a>

## 🚫 Moving back replaces a cluster instead of extending it

With the cluster switch on, an accented a is drawn and the cursor is moved back to its start. Printing B must replace that cluster rather than adding B to the old cluster. The scored check reads the stored cell, not just the cursor advance.

**What you should see:** A single B should appear at row 10 column 10, below ruler position 0, without the old accent. The cursor should end at row 10 column 11.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *scored*: The terminal reported that it does not recognise mode ?2027 (DECRQM status 0).
- Test *demo*: The terminal reported that it does not recognise mode ?2027 (DECRQM status 0).

[Compare with the original](../../library/terminal-unicode-core/width/overwrite/README.md)

<sub>`terminal-unicode-core/width/overwrite` · status draft · tests `terminal-unicode-core/width/overwrite#scored` 🚫, `terminal-unicode-core/width/overwrite#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T175134Z-ebac`, primary cold run of a paired acquisition, recorded 2026-12-19T17:51:34Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Note from test `terminal-unicode-core/width/overwrite#scored`: detection: DECRQM says ?2027 is not recognised (0)
- Note from test `terminal-unicode-core/width/overwrite#demo`: detection: DECRQM says ?2027 is not recognised (0)

</details>

<a id="terminal-unicode-core-width-vs15"></a>

## 🚫 Text presentation does not narrow a wide watch

With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. Expected advance is the number of occupied cells; Observed advance reports the measured cell count after the complete sample. The codepoint line identifies invisible selectors and joiners.

**What you should see:** The watch starts under 0 on the ruler. Expected and observed advance should both be 2 cells, and mode 2027 should be on (1 or 3). Missing emoji artwork is not an advance failure.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *scored*: The terminal reported that it does not recognise mode ?2027 (DECRQM status 0).
- Test *demo*: The terminal reported that it does not recognise mode ?2027 (DECRQM status 0).

[Compare with the original](../../library/terminal-unicode-core/width/vs15/README.md)

<sub>`terminal-unicode-core/width/vs15` · status draft · tests `terminal-unicode-core/width/vs15#scored` 🚫, `terminal-unicode-core/width/vs15#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T175134Z-ebac`, primary cold run of a paired acquisition, recorded 2026-12-19T17:51:34Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Note from test `terminal-unicode-core/width/vs15#scored`: detection: DECRQM says ?2027 is not recognised (0)
- Note from test `terminal-unicode-core/width/vs15#demo`: detection: DECRQM says ?2027 is not recognised (0)

</details>

<a id="terminal-unicode-core-width-vs16"></a>

## 🚫 Emoji presentation expands a heart to two cells

With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. Expected advance is the number of occupied cells; Observed advance reports how many cells the complete sample moved the cursor. The codepoint line identifies invisible selectors and joiners.

**What you should see:** The sample begins under 0 on the ruler. Observed advance should equal Expected advance. Missing emoji artwork is not an advance failure.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *scored*: The terminal reported that it does not recognise mode ?2027 (DECRQM status 0).
- Test *demo*: The terminal reported that it does not recognise mode ?2027 (DECRQM status 0).

[Compare with the original](../../library/terminal-unicode-core/width/vs16/README.md)

<sub>`terminal-unicode-core/width/vs16` · status draft · tests `terminal-unicode-core/width/vs16#scored` 🚫, `terminal-unicode-core/width/vs16#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T175134Z-ebac`, primary cold run of a paired acquisition, recorded 2026-12-19T17:51:34Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Note from test `terminal-unicode-core/width/vs16#scored`: detection: DECRQM says ?2027 is not recognised (0)
- Note from test `terminal-unicode-core/width/vs16#demo`: detection: DECRQM says ?2027 is not recognised (0)

</details>

<a id="terminal-unicode-core-width-zwj"></a>

## 🚫 A joined emoji stays two cells wide

With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. Expected advance is the number of occupied cells; Observed advance reports how many cells the complete sample moved the cursor. The codepoint line identifies invisible selectors and joiners.

**What you should see:** The sample begins under 0 on the ruler. Observed advance should equal Expected advance. Missing emoji artwork is not an advance failure.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *scored*: The terminal reported that it does not recognise mode ?2027 (DECRQM status 0).
- Test *demo*: The terminal reported that it does not recognise mode ?2027 (DECRQM status 0).

[Compare with the original](../../library/terminal-unicode-core/width/zwj/README.md)

<sub>`terminal-unicode-core/width/zwj` · status draft · tests `terminal-unicode-core/width/zwj#scored` 🚫, `terminal-unicode-core/width/zwj#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T175134Z-ebac`, primary cold run of a paired acquisition, recorded 2026-12-19T17:51:34Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Note from test `terminal-unicode-core/width/zwj#scored`: detection: DECRQM says ?2027 is not recognised (0)
- Note from test `terminal-unicode-core/width/zwj#demo`: detection: DECRQM says ?2027 is not recognised (0)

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
| terminal-unicode-core | — (0/7, n<10) | 100% (7/7) | 7 | 0 | 2 | 0 | 5 | 0 | 0 | 0 |
| terminal-unicode-core (own) | — | — | 7 | 0 | 2 | 0 | 5 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| terminal-unicode-core | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| terminal-unicode-core (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T175134Z-ebac`: primary cold run of a paired acquisition · no level limit · 5 behaviours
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
- Run `2026-12-19T103721Z-bce5`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- Run `2026-11-25T035248Z-65c8`: primary cold run of a paired acquisition · no level limit · 2 behaviours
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
