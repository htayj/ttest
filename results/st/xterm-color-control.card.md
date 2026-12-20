# How st in an isolated X11 window did against XTerm palette and dynamic colour control (OSC 4/5/6, 10-19, 104-119, XTPUSHCOLORS)

st running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 3 behaviours: 3 fail.

<sub>Verification of the rules themselves: 3 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `st` 0.9.3 · standard `xterm-color-control`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 3 behaviours in [XTerm palette and dynamic colour control (OSC 4/5/6, 10-19, 104-119, XTPUSHCOLORS)](../../library/README.md#xterm-color-control).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Asking what colour a palette entry really is](#xterm-color-control-colour-osc-four-reports-palette-colour) | The basic colours that programs ask for by number, such as "red", look different on every terminal, because each has its own palette and users change it. |
| ❌ fail | [Changing a colour of the terminal's palette](#xterm-color-control-colour-osc-four-sets-palette-colour) | A program can redefine a colour of the terminal's palette, for example so that "red" becomes a softer shade that suits its theme. |
| ❌ fail | [Changing the terminal's own text and background colours](#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | Apart from the numbered palette, a terminal has a default text colour and a default background, the colours of ordinary uncoloured text. |

<a id="xterm-color-control-colour-osc-four-reports-palette-colour"></a>

## ❌ Asking what colour a palette entry really is

The basic colours that programs ask for by number, such as "red", look different on every terminal, because each has its own palette and users change it. A program can ask what colour an entry really is, for example to pick text colours that stay readable, or to save the palette before changing it and put it back later.

**What you should see:** The terminal was asked what colour entry 1 of its palette is (the colour programs get when they ask for red). The line "Terminal answered:" must start like the line "Correct answer:" above it, ESC \] 4 ; 1 ; r g b :, followed by three groups of hexadecimal digits for red, green and blue, and end with ESC \\. xterm's default red is c d c d / 0 0 0 0 / 0 0 0 0; other terminals have other reds. "(no answer)" means the terminal does not tell.

![Asking what colour a palette entry really is on st in an isolated X11 window (test demo)](../media/f0/f09d1e883c8daf985a046aa0816cf0b54fff23ebb7ea65a01284ed062ad8e5b9.png)

**What went wrong**

- Test *colour-one*: expected an answer like `ESC ] 4 ; 1 ; r g b : … ESC \ (ST terminator)`; it answered `ESC ] 4 ; 1 ; r g b : c d c d / 0 0 0 0 / 0 0 0 0 ESC \`
- Test *colour-two-hundred*: expected an answer like `ESC ] 4 ; 2 0 0 ; r g b : … ESC \ (ST terminator)`; it answered `ESC ] 4 ; 2 0 0 ; r g b : f f f f / 0 0 0 0 / d 7 d 7 ESC \`
- Test *demo*: expected an answer like `ESC ] 4 ; 1 ; r g b : … ESC \ (ST terminator)`; it answered `ESC ] 4 ; 1 ; r g b : c d c d / 0 0 0 0 / 0 0 0 0 ESC \`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-color-control/colour/osc-four-reports-palette-colour/README.md)

<sub>`xterm-color-control/colour/osc-four-reports-palette-colour` · status Awaiting re-verification (recorded: verified) · tests `xterm-color-control/colour/osc-four-reports-palette-colour#colour-one` ❌, `xterm-color-control/colour/osc-four-reports-palette-colour#bel-terminator` ✅, `xterm-color-control/colour/osc-four-reports-palette-colour#colour-two-hundred` ❌, `xterm-color-control/colour/osc-four-reports-palette-colour#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T093542Z-6700`, single session with resets between cases, recorded 2026-12-19T09:35:42Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b81382d57e90bf0166c3b9669e7410c872f5c08dc6f19528cb40beb2b0ff3bef.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-color-control-colour-osc-four-sets-palette-colour"></a>

## ❌ Changing a colour of the terminal's palette

A program can redefine a colour of the terminal's palette, for example so that "red" becomes a softer shade that suits its theme. Everything shown in that colour changes at once, including text already on the screen. Colour-scheme tools and some editors do this, and put the palette back when they finish.

**What you should see:** The sentence on row 6 was written in palette colour 1, normally red, and colour 1 was then changed to a medium blue. The sentence must now be blue, not red. Below, the terminal was asked for colour 1; the line "Terminal answered:" must read ESC \] 4 ; 1 ; r g b : 0 0 0 0 / 8 0 8 0 / f f f f ESC \\, like the line "Correct answer:" above it. Red text, or an answer with other digits, means the colour was not changed.

