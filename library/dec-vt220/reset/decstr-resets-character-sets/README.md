# A soft reset brings back ordinary letters

Terminals can switch to a line-drawing alphabet, in which letters such as q and x show up as pieces of boxes. A soft reset must switch back to the ordinary alphabet, or a program that crashed while drawing boxes would leave every later letter turned into lines.

## What you should see

Row 6 shows the line-drawing alphabet at work: the letters lqqk appear as the top of a small box. Then the terminal got a soft reset and the same letters were written on row 8 and row 9; both rows must end in the plain letters lqqk. A terminal that keeps the line-drawing alphabet draws box pieces on row 8 or row 9 instead.

## The original

No exemplar has been captured yet; it will come from **xterm acting as a VT220**.

*Caveat:* Stand-in: no VT220 emulator runs here without ROMs (MAME vt240 needs them), so this is xterm configured to identify as a VT220 (decTerminalID 220), not DEC VT220 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-sets) | DEC VT220 (DEC Level 2) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-sets) | DEC VT320 (DEC Level 3) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-sets) | DEC VT420 (DEC Level 4) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-sets) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.txt) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-15T221135Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-sets) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screenshot demo](../../../../results/xterm-220/run-2026-11-15T221135Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.png) |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/run-2026-11-15T221217Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-sets) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screenshot demo](../../../../results/xterm-220-8bit/run-2026-11-15T221217Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-sets) | DEC VT320 (DEC Level 3) | ❔ unobservable | [screenshot demo](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T221141Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-sets) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T221141Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-sets) | DEC VT420 (DEC Level 4) | ❔ unobservable | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-sets) | DEC VT520 / VT525 (DEC Level 5) | ❔ unobservable | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.png) |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-sets) | DEC VT520 / VT525 (DEC Level 5) | ❔ unobservable | [screenshot demo](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.png) |

## Sources

- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, 4.18.1 Soft Terminal Reset (DECSTR), Table 4-10, Character Sets
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 4, SOFT TERMINAL RESET DECSTR, In Use Table; Designated Sets
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECSTR—Soft Terminal Reset, Table 5–9, All character sets

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt220/reset/decstr-resets-character-sets` · status draft · origin dec-vt220 · home `dec-vt220` · sequences `DECSTR: CSI ! p`, `ESC (0NAMESCS`, `SO`</sub>
