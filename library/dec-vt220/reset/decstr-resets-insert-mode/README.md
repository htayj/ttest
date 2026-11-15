# A soft reset switches typing over back on

In insert mode, each new character pushes the rest of the line to the right; in the normal replace mode it simply overwrites what is there. A soft reset must put the terminal back into replace mode, or every later program would scramble its lines by pushing old text along.

## What you should see

Row 7 first held 0123456789. Insert mode was turned on, the terminal got a soft reset, and ABC was written at the start of row 7. Row 7 must read ABC3456789: the letters replaced 0, 1 and 2. If insert mode survived the reset, the row reads ABC0123456789 instead.

## The original

![A soft reset switches typing over back on as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420 (stand-in)** <sub>`xterm-420 412` · run `2026-11-15T221141Z-5742`, 2026-11-15T22:11:41Z, test `dec-vt220/reset/decstr-resets-insert-mode#demo`</sub>

*Caveat:* Stand-in: no VT220 emulator runs here without ROMs, and reading back what is on the screen needs the VT420's checksum report, so this is xterm configured as a VT420 (decTerminalID 420), not DEC VT220 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.card.md#dec-vt220-reset-decstr-resets-insert-mode) | DEC VT220 (DEC Level 2) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.evidence/dec-vt220/reset/decstr-resets-insert-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.evidence/dec-vt220/reset/decstr-resets-insert-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt220-reset-decstr-resets-insert-mode) | DEC VT320 (DEC Level 3) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/reset/decstr-resets-insert-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/reset/decstr-resets-insert-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md#dec-vt220-reset-decstr-resets-insert-mode) | DEC VT420 (DEC Level 4) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.evidence/dec-vt220/reset/decstr-resets-insert-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.evidence/dec-vt220/reset/decstr-resets-insert-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt220-reset-decstr-resets-insert-mode) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.evidence/dec-vt220/reset/decstr-resets-insert-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.evidence/dec-vt220/reset/decstr-resets-insert-mode--demo.txt) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-15T221135Z.lisp.card.md#dec-vt220-reset-decstr-resets-insert-mode) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screenshot demo](../../../../results/xterm-220/run-2026-11-15T221135Z.lisp.evidence/dec-vt220/reset/decstr-resets-insert-mode--demo.png) |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/run-2026-11-15T221217Z.lisp.card.md#dec-vt220-reset-decstr-resets-insert-mode) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screenshot demo](../../../../results/xterm-220-8bit/run-2026-11-15T221217Z.lisp.evidence/dec-vt220/reset/decstr-resets-insert-mode--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.card.md#dec-vt220-reset-decstr-resets-insert-mode) | DEC VT320 (DEC Level 3) | ❔ unobservable | [screenshot demo](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.evidence/dec-vt220/reset/decstr-resets-insert-mode--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T221141Z.lisp.card.md#dec-vt220-reset-decstr-resets-insert-mode) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T221141Z.lisp.evidence/dec-vt220/reset/decstr-resets-insert-mode--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md#dec-vt220-reset-decstr-resets-insert-mode) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.evidence/dec-vt220/reset/decstr-resets-insert-mode--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt220-reset-decstr-resets-insert-mode) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.evidence/dec-vt220/reset/decstr-resets-insert-mode--demo.png) |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt220-reset-decstr-resets-insert-mode) | DEC VT520 / VT525 (DEC Level 5) | ❔ unobservable | [screenshot demo](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.evidence/dec-vt220/reset/decstr-resets-insert-mode--demo.png) |

## Sources

- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, 4.18.1 Soft Terminal Reset (DECSTR), Table 4-10, Insert/replace
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 4, SOFT TERMINAL RESET DECSTR, Insert/Replacement Mode
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECSTR—Soft Terminal Reset, Table 5–9, Insert/replace IRM

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt220/reset/decstr-resets-insert-mode` · status draft · origin dec-vt220 · home `dec-vt220` · sequences `DECSTR: CSI ! p`, `IRM: CSI 4 h`</sub>
