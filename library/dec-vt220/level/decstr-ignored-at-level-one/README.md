# In VT100 mode the soft reset is ignored

When a VT220 is told to behave like a VT100, it must also ignore the VT220's own commands, because a real VT100 does not know them. The soft reset is one of them, so in VT100 mode it must change nothing.

## What you should see

The terminal was switched to VT100 mode, rows 5 to 10 were made a scrolling region with positions counted from its top, and then a soft reset was sent, which a VT100 does not know. The cursor was then sent to "row 24", which inside the region means row 10, so the A covers the dot on row 10. The line "Terminal answered:" must match "Correct answer: row 6, column 2". A terminal that obeyed the soft reset puts the A on row 24 and answers row 24.

## The original

No exemplar has been captured yet; it will come from **xterm acting as a VT220**.

*Caveat:* Stand-in: no VT220 emulator runs here without ROMs (MAME vt240 needs them), so this is xterm configured to identify as a VT220 (decTerminalID 220), not DEC VT220 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.card.md#dec-vt220-level-decstr-ignored-at-level-one) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.evidence/dec-vt220/level/decstr-ignored-at-level-one--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.evidence/dec-vt220/level/decstr-ignored-at-level-one--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt220-level-decstr-ignored-at-level-one) | DEC VT320 (DEC Level 3) | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/level/decstr-ignored-at-level-one--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/level/decstr-ignored-at-level-one--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md#dec-vt220-level-decstr-ignored-at-level-one) | DEC VT420 (DEC Level 4) | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.evidence/dec-vt220/level/decstr-ignored-at-level-one--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.evidence/dec-vt220/level/decstr-ignored-at-level-one--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt220-level-decstr-ignored-at-level-one) | DEC VT520 / VT525 (DEC Level 5) | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.evidence/dec-vt220/level/decstr-ignored-at-level-one--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.evidence/dec-vt220/level/decstr-ignored-at-level-one--demo.txt) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-15T221135Z.lisp.card.md#dec-vt220-level-decstr-ignored-at-level-one) | DEC VT220 (DEC Level 2) | ❌ fail | [screenshot demo](../../../../results/xterm-220/run-2026-11-15T221135Z.lisp.evidence/dec-vt220/level/decstr-ignored-at-level-one--demo.png) |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/run-2026-11-15T221217Z.lisp.card.md#dec-vt220-level-decstr-ignored-at-level-one) | DEC VT220 (DEC Level 2) | ❌ fail | [screenshot demo](../../../../results/xterm-220-8bit/run-2026-11-15T221217Z.lisp.evidence/dec-vt220/level/decstr-ignored-at-level-one--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.card.md#dec-vt220-level-decstr-ignored-at-level-one) | DEC VT320 (DEC Level 3) | ❌ fail | [screenshot demo](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.evidence/dec-vt220/level/decstr-ignored-at-level-one--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T221141Z.lisp.card.md#dec-vt220-level-decstr-ignored-at-level-one) | DEC VT220 (DEC Level 2) | ❌ fail | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T221141Z.lisp.evidence/dec-vt220/level/decstr-ignored-at-level-one--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md#dec-vt220-level-decstr-ignored-at-level-one) | DEC VT420 (DEC Level 4) | ❌ fail | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.evidence/dec-vt220/level/decstr-ignored-at-level-one--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt220-level-decstr-ignored-at-level-one) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.evidence/dec-vt220/level/decstr-ignored-at-level-one--demo.png) |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt220-level-decstr-ignored-at-level-one) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | [screenshot demo](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.evidence/dec-vt220/level/decstr-ignored-at-level-one--demo.png) |

## Sources

- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, 4.18.1 Soft Terminal Reset (DECSTR) ("When the terminal is in VT100 or VT52 mode, the escape sequence is ignored")
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 4, SOFT TERMINAL RESET DECSTR, Note b
- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, 4.3 Compatibility Level (DECSCL)

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt220/level/decstr-ignored-at-level-one` · status draft · origin dec-vt220 · home `dec-vt220` · sequences `DECSCL: CSI Pl;Pc" p`, `DECSTR: CSI ! p`</sub>
