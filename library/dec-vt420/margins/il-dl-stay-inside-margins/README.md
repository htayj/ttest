# Inserting and deleting lines stays inside the side margins

When a program inserts or deletes a line, the lines below move down or up; with side margins set, only the part of each line between the margins moves and the text to the left and right stays put. This lets a program add or remove a line in one pane of a split screen without disturbing the pane next to it.

## What you should see

Five rows of letters, a to e from top to bottom, run across the screen, with a frame around their middle part. A line was inserted at the second row inside the frame: inside the frame the rows now read a, a blank row, b, c, d (e was pushed out at the bottom), while outside the frame they still read a to e. If whole lines moved, the side parts moved down as well.

## The original

No exemplar has been captured yet; it will come from **xterm acting as a VT420**.

*Caveat:* Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.card.md#dec-vt420-margins-il-dl-stay-inside-margins) | DEC VT420 (DEC Level 4) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/dec-vt420/margins/il-dl-stay-inside-margins--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/dec-vt420/margins/il-dl-stay-inside-margins--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.card.md#dec-vt420-margins-il-dl-stay-inside-margins) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/dec-vt420/margins/il-dl-stay-inside-margins--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/dec-vt420/margins/il-dl-stay-inside-margins--demo.txt) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.card.md#dec-vt420-margins-il-dl-stay-inside-margins) | DEC VT420 (DEC Level 4) | ❌ fail | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.evidence/dec-vt420/margins/il-dl-stay-inside-margins--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.card.md#dec-vt420-margins-il-dl-stay-inside-margins) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.evidence/dec-vt420/margins/il-dl-stay-inside-margins--demo.png) |

## Sources

- [VT420 Programmer Reference Manual EK-VT420-RM.002](https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf), EK-VT420-RM.002, second edition, February 1992 — Chapter 6, Set Left and Right Margins (DECSLRM), p. 133
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, 5.11, INSERT LINE IL, Description and algorithm, p. 5-146 to 5-147
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, 5.11, DELETE LINE DL, Description and algorithm, p. 5-148 to 5-149
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, 5.14.2, Scroll Up and 5.14.3 Scroll Down, p. 5-210 to 5-211

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt420/margins/il-dl-stay-inside-margins` · status draft · origin dec-vt420 · home `dec-vt420` · sequences `IL: CSI Pn L`, `DL: CSI Pn M`, `DECSLRM: CSI Pl;Pr s`</sub>
