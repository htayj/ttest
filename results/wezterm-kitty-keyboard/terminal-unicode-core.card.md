# How WezTerm with the kitty keyboard protocol turned on did against Terminal Unicode Core (DEC mode 2027 grapheme clustering)

The same WezTerm program as the default WezTerm subject, on a private display with a fixed font and a fresh configuration, except that its configuration turns on enable\_kitty\_keyboard. WezTerm leaves that protocol off unless asked, so this subject shows what WezTerm does when it is enabled. Results here are never merged with the default WezTerm subject.

The newest results recorded outcomes for 7 behaviours: 7 fail.

<sub>Verification of the rules themselves: 7 draft.</sub>

<sub>ttest scorecard · terminal `wezterm-kitty-keyboard` 0-unstable-2026-11-08 · standard `terminal-unicode-core`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 7 behaviours in [Terminal Unicode Core (DEC mode 2027 grapheme clustering)](../../library/README.md#terminal-unicode-core).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Adding accents does not advance the cursor](#terminal-unicode-core-width-clusters) | With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. |
| ❌ fail | [The cluster switch reports off after disabling](#terminal-unicode-core-width-disable) | The program changes the cluster switch, asks the terminal for its state, and displays the answer. |
| ❌ fail | [The cluster switch reports on after enabling](#terminal-unicode-core-width-enable) | The program changes the cluster switch, asks the terminal for its state, and displays the answer. |
| ❌ fail | [Moving back replaces a cluster instead of extending it](#terminal-unicode-core-width-overwrite) | With the cluster switch on, an accented a is drawn and the cursor is moved back to its start. |
| ❌ fail | [Text presentation does not narrow a wide watch](#terminal-unicode-core-width-vs15) | With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. |
| ❌ fail | [Emoji presentation expands a heart to two cells](#terminal-unicode-core-width-vs16) | With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. |
| ❌ fail | [A joined emoji stays two cells wide](#terminal-unicode-core-width-zwj) | With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. |

## Bounded Unicode width samples

Compared against Unicode 18.0.0; terminal Unicode version unknown. 4 selected standard/sample pairs, 286 eligible manifest samples, 44 oracle-only exclusions; 512 candidate budget. This is not exhaustive Unicode compliance. Agreement is among observed selected samples; observability is among selected samples. Core and wcwidth expectations are counted separately.

| standard | category | sample agreement | observed |
|---|---|---|---|
| terminal-unicode-core | emoji-zwj | 0/0 | 0/1 |
| terminal-unicode-core | multiple-marks | 0/0 | 0/1 |
| terminal-unicode-core | variation | 0/0 | 0/2 |

<a id="terminal-unicode-core-width-clusters"></a>

## ❌ Adding accents does not advance the cursor

With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. Expected advance is the number of occupied cells; Observed advance reports how many cells the complete sample moved the cursor. The codepoint line identifies invisible selectors and joiners.

**What you should see:** The sample begins under 0 on the ruler. Observed advance should equal Expected advance. Missing emoji artwork is not an advance failure.

![Adding accents does not advance the cursor on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/78/78b420dee5228a62d116338ab79d7cc0c273ecbf42b9643f124f5a0cfaf67cf7.png)

**What went wrong**

- Test *scored*: expected the terminal to report mode `?2027` as set; it said the mode is permanently set
- Test *demo*: expected the terminal to report mode `?2027` as set; it said the mode is permanently set

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/terminal-unicode-core/width/clusters/README.md)

<sub>`terminal-unicode-core/width/clusters` · status draft · tests `terminal-unicode-core/width/clusters#scored` ❌, `terminal-unicode-core/width/clusters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T114143Z-308c`, single session with resets between cases, recorded 2026-12-19T11:41:43Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d418dc50cccc8580fbd64c5b48696edd669256f8865641088ec19ce16487d340.
- Exact check for test `terminal-unicode-core/width/clusters#scored`: expected `(:MODE (:DEC 2027) :SET)`; observed `(:MODE (:DEC 2027) :PERMANENTLY-SET 3)`
- Exact check for test `terminal-unicode-core/width/clusters#demo`: expected `(:MODE (:DEC 2027) :SET)`; observed `(:MODE (:DEC 2027) :PERMANENTLY-SET 3)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="terminal-unicode-core-width-disable"></a>

## ❌ The cluster switch reports off after disabling

The program changes the cluster switch, asks the terminal for its state, and displays the answer. This tests the switch report, not any text-rendering promise while the switch is off.

**What you should see:** The Observed state line should say ?2027 is reset (2).

![The cluster switch reports off after disabling on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/d1/d174521a5eedb003645491d9fb429e161cb7c43bdd50edee2e0e0baadc9e76c0.png)

**What went wrong**

- Test *scored*: expected the terminal to report mode `?2027` as set; it said the mode is permanently set
- Test *demo*: expected the terminal to report mode `?2027` as set; it said the mode is permanently set

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/terminal-unicode-core/width/disable/README.md)

<sub>`terminal-unicode-core/width/disable` · status draft · tests `terminal-unicode-core/width/disable#scored` ❌, `terminal-unicode-core/width/disable#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T114143Z-308c`, single session with resets between cases, recorded 2026-12-19T11:41:43Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d418dc50cccc8580fbd64c5b48696edd669256f8865641088ec19ce16487d340.
- Exact check for test `terminal-unicode-core/width/disable#scored`: expected `(:MODE (:DEC 2027) :SET)`; observed `(:MODE (:DEC 2027) :PERMANENTLY-SET 3)`
- Exact check for test `terminal-unicode-core/width/disable#demo`: expected `(:MODE (:DEC 2027) :SET)`; observed `(:MODE (:DEC 2027) :PERMANENTLY-SET 3)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="terminal-unicode-core-width-enable"></a>

## ❌ The cluster switch reports on after enabling

The program changes the cluster switch, asks the terminal for its state, and displays the answer. This tests the switch report, not any text-rendering promise while the switch is off.

**What you should see:** The Observed state line should say ?2027 is set (1).

![The cluster switch reports on after enabling on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/ed/edf2bd4303490f3a46f3d5bb672646d6d0904a9fdfc0a0f40c48dd8d6bc48452.png)

**What went wrong**

- Test *scored*: expected the terminal to report mode `?2027` as set; it said the mode is permanently set
- Test *demo*: expected the terminal to report mode `?2027` as set; it said the mode is permanently set

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/terminal-unicode-core/width/enable/README.md)

<sub>`terminal-unicode-core/width/enable` · status draft · tests `terminal-unicode-core/width/enable#scored` ❌, `terminal-unicode-core/width/enable#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T114143Z-308c`, single session with resets between cases, recorded 2026-12-19T11:41:43Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d418dc50cccc8580fbd64c5b48696edd669256f8865641088ec19ce16487d340.
- Exact check for test `terminal-unicode-core/width/enable#scored`: expected `(:MODE (:DEC 2027) :SET)`; observed `(:MODE (:DEC 2027) :PERMANENTLY-SET 3)`
- Exact check for test `terminal-unicode-core/width/enable#demo`: expected `(:MODE (:DEC 2027) :SET)`; observed `(:MODE (:DEC 2027) :PERMANENTLY-SET 3)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="terminal-unicode-core-width-overwrite"></a>

## ❌ Moving back replaces a cluster instead of extending it

With the cluster switch on, an accented a is drawn and the cursor is moved back to its start. Printing B must replace that cluster rather than adding B to the old cluster. The scored check reads the stored cell, not just the cursor advance.

**What you should see:** A single B should appear at row 10 column 10, below ruler position 0, without the old accent. The cursor should end at row 10 column 11.

![Moving back replaces a cluster instead of extending it on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/27/27b51b91113302b510f591f6d11dff6cc0534e867716789e4169a9a87b82857b.png)

**What went wrong**

- Test *scored*: expected the terminal to report mode `?2027` as set; it said the mode is permanently set
- Test *demo*: expected the terminal to report mode `?2027` as set; it said the mode is permanently set

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/terminal-unicode-core/width/overwrite/README.md)

<sub>`terminal-unicode-core/width/overwrite` · status draft · tests `terminal-unicode-core/width/overwrite#scored` ❌, `terminal-unicode-core/width/overwrite#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T114143Z-308c`, single session with resets between cases, recorded 2026-12-19T11:41:43Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d418dc50cccc8580fbd64c5b48696edd669256f8865641088ec19ce16487d340.
- Exact check for test `terminal-unicode-core/width/overwrite#scored`: expected `(:MODE (:DEC 2027) :SET)`; observed `(:MODE (:DEC 2027) :PERMANENTLY-SET 3)`
- Exact check for test `terminal-unicode-core/width/overwrite#demo`: expected `(:MODE (:DEC 2027) :SET)`; observed `(:MODE (:DEC 2027) :PERMANENTLY-SET 3)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="terminal-unicode-core-width-vs15"></a>

## ❌ Text presentation does not narrow a wide watch

With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. Expected advance is the number of occupied cells; Observed advance reports the measured cell count after the complete sample. The codepoint line identifies invisible selectors and joiners.

**What you should see:** The watch starts under 0 on the ruler. Expected and observed advance should both be 2 cells, and mode 2027 should be on (1 or 3). Missing emoji artwork is not an advance failure.

![Text presentation does not narrow a wide watch on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/e4/e480d4bc7f8efc404f9b287738b88c1c4296e2af01b9b9b1654ca21e389999b5.png)

**What went wrong**

- Test *scored*: expected the terminal to report mode `?2027` as set; it said the mode is permanently set
- Test *demo*: expected the terminal to report mode `?2027` as set; it said the mode is permanently set

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/terminal-unicode-core/width/vs15/README.md)

<sub>`terminal-unicode-core/width/vs15` · status draft · tests `terminal-unicode-core/width/vs15#scored` ❌, `terminal-unicode-core/width/vs15#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T114143Z-308c`, single session with resets between cases, recorded 2026-12-19T11:41:43Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d418dc50cccc8580fbd64c5b48696edd669256f8865641088ec19ce16487d340.
- Exact check for test `terminal-unicode-core/width/vs15#scored`: expected `(:MODE (:DEC 2027) :SET)`; observed `(:MODE (:DEC 2027) :PERMANENTLY-SET 3)`
- Exact check for test `terminal-unicode-core/width/vs15#demo`: expected `(:MODE (:DEC 2027) :SET)`; observed `(:MODE (:DEC 2027) :PERMANENTLY-SET 3)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="terminal-unicode-core-width-vs16"></a>

## ❌ Emoji presentation expands a heart to two cells

With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. Expected advance is the number of occupied cells; Observed advance reports how many cells the complete sample moved the cursor. The codepoint line identifies invisible selectors and joiners.

**What you should see:** The sample begins under 0 on the ruler. Observed advance should equal Expected advance. Missing emoji artwork is not an advance failure.

![Emoji presentation expands a heart to two cells on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/be/beb5efd0c63dfe7464d948d01bbe44e79f7d2c42f5618a8efc8fe9a3a405b199.png)

**What went wrong**

- Test *scored*: expected the terminal to report mode `?2027` as set; it said the mode is permanently set
- Test *demo*: expected the terminal to report mode `?2027` as set; it said the mode is permanently set

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/terminal-unicode-core/width/vs16/README.md)

<sub>`terminal-unicode-core/width/vs16` · status draft · tests `terminal-unicode-core/width/vs16#scored` ❌, `terminal-unicode-core/width/vs16#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T114143Z-308c`, single session with resets between cases, recorded 2026-12-19T11:41:43Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d418dc50cccc8580fbd64c5b48696edd669256f8865641088ec19ce16487d340.
- Exact check for test `terminal-unicode-core/width/vs16#scored`: expected `(:MODE (:DEC 2027) :SET)`; observed `(:MODE (:DEC 2027) :PERMANENTLY-SET 3)`
- Exact check for test `terminal-unicode-core/width/vs16#demo`: expected `(:MODE (:DEC 2027) :SET)`; observed `(:MODE (:DEC 2027) :PERMANENTLY-SET 3)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="terminal-unicode-core-width-zwj"></a>

## ❌ A joined emoji stays two cells wide

With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. Expected advance is the number of occupied cells; Observed advance reports how many cells the complete sample moved the cursor. The codepoint line identifies invisible selectors and joiners.

**What you should see:** The sample begins under 0 on the ruler. Observed advance should equal Expected advance. Missing emoji artwork is not an advance failure.

![A joined emoji stays two cells wide on WezTerm with the kitty keyboard protocol turned on (test demo)](../media/ce/ced6e0a7d9bbd8ee57b0efd1c66a0ee996cf6a433686a004c1f41f180979dc35.png)

**What went wrong**

- Test *scored*: expected the terminal to report mode `?2027` as set; it said the mode is permanently set
- Test *demo*: expected the terminal to report mode `?2027` as set; it said the mode is permanently set

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/terminal-unicode-core/width/zwj/README.md)

<sub>`terminal-unicode-core/width/zwj` · status draft · tests `terminal-unicode-core/width/zwj#scored` ❌, `terminal-unicode-core/width/zwj#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T114143Z-308c`, single session with resets between cases, recorded 2026-12-19T11:41:43Z.
- Terminal `wezterm-kitty-keyboard 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d418dc50cccc8580fbd64c5b48696edd669256f8865641088ec19ce16487d340.
- Exact check for test `terminal-unicode-core/width/zwj#scored`: expected `(:MODE (:DEC 2027) :SET)`; observed `(:MODE (:DEC 2027) :PERMANENTLY-SET 3)`
- Exact check for test `terminal-unicode-core/width/zwj#demo`: expected `(:MODE (:DEC 2027) :SET)`; observed `(:MODE (:DEC 2027) :PERMANENTLY-SET 3)`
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
| terminal-unicode-core | — (0/7, n<10) | 100% (7/7) | 7 | 0 | 7 | 0 | 0 | 0 | 0 | 0 |
| terminal-unicode-core (own) | — (0/7, n<10) | 100% (7/7) | 7 | 0 | 7 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| terminal-unicode-core | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| terminal-unicode-core (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T114143Z-308c`: single session with resets between cases · no level limit · 7 behaviours
- device attributes (DA1): `?65;4;6;18;22;52c`
- secondary device attributes (DA2): `>1;277;0c`
- version (XTVERSION): `WezTerm 0-unstable-2026-11-08`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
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
