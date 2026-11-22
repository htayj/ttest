# A line of wider letters

The same ABCDEFGH text is drawn on two rows. The lower row uses double-width letters; its height stays unchanged.

## What you should see

ABCDEFGH on row 6 is normal width. ABCDEFGH on row 8 is twice as wide and the same height, beginning at the same left edge.

## The original

No exemplar has been captured yet; it will come from **xterm acting as a VT102**.

*Caveat:* Xterm stand-in on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/references/2026-11-19T004305Z-f995/dec-vt100.lisp.card.md)<br><sub>Earlier runs: [2026-11-16T173255Z-582f](../../../../results/ghostty-vt/references/2026-11-16T173255Z-582f/v7-ghostty-vt100.lisp)</sub> | DEC VT100 (strict; AVO optional) | ❔ unobservable | <a href="../../../../results/ghostty-vt/references/2026-11-19T004305Z-f995/dec-vt100.lisp.evidence/dec-vt100/rendering/decdwl-doubles-glyph-width--scored-appearance.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004305Z-f995/dec-vt100.lisp.evidence/dec-vt100/rendering/decdwl-doubles-glyph-width--scored-appearance.svg" alt="screen render scored" width="240"></a><br>[screen as text scored](../../../../results/ghostty-vt/references/2026-11-19T004305Z-f995/dec-vt100.lisp.evidence/dec-vt100/rendering/decdwl-doubles-glyph-width--scored-appearance.txt)<br><a href="../../../../results/ghostty-vt/references/2026-11-19T004305Z-f995/dec-vt100.lisp.evidence/dec-vt100/rendering/decdwl-doubles-glyph-width--demo-appearance.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004305Z-f995/dec-vt100.lisp.evidence/dec-vt100/rendering/decdwl-doubles-glyph-width--demo-appearance.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004305Z-f995/dec-vt100.lisp.evidence/dec-vt100/rendering/decdwl-doubles-glyph-width--demo-appearance.txt) |
| [xterm acting as a VT102](../../../../results/xterm-102/references/2026-11-16T172855Z-9a6c/dec-vt100_rendering_decdwl-doubles-glyph-width_demo.lisp.card.md)<br><sub>Earlier runs: [2026-11-16T172831Z-fdeb](../../../../results/xterm-102/references/2026-11-16T172831Z-fdeb/dec-vt100_rendering_decdwl-doubles-glyph-width_scored.lisp.card.md)</sub> | DEC VT100 (strict; AVO optional) | ❔ unobservable | <a href="../../../../results/xterm-102/references/2026-11-16T172855Z-9a6c/dec-vt100_rendering_decdwl-doubles-glyph-width_demo.lisp.evidence/2026-11-16T172855Z-9a6c/1/1/captures/dec-vt100-rendering-decdwl-doubles-glyph-width--demo-appearance.png"><img src="../../../../results/xterm-102/references/2026-11-16T172855Z-9a6c/dec-vt100_rendering_decdwl-doubles-glyph-width_demo.lisp.evidence/2026-11-16T172855Z-9a6c/1/1/captures/dec-vt100-rendering-decdwl-doubles-glyph-width--demo-appearance.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [urxvt--rxvt-unicode](../../../../results/matrix/urxvt--rxvt-unicode.md), [xterm-102--dec-vt100](../../../../results/matrix/xterm-102--dec-vt100.md), [xterm-102--dec-vt102](../../../../results/matrix/xterm-102--dec-vt102.md), [xterm-220--dec-vt220](../../../../results/matrix/xterm-220--dec-vt220.md), [xterm-220-8bit--dec-vt220](../../../../results/matrix/xterm-220-8bit--dec-vt220.md), [xterm-220-udk--dec-vt220](../../../../results/matrix/xterm-220-udk--dec-vt220.md), [xterm-320--dec-vt320](../../../../results/matrix/xterm-320--dec-vt320.md), [xterm-420--dec-vt100](../../../../results/matrix/xterm-420--dec-vt100.md), [xterm-420--dec-vt102](../../../../results/matrix/xterm-420--dec-vt102.md), [xterm-420--dec-vt220](../../../../results/matrix/xterm-420--dec-vt220.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, Control Sequences, DECDWL; Tables 3-6, 3-7 and 3-8

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt100/rendering/decdwl-doubles-glyph-width` · status draft · origin dec-vt100 · home `dec-vt100` · sequences `ESC #6NAMEDECDWL`</sub>
