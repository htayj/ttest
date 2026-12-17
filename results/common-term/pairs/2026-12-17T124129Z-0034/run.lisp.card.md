# How common-term in an isolated X11 window did against kitty terminal graphics protocol (APC G)

common-term, a Common Lisp terminal, running on a private display with its built-in Terminus bitmap font, its own colour palette and its CPU renderer. Screenshots are its own output. common-term declares no standard, so every result here is a cross-check. Asked for its primary device attributes (DA1) it answers CSI ? 1 ; 2 c, which reads as a VT100 with the Advanced Video Option; asked for its secondary device attributes (DA2) it answers CSI &gt; 1 ; 10 ; 0 c, whose first parameter xterm's table reads as a VT220-class terminal. The two replies disagree; both are shown and neither is treated as a claim. Colours are scored as common-term draws them. When asked for its colours it reports different values (it draws dark red as aa0000 but reports 800000, and draws its default text colour as aaaaaa but reports ffffff); the reported values are recorded separately as a finding. The protocol roster does not cover the full DEC or ECMA suites. The separate ECMA-48 cross-check covers cursor-position reports only. The same person owns and maintains ttest and common-term.

This run recorded outcomes for 1 behaviour: 1 unobservable. Of the unobservable ones: 1 not checked yet.

<sub>Verification of the rules themselves: 1 draft.</sub>

<sub>ttest scorecard · terminal `common-term` 0-unstable-2026-11-24-8bfc651 · standard `kitty-graphics-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❔ not checked yet | [Red, green and blue squares on an otherwise blank screen](#kitty-graphics-protocol-graphics-opaque-rgb-placement) | Programs can draw pictures at the text cursor.<br>*The picture has not been compared with an approved picture for this terminal.* |

<a id="kitty-graphics-protocol-graphics-opaque-rgb-placement"></a>

## ❔ Red, green and blue squares on an otherwise blank screen

Programs can draw pictures at the text cursor. This test clears the screen, hides the cursor and puts one solid red, one solid green and one solid blue square in a row, using small raw pictures rather than image files. Nothing else is written on the screen, so the squares carry no labels there; the labelled illustration on this page shows where each one belongs. A reply from the terminal only confirms that it accepted a picture, so the squares themselves are checked.

**What you should see:** In the final rgb-blocks picture the screen is blank apart from three opaque squares, each exactly 16 pixels wide and 16 pixels high, with no scaling or transparency: red with its top-left corner at row 12, column 10; green at row 12, column 20; blue at row 12, column 30. There is no text, no cursor and no picture anywhere else, and any other pixel that changes fails the test. The scoring frames contain a light-and-dark freshness strip on row 18 that is removed from the final picture. The earlier placement-checkpoint capture is preparation evidence; the squares may not have appeared yet.

![Red, green and blue squares on an otherwise blank screen on common-term in an isolated X11 window (test scored)](run.lisp.evidence/2026-12-17T124129Z-0034/1/1/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--scored-placement-checkpoint.png)

![Red, green and blue squares on an otherwise blank screen on common-term in an isolated X11 window (test scored)](run.lisp.evidence/2026-12-17T124129Z-0034/1/1/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--scored-rgb-reference.png)

![Red, green and blue squares on an otherwise blank screen on common-term in an isolated X11 window (test scored)](run.lisp.evidence/2026-12-17T124129Z-0034/1/1/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--scored-rgb-proof.png)

![Red, green and blue squares on an otherwise blank screen on common-term in an isolated X11 window (test scored)](run.lisp.evidence/2026-12-17T124129Z-0034/1/1/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--scored-rgb-blocks.png)

![Red, green and blue squares on an otherwise blank screen on common-term in an isolated X11 window (test demo)](run.lisp.evidence/2026-12-17T124129Z-0034/1/2/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--demo-placement-checkpoint.png)

![Red, green and blue squares on an otherwise blank screen on common-term in an isolated X11 window (test demo)](run.lisp.evidence/2026-12-17T124129Z-0034/1/2/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--demo-rgb-reference.png)

![Red, green and blue squares on an otherwise blank screen on common-term in an isolated X11 window (test demo)](run.lisp.evidence/2026-12-17T124129Z-0034/1/2/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--demo-rgb-proof.png)

![Red, green and blue squares on an otherwise blank screen on common-term in an isolated X11 window (test demo)](run.lisp.evidence/2026-12-17T124129Z-0034/1/2/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--demo-rgb-blocks.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the terminal did not answer the graphics question, but the screen changed, so the test could not tell what it drew
- Test *demo*: the terminal did not answer the graphics question, but the screen changed, so the test could not tell what it drew

**Illustration, not scored:** drawn by ttest, not captured from the terminal. It labels the cell where the top-left corner of each 16 by 16 pixel square belongs; the test itself writes no labels on the terminal's screen.

```
        col 10    col 20    col 30
        v         v         v
row 12  RED       GREEN     BLUE

Every other cell stays blank: no text, no cursor.
```

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/opaque-rgb-placement/README.md)

<sub>`kitty-graphics-protocol/graphics/opaque-rgb-placement` · status draft · tests `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored` ❔, `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T124129Z-0034`, whole run, recorded 2026-12-17T12:41:29Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `c90bb50c048d8f38abb56527b221acfb3183ca57`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 3dce918d7445cbd1916c91e28c894bdbb5435822a4f638961c39206add3c33da.
- Note from test `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored`: Graphics query did not return the expected identified reply
- Note from test `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo`: Graphics query did not return the expected identified reply
- Picture check for snapshot placement-checkpoint: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot rgb-blocks: visual-unconfirmed (The placement is scored against exact RGB rectangles, not against a stored picture.).
- Picture check for snapshot placement-checkpoint: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot rgb-blocks: visual-unconfirmed (The placement is scored against exact RGB rectangles, not against a stored picture.).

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
| kitty-graphics-protocol | — | 0% (0/1) | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| kitty-graphics-protocol (own) | — | — | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-graphics-protocol | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty-graphics-protocol (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Probe

| | |
|---|---|
| device attributes (DA1) | `?1;2c` |
| secondary device attributes (DA2) | `>1;10;0c` |
| version (XTVERSION) | `nerimux lispterm/nerimux-0.4.0` |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level inferred from DA1 (not a declared claim) | Level 1 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:answered` |
| cursor and tab-stop report (DECRQPSR) | `:unanswered` |
| xterm policy (OSC 60/61) | `nil` |
| screen checksum (DECRQCRA) | `:unanswered` |

<details><summary>About this capture</summary>

- Run `2026-12-17T124129Z-0034`, whole run, recorded 2026-12-17T12:41:29Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `c90bb50c048d8f38abb56527b221acfb3183ca57`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 3dce918d7445cbd1916c91e28c894bdbb5435822a4f638961c39206add3c33da.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
