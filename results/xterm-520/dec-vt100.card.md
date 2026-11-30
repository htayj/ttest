# How xterm acting as a VT520 did against DEC VT100 (strict; AVO optional)

xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT520 (decTerminalID 520), in an 80×24 window. It stands in for a real VT520, which ttest cannot run.

The newest results recorded outcomes for 5 behaviours: 5 pass.

<sub>Verification of the rules themselves: 5 draft.</sub>

<sub>ttest scorecard · terminal `xterm-520` 412 · standard `dec-vt100`</sub>

Scope: declared claim.

This card covers 5 of the 111 behaviours in [DEC VT100 (strict; AVO optional)](../../library/README.md#dec-vt100). The other 106 have not been run on xterm acting as a VT520 for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Arrow keys switch their reports](#dec-vt100-keyboard-decckm-selects-cursor-encoding) | The four arrow keys send cursor movements in normal mode and application reports in application mode. |
| ✅ pass · *scaled glyph class* | [A line of wider letters](#dec-vt100-rendering-decdwl-doubles-glyph-width) | The same ABCDEFGH text is drawn on two rows. |
| ✅ pass · *scaled glyph class* | [Two rows make one tall line](#dec-vt100-rendering-decdhl-draws-two-halves) | A top half and bottom half of the same letters are written on adjacent rows. |
| ✅ pass · *scaled glyph class* | [A wide line drawn at normal width again](#dec-vt100-rendering-decswl-draws-single-width-again) | Row 5 is first made double width and BIG is written on it. |
| ✅ pass · *scaled glyph class* | [An erased wide line drawn at normal width again](#dec-vt100-rendering-erase-draws-single-width-again) | Row 5 is first made double width and WIDE is written on it. |

<a id="dec-vt100-keyboard-decckm-selects-cursor-encoding"></a>

## ✅ Arrow keys switch their reports

The four arrow keys send cursor movements in normal mode and application reports in application mode. The demo taps Up, Down, Right and Left in that order in each mode.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Arrow keys switch their reports on xterm acting as a VT520 (test demo)](pairs/2026-11-16T201933Z-3053/run.lisp.evidence/2026-11-16T201933Z-3053/1/1/captures/dec-vt100-keyboard-decckm-selects-cursor-encoding--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/keyboard/decckm-selects-cursor-encoding/README.md)

<sub>`dec-vt100/keyboard/decckm-selects-cursor-encoding` · status draft · tests `dec-vt100/keyboard/decckm-selects-cursor-encoding#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T201933Z-3053`, primary cold run of a paired acquisition, recorded 2026-11-16T20:19:33Z, level limit 5.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment f43c409caa1842b20efb5cf1520cac9f3865d77ce23d6bdbba27e188c3db3ba6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decdwl-doubles-glyph-width"></a>

## ✅ A line of wider letters

The same ABCDEFGH text is drawn on two rows. The lower row uses double-width letters; its height stays unchanged.

**What you should see:** ABCDEFGH on row 6 is normal width. ABCDEFGH on row 8 is twice as wide and the same height, beginning at the same left edge.

![A line of wider letters on xterm acting as a VT520 (test glyph)](pairs/2026-11-24T075410Z-bf26/run.lisp.evidence/2026-11-24T075410Z-bf26/1/1/captures/dec-vt100-rendering-decdwl-doubles-glyph-width--glyph-glyph-s0.png)

![A line of wider letters on xterm acting as a VT520 (test glyph)](pairs/2026-11-24T075410Z-bf26/run.lisp.evidence/2026-11-24T075410Z-bf26/1/1/captures/dec-vt100-rendering-decdwl-doubles-glyph-width--glyph-glyph-s1.png)

![A line of wider letters on xterm acting as a VT520 (test glyph)](pairs/2026-11-24T075410Z-bf26/run.lisp.evidence/2026-11-24T075410Z-bf26/1/1/captures/dec-vt100-rendering-decdwl-doubles-glyph-width--glyph-glyph-s2.png)

![A line of wider letters on xterm acting as a VT520 (test glyph)](pairs/2026-11-24T075410Z-bf26/run.lisp.evidence/2026-11-24T075410Z-bf26/1/1/captures/dec-vt100-rendering-decdwl-doubles-glyph-width--glyph-glyph.png)

- Test *glyph*: Counted in the scaled glyph class. The wide letters match the pinned DejaVu Sans Mono drawn twice as wide at unchanged height, pixel for pixel. This compares visible letters, not DEC hardware or how many columns the row accepts.

[Compare with the original](../../library/dec-vt100/rendering/decdwl-doubles-glyph-width/README.md)

<sub>`dec-vt100/rendering/decdwl-doubles-glyph-width` · status draft · tests `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-24T075410Z-bf26`, primary cold run of a paired acquisition, recorded 2026-11-24T07:54:10Z.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `28e079e6670eb43cd65f4e4e492f16ab96dafecf`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 71774c6e9277812006fcc9e144cbede7953932f51ff677ad769247f58930e526.
- Note from test `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph`: glyph route decided pass (counted in the scaled glyph class); Readback: scaled glyph comparison

</details>

<a id="dec-vt100-rendering-decdhl-draws-two-halves"></a>

## ✅ Two rows make one tall line

A top half and bottom half of the same letters are written on adjacent rows. Together they form letters twice the normal height and width.

**What you should see:** Normal ABCDEFGH sits on row 6. Rows 8 and 9 join into one tall, wide ABCDEFGH without a mismatched or repeated half.

![Two rows make one tall line on xterm acting as a VT520 (test glyph)](pairs/2026-11-24T075410Z-bf26/run.lisp.evidence/2026-11-24T075410Z-bf26/1/2/captures/dec-vt100-rendering-decdhl-draws-two-halves--glyph-glyph-s0.png)

![Two rows make one tall line on xterm acting as a VT520 (test glyph)](pairs/2026-11-24T075410Z-bf26/run.lisp.evidence/2026-11-24T075410Z-bf26/1/2/captures/dec-vt100-rendering-decdhl-draws-two-halves--glyph-glyph-s1.png)

![Two rows make one tall line on xterm acting as a VT520 (test glyph)](pairs/2026-11-24T075410Z-bf26/run.lisp.evidence/2026-11-24T075410Z-bf26/1/2/captures/dec-vt100-rendering-decdhl-draws-two-halves--glyph-glyph-s2.png)

![Two rows make one tall line on xterm acting as a VT520 (test glyph)](pairs/2026-11-24T075410Z-bf26/run.lisp.evidence/2026-11-24T075410Z-bf26/1/2/captures/dec-vt100-rendering-decdhl-draws-two-halves--glyph-glyph.png)

- Test *glyph*: Counted in the scaled glyph class. The rows together look exactly like xterm's own font (the pinned DejaVu Sans Mono) drawn at twice the size, pixel for pixel, and not like the same text at normal width or spaced out. This shows the picture matches xterm's font enlarged; it does not show how a DEC terminal draws double-size letters, which row drew which half, or how many columns the rows accept.

[Compare with the original](../../library/dec-vt100/rendering/decdhl-draws-two-halves/README.md)

<sub>`dec-vt100/rendering/decdhl-draws-two-halves` · status draft · tests `dec-vt100/rendering/decdhl-draws-two-halves#glyph` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-24T075410Z-bf26`, primary cold run of a paired acquisition, recorded 2026-11-24T07:54:10Z.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `28e079e6670eb43cd65f4e4e492f16ab96dafecf`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 71774c6e9277812006fcc9e144cbede7953932f51ff677ad769247f58930e526.
- Note from test `dec-vt100/rendering/decdhl-draws-two-halves#glyph`: glyph route decided pass (counted in the scaled glyph class); Readback: scaled glyph comparison

</details>

<a id="dec-vt100-rendering-decswl-draws-single-width-again"></a>

## ✅ A wide line drawn at normal width again

Row 5 is first made double width and BIG is written on it. The row is then switched back to single width and a Z is written at column 30. The letters already on the row and the new Z should now be drawn at normal width.

**What you should see:** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. A Z twice as wide, about halfway across the screen, means the row stayed wide.

![A wide line drawn at normal width again on xterm acting as a VT520 (test glyph)](pairs/2026-11-24T075620Z-6324/run.lisp.evidence/2026-11-24T075620Z-6324/1/1/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph-s0.png)

![A wide line drawn at normal width again on xterm acting as a VT520 (test glyph)](pairs/2026-11-24T075620Z-6324/run.lisp.evidence/2026-11-24T075620Z-6324/1/1/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph-k1.png)

![A wide line drawn at normal width again on xterm acting as a VT520 (test glyph)](pairs/2026-11-24T075620Z-6324/run.lisp.evidence/2026-11-24T075620Z-6324/1/1/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph-s1.png)

![A wide line drawn at normal width again on xterm acting as a VT520 (test glyph)](pairs/2026-11-24T075620Z-6324/run.lisp.evidence/2026-11-24T075620Z-6324/1/1/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph-s2.png)

![A wide line drawn at normal width again on xterm acting as a VT520 (test glyph)](pairs/2026-11-24T075620Z-6324/run.lisp.evidence/2026-11-24T075620Z-6324/1/1/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph.png)

- Test *glyph*: Counted in the scaled glyph class. The row was seen double width in this terminal, and now looks exactly like xterm's own font (the pinned DejaVu Sans Mono) at normal width, pixel for pixel, and not like the row left double width. This does not show how a DEC terminal draws the row.

[Compare with the original](../../library/dec-vt100/rendering/decswl-draws-single-width-again/README.md)

<sub>`dec-vt100/rendering/decswl-draws-single-width-again` · status draft · tests `dec-vt100/rendering/decswl-draws-single-width-again#glyph` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-24T075620Z-6324`, primary cold run of a paired acquisition, recorded 2026-11-24T07:56:20Z.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `28e079e6670eb43cd65f4e4e492f16ab96dafecf`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 71774c6e9277812006fcc9e144cbede7953932f51ff677ad769247f58930e526.
- Note from test `dec-vt100/rendering/decswl-draws-single-width-again#glyph`: glyph route decided pass (counted in the scaled glyph class); Readback: scaled glyph comparison

</details>

<a id="dec-vt100-rendering-erase-draws-single-width-again"></a>

## ✅ An erased wide line drawn at normal width again

Row 5 is first made double width and WIDE is written on it. The screen, or the part from row 4 down, is then erased, which returns every completely erased line to single width. BIG and a Z at column 30 written afterwards should be drawn at normal width.

**What you should see:** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. Wide letters on row 5 mean the erase did not return the line to single width.

![An erased wide line drawn at normal width again on xterm acting as a VT520 (test ed-two)](pairs/2026-11-24T075620Z-6324/run.lisp.evidence/2026-11-24T075620Z-6324/1/2/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-two-glyph-s0.png)

![An erased wide line drawn at normal width again on xterm acting as a VT520 (test ed-two)](pairs/2026-11-24T075620Z-6324/run.lisp.evidence/2026-11-24T075620Z-6324/1/2/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-two-glyph-k1.png)

![An erased wide line drawn at normal width again on xterm acting as a VT520 (test ed-two)](pairs/2026-11-24T075620Z-6324/run.lisp.evidence/2026-11-24T075620Z-6324/1/2/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-two-glyph-s1.png)

![An erased wide line drawn at normal width again on xterm acting as a VT520 (test ed-two)](pairs/2026-11-24T075620Z-6324/run.lisp.evidence/2026-11-24T075620Z-6324/1/2/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-two-glyph-s2.png)

![An erased wide line drawn at normal width again on xterm acting as a VT520 (test ed-two)](pairs/2026-11-24T075620Z-6324/run.lisp.evidence/2026-11-24T075620Z-6324/1/2/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-two-glyph.png)

![An erased wide line drawn at normal width again on xterm acting as a VT520 (test ed-zero-from-above)](pairs/2026-11-24T075620Z-6324/run.lisp.evidence/2026-11-24T075620Z-6324/1/3/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-zero-from-above-glyph-s0.png)

![An erased wide line drawn at normal width again on xterm acting as a VT520 (test ed-zero-from-above)](pairs/2026-11-24T075620Z-6324/run.lisp.evidence/2026-11-24T075620Z-6324/1/3/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-zero-from-above-glyph-k1.png)

![An erased wide line drawn at normal width again on xterm acting as a VT520 (test ed-zero-from-above)](pairs/2026-11-24T075620Z-6324/run.lisp.evidence/2026-11-24T075620Z-6324/1/3/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-zero-from-above-glyph-s1.png)

![An erased wide line drawn at normal width again on xterm acting as a VT520 (test ed-zero-from-above)](pairs/2026-11-24T075620Z-6324/run.lisp.evidence/2026-11-24T075620Z-6324/1/3/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-zero-from-above-glyph-s2.png)

![An erased wide line drawn at normal width again on xterm acting as a VT520 (test ed-zero-from-above)](pairs/2026-11-24T075620Z-6324/run.lisp.evidence/2026-11-24T075620Z-6324/1/3/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-zero-from-above-glyph.png)

- Test *ed-two*: Counted in the scaled glyph class. The row was seen double width in this terminal, and now looks exactly like xterm's own font (the pinned DejaVu Sans Mono) at normal width, pixel for pixel, and not like the row left double width. This does not show how a DEC terminal draws the row.
- Test *ed-zero-from-above*: Counted in the scaled glyph class. The row was seen double width in this terminal, and now looks exactly like xterm's own font (the pinned DejaVu Sans Mono) at normal width, pixel for pixel, and not like the row left double width. This does not show how a DEC terminal draws the row.

[Compare with the original](../../library/dec-vt100/rendering/erase-draws-single-width-again/README.md)

<sub>`dec-vt100/rendering/erase-draws-single-width-again` · status draft · tests `dec-vt100/rendering/erase-draws-single-width-again#ed-two` ✅, `dec-vt100/rendering/erase-draws-single-width-again#ed-zero-from-above` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-24T075620Z-6324`, primary cold run of a paired acquisition, recorded 2026-11-24T07:56:20Z.
- Terminal `xterm-520 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `28e079e6670eb43cd65f4e4e492f16ab96dafecf`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 71774c6e9277812006fcc9e144cbede7953932f51ff677ad769247f58930e526.
- Note from test `dec-vt100/rendering/erase-draws-single-width-again#ed-two`: glyph route decided pass (counted in the scaled glyph class); Readback: scaled glyph comparison
- Note from test `dec-vt100/rendering/erase-draws-single-width-again#ed-zero-from-above`: glyph route decided pass (counted in the scaled glyph class); Readback: scaled glyph comparison

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **measured set** counts every behaviour whose rule can be scored: verified rules, rules still being verified, rules awaiting re-verification and drafts. A measurement records what the terminal did, not how recently the rule was checked. Results for a rule that is disputed or unsettled are shown but never scored. The **verified-only set** counts only the behaviours whose rule is verified today.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

The **scaled glyph class** row counts only the appearance checks on the eight UTF-8 xterm terminals, once per behaviour. Enlargement checks compare the letters with the pinned DejaVu Sans Mono drawn twice as wide, or twice as wide and tall. Restore checks first witness a double-width row and then compare its final letters with the normal-width font and an in-frame control. A match is pixel for pixel in this profile, not a claim about DEC hardware. It never counts as a prerequisite for another behaviour and never supports a behaviour's verified status.

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt100 | — (5/5, n<10) | 100% (5/5) | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — (5/5, n<10) | 100% (5/5) | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 |
| scaled glyph class | — (4/4, n<10) | 100% (4/4) | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt100 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-11-24T075620Z-6324`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?65;1;2;6;9;15;16;17;18;21;22;28;29c`
- secondary device attributes (DA2): `>64;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-11-24T075410Z-bf26`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?65;1;2;6;9;15;16;17;18;21;22;28;29c`
- secondary device attributes (DA2): `>64;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-11-16T201933Z-3053`: primary cold run of a paired acquisition · level limit 5 · 1 behaviour
- device attributes (DA1): `?65;1;2;6;9;15;16;17;18;21;22;28;29c`
- secondary device attributes (DA2): `>64;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- level limit (--max-level): `5`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- This run was limited to what a genuine DEC Level 5 terminal can answer (--max-level 5), whatever this terminal answers beyond that.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.

</details>
