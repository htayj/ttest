# Hiding the text cursor

The cursor is positioned between two square brackets and switched off. The letters remain; only the cursor should disappear.

## What you should see

Row 8 reads Cursor target: \[ \]. The blank inside the brackets has no visible cursor block or underline. A mode report alone cannot prove it vanished.

## The original

No exemplar has been captured yet; it will come from **xterm acting as a VT220**.

*Caveat:* Xterm stand-in on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.card.md)<br><sub>Earlier runs: [2026-11-16T173304Z-e426](../../../../results/ghostty-vt/references/2026-11-16T173304Z-e426/v7-ghostty-vt220.lisp)</sub> | DEC VT220 (DEC Level 2) | ❔ unobservable | <a href="../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.evidence/dec-vt220/rendering/dectcem-hides-cursor--scored-appearance.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.evidence/dec-vt220/rendering/dectcem-hides-cursor--scored-appearance.svg" alt="screen render scored" width="240"></a><br>[screen as text scored](../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.evidence/dec-vt220/rendering/dectcem-hides-cursor--scored-appearance.txt)<br><a href="../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.evidence/dec-vt220/rendering/dectcem-hides-cursor--demo-appearance.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.evidence/dec-vt220/rendering/dectcem-hides-cursor--demo-appearance.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.evidence/dec-vt220/rendering/dectcem-hides-cursor--demo-appearance.txt) |
| [xterm acting as a VT220](../../../../results/xterm-220/references/2026-11-16T173343Z-22d1/dec-vt220_rendering_dectcem-hides-cursor_demo.lisp.card.md)<br><sub>Earlier runs: [2026-11-16T173321Z-bb70](../../../../results/xterm-220/references/2026-11-16T173321Z-bb70/dec-vt220_rendering_dectcem-hides-cursor_scored.lisp.card.md)</sub> | DEC VT220 (DEC Level 2) · all levels | ❔ unobservable | <a href="../../../../results/xterm-220/references/2026-11-16T173343Z-22d1/dec-vt220_rendering_dectcem-hides-cursor_demo.lisp.evidence/2026-11-16T173343Z-22d1/1/1/captures/dec-vt220-rendering-dectcem-hides-cursor--demo-appearance.png"><img src="../../../../results/xterm-220/references/2026-11-16T173343Z-22d1/dec-vt220_rendering_dectcem-hides-cursor_demo.lisp.evidence/2026-11-16T173343Z-22d1/1/1/captures/dec-vt220-rendering-dectcem-hides-cursor--demo-appearance.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT220](../../../../results/xterm-220/pairs/2026-11-18T100957Z-79d5/run.lisp.card.md)<br><sub>Earlier runs: [2026-11-16T200649Z-6b76](../../../../results/xterm-220/pairs/2026-11-16T200649Z-6b76/run.lisp.card.md)</sub> | DEC VT220 (DEC Level 2) · capped at level 2 | ❔ unobservable | <a href="../../../../results/xterm-220/pairs/2026-11-18T100957Z-79d5/run.lisp.evidence/2026-11-18T100957Z-79d5/1/1/captures/dec-vt220-rendering-dectcem-hides-cursor--demo-appearance.png"><img src="../../../../results/xterm-220/pairs/2026-11-18T100957Z-79d5/run.lisp.evidence/2026-11-18T100957Z-79d5/1/1/captures/dec-vt220-rendering-dectcem-hides-cursor--demo-appearance.png" alt="screenshot demo" width="240"></a> |
| [xterm with a VT220 programmable keyboard](../../../../results/xterm-220-udk/pairs/2026-11-18T124651Z-5d0c/run.lisp.card.md)<br><sub>Earlier runs: [2026-11-18T124624Z-5b40](../../../../results/xterm-220-udk/pairs/2026-11-18T124624Z-5b40/run.lisp.card.md)</sub> | DEC VT220 (DEC Level 2) | ❔ unobservable | <a href="../../../../results/xterm-220-udk/pairs/2026-11-18T124651Z-5d0c/run.lisp.evidence/2026-11-18T124651Z-5d0c/1/1/captures/dec-vt220-rendering-dectcem-hides-cursor--demo-appearance.png"><img src="../../../../results/xterm-220-udk/pairs/2026-11-18T124651Z-5d0c/run.lisp.evidence/2026-11-18T124651Z-5d0c/1/1/captures/dec-vt220-rendering-dectcem-hides-cursor--demo-appearance.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm-220--dec-vt220](../../../../results/matrix/xterm-220--dec-vt220.md), [xterm-220-8bit--dec-vt220](../../../../results/matrix/xterm-220-8bit--dec-vt220.md), [xterm-220-udk--dec-vt220](../../../../results/matrix/xterm-220-udk--dec-vt220.md), [xterm-320--dec-vt320](../../../../results/matrix/xterm-320--dec-vt320.md), [xterm-420--dec-vt220](../../../../results/matrix/xterm-420--dec-vt220.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, §4.6.7 Text Cursor Enable Mode (DECTCEM)

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt220/rendering/dectcem-hides-cursor` · status draft · origin dec-vt220 · home `dec-vt220` · sequences `DECTCEM: CSI ?25 l`</sub>
