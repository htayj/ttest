# A wide line drawn at normal width again

Row 5 is first made double width and BIG is written on it. The row is then switched back to single width and a Z is written at column 30. The letters already on the row and the new Z should now be drawn at normal width.

## What you should see

BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. A Z twice as wide, about halfway across the screen, means the row stayed wide.

## The original

No exemplar has been captured yet; it will come from **xterm acting as a VT420**.

*Caveat:* Xterm stand-in on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [xterm acting as a VT102](../../../../results/xterm-102/dec-vt100.card.md#dec-vt100-rendering-decswl-draws-single-width-again) | DEC VT100 (strict; AVO optional) | ❔ unobservable | <a href="../../../../results/xterm-102/dec-vt100.card.md#dec-vt100-rendering-decswl-draws-single-width-again"><img src="../../../../results/xterm-102/pairs/2026-11-24T021511Z-d238/run.lisp.evidence/2026-11-24T021511Z-d238/1/1/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph-s0.png" alt="screenshot glyph" width="240"></a><br><a href="../../../../results/xterm-102/dec-vt100.card.md#dec-vt100-rendering-decswl-draws-single-width-again"><img src="../../../../results/xterm-102/pairs/2026-11-24T021511Z-d238/run.lisp.evidence/2026-11-24T021511Z-d238/1/1/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph-k1.png" alt="screenshot glyph" width="240"></a><br><a href="../../../../results/xterm-102/dec-vt100.card.md#dec-vt100-rendering-decswl-draws-single-width-again"><img src="../../../../results/xterm-102/pairs/2026-11-24T021511Z-d238/run.lisp.evidence/2026-11-24T021511Z-d238/1/1/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph-s1.png" alt="screenshot glyph" width="240"></a><br><a href="../../../../results/xterm-102/dec-vt100.card.md#dec-vt100-rendering-decswl-draws-single-width-again"><img src="../../../../results/xterm-102/pairs/2026-11-24T021511Z-d238/run.lisp.evidence/2026-11-24T021511Z-d238/1/1/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph-s2.png" alt="screenshot glyph" width="240"></a><br><a href="../../../../results/xterm-102/dec-vt100.card.md#dec-vt100-rendering-decswl-draws-single-width-again"><img src="../../../../results/xterm-102/pairs/2026-11-24T021511Z-d238/run.lisp.evidence/2026-11-24T021511Z-d238/1/1/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph.png" alt="screenshot glyph" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt100.card.md#dec-vt100-rendering-decswl-draws-single-width-again) | DEC VT100 (strict; AVO optional) | ❔ unobservable | <a href="../../../../results/xterm-420/dec-vt100.card.md#dec-vt100-rendering-decswl-draws-single-width-again"><img src="../../../../results/xterm-420/pairs/2026-11-24T015409Z-d19d/run.lisp.evidence/2026-11-24T015409Z-d19d/1/1/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph-s0.png" alt="screenshot glyph" width="240"></a><br><a href="../../../../results/xterm-420/dec-vt100.card.md#dec-vt100-rendering-decswl-draws-single-width-again"><img src="../../../../results/xterm-420/pairs/2026-11-24T015409Z-d19d/run.lisp.evidence/2026-11-24T015409Z-d19d/1/1/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph-k1.png" alt="screenshot glyph" width="240"></a><br><a href="../../../../results/xterm-420/dec-vt100.card.md#dec-vt100-rendering-decswl-draws-single-width-again"><img src="../../../../results/xterm-420/pairs/2026-11-24T015409Z-d19d/run.lisp.evidence/2026-11-24T015409Z-d19d/1/1/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph-s1.png" alt="screenshot glyph" width="240"></a><br><a href="../../../../results/xterm-420/dec-vt100.card.md#dec-vt100-rendering-decswl-draws-single-width-again"><img src="../../../../results/xterm-420/pairs/2026-11-24T015409Z-d19d/run.lisp.evidence/2026-11-24T015409Z-d19d/1/1/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph-s2.png" alt="screenshot glyph" width="240"></a><br><a href="../../../../results/xterm-420/dec-vt100.card.md#dec-vt100-rendering-decswl-draws-single-width-again"><img src="../../../../results/xterm-420/pairs/2026-11-24T015409Z-d19d/run.lisp.evidence/2026-11-24T015409Z-d19d/1/1/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph.png" alt="screenshot glyph" width="240"></a> |

Selected cold-run evidence: [xterm-102--dec-vt100](../../../../results/matrix/xterm-102--dec-vt100.md), [xterm-420--dec-vt100](../../../../results/matrix/xterm-420--dec-vt100.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, Control Sequences, DECSWL and DECDWL

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt100/rendering/decswl-draws-single-width-again` · status draft · origin dec-vt100 · home `dec-vt100` · sequences `ESC #5NAMEDECSWL`, `ESC #6NAMEDECDWL`</sub>
