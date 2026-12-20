# How common-term in an isolated X11 window did against kitty terminal protocol extensions

common-term, a Common Lisp terminal, running on a private display with its built-in Terminus bitmap font, its own colour palette and its CPU renderer. Screenshots are its own output. common-term declares no standard, so every result here is a cross-check. Asked for its primary device attributes (DA1) it answers CSI ? 1 ; 2 c, which reads as a VT100 with the Advanced Video Option; asked for its secondary device attributes (DA2) it answers CSI &gt; 1 ; 10 ; 0 c, whose first parameter xterm's table reads as a VT220-class terminal. The two replies disagree; both are shown and neither is treated as a claim. Colours are scored as common-term draws them. When asked for its colours it reports different values (it draws dark red as aa0000 but reports 800000, and draws its default text colour as aaaaaa but reports ffffff); the reported values are recorded separately as a finding. The protocol roster does not cover the full DEC or ECMA suites. The separate ECMA-48 cross-check covers cursor-position reports only. The same person owns and maintains ttest and common-term.

The newest results recorded outcomes for 2 behaviours: 2 fail.

<sub>Verification of the rules themselves: 2 verified.</sub>

<sub>ttest scorecard · terminal `common-term` 0-unstable-2026-11-24-8bfc651 · standard `kitty`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 2 of the 49 behaviours in [kitty terminal protocol extensions](../../library/README.md#kitty). The other 47 have not been run on common-term in an isolated X11 window for this card. The overview compares only this standard's own rules; this card covers all 2 of them.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Turning off bold without turning off faint](#kitty-sgr-sgr-221-resets-only-bold) | Bold makes text heavier and faint makes it dimmer. |
| ❌ fail | [Turning off faint without turning off bold](#kitty-sgr-sgr-222-resets-only-faint) | Bold makes text heavier and faint makes it dimmer. |

<a id="kitty-sgr-sgr-221-resets-only-bold"></a>

## ❌ Turning off bold without turning off faint

Bold makes text heavier and faint makes it dimmer. A program can combine the two. This kitty extension lets it remove just bold while keeping faint, instead of removing both styles together.

**What you should see:** Row 5 shows a directly selected FAINT sample. Row 7 shows the same word after both styles were selected and only bold was removed. Both samples should look alike: dim but not heavy. Row 9 is a plain sample for comparison. The small coded reply near the bottom reports style state; it is not proof of the pixels.

![Turning off bold without turning off faint on common-term in an isolated X11 window (test demo)](../media/b1/b1c249ec55e56a623ebac219cce9a62beec72ddf43bbc97467d143a30a775d21.png)

**What went wrong**

- Test *scored*: expected an answer like `ESC P … ESC \`; it answered `ESC P 1 $ r 0 ; 1 ; 2 m ESC \`
- Test *demo*: expected an answer like `ESC P … ESC \`; it answered `ESC P 1 $ r 0 ; 1 ; 2 m ESC \`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty/sgr/sgr-221-resets-only-bold/README.md)

<sub>`kitty/sgr/sgr-221-resets-only-bold` · status verified · tests `kitty/sgr/sgr-221-resets-only-bold#scored` ❌, `kitty/sgr/sgr-221-resets-only-bold#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T175100Z-4edf`, primary cold run of a paired acquisition, recorded 2026-12-19T17:51:00Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Note from test `kitty/sgr/sgr-221-resets-only-bold#scored`: Readback: setting report (DECRQSS)
- Note from test `kitty/sgr/sgr-221-resets-only-bold#demo`: Readback: setting report (DECRQSS)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-sgr-sgr-222-resets-only-faint"></a>

## ❌ Turning off faint without turning off bold

Bold makes text heavier and faint makes it dimmer. A program can combine the two. This kitty extension lets it remove just faint while keeping bold, instead of removing both styles together.

**What you should see:** Row 5 shows a directly selected BOLD sample. Row 7 shows the same word after both styles were selected and only faint was removed. Both samples should look alike: heavy but not dim. Row 9 is a plain sample for comparison. The small coded reply near the bottom reports style state; it is not proof of the pixels.

![Turning off faint without turning off bold on common-term in an isolated X11 window (test demo)](../media/3e/3ec4b701a5d1fba736b769fd4a73cab94b31852922a538d50ac2f0f91c229c06.png)

**What went wrong**

- Test *scored*: expected an answer like `ESC P … ESC \`; it answered `ESC P 1 $ r 0 ; 1 ; 2 m ESC \`
- Test *demo*: expected an answer like `ESC P … ESC \`; it answered `ESC P 1 $ r 0 ; 1 ; 2 m ESC \`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty/sgr/sgr-222-resets-only-faint/README.md)

<sub>`kitty/sgr/sgr-222-resets-only-faint` · status verified · tests `kitty/sgr/sgr-222-resets-only-faint#scored` ❌, `kitty/sgr/sgr-222-resets-only-faint#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T175100Z-4edf`, primary cold run of a paired acquisition, recorded 2026-12-19T17:51:00Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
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

The first row scores the behaviours measured in this cross-check. The (own) rows retain the counts but show no score or coverage percentage because the terminal declares no claim here.

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty | — (0/2, n<10) | 100% (2/2) | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |
| kitty (own) | — | — | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty | — (0/2, n<10) | 100% (2/2) | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |
| kitty (own) | — | — | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T175100Z-4edf`: primary cold run of a paired acquisition · no level limit · 2 behaviours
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
