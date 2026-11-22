# How libghostty-vt, Ghostty's terminal library (no window) did against kitty terminal protocol extensions

The terminal-emulation library from the Ghostty project, driven directly by ttest with no window and no tty. It is not the Ghostty application, so these results say nothing about Ghostty itself. Its pictures are drawn by ttest from the library's screen contents, not screenshots.

This run recorded outcomes for 2 behaviours: 2 fail.

<sub>ttest scorecard · terminal `ghostty-vt` 0.1.0-unstable-2026-08-06 · standard `kitty`</sub>

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Turning off bold without turning off faint](#kitty-sgr-sgr-221-resets-only-bold) | Bold makes text heavier and faint makes it dimmer. |
| ❌ fail | [Turning off faint without turning off bold](#kitty-sgr-sgr-222-resets-only-faint) | Bold makes text heavier and faint makes it dimmer. |

<a id="kitty-sgr-sgr-221-resets-only-bold"></a>

## ❌ Turning off bold without turning off faint

Bold makes text heavier and faint makes it dimmer. A program can combine the two. This kitty extension lets it remove just bold while keeping faint, instead of removing both styles together.

**What you should see:** Row 5 shows a directly selected FAINT sample. Row 7 shows the same word after both styles were selected and only bold was removed. Both samples should look alike: dim but not heavy. Row 9 is a plain sample for comparison. The small coded reply near the bottom reports style state; it is not proof of the pixels.

![Turning off bold without turning off faint on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203001Z-b65d/run.lisp.evidence/kitty/sgr/sgr-221-resets-only-bold--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 15, column 46
+--------------------------------------------------------------------------------+
|Turning off bold without turning off faint                                      |
|                                                                                |
|                                                                                |
|Directly selected faint:                                                        |
|FAINT SAMPLE                                                                    |
|Both styles, then remove only bold:                                             |
|FAINT SAMPLE                                                                    |
|                                                                                |
|PLAIN SAMPLE                                                                    |
|                                                                                |
|Rows 5 and 7 should match. Row 9 has neither intensity style.                   |
|                                                                                |
|Expected state: only SGR 2 (faint); reply is state, not appearance.             |
|                                                                                |
|Observed state: ESC P 1 $ r 0 ; 1 ; 2 m ESC \                                   |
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

- Test *scored*: expected an answer like `ESC P … ESC \`; it answered `ESC P 1 $ r 0 ; 1 ; 2 m ESC \`
- Test *demo*: expected an answer like `ESC P … ESC \`; it answered `ESC P 1 $ r 0 ; 1 ; 2 m ESC \`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty/sgr/sgr-221-resets-only-bold/README.md)

<sub>`kitty/sgr/sgr-221-resets-only-bold` · status verified · tests `kitty/sgr/sgr-221-resets-only-bold#scored` ❌, `kitty/sgr/sgr-221-resets-only-bold#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203001Z-b65d`, reference run, recorded 2026-11-20T20:30:01Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="kitty-sgr-sgr-222-resets-only-faint"></a>

## ❌ Turning off faint without turning off bold

Bold makes text heavier and faint makes it dimmer. A program can combine the two. This kitty extension lets it remove just faint while keeping bold, instead of removing both styles together.

**What you should see:** Row 5 shows a directly selected BOLD sample. Row 7 shows the same word after both styles were selected and only faint was removed. Both samples should look alike: heavy but not dim. Row 9 is a plain sample for comparison. The small coded reply near the bottom reports style state; it is not proof of the pixels.

![Turning off faint without turning off bold on libghostty-vt, Ghostty's terminal library (no window) (test demo)](references/2026-11-20T203001Z-b65d/run.lisp.evidence/kitty/sgr/sgr-222-resets-only-faint--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 15, column 46
+--------------------------------------------------------------------------------+
|Turning off faint without turning off bold                                      |
|                                                                                |
|                                                                                |
|Directly selected bold:                                                         |
|BOLD SAMPLE                                                                     |
|Both styles, then remove only faint:                                            |
|BOLD SAMPLE                                                                     |
|                                                                                |
|PLAIN SAMPLE                                                                    |
|                                                                                |
|Rows 5 and 7 should match. Row 9 has neither intensity style.                   |
|                                                                                |
|Expected state: only SGR 1 (bold); reply is state, not appearance.              |
|                                                                                |
|Observed state: ESC P 1 $ r 0 ; 1 ; 2 m ESC \                                   |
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

- Test *scored*: expected an answer like `ESC P … ESC \`; it answered `ESC P 1 $ r 0 ; 1 ; 2 m ESC \`
- Test *demo*: expected an answer like `ESC P … ESC \`; it answered `ESC P 1 $ r 0 ; 1 ; 2 m ESC \`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty/sgr/sgr-222-resets-only-faint/README.md)

<sub>`kitty/sgr/sgr-222-resets-only-faint` · status verified · tests `kitty/sgr/sgr-222-resets-only-faint#scored` ❌, `kitty/sgr/sgr-222-resets-only-faint#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-20T203001Z-b65d`, reference run, recorded 2026-11-20T20:30:01Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **headline set** counts only behaviours whose sources have been checked and verified; the **provisional set** also counts behaviours still being verified, so it is less certain. Neither set counts behaviours awaiting re-verification.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

### Headline set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty | — (0/2, n<10) | 100% (2/2) | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |
| kitty (own) | — (0/2, n<10) | 100% (2/2) | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty | — (0/2, n<10) | 100% (2/2) | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |
| kitty (own) | — (0/2, n<10) | 100% (2/2) | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |

### Probe

| | |
|---|---|
| device attributes (DA1) | `?62;22c` |
| secondary device attributes (DA2) | `>1;0;0c` |
| version (XTVERSION) | `libghostty` |
| screen size | 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is |
| DEC level claimed on the wire | Level 2 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:answered` |
| cursor and tab-stop report (DECRQPSR) | `:unanswered` |
| xterm policy (OSC 60/61) | `nil` |
| screen checksum (DECRQCRA) | `:unanswered` |

<details><summary>About this capture</summary>

- Run `2026-11-20T203001Z-b65d`, reference run, recorded 2026-11-20T20:30:01Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `fb15ffbb33a5f3fae8afcbb73449ec4a941aea3f`
- Legacy capture: rendering environment unpinned.

</details>

**How ttest looked at the terminal**

- ttest reads the screen contents straight from the terminal library, so screen-content checks need no report from the terminal.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
