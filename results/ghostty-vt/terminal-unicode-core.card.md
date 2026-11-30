# How libghostty-vt, Ghostty's terminal library (no window) did against Terminal Unicode Core (DEC mode 2027 grapheme clustering)

The terminal-emulation library from the Ghostty project, driven directly by ttest with no window and no tty. It is not the Ghostty application, so these results say nothing about Ghostty itself. Its pictures are drawn by ttest from the library's screen contents, not screenshots.

The newest results recorded outcomes for 7 behaviours: 6 pass, 1 fail.

<sub>Verification of the rules themselves: 7 draft.</sub>

<sub>ttest scorecard · terminal `ghostty-vt` 0.1.0-unstable-2026-08-06 · standard `terminal-unicode-core`</sub>

This card covers all 7 behaviours in [Terminal Unicode Core (DEC mode 2027 grapheme clustering)](../../library/README.md#terminal-unicode-core).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Adding accents does not advance the cursor](#terminal-unicode-core-width-clusters) | With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. |
| ✅ pass | [The cluster switch reports off after disabling](#terminal-unicode-core-width-disable) | The program changes the cluster switch, asks the terminal for its state, and displays the answer. |
| ✅ pass | [The cluster switch reports on after enabling](#terminal-unicode-core-width-enable) | The program changes the cluster switch, asks the terminal for its state, and displays the answer. |
| ✅ pass | [Moving back replaces a cluster instead of extending it](#terminal-unicode-core-width-overwrite) | With the cluster switch on, an accented a is drawn and the cursor is moved back to its start. |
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

![Adding accents does not advance the cursor on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T205002Z-9e5a/run.lisp.evidence/terminal-unicode-core/width/clusters--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 11, column 1
+--------------------------------------------------------------------------------+
|Adding accents does not advance the cursor                                      |
|                                                                                |
|U+0061 U+0301 U+0308                                                            |
|                                                                                |
|Expected advance: 1 cells; expected cursor: row 10 col 11                       |
|                                                                                |
|                                                                                |
|                                                                                |
|         0123456789ABCDEF                                                       |
|         á̈                                                                      |
|                                                                                |
|                                                                                |
|Observed advance: 1 cells; mode 2027: 1                                         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/terminal-unicode-core/width/clusters/README.md)

<sub>`terminal-unicode-core/width/clusters` · status draft · tests `terminal-unicode-core/width/clusters#scored` ✅, `terminal-unicode-core/width/clusters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T205002Z-9e5a`, reference run, recorded 2026-11-20T20:50:02Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="terminal-unicode-core-width-disable"></a>

## ✅ The cluster switch reports off after disabling

The program changes the cluster switch, asks the terminal for its state, and displays the answer. This tests the switch report, not any text-rendering promise while the switch is off.

**What you should see:** The Observed state line should say ?2027 is reset (2).

![The cluster switch reports off after disabling on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T205002Z-9e5a/run.lisp.evidence/terminal-unicode-core/width/disable--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 4, column 47
+--------------------------------------------------------------------------------+
|The cluster switch reports off after disabling                                  |
|                                                                                |
|                                                                                |
|Observed state: DECRQM says ?2027 is reset (2)                                  |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/terminal-unicode-core/width/disable/README.md)

<sub>`terminal-unicode-core/width/disable` · status draft · tests `terminal-unicode-core/width/disable#scored` ✅, `terminal-unicode-core/width/disable#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T205002Z-9e5a`, reference run, recorded 2026-11-20T20:50:02Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="terminal-unicode-core-width-enable"></a>

## ✅ The cluster switch reports on after enabling

The program changes the cluster switch, asks the terminal for its state, and displays the answer. This tests the switch report, not any text-rendering promise while the switch is off.

**What you should see:** The Observed state line should say ?2027 is set (1).

![The cluster switch reports on after enabling on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T205002Z-9e5a/run.lisp.evidence/terminal-unicode-core/width/enable--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 4, column 45
+--------------------------------------------------------------------------------+
|The cluster switch reports on after enabling                                    |
|                                                                                |
|                                                                                |
|Observed state: DECRQM says ?2027 is set (1)                                    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/terminal-unicode-core/width/enable/README.md)

<sub>`terminal-unicode-core/width/enable` · status draft · tests `terminal-unicode-core/width/enable#scored` ✅, `terminal-unicode-core/width/enable#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T205002Z-9e5a`, reference run, recorded 2026-11-20T20:50:02Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="terminal-unicode-core-width-overwrite"></a>

## ✅ Moving back replaces a cluster instead of extending it

With the cluster switch on, an accented a is drawn and the cursor is moved back to its start. Printing B must replace that cluster rather than adding B to the old cluster. The scored check reads the stored cell, not just the cursor advance.

**What you should see:** A single B should appear at row 10 column 10, below ruler position 0, without the old accent. The cursor should end at row 10 column 11.

![Moving back replaces a cluster instead of extending it on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T205002Z-9e5a/run.lisp.evidence/terminal-unicode-core/width/overwrite--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 15, column 72
+--------------------------------------------------------------------------------+
|Moving back replaces a cluster instead of extending it                          |
|                                                                                |
|                                                                                |
|                                                                                |
|Expected: B replaces accented a; cursor row 10 col 11                           |
|                                                                                |
|                                                                                |
|                                                                                |
|         0123456789ABCDEF                                                       |
|         B                                                                      |
|                                                                                |
|                                                                                |
|Observed cursor (row column): row 10, column 11                                 |
|                                                                                |
|Cell contents need grid readback; this picture is only an illustration.         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/terminal-unicode-core/width/overwrite/README.md)

<sub>`terminal-unicode-core/width/overwrite` · status draft · tests `terminal-unicode-core/width/overwrite#scored` ✅, `terminal-unicode-core/width/overwrite#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T205002Z-9e5a`, reference run, recorded 2026-11-20T20:50:02Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Note from test `terminal-unicode-core/width/overwrite#scored`: Readback: screen grid
- Note from test `terminal-unicode-core/width/overwrite#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="terminal-unicode-core-width-vs15"></a>

## ❌ Text presentation does not narrow a wide watch

With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. Expected advance is the number of occupied cells; Observed advance reports the measured cell count after the complete sample. The codepoint line identifies invisible selectors and joiners.

**What you should see:** The watch starts under 0 on the ruler. Expected and observed advance should both be 2 cells, and mode 2027 should be on (1 or 3). Missing emoji artwork is not an advance failure.

![Text presentation does not narrow a wide watch on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T205002Z-9e5a/run.lisp.evidence/terminal-unicode-core/width/vs15--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 11, column 1
+--------------------------------------------------------------------------------+
|Text presentation does not narrow a wide watch                                  |
|                                                                                |
|U+231A U+FE0E                                                                   |
|                                                                                |
|Expected advance: 2 cells; expected cursor: row 10 col 12                       |
|                                                                                |
|                                                                                |
|                                                                                |
|         0123456789ABCDEF                                                       |
|         ⌚︎                                                                      |
|                                                                                |
|                                                                                |
|Observed advance: 1 cells; mode 2027: 1                                         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *scored*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 1
- Test *demo*: expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 1

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/terminal-unicode-core/width/vs15/README.md)

<sub>`terminal-unicode-core/width/vs15` · status draft · tests `terminal-unicode-core/width/vs15#scored` ❌, `terminal-unicode-core/width/vs15#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T205002Z-9e5a`, reference run, recorded 2026-11-20T20:50:02Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="terminal-unicode-core-width-vs16"></a>

## ✅ Emoji presentation expands a heart to two cells

With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. Expected advance is the number of occupied cells; Observed advance reports how many cells the complete sample moved the cursor. The codepoint line identifies invisible selectors and joiners.

**What you should see:** The sample begins under 0 on the ruler. Observed advance should equal Expected advance. Missing emoji artwork is not an advance failure.

![Emoji presentation expands a heart to two cells on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T205002Z-9e5a/run.lisp.evidence/terminal-unicode-core/width/vs16--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 11, column 1
+--------------------------------------------------------------------------------+
|Emoji presentation expands a heart to two cells                                 |
|                                                                                |
|U+2764 U+FE0F                                                                   |
|                                                                                |
|Expected advance: 2 cells; expected cursor: row 10 col 12                       |
|                                                                                |
|                                                                                |
|                                                                                |
|         0123456789ABCDEF                                                       |
|         ❤️                                                                     |
|                                                                                |
|                                                                                |
|Observed advance: 2 cells; mode 2027: 1                                         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/terminal-unicode-core/width/vs16/README.md)

<sub>`terminal-unicode-core/width/vs16` · status draft · tests `terminal-unicode-core/width/vs16#scored` ✅, `terminal-unicode-core/width/vs16#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T205002Z-9e5a`, reference run, recorded 2026-11-20T20:50:02Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="terminal-unicode-core-width-zwj"></a>

## ✅ A joined emoji stays two cells wide

With the cluster switch confirmed on, the listed characters are printed below a fixed ruler. Expected advance is the number of occupied cells; Observed advance reports how many cells the complete sample moved the cursor. The codepoint line identifies invisible selectors and joiners.

**What you should see:** The sample begins under 0 on the ruler. Observed advance should equal Expected advance. Missing emoji artwork is not an advance failure.

![A joined emoji stays two cells wide on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T205002Z-9e5a/run.lisp.evidence/terminal-unicode-core/width/zwj--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 11, column 1
+--------------------------------------------------------------------------------+
|A joined emoji stays two cells wide                                             |
|                                                                                |
|U+1F469 U+200D U+1F4BB                                                          |
|                                                                                |
|Expected advance: 2 cells; expected cursor: row 10 col 12                       |
|                                                                                |
|                                                                                |
|                                                                                |
|         0123456789ABCDEF                                                       |
|         👩‍💻                                                                     |
|                                                                                |
|                                                                                |
|Observed advance: 2 cells; mode 2027: 1                                         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/terminal-unicode-core/width/zwj/README.md)

<sub>`terminal-unicode-core/width/zwj` · status draft · tests `terminal-unicode-core/width/zwj#scored` ✅, `terminal-unicode-core/width/zwj#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T205002Z-9e5a`, reference run, recorded 2026-11-20T20:50:02Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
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
| terminal-unicode-core | — (6/7, n<10) | 100% (7/7) | 7 | 6 | 1 | 0 | 0 | 0 | 0 | 0 |
| terminal-unicode-core (own) | — (6/7, n<10) | 100% (7/7) | 7 | 6 | 1 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| terminal-unicode-core | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| terminal-unicode-core (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-11-20T205002Z-9e5a`: reference run · no level limit · 7 behaviours
- device attributes (DA1): `?62;22c`
- secondary device attributes (DA2): `>1;0;0c`
- version (XTVERSION): `libghostty`
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- ttest reads the screen contents straight from the terminal library, so screen-content checks need no report from the terminal.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.

</details>
