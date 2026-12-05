# How Ghostty GUI in an isolated X11 window did against Terminal Unicode Core (DEC mode 2027 grapheme clustering)

Ghostty GUI running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 7 behaviours: 5 pass, 1 fail, 1 unobservable. Of the unobservable ones: 1 not checked yet.

<sub>Verification of the rules themselves: 7 draft.</sub>

<sub>ttest scorecard · terminal `ghostty` 1.4.0 · standard `terminal-unicode-core`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 7 behaviours in [Terminal Unicode Core (DEC mode 2027 grapheme clustering)](../../library/README.md#terminal-unicode-core).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Adding accents does not advance the cursor](#terminal-unicode-core-width-clusters) | With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. |
| ✅ pass | [The cluster switch reports off after disabling](#terminal-unicode-core-width-disable) | The program changes the cluster switch, asks the terminal for its state, and displays the answer. |
| ✅ pass | [The cluster switch reports on after enabling](#terminal-unicode-core-width-enable) | The program changes the cluster switch, asks the terminal for its state, and displays the answer. |
| ❔ not checked yet | [Moving back replaces a cluster instead of extending it](#terminal-unicode-core-width-overwrite) | With the cluster switch on, an accented a is drawn and the cursor is moved back to its start.<br>*The test could not read the screen to check this.* |
| ❌ fail | [Text presentation does not narrow a wide watch](#terminal-unicode-core-width-vs15) | With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. |
| ✅ pass | [Emoji presentation expands a heart to two cells](#terminal-unicode-core-width-vs16) | With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. |
| ✅ pass | [A joined emoji stays two cells wide](#terminal-unicode-core-width-zwj) | With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. |

## Bounded Unicode width samples

Compared against Unicode 18.0.0; terminal Unicode version unknown. 4 selected standard/sample pairs, 286 eligible manifest samples, 44 oracle-only exclusions; 512 candidate budget. This is not exhaustive Unicode compliance. Agreement is among observed selected samples; observability is among selected samples. Core and wcwidth expectations are counted separately.

| standard | category | sample agreement | observed |
|---|---|---|---|
| terminal-unicode-core | emoji-zwj | 1/1 | 1/1 |
| terminal-unicode-core | multiple-marks | 1/1 | 1/1 |
| terminal-unicode-core | variation | 1/2 | 2/2 |

<a id="terminal-unicode-core-width-clusters"></a>

## ✅ Adding accents does not advance the cursor

With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. Expected advance is the number of occupied cells; Observed advance reports how many cells the complete sample moved the cursor. The codepoint line identifies invisible selectors and joiners.

**What you should see:** The sample begins under 0 on the ruler. Observed advance should equal Expected advance. Missing emoji artwork is not an advance failure.

![Adding accents does not advance the cursor on Ghostty GUI in an isolated X11 window (test demo)](pairs/2026-11-20T191011Z-358f/run.lisp.evidence/2026-11-20T191011Z-358f/1/2/captures/terminal-unicode-core-width-clusters--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/terminal-unicode-core/width/clusters/README.md)

<sub>`terminal-unicode-core/width/clusters` · status draft · tests `terminal-unicode-core/width/clusters#scored` ✅, `terminal-unicode-core/width/clusters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T191011Z-358f`, primary cold run of a paired acquisition, recorded 2026-11-20T19:10:11Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment ba2551bfd37ba87ce459e69b3f227fa1fe7d2a8cb3b62e986b7401b561763c4b.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="terminal-unicode-core-width-disable"></a>

## ✅ The cluster switch reports off after disabling

The program changes the cluster switch, asks the terminal for its state, and displays the answer. This tests the switch report, not any text-rendering promise while the switch is off.

**What you should see:** The Observed state line should say ?2027 is reset (2).

![The cluster switch reports off after disabling on Ghostty GUI in an isolated X11 window (test demo)](pairs/2026-11-20T191011Z-358f/run.lisp.evidence/2026-11-20T191011Z-358f/1/4/captures/terminal-unicode-core-width-disable--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/terminal-unicode-core/width/disable/README.md)

<sub>`terminal-unicode-core/width/disable` · status draft · tests `terminal-unicode-core/width/disable#scored` ✅, `terminal-unicode-core/width/disable#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T191011Z-358f`, primary cold run of a paired acquisition, recorded 2026-11-20T19:10:11Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment ba2551bfd37ba87ce459e69b3f227fa1fe7d2a8cb3b62e986b7401b561763c4b.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="terminal-unicode-core-width-enable"></a>

## ✅ The cluster switch reports on after enabling

The program changes the cluster switch, asks the terminal for its state, and displays the answer. This tests the switch report, not any text-rendering promise while the switch is off.

**What you should see:** The Observed state line should say ?2027 is set (1).

![The cluster switch reports on after enabling on Ghostty GUI in an isolated X11 window (test demo)](pairs/2026-11-20T191011Z-358f/run.lisp.evidence/2026-11-20T191011Z-358f/1/6/captures/terminal-unicode-core-width-enable--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/terminal-unicode-core/width/enable/README.md)

<sub>`terminal-unicode-core/width/enable` · status draft · tests `terminal-unicode-core/width/enable#scored` ✅, `terminal-unicode-core/width/enable#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T191011Z-358f`, primary cold run of a paired acquisition, recorded 2026-11-20T19:10:11Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment ba2551bfd37ba87ce459e69b3f227fa1fe7d2a8cb3b62e986b7401b561763c4b.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="terminal-unicode-core-width-overwrite"></a>

## ❔ Moving back replaces a cluster instead of extending it

With the cluster switch on, an accented a is drawn and the cursor is moved back to its start. Printing B must replace that cluster rather than adding B to the old cluster. The scored check reads the stored cell, not just the cursor advance.

**What you should see:** A single B should appear at row 10 column 10, below ruler position 0, without the old accent. The cursor should end at row 10 column 11.

![Moving back replaces a cluster instead of extending it on Ghostty GUI in an isolated X11 window (test demo)](pairs/2026-12-01T140551Z-1425/run.lisp.evidence/2026-12-01T140551Z-1425/1/2/captures/terminal-unicode-core-width-overwrite--demo.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not read the screen to check this
- Test *demo*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/terminal-unicode-core/width/overwrite/README.md)

<sub>`terminal-unicode-core/width/overwrite` · status draft · tests `terminal-unicode-core/width/overwrite#scored` ❔, `terminal-unicode-core/width/overwrite#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T140551Z-1425`, primary cold run of a paired acquisition, recorded 2026-12-01T14:05:51Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `bff5491505e027923a9441e818704991aac416fb`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 2f54174dfced0ecf6fc5c3b081176598b5b0ec7f3a1b9dec1c9b4c5fec6f6f00.
- Note from test `terminal-unicode-core/width/overwrite#scored`: no route: needs one of :grid
- Note from test `terminal-unicode-core/width/overwrite#demo`: no route: needs one of :grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="terminal-unicode-core-width-vs15"></a>

## ❌ Text presentation does not narrow a wide watch

With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. Expected advance is the number of occupied cells; Observed advance reports the measured cell count after the complete sample. The codepoint line identifies invisible selectors and joiners.

**What you should see:** The watch starts under 0 on the ruler. Expected and observed advance should both be 2 cells, and mode 2027 should be on (1 or 3). Missing emoji artwork is not an advance failure.

![Text presentation does not narrow a wide watch on Ghostty GUI in an isolated X11 window (test demo)](pairs/2026-11-20T191011Z-358f/run.lisp.evidence/2026-11-20T191011Z-358f/1/10/captures/terminal-unicode-core-width-vs15--demo.png)

**What went wrong**

- Test *scored*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 1
- Test *demo*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 1

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/terminal-unicode-core/width/vs15/README.md)

<sub>`terminal-unicode-core/width/vs15` · status draft · tests `terminal-unicode-core/width/vs15#scored` ❌, `terminal-unicode-core/width/vs15#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T191011Z-358f`, primary cold run of a paired acquisition, recorded 2026-11-20T19:10:11Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment ba2551bfd37ba87ce459e69b3f227fa1fe7d2a8cb3b62e986b7401b561763c4b.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="terminal-unicode-core-width-vs16"></a>

## ✅ Emoji presentation expands a heart to two cells

With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. Expected advance is the number of occupied cells; Observed advance reports how many cells the complete sample moved the cursor. The codepoint line identifies invisible selectors and joiners.

**What you should see:** The sample begins under 0 on the ruler. Observed advance should equal Expected advance. Missing emoji artwork is not an advance failure.

![Emoji presentation expands a heart to two cells on Ghostty GUI in an isolated X11 window (test demo)](pairs/2026-11-20T191011Z-358f/run.lisp.evidence/2026-11-20T191011Z-358f/1/12/captures/terminal-unicode-core-width-vs16--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/terminal-unicode-core/width/vs16/README.md)

<sub>`terminal-unicode-core/width/vs16` · status draft · tests `terminal-unicode-core/width/vs16#scored` ✅, `terminal-unicode-core/width/vs16#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T191011Z-358f`, primary cold run of a paired acquisition, recorded 2026-11-20T19:10:11Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment ba2551bfd37ba87ce459e69b3f227fa1fe7d2a8cb3b62e986b7401b561763c4b.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="terminal-unicode-core-width-zwj"></a>

## ✅ A joined emoji stays two cells wide

With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. Expected advance is the number of occupied cells; Observed advance reports how many cells the complete sample moved the cursor. The codepoint line identifies invisible selectors and joiners.

**What you should see:** The sample begins under 0 on the ruler. Observed advance should equal Expected advance. Missing emoji artwork is not an advance failure.

![A joined emoji stays two cells wide on Ghostty GUI in an isolated X11 window (test demo)](pairs/2026-11-20T191011Z-358f/run.lisp.evidence/2026-11-20T191011Z-358f/1/14/captures/terminal-unicode-core-width-zwj--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/terminal-unicode-core/width/zwj/README.md)

<sub>`terminal-unicode-core/width/zwj` · status draft · tests `terminal-unicode-core/width/zwj#scored` ✅, `terminal-unicode-core/width/zwj#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T191011Z-358f`, primary cold run of a paired acquisition, recorded 2026-11-20T19:10:11Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment ba2551bfd37ba87ce459e69b3f227fa1fe7d2a8cb3b62e986b7401b561763c4b.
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
| terminal-unicode-core | — (5/6, n<10) | 85.7% (6/7) | 7 | 5 | 1 | 0 | 0 | 1 | 0 | 0 |
| terminal-unicode-core (own) | — (5/6, n<10) | 85.7% (6/7) | 7 | 5 | 1 | 0 | 0 | 1 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| terminal-unicode-core | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| terminal-unicode-core (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-12-01T140551Z-1425`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;22;52c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `ghostty 1.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-11-20T191011Z-358f`: primary cold run of a paired acquisition · no level limit · 6 behaviours
- device attributes (DA1): `?62;22;52c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `ghostty 1.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.

</details>
