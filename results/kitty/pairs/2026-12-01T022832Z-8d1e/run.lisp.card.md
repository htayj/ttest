# How kitty in an isolated X11 window did against kitty terminal graphics protocol (APC G)

kitty running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

This run recorded outcomes for 1 behaviour: 1 fail.

<sub>Verification of the rules themselves: 1 draft.</sub>

<sub>ttest scorecard · terminal `kitty` 0.50.0 · standard `kitty-graphics-protocol`</sub>

Scope: declared claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [Red, green and blue squares at the labelled positions](#kitty-graphics-protocol-graphics-opaque-rgb-placement) | Programs can draw pictures at the text cursor. |

<a id="kitty-graphics-protocol-graphics-opaque-rgb-placement"></a>

## ❌ Red, green and blue squares at the labelled positions

Programs can draw pictures at the text cursor. This page puts one solid red, one solid green and one solid blue square below matching labels, using small raw pictures rather than image files.

**What you should see:** In the final rgb-blocks picture, below RED, GREEN and BLUE are opaque red, green and blue squares, each exactly 16 pixels wide and 16 pixels high. Their top-left corners are at row 12, columns 10, 20 and 30 respectively. There should be no picture elsewhere. The line below the squares warns that replies alone do not prove they appeared. The scoring frames contain a light-and-dark freshness strip that is removed from the final picture. The earlier placement-checkpoint capture is preparation evidence; the squares may not have appeared yet.

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test scored)](run.lisp.evidence/2026-12-01T022832Z-8d1e/1/1/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--scored-placement-checkpoint.png)

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test scored)](run.lisp.evidence/2026-12-01T022832Z-8d1e/1/1/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--scored-rgb-reference.png)

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test scored)](run.lisp.evidence/2026-12-01T022832Z-8d1e/1/1/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--scored-rgb-proof.png)

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test scored)](run.lisp.evidence/2026-12-01T022832Z-8d1e/1/1/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--scored-rgb-blocks.png)

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test demo)](run.lisp.evidence/2026-12-01T022832Z-8d1e/1/2/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--demo-placement-checkpoint.png)

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test demo)](run.lisp.evidence/2026-12-01T022832Z-8d1e/1/2/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--demo-rgb-reference.png)

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test demo)](run.lisp.evidence/2026-12-01T022832Z-8d1e/1/2/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--demo-rgb-proof.png)

![Red, green and blue squares at the labelled positions on kitty in an isolated X11 window (test demo)](run.lisp.evidence/2026-12-01T022832Z-8d1e/1/2/captures/kitty-graphics-protocol-graphics-opaque-rgb-placement--demo-rgb-blocks.png)

**What went wrong**

- Test *scored*: the three squares were not drawn exactly as placed: 0 of the 256 pixels of the red square, 0 of the green and 0 of the blue had the wrong colour, and 395 pixels changed elsewhere on the screen
- Test *demo*: the three squares were not drawn exactly as placed: 0 of the 256 pixels of the red square, 0 of the green and 0 of the blue had the wrong colour, and 395 pixels changed elsewhere on the screen

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/kitty-graphics-protocol/graphics/opaque-rgb-placement/README.md)

<sub>`kitty-graphics-protocol/graphics/opaque-rgb-placement` · status draft · tests `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored` ❌, `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T022832Z-8d1e`, whole run, recorded 2026-12-01T02:28:32Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f8b636303a457ab1696bf54fe943ba1363786484`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a8f6716f9029f8def8d56f393d04a8b06915502037133cc77f8c917bce93fd09.
- Note from test `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored`: Wrong pixels (red/green/blue): 0/0/0; changes outside blocks: 395
- Note from test `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo`: Wrong pixels (red/green/blue): 0/0/0; changes outside blocks: 395
- Exact check for test `kitty-graphics-protocol/graphics/opaque-rgb-placement#scored`: expected `(:RGB-PLACEMENT :OPAQUE-RGB-16X16)`; observed `(:RGB-PLACEMENT :QUERY :OK :QUERY-ID 185662803 :REPLIES ("APC Gi=185662803;OK")  :CELL-SIZE (10 19) :EPOCH 2 :BACKGROUND (0 0 0 255) :REFERENCE  ("8005fb5db71af22e550bcdfa786e9610633a9dffb98ba483d81984e0ba76bc53"   8519556429413088595)  :ACTUAL  ("541510d7a8190f0a28c0f6240ebd493cdb085d04f0630102d2b08b52149eb125"   1321515354980058086)  :PRESENTATION-PIXELS  "876d9dcb3220fe73da4cbe5f730b006f5ae2697e0762a5dcd18409aedfcd9a1b"  :WRONG-PIXELS-PER-BLOCK (0 0 0) :OUTSIDE-CHANGES 395 :CHANGED-PIXELS 1163)`
- Exact check for test `kitty-graphics-protocol/graphics/opaque-rgb-placement#demo`: expected `(:RGB-PLACEMENT :OPAQUE-RGB-16X16)`; observed `(:RGB-PLACEMENT :QUERY :OK :QUERY-ID 263740197 :REPLIES ("APC Gi=263740197;OK")  :CELL-SIZE (10 19) :EPOCH 2 :BACKGROUND (0 0 0 255) :REFERENCE  ("2696f309ce5498fd73c4713dc1963a6c1dbff443ed55533aa55226f31401f969"   8428227994802981)  :ACTUAL  ("895c83c305031480c5eb314241b05ad56e5a0ba487ae4df0515be0f7276ccb58"   3363680367862176454)  :PRESENTATION-PIXELS  "876d9dcb3220fe73da4cbe5f730b006f5ae2697e0762a5dcd18409aedfcd9a1b"  :WRONG-PIXELS-PER-BLOCK (0 0 0) :OUTSIDE-CHANGES 395 :CHANGED-PIXELS 1163)`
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
| kitty-graphics-protocol | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| kitty-graphics-protocol (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| kitty-graphics-protocol | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| kitty-graphics-protocol (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Probe

| | |
|---|---|
| device attributes (DA1) | `?62;52;c` |
| secondary device attributes (DA2) | `>1;4000;50c` |
| version (XTVERSION) | `kitty(0.50.0)` |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level claimed on the wire | Level 2 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:answered` |
| cursor and tab-stop report (DECRQPSR) | `:unanswered` |
| xterm policy (OSC 60/61) | `nil` |
| screen checksum (DECRQCRA) | `:unanswered` |

<details><summary>About this capture</summary>

- Run `2026-12-01T022832Z-8d1e`, whole run, recorded 2026-12-01T02:28:32Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f8b636303a457ab1696bf54fe943ba1363786484`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a8f6716f9029f8def8d56f393d04a8b06915502037133cc77f8c917bce93fd09.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
