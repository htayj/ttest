# How st in an isolated X11 window did against Terminal Unicode Core (DEC mode 2027 grapheme clustering)

st running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 7 behaviours: 7 unobservable. Of the unobservable ones: 7 not checked yet.

<sub>Verification of the rules themselves: 7 draft.</sub>

<sub>ttest scorecard · terminal `st` 0.9.3 · standard `terminal-unicode-core`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 7 behaviours in [Terminal Unicode Core (DEC mode 2027 grapheme clustering)](../../library/README.md#terminal-unicode-core).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❔ not checked yet | [Adding accents does not advance the cursor](#terminal-unicode-core-width-clusters) | With the cluster switch confirmed on, the listed characters are printed below a fixed ruler.<br>*The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.* |
| ❔ not checked yet | [The cluster switch reports off after disabling](#terminal-unicode-core-width-disable) | The program changes the cluster switch, asks the terminal for its state, and displays the answer.<br>*The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.* |
| ❔ not checked yet | [The cluster switch reports on after enabling](#terminal-unicode-core-width-enable) | The program changes the cluster switch, asks the terminal for its state, and displays the answer.<br>*The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.* |
| ❔ not checked yet | [Moving back replaces a cluster instead of extending it](#terminal-unicode-core-width-overwrite) | With the cluster switch on, an accented a is drawn and the cursor is moved back to its start.<br>*The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.* |
| ❔ not checked yet | [Text presentation does not narrow a wide watch](#terminal-unicode-core-width-vs15) | With the cluster switch confirmed on, the listed characters are printed below a fixed ruler.<br>*The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.* |
| ❔ not checked yet | [Emoji presentation expands a heart to two cells](#terminal-unicode-core-width-vs16) | With the cluster switch confirmed on, the listed characters are printed below a fixed ruler.<br>*The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.* |
| ❔ not checked yet | [A joined emoji stays two cells wide](#terminal-unicode-core-width-zwj) | With the cluster switch confirmed on, the listed characters are printed below a fixed ruler.<br>*The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.* |

## Bounded Unicode width samples

Compared against Unicode 18.0.0; terminal Unicode version unknown. 4 selected standard/sample pairs, 286 eligible manifest samples, 44 oracle-only exclusions; 512 candidate budget. This is not exhaustive Unicode compliance. Agreement is among observed selected samples; observability is among selected samples. Core and wcwidth expectations are counted separately.

| standard | category | sample agreement | observed |
|---|---|---|---|
| terminal-unicode-core | emoji-zwj | 0/0 | 0/1 |
| terminal-unicode-core | multiple-marks | 0/0 | 0/1 |
| terminal-unicode-core | variation | 0/0 | 0/2 |

<a id="terminal-unicode-core-width-clusters"></a>

## ❔ Adding accents does not advance the cursor

With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. Expected advance is the number of occupied cells; Observed advance reports how many cells the complete sample moved the cursor. The codepoint line identifies invisible selectors and joiners.

**What you should see:** The sample begins under 0 on the ruler. Observed advance should equal Expected advance. Missing emoji artwork is not an advance failure.

![Adding accents does not advance the cursor on st in an isolated X11 window (test demo)](../media/21/21acfa02cd9db7200669fb63db859010eda9b654b001d5ff682c205f64087985.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/terminal-unicode-core/width/clusters/README.md)

<sub>`terminal-unicode-core/width/clusters` · status draft · tests `terminal-unicode-core/width/clusters#scored` ❔, `terminal-unicode-core/width/clusters#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141508Z-b043`, single session with resets between cases, recorded 2026-12-19T14:15:08Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 066dc5687627b9afe2f7f78835376dc558c5e04394a377cabc617ba744f8ac22.
- Note from test `terminal-unicode-core/width/clusters#scored`: DECRQM not answered
- Note from test `terminal-unicode-core/width/clusters#demo`: DECRQM not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="terminal-unicode-core-width-disable"></a>

## ❔ The cluster switch reports off after disabling

The program changes the cluster switch, asks the terminal for its state, and displays the answer. This tests the switch report, not any text-rendering promise while the switch is off.

**What you should see:** The Observed state line should say ?2027 is reset (2).

![The cluster switch reports off after disabling on st in an isolated X11 window (test demo)](../media/06/06671efb6c4a50b2907d230de0de44515050e61c554d2439ecbc73651e457541.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/terminal-unicode-core/width/disable/README.md)

<sub>`terminal-unicode-core/width/disable` · status draft · tests `terminal-unicode-core/width/disable#scored` ❔, `terminal-unicode-core/width/disable#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141508Z-b043`, single session with resets between cases, recorded 2026-12-19T14:15:08Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 066dc5687627b9afe2f7f78835376dc558c5e04394a377cabc617ba744f8ac22.
- Note from test `terminal-unicode-core/width/disable#scored`: DECRQM not answered
- Note from test `terminal-unicode-core/width/disable#demo`: DECRQM not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="terminal-unicode-core-width-enable"></a>

## ❔ The cluster switch reports on after enabling

The program changes the cluster switch, asks the terminal for its state, and displays the answer. This tests the switch report, not any text-rendering promise while the switch is off.

**What you should see:** The Observed state line should say ?2027 is set (1).

![The cluster switch reports on after enabling on st in an isolated X11 window (test demo)](../media/81/8146506dc2b6ee4529d55e1f1298ac99e4c47f3b23aff5a4176faf282cc2f1aa.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/terminal-unicode-core/width/enable/README.md)

<sub>`terminal-unicode-core/width/enable` · status draft · tests `terminal-unicode-core/width/enable#scored` ❔, `terminal-unicode-core/width/enable#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141508Z-b043`, single session with resets between cases, recorded 2026-12-19T14:15:08Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 066dc5687627b9afe2f7f78835376dc558c5e04394a377cabc617ba744f8ac22.
- Note from test `terminal-unicode-core/width/enable#scored`: DECRQM not answered
- Note from test `terminal-unicode-core/width/enable#demo`: DECRQM not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="terminal-unicode-core-width-overwrite"></a>

## ❔ Moving back replaces a cluster instead of extending it

With the cluster switch on, an accented a is drawn and the cursor is moved back to its start. Printing B must replace that cluster rather than adding B to the old cluster. The scored check reads the stored cell, not just the cursor advance.

**What you should see:** A single B should appear at row 10 column 10, below ruler position 0, without the old accent. The cursor should end at row 10 column 11.

![Moving back replaces a cluster instead of extending it on st in an isolated X11 window (test demo)](../media/98/98968ccd7663f52fc285a83d4ced3b02cf93346c16dd5072726f2b08142fba91.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/terminal-unicode-core/width/overwrite/README.md)

<sub>`terminal-unicode-core/width/overwrite` · status draft · tests `terminal-unicode-core/width/overwrite#scored` ❔, `terminal-unicode-core/width/overwrite#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141508Z-b043`, single session with resets between cases, recorded 2026-12-19T14:15:08Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 066dc5687627b9afe2f7f78835376dc558c5e04394a377cabc617ba744f8ac22.
- Note from test `terminal-unicode-core/width/overwrite#scored`: DECRQM not answered
- Note from test `terminal-unicode-core/width/overwrite#demo`: DECRQM not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="terminal-unicode-core-width-vs15"></a>

## ❔ Text presentation does not narrow a wide watch

With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. Expected advance is the number of occupied cells; Observed advance reports the measured cell count after the complete sample. The codepoint line identifies invisible selectors and joiners.

**What you should see:** The watch starts under 0 on the ruler. Expected and observed advance should both be 2 cells, and mode 2027 should be on (1 or 3). Missing emoji artwork is not an advance failure.

![Text presentation does not narrow a wide watch on st in an isolated X11 window (test demo)](../media/34/34eb74444acb1e9adca990f2de9788430d86040df7748fdf91c539c8c875c06f.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/terminal-unicode-core/width/vs15/README.md)

<sub>`terminal-unicode-core/width/vs15` · status draft · tests `terminal-unicode-core/width/vs15#scored` ❔, `terminal-unicode-core/width/vs15#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141508Z-b043`, single session with resets between cases, recorded 2026-12-19T14:15:08Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 066dc5687627b9afe2f7f78835376dc558c5e04394a377cabc617ba744f8ac22.
- Note from test `terminal-unicode-core/width/vs15#scored`: DECRQM not answered
- Note from test `terminal-unicode-core/width/vs15#demo`: DECRQM not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="terminal-unicode-core-width-vs16"></a>

## ❔ Emoji presentation expands a heart to two cells

With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. Expected advance is the number of occupied cells; Observed advance reports how many cells the complete sample moved the cursor. The codepoint line identifies invisible selectors and joiners.

**What you should see:** The sample begins under 0 on the ruler. Observed advance should equal Expected advance. Missing emoji artwork is not an advance failure.

![Emoji presentation expands a heart to two cells on st in an isolated X11 window (test demo)](../media/a8/a82945f000575d06f37b6d3cb5f252e2d489f579e9c398d6df91757531edba0e.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/terminal-unicode-core/width/vs16/README.md)

<sub>`terminal-unicode-core/width/vs16` · status draft · tests `terminal-unicode-core/width/vs16#scored` ❔, `terminal-unicode-core/width/vs16#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141508Z-b043`, single session with resets between cases, recorded 2026-12-19T14:15:08Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 066dc5687627b9afe2f7f78835376dc558c5e04394a377cabc617ba744f8ac22.
- Note from test `terminal-unicode-core/width/vs16#scored`: DECRQM not answered
- Note from test `terminal-unicode-core/width/vs16#demo`: DECRQM not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="terminal-unicode-core-width-zwj"></a>

## ❔ A joined emoji stays two cells wide

With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. Expected advance is the number of occupied cells; Observed advance reports how many cells the complete sample moved the cursor. The codepoint line identifies invisible selectors and joiners.

**What you should see:** The sample begins under 0 on the ruler. Observed advance should equal Expected advance. Missing emoji artwork is not an advance failure.

![A joined emoji stays two cells wide on st in an isolated X11 window (test demo)](../media/05/05f9beb15bf5ac20c5cdffe449b9206fb3ccafd8becac578e3bf491bb95abf25.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/terminal-unicode-core/width/zwj/README.md)

<sub>`terminal-unicode-core/width/zwj` · status draft · tests `terminal-unicode-core/width/zwj#scored` ❔, `terminal-unicode-core/width/zwj#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141508Z-b043`, single session with resets between cases, recorded 2026-12-19T14:15:08Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 066dc5687627b9afe2f7f78835376dc558c5e04394a377cabc617ba744f8ac22.
- Note from test `terminal-unicode-core/width/zwj#scored`: DECRQM not answered
- Note from test `terminal-unicode-core/width/zwj#demo`: DECRQM not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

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
| terminal-unicode-core | — | 0% (0/7) | 7 | 0 | 0 | 0 | 0 | 7 | 0 | 0 |
| terminal-unicode-core (own) | — | 0% (0/7) | 7 | 0 | 0 | 0 | 0 | 7 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| terminal-unicode-core | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| terminal-unicode-core (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T141508Z-b043`: single session with resets between cases · no level limit · 7 behaviours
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
