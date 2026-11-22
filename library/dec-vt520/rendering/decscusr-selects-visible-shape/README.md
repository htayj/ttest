# A block cursor and an underline cursor

Two pictures show the same cursor position between brackets. The first requests a steady block; the second requests a steady underline.

## What you should see

In block, the blank between brackets on row 8 contains a filled cursor block. In underline, the same blank has only a thin underline. The bracket text does not change. Neither picture tests blinking.

## The original

No exemplar has been captured yet; it will come from **xterm acting as a VT520**.

*Caveat:* Xterm stand-in on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt520-rendering-decscusr-selects-visible-shape)<br><sub>Earlier runs: [2026-11-16T173321Z-6927](../../../../results/ghostty-vt/references/2026-11-16T173321Z-6927/v7-ghostty-vt520.lisp)</sub> | DEC VT520 / VT525 (DEC Level 5) | ❔ unobservable | <a href="../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt520/rendering/decscusr-selects-visible-shape--scored-block.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt520/rendering/decscusr-selects-visible-shape--scored-block.svg" alt="screen render scored" width="240"></a><br><a href="../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt520/rendering/decscusr-selects-visible-shape--scored-underline.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt520/rendering/decscusr-selects-visible-shape--scored-underline.svg" alt="screen render scored" width="240"></a><br>[screen as text scored](../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt520/rendering/decscusr-selects-visible-shape--scored-block.txt)<br>[screen as text scored](../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt520/rendering/decscusr-selects-visible-shape--scored-underline.txt)<br><a href="../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt520/rendering/decscusr-selects-visible-shape--demo-block.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt520/rendering/decscusr-selects-visible-shape--demo-block.svg" alt="screen render demo" width="240"></a><br><a href="../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt520/rendering/decscusr-selects-visible-shape--demo-underline.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt520/rendering/decscusr-selects-visible-shape--demo-underline.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt520/rendering/decscusr-selects-visible-shape--demo-block.txt)<br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt520/rendering/decscusr-selects-visible-shape--demo-underline.txt) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt520-rendering-decscusr-selects-visible-shape)<br><sub>Earlier runs: [2026-11-16T173642Z-0983](../../../../results/xterm-520/references/2026-11-16T173642Z-0983/dec-vt520_rendering_decscusr-selects-visible-shape_scored.lisp.card.md)</sub> | DEC VT520 / VT525 (DEC Level 5) | ❔ unobservable | <a href="../../../../results/xterm-520/references/2026-11-16T173710Z-b24f/dec-vt520_rendering_decscusr-selects-visible-shape_demo.lisp.evidence/2026-11-16T173710Z-b24f/1/1/captures/dec-vt520-rendering-decscusr-selects-visible-shape--demo-block.png"><img src="../../../../results/xterm-520/references/2026-11-16T173710Z-b24f/dec-vt520_rendering_decscusr-selects-visible-shape_demo.lisp.evidence/2026-11-16T173710Z-b24f/1/1/captures/dec-vt520-rendering-decscusr-selects-visible-shape--demo-block.png" alt="screenshot demo" width="240"></a><br><a href="../../../../results/xterm-520/references/2026-11-16T173710Z-b24f/dec-vt520_rendering_decscusr-selects-visible-shape_demo.lisp.evidence/2026-11-16T173710Z-b24f/1/1/captures/dec-vt520-rendering-decscusr-selects-visible-shape--demo-underline.png"><img src="../../../../results/xterm-520/references/2026-11-16T173710Z-b24f/dec-vt520_rendering_decscusr-selects-visible-shape_demo.lisp.evidence/2026-11-16T173710Z-b24f/1/1/captures/dec-vt520-rendering-decscusr-selects-visible-shape--demo-underline.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECSCUSR—Set Cursor Style, Ps=2 steady block, Ps=4 steady underline
- [Host Interface Functions Checklist (Peter Sichel, DEC)](https://invisible-island.net/xterm/ctlseqs/dec_term_function_checklist.pdf), 12 January 1994 — DECSCUSR, first used VT510

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt520/rendering/decscusr-selects-visible-shape` · status draft · origin dec-vt510 · home `dec-vt520` · sequences `DECSCUSR: CSI Ps  q`</sub>
