# How st in an isolated X11 window did against kitty terminal graphics protocol (APC G)

st running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

This run recorded outcomes for 1 behaviour: 1 unsupported.

<sub>Verification of the rules themselves: 1 draft.</sub>

<sub>ttest scorecard · terminal `st` 0.9.3 · standard `kitty-graphics-protocol`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| 🚫 unsupported | [Red, green and blue squares on an otherwise blank screen](#kitty-graphics-protocol-graphics-opaque-rgb-placement) | Programs can draw pictures at the text cursor. |

<a id="kitty-graphics-protocol-graphics-opaque-rgb-placement"></a>

## 🚫 Red, green and blue squares on an otherwise blank screen

Programs can draw pictures at the text cursor. This test clears the screen, hides the cursor and puts one solid red, one solid green and one solid blue square in a row, using small raw pictures rather than image files. Nothing else is written on the screen, so the squares carry no labels there; the labelled illustration on this page shows where each one belongs. A reply from the terminal only confirms that it accepted a picture, so the squares themselves are checked.

**What you should see:** In the final rgb-blocks picture the screen is blank apart from three opaque squares, each exactly 16 pixels wide and 16 pixels high, with no scaling or transparency: red with its top-left corner at row 12, column 10; green at row 12, column 20; blue at row 12, column 30. There is no text, no cursor and no picture anywhere else, and any other pixel that changes fails the test. The scoring frames contain a light-and-dark freshness strip on row 18 that is removed from the final picture. The earlier placement-checkpoint capture is preparation evidence; the squares may not have appeared yet.

![Red, green and blue squares on an otherwise blank screen on st in an isolated X11 window (test scored)](run.lisp.evidence/2026-12-17T104731Z-60e8/1/1/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--scored-placement-checkpoint.png)

![Red, green and blue squares on an otherwise blank screen on st in an isolated X11 window (test scored)](run.lisp.evidence/2026-12-17T104731Z-60e8/1/1/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--scored-rgb-reference.png)

![Red, green and blue squares on an otherwise blank screen on st in an isolated X11 window (test scored)](run.lisp.evidence/2026-12-17T104731Z-60e8/1/1/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--scored-rgb-proof.png)

![Red, green and blue squares on an otherwise blank screen on st in an isolated X11 window (test scored)](run.lisp.evidence/2026-12-17T104731Z-60e8/1/1/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--scored-rgb-blocks.png)

![Red, green and blue squares on an otherwise blank screen on st in an isolated X11 window (test demo)](run.lisp.evidence/2026-12-17T104731Z-60e8/1/2/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--demo-placement-checkpoint.png)

![Red, green and blue squares on an otherwise blank screen on st in an isolated X11 window (test demo)](run.lisp.evidence/2026-12-17T104731Z-60e8/1/2/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--demo-rgb-reference.png)

![Red, green and blue squares on an otherwise blank screen on st in an isolated X11 window (test demo)](run.lisp.evidence/2026-12-17T104731Z-60e8/1/2/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--demo-rgb-proof.png)

![Red, green and blue squares on an otherwise blank screen on st in an isolated X11 window (test demo)](run.lisp.evidence/2026-12-17T104731Z-60e8/1/2/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--demo-rgb-blocks.png)

**What went wrong**

- Test *scored*: the terminal did not answer the graphics question, answered the ordinary status question sent straight after it, and nothing on the screen changed, so it does not support this
- Test *demo*: the terminal did not answer the graphics question, answered the ordinary status question sent straight after it, and nothing on the screen changed, so it does not support this

**Illustration, not scored:** drawn by ttest, not captured from the terminal. It labels the cell where the top-left corner of each 16 by 16 pixel square belongs; the test itself writes no labels on the terminal's screen.

```
        col 10    col 20    col 30
        v         v         v
row 12  RED       GREEN     BLUE

Every other cell stays blank: no text, no cursor.
```

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/opaque-rgb-placement/README.md)

<sub>`kitty-graphics-protocol/graphics/opaque-rgb-placement` · status draft · tests `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored` 🚫, `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T104731Z-60e8`, whole run, recorded 2026-12-17T10:47:31Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `79926c90103bbbd6c857992f37519ac7bcf378f0`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 4af4c4724856c3228788d1a85c19612eb8e241a8349aad8b680db9053fbf9005.
- Note from test `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored`: No placement pixels changed and no graphics reply preceded the answered DA1 sentinel
- Note from test `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo`: No placement pixels changed and no graphics reply preceded the answered DA1 sentinel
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

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-graphics-protocol | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| kitty-graphics-protocol (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-graphics-protocol | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty-graphics-protocol (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Probe

| | |
|---|---|
| device attributes (DA1) | `?6c` |
| secondary device attributes (DA2) | — |
| version (XTVERSION) | — |
| screen size | 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is |
| DEC level claimed on the wire | Level 1 |
| mode report (DECRQM) | `:unanswered` |
| setting report (DECRQSS) | `:unanswered` |
| cursor and tab-stop report (DECRQPSR) | `:unanswered` |
| xterm policy (OSC 60/61) | `nil` |
| screen checksum (DECRQCRA) | `:unanswered` |
| screen print (Media Copy) | `(:calibrated :format :text :attributes nil :rows 24 :dumps ("c573d73f0c30b96dba7a825b403265d7ffb2aeff68b365e47bd53aba10c8a8f7" "d6b1220615917165143db37782fc203ba60bc2c376d685b5f0be615f2bed0e02"))` |

<details><summary>About this capture</summary>

- Run `2026-12-17T104731Z-60e8`, whole run, recorded 2026-12-17T10:47:31Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `79926c90103bbbd6c857992f37519ac7bcf378f0`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 4af4c4724856c3228788d1a85c19612eb8e241a8349aad8b680db9053fbf9005.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
