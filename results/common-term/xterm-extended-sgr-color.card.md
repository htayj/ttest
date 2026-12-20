# How common-term in an isolated X11 window did against Indexed (88/256) and direct-colour SGR 38/48

common-term, a Common Lisp terminal, running on a private display with its built-in Terminus bitmap font, its own colour palette and its CPU renderer. Screenshots are its own output. common-term declares no standard, so every result here is a cross-check. Asked for its primary device attributes (DA1) it answers CSI ? 1 ; 2 c, which reads as a VT100 with the Advanced Video Option; asked for its secondary device attributes (DA2) it answers CSI &gt; 1 ; 10 ; 0 c, whose first parameter xterm's table reads as a VT220-class terminal. The two replies disagree; both are shown and neither is treated as a claim. Colours are scored as common-term draws them. When asked for its colours it reports different values (it draws dark red as aa0000 but reports 800000, and draws its default text colour as aaaaaa but reports ffffff); the reported values are recorded separately as a finding. The protocol roster does not cover the full DEC or ECMA suites. The separate ECMA-48 cross-check covers cursor-position reports only. The same person owns and maintains ttest and common-term.

The newest results recorded outcomes for 3 behaviours: 3 pass.

<sub>Verification of the rules themselves: 3 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `common-term` 0-unstable-2026-11-24-8bfc651 · standard `xterm-extended-sgr-color`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 3 behaviours in [Indexed (88/256) and direct-colour SGR 38/48](../../library/README.md#xterm-extended-sgr-color).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Picking text and background colours from a 256-colour palette](#xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour) | The original colour codes offer only eight colours. |
| ✅ pass | [Picking any colour by its red, green and blue amounts](#xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour) | Beyond a palette of fixed colours, a program can ask for any of about sixteen million colours by giving the amounts of red, green and blue, each from 0 to 255. |
| ✅ pass | [Picking colours with the standard colon spelling](#xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours) | The international standard that defines the extended colour codes separates their numbers with colons rather than semicolons, so that a terminal can never mistake a colour amount for a separate style code. |

<a id="xterm-extended-sgr-color-colour-sgr-38-5-selects-indexed-colour"></a>

## ✅ Picking text and background colours from a 256-colour palette

The original colour codes offer only eight colours. Most terminals also have a palette of 256 colours that a program can pick from by number, for text and for the background behind it. Editors, prompts and listing programs use it for their colour themes.

**What you should see:** Three blocks are coloured from the 256-colour palette: bright red (colour 196) on row 5, deep blue (21) on row 6 and green (46) on row 7, each after a label saying which colour to expect. A missing, grey or wrongly coloured block means the colour number was not understood. Below, the terminal was asked for its current text colour after choosing colour 196; the line "Terminal answered:" must match the line "Correct answer:" above it.

![Picking text and background colours from a 256-colour palette on common-term in an isolated X11 window (test demo)](../media/7a/7a6a3d7328af791029a827de51e79a34619a291bab5fee42823ee62275526980.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour/README.md)

<sub>`xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour` · status Awaiting re-verification (recorded: verified) · tests `xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour#indexed-foreground` ✅, `xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour#indexed-background` ✅, `xterm-extended-sgr-color/colour/sgr-38-5-selects-indexed-colour#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T174442Z-45a5`, primary cold run of a paired acquisition, recorded 2026-12-19T17:44:42Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-extended-sgr-color-colour-sgr-38-2-semicolon-direct-colour"></a>

## ✅ Picking any colour by its red, green and blue amounts

Beyond a palette of fixed colours, a program can ask for any of about sixteen million colours by giving the amounts of red, green and blue, each from 0 to 255. Modern colour themes and image previews in the terminal rely on this. This spelling, with semicolons between the numbers, is the one most programs send.

**What you should see:** Three blocks are painted with colours given as red, green and blue amounts: orange on row 5, teal on row 6 and purple on row 7, each after a label naming the colour. A missing or grey block, or one in a clearly different colour, means the amounts were not understood. Below, the terminal was asked for its current text colour after choosing orange; the line "Terminal answered:" must match the line "Correct answer:" above it (the colons in the answer are another spelling of the same colour).

![Picking any colour by its red, green and blue amounts on common-term in an isolated X11 window (test demo)](../media/d5/d5d3b39b24d2ab3c73a4816dff712a2555963063562b007d2e3e053f5b5f1498.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour/README.md)

<sub>`xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour` · status Awaiting re-verification (recorded: verified-provisional) · tests `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#direct-foreground` ✅, `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#direct-background` ✅, `xterm-extended-sgr-color/colour/sgr-38-2-semicolon-direct-colour#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T174442Z-45a5`, primary cold run of a paired acquisition, recorded 2026-12-19T17:44:42Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-extended-sgr-color-colour-sgr-colon-forms-select-colours"></a>

## ✅ Picking colours with the standard colon spelling

The international standard that defines the extended colour codes separates their numbers with colons rather than semicolons, so that a terminal can never mistake a colour amount for a separate style code. Newer programs send this spelling, and a terminal that does not understand it shows their text in the wrong colours or with stray styles.

**What you should see:** Three blocks are painted with colours given in the colon spelling: orange from the palette (colour 208) on row 5, sky blue by red, green and blue amounts on row 6, and the same sky blue with the optional colour-space number on row 7. A missing, grey or wrongly coloured block means that spelling was not understood. Below, the terminal was asked for its current text colour after choosing palette colour 100 in the colon spelling; the line "Terminal answered:" must match the line "Correct answer:" above it.

![Picking colours with the standard colon spelling on common-term in an isolated X11 window (test demo)](../media/20/201e5ae4bab5174459d12af9456bd1777962af400302656efe05411cca49831b.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours/README.md)

<sub>`xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours` · status Awaiting re-verification (recorded: verified) · tests `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#indexed-colon` ✅, `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#direct-empty-colour-space` ✅, `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#direct-colour-space-zero` ✅, `xterm-extended-sgr-color/colour/sgr-colon-forms-select-colours#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T174442Z-45a5`, primary cold run of a paired acquisition, recorded 2026-12-19T17:44:42Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment f55169f5213c2bba9d2a2a2eaf0f27b89b4de6062e041086475db9df6ac76c27.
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
| xterm-extended-sgr-color | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-extended-sgr-color (own) | — | — | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-extended-sgr-color | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-extended-sgr-color (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T174442Z-45a5`: primary cold run of a paired acquisition · no level limit · 3 behaviours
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
