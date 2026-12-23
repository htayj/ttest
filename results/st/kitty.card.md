# How st in an isolated X11 window did against kitty terminal protocol extensions

st running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 2 behaviours: 2 unobservable. Of the unobservable ones: 2 not checked yet.

<sub>Verification of the rules themselves: 2 verified.</sub>

<sub>ttest scorecard · terminal `st` 0.9.3 · standard `kitty`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 2 of the 49 behaviours in [kitty terminal protocol extensions](../../library/README.md#kitty). The other 47 have not been run on st in an isolated X11 window for this card. The overview compares only this standard's own rules; this card covers all 2 of them.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❔ not checked yet | [Turning off bold without turning off faint](#kitty-sgr-sgr-221-resets-only-bold) | Bold makes text heavier and faint makes it dimmer.<br>*The terminal answered the delivery check. No graphic rendition report (DECRQSS) arrived before that answer.* |
| ❔ not checked yet | [Turning off faint without turning off bold](#kitty-sgr-sgr-222-resets-only-faint) | Bold makes text heavier and faint makes it dimmer.<br>*The terminal answered the delivery check. No graphic rendition report (DECRQSS) arrived before that answer.* |

<a id="kitty-sgr-sgr-221-resets-only-bold"></a>

## ❔ Turning off bold without turning off faint

Bold makes text heavier and faint makes it dimmer. A program can combine the two. This kitty extension lets it remove just bold while keeping faint, instead of removing both styles together.

**What you should see:** Row 5 shows a directly selected FAINT sample. Row 7 shows the same word after both styles were selected and only bold was removed. Both samples should look alike: dim but not heavy. Row 9 is a plain sample for comparison. The small coded reply near the bottom reports style state; it is not proof of the pixels.

![Turning off bold without turning off faint on st in an isolated X11 window (test demo)](../media/a0/a0c331fbc029e81282fb34efed149df84a1b4fb53c6e3f75390fb65d4c952d9f.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: The terminal answered the delivery check. No graphic rendition report (DECRQSS) arrived before that answer.
- Test *scored*: The terminal answered the delivery check. No graphic rendition report (DECRQSS) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty/sgr/sgr-221-resets-only-bold/README.md)

<sub>`kitty/sgr/sgr-221-resets-only-bold` · status verified · tests `kitty/sgr/sgr-221-resets-only-bold#demo` ❔, `kitty/sgr/sgr-221-resets-only-bold#scored` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T053128Z-56f3`, primary cold run of a paired acquisition, recorded 2026-12-23T05:31:28Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `262dc84cf689a4e3bf2042165757ed3085d2e481`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment ea0c2572b1b5201aff5a4c81111ed2d6553adf9fb19840bc5d5157a6f3de18d0.
- Note from test `kitty/sgr/sgr-221-resets-only-bold#demo`: DECRQSS not answered
- Note from test `kitty/sgr/sgr-221-resets-only-bold#scored`: DECRQSS not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-sgr-sgr-222-resets-only-faint"></a>

## ❔ Turning off faint without turning off bold

Bold makes text heavier and faint makes it dimmer. A program can combine the two. This kitty extension lets it remove just faint while keeping bold, instead of removing both styles together.

**What you should see:** Row 5 shows a directly selected BOLD sample. Row 7 shows the same word after both styles were selected and only faint was removed. Both samples should look alike: heavy but not dim. Row 9 is a plain sample for comparison. The small coded reply near the bottom reports style state; it is not proof of the pixels.

![Turning off faint without turning off bold on st in an isolated X11 window (test demo)](../media/4d/4d3e241e7bd11b5611f83d4d3ace40565c64d2698464fd3779b4e8b74f5bc245.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: The terminal answered the delivery check. No graphic rendition report (DECRQSS) arrived before that answer.
- Test *scored*: The terminal answered the delivery check. No graphic rendition report (DECRQSS) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty/sgr/sgr-222-resets-only-faint/README.md)

<sub>`kitty/sgr/sgr-222-resets-only-faint` · status verified · tests `kitty/sgr/sgr-222-resets-only-faint#demo` ❔, `kitty/sgr/sgr-222-resets-only-faint#scored` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T053128Z-56f3`, primary cold run of a paired acquisition, recorded 2026-12-23T05:31:28Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `262dc84cf689a4e3bf2042165757ed3085d2e481`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment ea0c2572b1b5201aff5a4c81111ed2d6553adf9fb19840bc5d5157a6f3de18d0.
- Note from test `kitty/sgr/sgr-222-resets-only-faint#demo`: DECRQSS not answered
- Note from test `kitty/sgr/sgr-222-resets-only-faint#scored`: DECRQSS not answered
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
| kitty | — | 0% (0/2) | 2 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| kitty (own) | — | 0% (0/2) | 2 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty | — | 0% (0/2) | 2 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |
| kitty (own) | — | 0% (0/2) | 2 | 0 | 0 | 0 | 0 | 2 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-23T053128Z-56f3`: primary cold run of a paired acquisition · no level limit · 2 behaviours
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
