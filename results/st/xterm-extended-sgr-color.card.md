# How st in an isolated X11 window did against Indexed (88/256) and direct-colour SGR 38/48

st running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 3 behaviours: 3 unobservable. Of the unobservable ones: 3 not checked yet.

<sub>Verification of the rules themselves: 3 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `st` 0.9.3 · standard `xterm-extended-sgr-color`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 3 behaviours in [Indexed (88/256) and direct-colour SGR 38/48](../../library/README.md#xterm-extended-sgr-color).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❔ not checked yet | [Picking text and background colours from a 256-colour palette](#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | The original colour codes offer only eight colours.<br>*The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.* |
| ❔ not checked yet | [Picking any colour by its red, green and blue amounts](#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | Beyond a palette of fixed colours, a program can ask for any of about sixteen million colours by giving the amounts of red, green and blue, each from 0 to 255.<br>*The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.* |
| ❔ not checked yet | [Picking colours with the standard colon spelling](#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | The international standard that defines the extended colour codes separates their numbers with colons rather than semicolons, so that a terminal can never mistake a colour amount for a separate style code.<br>*The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.* |

<a id="xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour"></a>

## ❔ Picking text and background colours from a 256-colour palette

The original colour codes offer only eight colours. Most terminals also have a palette of 256 colours that a program can pick from by number, for text and for the background behind it. Editors, prompts and listing programs use it for their colour themes.

**What you should see:** Three blocks are coloured from the 256-colour palette: bright red (colour 196) on row 5, deep blue (21) on row 6 and green (46) on row 7, each after a label saying which colour to expect. A missing, grey or wrongly coloured block means the colour number was not understood. Below, the terminal was asked for its current text colour after choosing colour 196; the line "Terminal answered:" must match the line "Correct answer:" above it.

![Picking text and background colours from a 256-colour palette on st in an isolated X11 window (test demo)](../media/77/77e6bbf15afcf0546e1f2365c204f1ec2130cae142dc6e8143b14bd24bc18cd0.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *indexed-foreground*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.
- Test *indexed-background*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour/README.md)

<sub>`xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour` · status Awaiting re-verification (recorded: verified) · tests `xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour#indexed-foreground` ❔, `xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour#indexed-background` ❔, `xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145933Z-efde`, single session with resets between cases, recorded 2026-12-19T14:59:33Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6859dd05d6fea24ca987dc1e7da47a19f0b5a49b9375fc9f23ee5167bc799eb1.
- Note from test `xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour#indexed-foreground`: DECRQSS not answered
- Note from test `xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour#indexed-background`: DECRQSS not answered
- Note from test `xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour#demo`: DECRQSS not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour"></a>

## ❔ Picking any colour by its red, green and blue amounts

Beyond a palette of fixed colours, a program can ask for any of about sixteen million colours by giving the amounts of red, green and blue, each from 0 to 255. Modern colour themes and image previews in the terminal rely on this. This spelling, with semicolons between the numbers, is the one most programs send.

**What you should see:** Three blocks are painted with colours given as red, green and blue amounts: orange on row 5, teal on row 6 and purple on row 7, each after a label naming the colour. A missing or grey block, or one in a clearly different colour, means the amounts were not understood. Below, the terminal was asked for its current text colour after choosing orange; the line "Terminal answered:" must match the line "Correct answer:" above it (the colons in the answer are another spelling of the same colour).

![Picking any colour by its red, green and blue amounts on st in an isolated X11 window (test demo)](../media/91/91ef202ec520f081c705721cbcc4c5491589587029b61555249767716fd8467b.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *direct-foreground*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.
- Test *direct-background*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour/README.md)

<sub>`xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour` · status Awaiting re-verification (recorded: verified-provisional) · tests `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#direct-foreground` ❔, `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#direct-background` ❔, `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145933Z-efde`, single session with resets between cases, recorded 2026-12-19T14:59:33Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6859dd05d6fea24ca987dc1e7da47a19f0b5a49b9375fc9f23ee5167bc799eb1.
- Note from test `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#direct-foreground`: DECRQSS not answered
- Note from test `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#direct-background`: DECRQSS not answered
- Note from test `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#demo`: DECRQSS not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours"></a>

## ❔ Picking colours with the standard colon spelling

The international standard that defines the extended colour codes separates their numbers with colons rather than semicolons, so that a terminal can never mistake a colour amount for a separate style code. Newer programs send this spelling, and a terminal that does not understand it shows their text in the wrong colours or with stray styles.

**What you should see:** Three blocks are painted with colours given in the colon spelling: orange from the palette (colour 208) on row 5, sky blue by red, green and blue amounts on row 6, and the same sky blue with the optional colour-space number on row 7. A missing, grey or wrongly coloured block means that spelling was not understood. Below, the terminal was asked for its current text colour after choosing palette colour 100 in the colon spelling; the line "Terminal answered:" must match the line "Correct answer:" above it.

![Picking colours with the standard colon spelling on st in an isolated X11 window (test demo)](../media/5a/5aee9aa45c195a02fcda0ad299fc50975548d618f6bb556e32508dc6ee42d670.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *indexed-colon*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.
- Test *direct-empty-colour-space*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.
- Test *direct-colour-space-zero*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours/README.md)

<sub>`xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours` · status Awaiting re-verification (recorded: verified) · tests `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#indexed-colon` ❔, `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#direct-empty-colour-space` ❔, `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#direct-colour-space-zero` ❔, `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145933Z-efde`, single session with resets between cases, recorded 2026-12-19T14:59:33Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6859dd05d6fea24ca987dc1e7da47a19f0b5a49b9375fc9f23ee5167bc799eb1.
- Note from test `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#indexed-colon`: DECRQSS not answered
- Note from test `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#direct-empty-colour-space`: DECRQSS not answered
- Note from test `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#direct-colour-space-zero`: DECRQSS not answered
- Note from test `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#demo`: DECRQSS not answered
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
| xterm-extended-sgr-color | — | 0% (0/3) | 3 | 0 | 0 | 0 | 0 | 3 | 0 | 0 |
| xterm-extended-sgr-color (own) | — | 0% (0/3) | 3 | 0 | 0 | 0 | 0 | 3 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-extended-sgr-color | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-extended-sgr-color (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T145933Z-efde`: single session with resets between cases · no level limit · 3 behaviours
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
