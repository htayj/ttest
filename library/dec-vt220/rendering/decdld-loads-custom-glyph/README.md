# Drawing a small downloaded hollow box

A program can supply its own tiny letter shapes. This demo supplies a hollow box and draws it three times, then switches back to ordinary letters. It tests one shape, not a complete downloadable font.

## What you should see

Row 6 says ASCII: !!! with ordinary exclamation marks. Row 8 says Custom: followed by three hollow rectangular boxes, not exclamation marks. The boxes have seven dot columns and ten dot rows before the emulator scales them to its font. Row 10 says Back to ASCII: !!! with ordinary punctuation again.

## The original

No exemplar has been captured yet; it will come from **xterm acting as a VT220**.

*Caveat:* Dedicated fresh xterm stand-in, not VT220 firmware. Font scaling is emulator-specific; pixels are diagnostic without an independently reviewed baseline.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.card.md)<br><sub>Earlier runs: [2026-11-16T173304Z-e426](../../../../results/ghostty-vt/references/2026-11-16T173304Z-e426/v7-ghostty-vt220.lisp)</sub> | DEC VT220 (DEC Level 2) | ❔ unobservable | <a href="../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.evidence/dec-vt220/rendering/decdld-loads-custom-glyph--scored-custom-glyph.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.evidence/dec-vt220/rendering/decdld-loads-custom-glyph--scored-custom-glyph.svg" alt="screen render scored" width="240"></a><br>[screen as text scored](../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.evidence/dec-vt220/rendering/decdld-loads-custom-glyph--scored-custom-glyph.txt)<br><a href="../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.evidence/dec-vt220/rendering/decdld-loads-custom-glyph--demo-custom-glyph.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.evidence/dec-vt220/rendering/decdld-loads-custom-glyph--demo-custom-glyph.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.evidence/dec-vt220/rendering/decdld-loads-custom-glyph--demo-custom-glyph.txt) |
| [xterm acting as a VT220](../../../../results/xterm-220/references/2026-11-16T173429Z-38b3/dec-vt220_rendering_decdld-loads-custom-glyph_demo.lisp.card.md)<br><sub>Earlier runs: [2026-11-16T173406Z-ad3b](../../../../results/xterm-220/references/2026-11-16T173406Z-ad3b/dec-vt220_rendering_decdld-loads-custom-glyph_scored.lisp.card.md)</sub> | DEC VT220 (DEC Level 2) · all levels | ❔ unobservable | <a href="../../../../results/xterm-220/references/2026-11-16T173429Z-38b3/dec-vt220_rendering_decdld-loads-custom-glyph_demo.lisp.evidence/2026-11-16T173429Z-38b3/1/1/captures/dec-vt220-rendering-decdld-loads-custom-glyph--demo-custom-glyph.png"><img src="../../../../results/xterm-220/references/2026-11-16T173429Z-38b3/dec-vt220_rendering_decdld-loads-custom-glyph_demo.lisp.evidence/2026-11-16T173429Z-38b3/1/1/captures/dec-vt220-rendering-decdld-loads-custom-glyph--demo-custom-glyph.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT220](../../../../results/xterm-220/pairs/2026-11-18T101047Z-438f/run.lisp.card.md)<br><sub>Earlier runs: [2026-11-18T101022Z-ab5d](../../../../results/xterm-220/pairs/2026-11-18T101022Z-ab5d/run.lisp.card.md)</sub> | DEC VT220 (DEC Level 2) · capped at level 2 | ❔ unobservable | <a href="../../../../results/xterm-220/pairs/2026-11-18T101047Z-438f/run.lisp.evidence/2026-11-18T101047Z-438f/1/1/captures/dec-vt220-rendering-decdld-loads-custom-glyph--demo-custom-glyph.png"><img src="../../../../results/xterm-220/pairs/2026-11-18T101047Z-438f/run.lisp.evidence/2026-11-18T101047Z-438f/1/1/captures/dec-vt220-rendering-decdld-loads-custom-glyph--demo-custom-glyph.png" alt="screenshot demo" width="240"></a> |
| [xterm with a VT220 programmable keyboard](../../../../results/xterm-220-udk/pairs/2026-11-18T124844Z-d4d4/run.lisp.card.md)<br><sub>Earlier runs: [2026-11-18T124718Z-b9e2](../../../../results/xterm-220-udk/pairs/2026-11-18T124718Z-b9e2/run.lisp.card.md)</sub> | DEC VT220 (DEC Level 2) | ❔ unobservable | <a href="../../../../results/xterm-220-udk/pairs/2026-11-18T124844Z-d4d4/run.lisp.evidence/2026-11-18T124844Z-d4d4/1/1/captures/dec-vt220-rendering-decdld-loads-custom-glyph--demo-custom-glyph.png"><img src="../../../../results/xterm-220-udk/pairs/2026-11-18T124844Z-d4d4/run.lisp.evidence/2026-11-18T124844Z-d4d4/1/1/captures/dec-vt220-rendering-decdld-loads-custom-glyph--demo-custom-glyph.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm-220--dec-vt220](../../../../results/matrix/xterm-220--dec-vt220.md), [xterm-220-8bit--dec-vt220](../../../../results/matrix/xterm-220-8bit--dec-vt220.md), [xterm-220-udk--dec-vt220](../../../../results/matrix/xterm-220-udk--dec-vt220.md), [xterm-320--dec-vt320](../../../../results/matrix/xterm-320--dec-vt320.md), [xterm-420--dec-vt220](../../../../results/matrix/xterm-420--dec-vt220.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, §§4.16.1–4.16.2, Dynamically Redefinable Character Sets, Table 4-9; §4.4.2, soft character set designation
- [xterm(1) manual page](https://invisible-island.net/xterm/manpage/xterm.html), XTerm Patch #412 source snapshot (2026-10-11) — DESCRIPTION, VT220 emulation limitation: soft fonts are not supported

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt220/rendering/decdld-loads-custom-glyph` · status draft · origin dec-vt220 · home `dec-vt220` · sequences `DCS Pfn;Pcn;Pe;Pcms;Pw;Pt{Dscs Sxbp ST`, `ESC ( @NAMESCS`</sub>
