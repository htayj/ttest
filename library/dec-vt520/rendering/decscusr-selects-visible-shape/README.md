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
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt520-rendering-decscusr-selects-visible-shape)<br><sub>Earlier runs: [2026-11-16T173321Z-6927](../../../../results/ghostty-vt/references/2026-11-16T173321Z-6927.tar.zst)</sub> | DEC VT520 / VT525 (DEC Level 5) | – cannot be checked here | <a href="../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt520-rendering-decscusr-selects-visible-shape"><img src="../../../../results/media/7d/7dcc4ac310cdf1f81078fc0241319159e97d041c8ff3c3355801b941ec4a027c.svg" alt="screen render scored" width="240"></a><br><a href="../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt520-rendering-decscusr-selects-visible-shape"><img src="../../../../results/media/7d/7dcc4ac310cdf1f81078fc0241319159e97d041c8ff3c3355801b941ec4a027c.svg" alt="screen render scored" width="240"></a><br>[screen as text scored](../../../../results/media/72/722aa53381a92aa5f73507064254c0b09add69f46f71bf87e60e53f51f1addfa.txt)<br>[screen as text scored](../../../../results/media/72/722aa53381a92aa5f73507064254c0b09add69f46f71bf87e60e53f51f1addfa.txt)<br><a href="../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt520-rendering-decscusr-selects-visible-shape"><img src="../../../../results/media/7d/7dcc4ac310cdf1f81078fc0241319159e97d041c8ff3c3355801b941ec4a027c.svg" alt="screen render demo" width="240"></a><br><a href="../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt520-rendering-decscusr-selects-visible-shape"><img src="../../../../results/media/7d/7dcc4ac310cdf1f81078fc0241319159e97d041c8ff3c3355801b941ec4a027c.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/media/72/722aa53381a92aa5f73507064254c0b09add69f46f71bf87e60e53f51f1addfa.txt)<br>[screen as text demo](../../../../results/media/72/722aa53381a92aa5f73507064254c0b09add69f46f71bf87e60e53f51f1addfa.txt) |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt520.card.md#dec-vt520-rendering-decscusr-selects-visible-shape)<br><sub>Earlier runs: [2026-11-22T211236Z-b63d](../../../../results/xterm-520/pairs/2026-11-22T211236Z-b63d.tar.zst), [2026-11-18T171623Z-857a](../../../../results/xterm-520/pairs/2026-11-18T171623Z-857a.tar.zst), [2026-11-18T171557Z-9925](../../../../results/xterm-520/pairs/2026-11-18T171557Z-9925.tar.zst), [2026-11-16T173710Z-b24f](../../../../results/xterm-520/references/2026-11-16T173710Z-b24f.tar.zst), [2026-11-16T173642Z-0983](../../../../results/xterm-520/references/2026-11-16T173642Z-0983.tar.zst)</sub> | DEC VT520 / VT525 (DEC Level 5) | ❔ not checked yet | <a href="../../../../results/xterm-520/dec-vt520.card.md#dec-vt520-rendering-decscusr-selects-visible-shape"><img src="../../../../results/media/57/57a0d3387ecbc3075e50595fdf9a3c6dec9e6055aa98172aa27cbab64b2415d2.png" alt="screenshot scored" width="240"></a><br><a href="../../../../results/xterm-520/dec-vt520.card.md#dec-vt520-rendering-decscusr-selects-visible-shape"><img src="../../../../results/media/be/becf3c70b99941f1f87f53f519aa270dd0e3ca8682e0af7ba6fe6610b65fe160.png" alt="screenshot scored" width="240"></a><br><a href="../../../../results/xterm-520/dec-vt520.card.md#dec-vt520-rendering-decscusr-selects-visible-shape"><img src="../../../../results/media/57/57a0d3387ecbc3075e50595fdf9a3c6dec9e6055aa98172aa27cbab64b2415d2.png" alt="screenshot demo" width="240"></a><br><a href="../../../../results/xterm-520/dec-vt520.card.md#dec-vt520-rendering-decscusr-selects-visible-shape"><img src="../../../../results/media/be/becf3c70b99941f1f87f53f519aa270dd0e3ca8682e0af7ba6fe6610b65fe160.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/dec-vt520.card.md#dec-vt520-rendering-decscusr-selects-visible-shape)<br><sub>Earlier runs: [2026-11-18T191549Z-4248](../../../../results/xterm-525/pairs/2026-11-18T191549Z-4248.tar.zst), [2026-11-18T191522Z-d34f](../../../../results/xterm-525/pairs/2026-11-18T191522Z-d34f.tar.zst)</sub> | DEC VT520 / VT525 (DEC Level 5) | ❔ not checked yet | <a href="../../../../results/xterm-525/dec-vt520.card.md#dec-vt520-rendering-decscusr-selects-visible-shape"><img src="../../../../results/media/57/57a0d3387ecbc3075e50595fdf9a3c6dec9e6055aa98172aa27cbab64b2415d2.png" alt="screenshot scored" width="240"></a><br><a href="../../../../results/xterm-525/dec-vt520.card.md#dec-vt520-rendering-decscusr-selects-visible-shape"><img src="../../../../results/media/be/becf3c70b99941f1f87f53f519aa270dd0e3ca8682e0af7ba6fe6610b65fe160.png" alt="screenshot scored" width="240"></a><br><a href="../../../../results/xterm-525/dec-vt520.card.md#dec-vt520-rendering-decscusr-selects-visible-shape"><img src="../../../../results/media/57/57a0d3387ecbc3075e50595fdf9a3c6dec9e6055aa98172aa27cbab64b2415d2.png" alt="screenshot demo" width="240"></a><br><a href="../../../../results/xterm-525/dec-vt520.card.md#dec-vt520-rendering-decscusr-selects-visible-shape"><img src="../../../../results/media/be/becf3c70b99941f1f87f53f519aa270dd0e3ca8682e0af7ba6fe6610b65fe160.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Documented: a cited passage states the rule.

- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 5 DECSCUSR, p. 5-127: “When the cursor is enabled, explicit styles 2 and 4 display a steady block and a steady underline at the cursor position.”

<sub>Audited 2026-11-27</sub>

## Sources

- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECSCUSR—Set Cursor Style, Ps=2 steady block, Ps=4 steady underline
- [Host Interface Functions Checklist (Peter Sichel, DEC)](https://invisible-island.net/xterm/ctlseqs/dec_term_function_checklist.pdf), 12 January 1994 — DECSCUSR, first used VT510

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt520/rendering/decscusr-selects-visible-shape` · status draft · origin dec-vt510 · home `dec-vt520` · sequences `DECSCUSR: CSI Ps  q`</sub>
