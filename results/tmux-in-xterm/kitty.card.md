# How tmux inside xterm did against kitty terminal protocol extensions

The tmux terminal multiplexer running in the "xterm acting as a VT102" window. tmux keeps its own copy of the screen and redraws it through xterm, so these results show how tmux handles what programs send, not how xterm does.

The newest results recorded outcomes for 2 behaviours: 2 fail.

<sub>Verification of the rules themselves: 2 verified.</sub>

<sub>ttest scorecard · terminal `tmux-in-xterm` 3.8 · standard `kitty`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 2 of the 49 behaviours in [kitty terminal protocol extensions](../../library/README.md#kitty). The other 47 have not been run on tmux inside xterm for this card. The overview compares only this standard's own rules; this card covers all 2 of them.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Turning off bold without turning off faint](#kitty-sgr-sgr-221-resets-only-bold) | Bold makes text heavier and faint makes it dimmer. |
| ❌ fail | [Turning off faint without turning off bold](#kitty-sgr-sgr-222-resets-only-faint) | Bold makes text heavier and faint makes it dimmer. |

<a id="kitty-sgr-sgr-221-resets-only-bold"></a>

## ❌ Turning off bold without turning off faint

Bold makes text heavier and faint makes it dimmer. A program can combine the two. This kitty extension lets it remove just bold while keeping faint, instead of removing both styles together.

**What you should see:** Row 5 shows a directly selected FAINT sample. Row 7 shows the same word after both styles were selected and only bold was removed. Both samples should look alike: dim but not heavy. Row 9 is a plain sample for comparison. The small coded reply near the bottom reports style state; it is not proof of the pixels.

![Turning off bold without turning off faint on tmux inside xterm (test demo)](../media/05/05b8e952739e62c6805375c1b4d0707e3a293548b81e0aae9de9fdefda2d42f5.png)

**What went wrong**

- Test *scored*: expected an answer like `ESC P … ESC \`; it answered `ESC P 0 $ r ESC \`
- Test *demo*: expected an answer like `ESC P … ESC \`; it answered `ESC P 0 $ r ESC \`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty/sgr/sgr-221-resets-only-bold/README.md)

<sub>`kitty/sgr/sgr-221-resets-only-bold` · status verified · tests `kitty/sgr/sgr-221-resets-only-bold#scored` ❌, `kitty/sgr/sgr-221-resets-only-bold#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T112640Z-2a20`, single session with resets between cases, recorded 2026-12-19T11:26:40Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: TMUX; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 3d4f4f9a9109992632e7206de226ab3fd5dc8cefa1fbcb78fe2c20f9bf9db935.
- Note from test `kitty/sgr/sgr-221-resets-only-bold#scored`: Readback: setting report (DECRQSS)
- Note from test `kitty/sgr/sgr-221-resets-only-bold#demo`: Readback: setting report (DECRQSS)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-sgr-sgr-222-resets-only-faint"></a>

## ❌ Turning off faint without turning off bold

Bold makes text heavier and faint makes it dimmer. A program can combine the two. This kitty extension lets it remove just faint while keeping bold, instead of removing both styles together.

**What you should see:** Row 5 shows a directly selected BOLD sample. Row 7 shows the same word after both styles were selected and only faint was removed. Both samples should look alike: heavy but not dim. Row 9 is a plain sample for comparison. The small coded reply near the bottom reports style state; it is not proof of the pixels.

![Turning off faint without turning off bold on tmux inside xterm (test demo)](../media/b2/b234c357767ac8889a81b18b136a6fa29b7785eb4db707fc2f0737a20f441f63.png)

**What went wrong**

- Test *scored*: expected an answer like `ESC P … ESC \`; it answered `ESC P 0 $ r ESC \`
- Test *demo*: expected an answer like `ESC P … ESC \`; it answered `ESC P 0 $ r ESC \`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty/sgr/sgr-222-resets-only-faint/README.md)

<sub>`kitty/sgr/sgr-222-resets-only-faint` · status verified · tests `kitty/sgr/sgr-222-resets-only-faint#scored` ❌, `kitty/sgr/sgr-222-resets-only-faint#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T112640Z-2a20`, single session with resets between cases, recorded 2026-12-19T11:26:40Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: TMUX; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 3d4f4f9a9109992632e7206de226ab3fd5dc8cefa1fbcb78fe2c20f9bf9db935.
- Note from test `kitty/sgr/sgr-222-resets-only-faint#scored`: Readback: setting report (DECRQSS)
- Note from test `kitty/sgr/sgr-222-resets-only-faint#demo`: Readback: setting report (DECRQSS)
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
| kitty | — (0/2, n<10) | 100% (2/2) | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |
| kitty (own) | — (0/2, n<10) | 100% (2/2) | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty | — (0/2, n<10) | 100% (2/2) | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |
| kitty (own) | — (0/2, n<10) | 100% (2/2) | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T112640Z-2a20`: single session with resets between cases · no level limit · 2 behaviours
- device attributes (DA1): `?1;2;4c`
- secondary device attributes (DA2): `>84;0;0c`
- version (XTVERSION): `tmux 3.8`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- tmux pane capture (capture-pane): `(:calibrated :rows 24 :cols 80 :attributes (:bold :underline :blink :reverse :invisible) :pane "%0" :server 3850342)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- tmux keeps its own copy of the screen. ttest read that copy (capture-pane) after a query confirmed that tmux had processed the test. It checked a known screen, changed one cell and checked that only that cell changed. The ordinary pane reader covers printable ASCII and the bold, underline, blink, reverse and invisible attributes in tmux’s model. The colours in the capture were ignored, and tmux keeps no record of protected cells.

</details>
