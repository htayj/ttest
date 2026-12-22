# How Genuine VT100 firmware (emulated) did against XTerm palette and dynamic colour control (OSC 4/5/6, 10-19, 104-119, XTPUSHCOLORS)

terminal-simulator running DEC's original VT100 firmware on an emulated VT100 board, a base VT100 without the Advanced Video Option. It is an emulator, not the physical terminal, and its picture comes through a CRT effect, so it is slightly curved and glows. ttest uses it only as the original to compare with, never scores it as a product.

The newest results recorded outcomes for 3 behaviours: 3 unsupported.

<sub>Verification of the rules themselves: 3 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `terminal-simulator-vt100` 0-unstable-2024-03-03 · standard `xterm-color-control`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 3 behaviours in [XTerm palette and dynamic colour control (OSC 4/5/6, 10-19, 104-119, XTPUSHCOLORS)](../../library/README.md#xterm-color-control).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| 🚫 unsupported | [Asking what colour a palette entry really is](#xterm-color-control-colour-osc-four-reports-palette-colour) | The basic colours that programs ask for by number, such as "red", look different on every terminal, because each has its own palette and users change it. |
| 🚫 unsupported | [Changing a colour of the terminal's palette](#xterm-color-control-colour-osc-four-sets-palette-colour) | A program can redefine a colour of the terminal's palette, for example so that "red" becomes a softer shade that suits its theme. |
| 🚫 unsupported | [Changing the terminal's own text and background colours](#xterm-color-control-colour-osc-ten-eleven-set-default-colours) | Apart from the numbered palette, a terminal has a default text colour and a default background, the colours of ordinary uncoloured text. |

<a id="xterm-color-control-colour-osc-four-reports-palette-colour"></a>

## 🚫 Asking what colour a palette entry really is

The basic colours that programs ask for by number, such as "red", look different on every terminal, because each has its own palette and users change it. A program can ask what colour an entry really is, for example to pick text colours that stay readable, or to save the palette before changing it and put it back later.

**What you should see:** The terminal was asked what colour entry 1 of its palette is (the colour programs get when they ask for red). The line "Terminal answered:" must start like the line "Correct answer:" above it, ESC \] 4 ; 1 ; r g b :, followed by three groups of hexadecimal digits for red, green and blue, and end with ESC \\. xterm's default red is c d c d / 0 0 0 0 / 0 0 0 0; other terminals have other reds. "(no answer)" means the terminal does not tell.

![Asking what colour a palette entry really is on Genuine VT100 firmware (emulated) (test demo)](../media/99/99cd22dd43d542b63b767a336bfd8c28fbaffcee235903efe9fa339f3ae0ba43.png)

**What went wrong**

- Test *colour-one*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *bel-terminator*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *colour-two-hundred*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-color-control/colour/osc-four-reports-palette-colour/README.md)

<sub>`xterm-color-control/colour/osc-four-reports-palette-colour` · status Awaiting re-verification (recorded: verified) · tests `xterm-color-control/colour/osc-four-reports-palette-colour#colour-one` 🚫, `xterm-color-control/colour/osc-four-reports-palette-colour#bel-terminator` 🚫, `xterm-color-control/colour/osc-four-reports-palette-colour#colour-two-hundred` 🚫, `xterm-color-control/colour/osc-four-reports-palette-colour#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143737Z-e4cb`, single session with resets between cases, recorded 2026-12-19T14:37:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `xterm-color-control/colour/osc-four-reports-palette-colour#colour-one`: no reply before the sentinel
- Note from test `xterm-color-control/colour/osc-four-reports-palette-colour#bel-terminator`: no reply before the sentinel
- Note from test `xterm-color-control/colour/osc-four-reports-palette-colour#colour-two-hundred`: no reply before the sentinel
- Note from test `xterm-color-control/colour/osc-four-reports-palette-colour#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-color-control-colour-osc-four-sets-palette-colour"></a>

## 🚫 Changing a colour of the terminal's palette

A program can redefine a colour of the terminal's palette, for example so that "red" becomes a softer shade that suits its theme. Everything shown in that colour changes at once, including text already on the screen. Colour-scheme tools and some editors do this, and put the palette back when they finish.

**What you should see:** The sentence on row 6 was written in palette colour 1, normally red, and colour 1 was then changed to a medium blue. The sentence must now be blue, not red. Below, the terminal was asked for colour 1; the line "Terminal answered:" must read ESC \] 4 ; 1 ; r g b : 0 0 0 0 / 8 0 8 0 / f f f f ESC \\, like the line "Correct answer:" above it. Red text, or an answer with other digits, means the colour was not changed.

![Changing a colour of the terminal's palette on Genuine VT100 firmware (emulated) (test demo)](../media/64/64ef0cf4155169d79e13bca756c9d4a819e0f1a7030eaa4d0c82fd9599a29abc.png)

**What went wrong**

- Test *hash-form*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *rgb-form*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-color-control/colour/osc-four-sets-palette-colour/README.md)

<sub>`xterm-color-control/colour/osc-four-sets-palette-colour` · status Awaiting re-verification (recorded: verified) · tests `xterm-color-control/colour/osc-four-sets-palette-colour#hash-form` 🚫, `xterm-color-control/colour/osc-four-sets-palette-colour#rgb-form` 🚫, `xterm-color-control/colour/osc-four-sets-palette-colour#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143737Z-e4cb`, single session with resets between cases, recorded 2026-12-19T14:37:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `xterm-color-control/colour/osc-four-sets-palette-colour#hash-form`: no reply before the sentinel
- Note from test `xterm-color-control/colour/osc-four-sets-palette-colour#rgb-form`: no reply before the sentinel
- Note from test `xterm-color-control/colour/osc-four-sets-palette-colour#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="xterm-color-control-colour-osc-ten-eleven-set-default-colours"></a>

## 🚫 Changing the terminal's own text and background colours

Apart from the numbered palette, a terminal has a default text colour and a default background, the colours of ordinary uncoloured text. A program can change them, which recolours the whole window at once, and can ask for them; editors ask for the background to decide whether a light or a dark colour theme will be readable.

**What you should see:** The default text colour was changed to yellow and the default background to dark navy blue, so the whole window must show yellow text on navy. Below, the terminal was asked for both; the two "Terminal answered:" lines must read ESC \] 1 0 ; r g b : f f f f / f f f f / 0 0 0 0 ESC \\ and ESC \] 1 1 ; r g b : 0 0 0 0 / 0 0 0 0 / 8 0 8 0 ESC \\, each like the "Correct answer:" line above it. The terminal's usual colours, or other digits, mean the change was ignored.

![Changing the terminal's own text and background colours on Genuine VT100 firmware (emulated) (test demo)](../media/7d/7dba68e3b5db179a87749b2f4e958d8f5ef43ace34b21d291c18b7dd0679f67f.png)

**What went wrong**

- Test *foreground*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *background*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/xterm-color-control/colour/osc-ten-eleven-set-default-colours/README.md)

<sub>`xterm-color-control/colour/osc-ten-eleven-set-default-colours` · status Awaiting re-verification (recorded: verified) · tests `xterm-color-control/colour/osc-ten-eleven-set-default-colours#foreground` 🚫, `xterm-color-control/colour/osc-ten-eleven-set-default-colours#background` 🚫, `xterm-color-control/colour/osc-ten-eleven-set-default-colours#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143737Z-e4cb`, single session with resets between cases, recorded 2026-12-19T14:37:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `xterm-color-control/colour/osc-ten-eleven-set-default-colours#foreground`: no reply before the sentinel
- Note from test `xterm-color-control/colour/osc-ten-eleven-set-default-colours#background`: no reply before the sentinel
- Note from test `xterm-color-control/colour/osc-ten-eleven-set-default-colours#demo`: no reply before the sentinel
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
| xterm-color-control | — (0/3, n<10) | 100% (3/3) | 3 | 0 | 0 | 0 | 3 | 0 | 0 | 0 |
| xterm-color-control (own) | — (0/3, n<10) | 100% (3/3) | 3 | 0 | 0 | 0 | 3 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-color-control | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-color-control (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T143737Z-e4cb`: single session with resets between cases · no level limit · 3 behaviours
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
