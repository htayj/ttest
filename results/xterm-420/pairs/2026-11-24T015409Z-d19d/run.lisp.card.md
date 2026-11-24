# How xterm acting as a VT420 did against DEC VT100 (strict; AVO optional)

xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT420 (decTerminalID 420), in an 80×24 window. It stands in for a real VT420, and it is also the reference for xterm's own features and for reading the screen back with checksums.

This run recorded outcomes for 2 behaviours: 2 unobservable.

<sub>ttest scorecard · terminal `xterm-420` 412 · standard `dec-vt100`</sub>

Scope: declared claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❔ unobservable | [A wide line drawn at normal width again](#dec-vt100-rendering-decswl-draws-single-width-again) | Row 5 is first made double width and BIG is written on it. |
| ❔ unobservable | [An erased wide line drawn at normal width again](#dec-vt100-rendering-erase-draws-single-width-again) | Row 5 is first made double width and WIDE is written on it. |

<a id="dec-vt100-rendering-decswl-draws-single-width-again"></a>

## ❔ A wide line drawn at normal width again

Row 5 is first made double width and BIG is written on it. The row is then switched back to single width and a Z is written at column 30. The letters already on the row and the new Z should now be drawn at normal width.

**What you should see:** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. A Z twice as wide, about halfway across the screen, means the row stayed wide.

![A wide line drawn at normal width again on xterm acting as a VT420 (test glyph)](run.lisp.evidence/2026-11-24T015409Z-d19d/1/1/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph-s0.png)

![A wide line drawn at normal width again on xterm acting as a VT420 (test glyph)](run.lisp.evidence/2026-11-24T015409Z-d19d/1/1/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph-k1.png)

![A wide line drawn at normal width again on xterm acting as a VT420 (test glyph)](run.lisp.evidence/2026-11-24T015409Z-d19d/1/1/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph-s1.png)

![A wide line drawn at normal width again on xterm acting as a VT420 (test glyph)](run.lisp.evidence/2026-11-24T015409Z-d19d/1/1/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph-s2.png)

![A wide line drawn at normal width again on xterm acting as a VT420 (test glyph)](run.lisp.evidence/2026-11-24T015409Z-d19d/1/1/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *glyph*: The row looks exactly like the pinned font at normal width, pixel for pixel, after it was seen double width in the same terminal, and not like the row left double width. Not scored: this comparison is observational until it is admitted.

[Compare with the original](../../library/dec-vt100/rendering/decswl-draws-single-width-again/README.md)

<sub>`dec-vt100/rendering/decswl-draws-single-width-again` · status draft · tests `dec-vt100/rendering/decswl-draws-single-width-again#glyph` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-24T015409Z-d19d`, whole run, recorded 2026-11-24T01:54:09Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 61ca7c83cdc0106dbfb10eb3f40ab1386ef50d9e0e979dca69d10e29711671d7.
- Note from test `dec-vt100/rendering/decswl-draws-single-width-again#glyph`: glyph route decided pass (observational, scaled class not admitted); (:route :glyph-scaled)

</details>

<a id="dec-vt100-rendering-erase-draws-single-width-again"></a>

## ❔ An erased wide line drawn at normal width again

Row 5 is first made double width and WIDE is written on it. The screen, or the part from row 4 down, is then erased, which returns every completely erased line to single width. BIG and a Z at column 30 written afterwards should be drawn at normal width.

**What you should see:** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. Wide letters on row 5 mean the erase did not return the line to single width.

![An erased wide line drawn at normal width again on xterm acting as a VT420 (test ed-two)](run.lisp.evidence/2026-11-24T015409Z-d19d/1/2/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-two-glyph-s0.png)

![An erased wide line drawn at normal width again on xterm acting as a VT420 (test ed-two)](run.lisp.evidence/2026-11-24T015409Z-d19d/1/2/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-two-glyph-k1.png)

![An erased wide line drawn at normal width again on xterm acting as a VT420 (test ed-two)](run.lisp.evidence/2026-11-24T015409Z-d19d/1/2/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-two-glyph-s1.png)

![An erased wide line drawn at normal width again on xterm acting as a VT420 (test ed-two)](run.lisp.evidence/2026-11-24T015409Z-d19d/1/2/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-two-glyph-s2.png)

![An erased wide line drawn at normal width again on xterm acting as a VT420 (test ed-two)](run.lisp.evidence/2026-11-24T015409Z-d19d/1/2/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-two-glyph.png)

![An erased wide line drawn at normal width again on xterm acting as a VT420 (test ed-zero-from-above)](run.lisp.evidence/2026-11-24T015409Z-d19d/1/3/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-zero-from-above-glyph-s0.png)

![An erased wide line drawn at normal width again on xterm acting as a VT420 (test ed-zero-from-above)](run.lisp.evidence/2026-11-24T015409Z-d19d/1/3/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-zero-from-above-glyph-k1.png)

![An erased wide line drawn at normal width again on xterm acting as a VT420 (test ed-zero-from-above)](run.lisp.evidence/2026-11-24T015409Z-d19d/1/3/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-zero-from-above-glyph-s1.png)

![An erased wide line drawn at normal width again on xterm acting as a VT420 (test ed-zero-from-above)](run.lisp.evidence/2026-11-24T015409Z-d19d/1/3/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-zero-from-above-glyph-s2.png)

![An erased wide line drawn at normal width again on xterm acting as a VT420 (test ed-zero-from-above)](run.lisp.evidence/2026-11-24T015409Z-d19d/1/3/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-zero-from-above-glyph.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *ed-two*: The row looks exactly like the pinned font at normal width, pixel for pixel, after it was seen double width in the same terminal, and not like the row left double width. Not scored: this comparison is observational until it is admitted.
- Test *ed-zero-from-above*: The row looks exactly like the pinned font at normal width, pixel for pixel, after it was seen double width in the same terminal, and not like the row left double width. Not scored: this comparison is observational until it is admitted.

[Compare with the original](../../library/dec-vt100/rendering/erase-draws-single-width-again/README.md)

<sub>`dec-vt100/rendering/erase-draws-single-width-again` · status draft · tests `dec-vt100/rendering/erase-draws-single-width-again#ed-two` ❔, `dec-vt100/rendering/erase-draws-single-width-again#ed-zero-from-above` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-24T015409Z-d19d`, whole run, recorded 2026-11-24T01:54:09Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 61ca7c83cdc0106dbfb10eb3f40ab1386ef50d9e0e979dca69d10e29711671d7.
- Note from test `dec-vt100/rendering/erase-draws-single-width-again#ed-two`: glyph route decided pass (observational, scaled class not admitted); (:route :glyph-scaled)
- Note from test `dec-vt100/rendering/erase-draws-single-width-again#ed-zero-from-above`: glyph route decided pass (observational, scaled class not admitted); (:route :glyph-scaled)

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
| device attributes (DA1) | `?64;1;2;6;9;15;16;17;18;21;22;28;29c` |
| secondary device attributes (DA2) | `>41;412;0c` |
| version (XTVERSION) | `XTerm(412)` |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level claimed on the wire | Level 4 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:answered` |
| cursor and tab-stop report (DECRQPSR) | `:answered` |
| xterm policy (OSC 60/61) | `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))` |
| screen checksum (DECRQCRA) | `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)` |

<details><summary>About this capture</summary>

- Run `2026-11-24T015409Z-d19d`, whole run, recorded 2026-11-24T01:54:09Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 61ca7c83cdc0106dbfb10eb3f40ab1386ef50d9e0e979dca69d10e29711671d7.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.

<sub>Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.</sub>
