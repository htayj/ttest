# A block cursor and an underline cursor

Two pictures show the same cursor position between brackets. The first requests a steady block; the second requests a steady underline.

## What you should see

In block, the blank between brackets on row 8 contains a filled cursor block. In underline, the same blank has only a thin underline. The bracket text does not change. Neither picture tests blinking.

## The original

No exemplar has been captured yet; it will come from **xterm acting as a VT520**.

*Caveat:* Xterm stand-in on an owned display, not DEC firmware. Diagnostic evidence does not establish hardware conformance.

## How scored terminals did

No whole-standard score is shown for this behaviour.

Selected cold-run evidence: [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECSCUSR—Set Cursor Style, Ps=2 steady block, Ps=4 steady underline
- [Host Interface Functions Checklist (Peter Sichel, DEC)](https://invisible-island.net/xterm/ctlseqs/dec_term_function_checklist.pdf), 12 January 1994 — DECSCUSR, first used VT510

A verification status is the catalog's recorded assessment, not a freshness check. A historical run can still be linked even when its source has changed or the case needs to be tested again.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt520/rendering/decscusr-selects-visible-shape` · status draft · origin dec-vt510 · home `dec-vt520` · sequences `DECSCUSR: CSI Ps  q`</sub>
