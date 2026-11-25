# How xterm with a VT220 programmable keyboard did against DEC VT100 (strict; AVO optional)

xterm identifying as a VT220 with its VT220 keyboard compatibility selected. Programs can load text into a shifted function key, then read that text when the key is pressed. This is a modern stand-in, not DEC firmware.

This run recorded outcomes for 0 behaviours.

<sub>ttest scorecard · terminal `xterm-220-udk` 412 · standard `dec-vt100`</sub>

Scope: declared claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❔ unobservable | [A line of wider letters](#dec-vt100-rendering-decdwl-doubles-glyph-width) | The same ABCDEFGH text is drawn on two rows. |
| ❔ unobservable | [Two rows make one tall line](#dec-vt100-rendering-decdhl-draws-two-halves) | A top half and bottom half of the same letters are written on adjacent rows. |

<a id="dec-vt100-rendering-decdwl-doubles-glyph-width"></a>

## ❔ A line of wider letters

The same ABCDEFGH text is drawn on two rows. The lower row uses double-width letters; its height stays unchanged.

**What you should see:** ABCDEFGH on row 6 is normal width. ABCDEFGH on row 8 is twice as wide and the same height, beginning at the same left edge.

![A line of wider letters on xterm with a VT220 programmable keyboard (test glyph)](run.lisp.evidence/2026-11-24T074656Z-2f76/1/1/captures/dec-vt100-rendering-decdwl-doubles-glyph-width--glyph-glyph-s0.png)

![A line of wider letters on xterm with a VT220 programmable keyboard (test glyph)](run.lisp.evidence/2026-11-24T074656Z-2f76/1/1/captures/dec-vt100-rendering-decdwl-doubles-glyph-width--glyph-glyph-s1.png)

![A line of wider letters on xterm with a VT220 programmable keyboard (test glyph)](run.lisp.evidence/2026-11-24T074656Z-2f76/1/1/captures/dec-vt100-rendering-decdwl-doubles-glyph-width--glyph-glyph-s2.png)

![A line of wider letters on xterm with a VT220 programmable keyboard (test glyph)](run.lisp.evidence/2026-11-24T074656Z-2f76/1/1/captures/dec-vt100-rendering-decdwl-doubles-glyph-width--glyph-glyph.png)

**Why this could not be scored**

- Test *glyph*: The rows together look exactly like the pinned font drawn at twice the size, pixel for pixel, and not like the same text at normal width or spaced out. This does not check how the rows were drawn, which row drew which half, or how many columns the rows accept. Not scored: this comparison is observational until it is admitted.

[Compare with the original](../../library/dec-vt100/rendering/decdwl-doubles-glyph-width/README.md)

<sub>`dec-vt100/rendering/decdwl-doubles-glyph-width` · status draft · tests `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-24T074656Z-2f76`, whole run, recorded 2026-11-24T07:46:56Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `28e079e6670eb43cd65f4e4e492f16ab96dafecf`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 974ee5aa0a2b14a8534397e36f3368c75ce1a2d92b459d4fa0081ccb69b06e4a.
- Note from test `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph`: glyph route decided pass (observational, scaled class not admitted); (:route :glyph-scaled)

</details>

<a id="dec-vt100-rendering-decdhl-draws-two-halves"></a>

## ❔ Two rows make one tall line

A top half and bottom half of the same letters are written on adjacent rows. Together they form letters twice the normal height and width.

**What you should see:** Normal ABCDEFGH sits on row 6. Rows 8 and 9 join into one tall, wide ABCDEFGH without a mismatched or repeated half.

![Two rows make one tall line on xterm with a VT220 programmable keyboard (test glyph)](run.lisp.evidence/2026-11-24T074656Z-2f76/1/2/captures/dec-vt100-rendering-decdhl-draws-two-halves--glyph-glyph-s0.png)

![Two rows make one tall line on xterm with a VT220 programmable keyboard (test glyph)](run.lisp.evidence/2026-11-24T074656Z-2f76/1/2/captures/dec-vt100-rendering-decdhl-draws-two-halves--glyph-glyph-s1.png)

![Two rows make one tall line on xterm with a VT220 programmable keyboard (test glyph)](run.lisp.evidence/2026-11-24T074656Z-2f76/1/2/captures/dec-vt100-rendering-decdhl-draws-two-halves--glyph-glyph-s2.png)

![Two rows make one tall line on xterm with a VT220 programmable keyboard (test glyph)](run.lisp.evidence/2026-11-24T074656Z-2f76/1/2/captures/dec-vt100-rendering-decdhl-draws-two-halves--glyph-glyph.png)

**Why this could not be scored**

- Test *glyph*: The rows together look exactly like the pinned font drawn at twice the size, pixel for pixel, and not like the same text at normal width or spaced out. This does not check how the rows were drawn, which row drew which half, or how many columns the rows accept. Not scored: this comparison is observational until it is admitted.

[Compare with the original](../../library/dec-vt100/rendering/decdhl-draws-two-halves/README.md)

<sub>`dec-vt100/rendering/decdhl-draws-two-halves` · status draft · tests `dec-vt100/rendering/decdhl-draws-two-halves#glyph` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-24T074656Z-2f76`, whole run, recorded 2026-11-24T07:46:56Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `28e079e6670eb43cd65f4e4e492f16ab96dafecf`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 974ee5aa0a2b14a8534397e36f3368c75ce1a2d92b459d4fa0081ccb69b06e4a.
- Note from test `dec-vt100/rendering/decdhl-draws-two-halves#glyph`: glyph route decided pass (observational, scaled class not admitted); (:route :glyph-scaled)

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
| dec-vt100 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt100 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Probe

| | |
|---|---|
| device attributes (DA1) | `?62;1;2;6;8;9;15;16;22;28;29c` |
| secondary device attributes (DA2) | `>1;412;0c` |
| version (XTVERSION) | `XTerm(412)` |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level claimed on the wire | Level 2 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:answered` |
| cursor and tab-stop report (DECRQPSR) | `:unanswered` |
| xterm policy (OSC 60/61) | `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))` |
| screen checksum (DECRQCRA) | `:unanswered` |

<details><summary>About this capture</summary>

- Run `2026-11-24T074656Z-2f76`, whole run, recorded 2026-11-24T07:46:56Z.
- Terminal `xterm-220-udk 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `28e079e6670eb43cd65f4e4e492f16ab96dafecf`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 974ee5aa0a2b14a8534397e36f3368c75ce1a2d92b459d4fa0081ccb69b06e4a.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