![Changing a colour of the terminal's palette on st in an isolated X11 window (test demo)](../media/18/1884766206063d4c8c7e91564edfb9f3bc68b6724da22e03086f8eb2bff593d2.png)

**What went wrong**

- Test *hash-form*: expected an answer like `ESC ] 4 ; 1 ; r g b : 1 2 1 2 / 3 4 3 4 / 5 6 5 6 ESC \ (ST terminator)`; it answered `ESC ] 4 ; 1 ; r g b : 1 2 1 2 / 3 4 3 4 / 5 6 5 6 ESC \`
- Test *rgb-form*: expected an answer like `ESC ] 4 ; 1 ; r g b : a b a b / c d c d / e f e f ESC \ (ST terminator)`; it answered `ESC ] 4 ; 1 ; r g b : a b a b / c d c d / e f e f ESC \`
- Test *demo*: expected an answer like `ESC ] 4 ; 1 ; r g b : 0 0 0 0 / 8 0 8 0 / f f f f ESC \ (ST terminator)`; it answered `ESC ] 4 ; 1 ; r g b : 0 0 0 0 / 8 0 8 0 / f f f f ESC \`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-color-control/colour/osc-four-sets-palette-colour/README.md)

<sub>`xterm-color-control/colour/osc-four-sets-palette-colour` · status Awaiting re-verification (recorded: verified) · tests `xterm-color-control/colour/osc-four-sets-palette-colour#hash-form` ❌, `xterm-color-control/colour/osc-four-sets-palette-colour#rgb-form` ❌, `xterm-color-control/colour/osc-four-sets-palette-colour#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T093542Z-6700`, single session with resets between cases, recorded 2026-12-19T09:35:42Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b81382d57e90bf0166c3b9669e7410c872f5c08dc6f19528cb40beb2b0ff3bef.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-color-control-colour-osc-ten-eleven-set-default-colours"></a>

## ❌ Changing the terminal's own text and background colours

Apart from the numbered palette, a terminal has a default text colour and a default background, the colours of ordinary uncoloured text. A program can change them, which recolours the whole window at once, and can ask for them; editors ask for the background to decide whether a light or a dark colour theme will be readable.

**What you should see:** The default text colour was changed to yellow and the default background to dark navy blue, so the whole window must show yellow text on navy. Below, the terminal was asked for both; the two "Terminal answered:" lines must read ESC \] 1 0 ; r g b : f f f f / f f f f / 0 0 0 0 ESC \\ and ESC \] 1 1 ; r g b : 0 0 0 0 / 0 0 0 0 / 8 0 8 0 ESC \\, each like the "Correct answer:" line above it. The terminal's usual colours, or other digits, mean the change was ignored.

![Changing the terminal's own text and background colours on st in an isolated X11 window (test demo)](../media/5c/5c5a80f450a29f0ea7a59723f7b7b48f1c62fe5035879ba1d73ec8aff41810cb.png)

**What went wrong**

- Test *foreground*: expected an answer like `ESC ] 1 0 ; r g b : f f f f / 8 8 8 8 / 0 0 0 0 ESC \ (ST terminator)`; it answered `ESC ] 1 0 ; r g b : f f f f / 8 8 8 8 / 0 0 0 0 ESC \`
- Test *background*: expected an answer like `ESC ] 1 1 ; r g b : 1 0 1 0 / 2 0 2 0 / 3 0 3 0 ESC \ (ST terminator)`; it answered `ESC ] 1 1 ; r g b : 1 0 1 0 / 2 0 2 0 / 3 0 3 0 ESC \`
- Test *demo*: expected an answer like `ESC ] 1 0 ; r g b : f f f f / f f f f / 0 0 0 0 ESC \ (ST terminator)`; it answered `ESC ] 1 0 ; r g b : f f f f / f f f f / 0 0 0 0 ESC \`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-color-control/colour/osc-ten-eleven-set-default-colours/README.md)

<sub>`xterm-color-control/colour/osc-ten-eleven-set-default-colours` · status Awaiting re-verification (recorded: verified) · tests `xterm-color-control/colour/osc-ten-eleven-set-default-colours#foreground` ❌, `xterm-color-control/colour/osc-ten-eleven-set-default-colours#background` ❌, `xterm-color-control/colour/osc-ten-eleven-set-default-colours#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T093542Z-6700`, single session with resets between cases, recorded 2026-12-19T09:35:42Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment b81382d57e90bf0166c3b9669e7410c872f5c08dc6f19528cb40beb2b0ff3bef.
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
| xterm-color-control | — (0/3, n<10) | 100% (3/3) | 3 | 0 | 3 | 0 | 0 | 0 | 0 | 0 |
| xterm-color-control (own) | — (0/3, n<10) | 100% (3/3) | 3 | 0 | 3 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-color-control | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-color-control (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T093542Z-6700`: single session with resets between cases · no level limit · 3 behaviours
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
