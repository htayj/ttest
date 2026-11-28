# How xterm acting as a VT520 did against DEC VT520 / VT525 (DEC Level 5)

xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT520 (decTerminalID 520), in an 80×24 window. It stands in for a real VT520, which ttest cannot run.

This run recorded outcomes for 2 behaviours: 2 pass.

<sub>ttest scorecard · terminal `xterm-520` 412 · standard `dec-vt520`</sub>

Scope: declared claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass · *scaled glyph class* | [A line of wider letters](#dec-vt100-rendering-decdwl-doubles-glyph-width) | The same ABCDEFGH text is drawn on two rows. |
| ✅ pass · *scaled glyph class* | [Two rows make one tall line](#dec-vt100-rendering-decdhl-draws-two-halves) | A top half and bottom half of the same letters are written on adjacent rows. |

<a id="dec-vt100-rendering-decdwl-doubles-glyph-width"></a>

## ✅ A line of wider letters

The same ABCDEFGH text is drawn on two rows. The lower row uses double-width letters; its height stays unchanged.

**What you should see:** ABCDEFGH on row 6 is normal width. ABCDEFGH on row 8 is twice as wide and the same height, beginning at the same left edge.

![A line of wider letters on xterm acting as a VT520 (test glyph)](run.lisp.evidence/2026-11-28T054029Z-fab3/1/2/captures/dec-vt100-rendering-decdwl-doubles-glyph-width--glyph-glyph-s0.png)

![A line of wider letters on xterm acting as a VT520 (test glyph)](run.lisp.evidence/2026-11-28T054029Z-fab3/1/2/captures/dec-vt100-rendering-decdwl-doubles-glyph-width--glyph-glyph-s1.png)

![A line of wider letters on xterm acting as a VT520 (test glyph)](run.lisp.evidence/2026-11-28T054029Z-fab3/1/2/captures/dec-vt100-rendering-decdwl-doubles-glyph-width--glyph-glyph-s2.png)

![A line of wider letters on xterm acting as a VT520 (test glyph)](run.lisp.evidence/2026-11-28T054029Z-fab3/1/2/captures/dec-vt100-rendering-decdwl-doubles-glyph-width--glyph-glyph.png)

- Test *glyph*: Counted in the scaled glyph class. The wide letters match the pinned DejaVu Sans Mono drawn twice as wide at unchanged height, pixel for pixel. This compares visible letters, not DEC hardware or how many columns the row accepts.

[Compare with the original](../../library/dec-vt100/rendering/decdwl-doubles-glyph-width/README.md)

<sub>`dec-vt100/rendering/decdwl-doubles-glyph-width` · status draft · tests `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T054029Z-fab3`, whole run, recorded 2026-11-28T05:40:29Z.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7ac4f925278a6bd9671d235d21a92681c4836968`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 6a886c82028d8168b26dcf60128458d9b32dd26b0bf6b1ea3e931efac2cf2175.
- Note from test `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph`: glyph route decided pass (counted in the scaled glyph class); (:route :glyph-scaled)

</details>

<a id="dec-vt100-rendering-decdhl-draws-two-halves"></a>

## ✅ Two rows make one tall line

A top half and bottom half of the same letters are written on adjacent rows. Together they form letters twice the normal height and width.

**What you should see:** Normal ABCDEFGH sits on row 6. Rows 8 and 9 join into one tall, wide ABCDEFGH without a mismatched or repeated half.

![Two rows make one tall line on xterm acting as a VT520 (test glyph)](run.lisp.evidence/2026-11-28T054029Z-fab3/1/1/captures/dec-vt100-rendering-decdhl-draws-two-halves--glyph-glyph-s0.png)

![Two rows make one tall line on xterm acting as a VT520 (test glyph)](run.lisp.evidence/2026-11-28T054029Z-fab3/1/1/captures/dec-vt100-rendering-decdhl-draws-two-halves--glyph-glyph-s1.png)

![Two rows make one tall line on xterm acting as a VT520 (test glyph)](run.lisp.evidence/2026-11-28T054029Z-fab3/1/1/captures/dec-vt100-rendering-decdhl-draws-two-halves--glyph-glyph-s2.png)

![Two rows make one tall line on xterm acting as a VT520 (test glyph)](run.lisp.evidence/2026-11-28T054029Z-fab3/1/1/captures/dec-vt100-rendering-decdhl-draws-two-halves--glyph-glyph.png)

- Test *glyph*: Counted in the scaled glyph class. The rows together look exactly like xterm's own font (the pinned DejaVu Sans Mono) drawn at twice the size, pixel for pixel, and not like the same text at normal width or spaced out. This shows the picture matches xterm's font enlarged; it does not show how a DEC terminal draws double-size letters, which row drew which half, or how many columns the rows accept.

[Compare with the original](../../library/dec-vt100/rendering/decdhl-draws-two-halves/README.md)

<sub>`dec-vt100/rendering/decdhl-draws-two-halves` · status draft · tests `dec-vt100/rendering/decdhl-draws-two-halves#glyph` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T054029Z-fab3`, whole run, recorded 2026-11-28T05:40:29Z.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7ac4f925278a6bd9671d235d21a92681c4836968`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 6a886c82028d8168b26dcf60128458d9b32dd26b0bf6b1ea3e931efac2cf2175.
- Note from test `dec-vt100/rendering/decdhl-draws-two-halves#glyph`: glyph route decided pass (counted in the scaled glyph class); (:route :glyph-scaled)

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **headline set** counts only behaviours whose sources have been checked and verified; the **provisional set** also counts behaviours still being verified, so it is less certain. Neither set counts behaviours awaiting re-verification.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

The **by DEC level** tables count the same behaviours again, split by the DEC conformance level at which each first appears: Level 1 is the VT102, Level 2 the VT220, Level 3 the VT320, Level 4 the VT420 and Level 5 the VT520. The cumulative row adds the levels up. This terminal's device attributes claim Level 5; a row above that is marked *not claimed on the wire*. Passes on such a row show a terminal doing more than it claims; ttest reports that and draws no verdict from it.

The **scaled glyph class** row counts only the appearance checks on the eight UTF-8 xterm terminals, once per behaviour. Enlargement checks compare the letters with the pinned DejaVu Sans Mono drawn twice as wide, or twice as wide and tall. Restore checks first witness a double-width row and then compare its final letters with the normal-width font and an in-frame control. A match is pixel for pixel in this profile, not a claim about DEC hardware. It never counts as a prerequisite for another behaviour and never supports a behaviour's verified status.

### Headline set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt520 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt520 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

**Headline set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L2 dec-vt220 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L3 dec-vt320 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L4 dec-vt420 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L5 dec-vt520 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| cumulative L1–L5 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt520 | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt520 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| scaled glyph class | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |

**Provisional set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| L2 dec-vt220 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L3 dec-vt320 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L4 dec-vt420 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L5 dec-vt520 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| cumulative L1–L5 | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |

### Probe

| | |
|---|---|
| device attributes (DA1) | `?65;1;2;6;9;15;16;17;18;21;22;28;29c` |
| secondary device attributes (DA2) | `>64;412;0c` |
| version (XTVERSION) | `XTerm(412)` |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level claimed on the wire | Level 5 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:answered` |
| cursor and tab-stop report (DECRQPSR) | `:answered` |
| xterm policy (OSC 60/61) | `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))` |
| screen checksum (DECRQCRA) | `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)` |

<details><summary>About this capture</summary>

- Run `2026-11-28T054029Z-fab3`, whole run, recorded 2026-11-28T05:40:29Z.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7ac4f925278a6bd9671d235d21a92681c4836968`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 6a886c82028d8168b26dcf60128458d9b32dd26b0bf6b1ea3e931efac2cf2175.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.

<sub>Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.</sub>
