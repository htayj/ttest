# A soft reset brings back ordinary letters

Terminals can switch to a line-drawing alphabet, in which letters such as q and x show up as pieces of boxes. A soft reset must switch back to the ordinary alphabet, or a program that crashed while drawing boxes would leave every later letter turned into lines.

## What you should see

The before-reset picture shows the letters lqqk as the top of a small box on row 6; rows 8 and 9 are still blank. In after-reset, row 6 still shows the box top, while rows 8 and 9 must end in the plain letters lqqk after a soft reset. A terminal that keeps the line-drawing alphabet draws box pieces on row 8 or row 9 instead.

## The original

No exemplar has been captured yet; it will come from **xterm acting as a VT220**.

*Caveat:* Stand-in: no VT220 emulator runs here without ROMs (MAME vt240 needs them), so this is xterm configured to identify as a VT220 (decTerminalID 220), not DEC VT220 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-sets) | DEC VT220 (DEC Level 2) | ❌ fail | <a href="../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-sets) | DEC VT320 (DEC Level 3) | ❌ fail | <a href="../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-sets) | DEC VT420 (DEC Level 4) | ❌ fail | <a href="../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-sets) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | <a href="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.txt) |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt220-reset-decstr-resets-character-sets) | DEC VT520 / VT525 (DEC Level 5) | ❔ unobservable | <a href="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.png"><img src="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm-220--dec-vt220](../../../../results/matrix/xterm-220--dec-vt220.md), [xterm-220-8bit--dec-vt220](../../../../results/matrix/xterm-220-8bit--dec-vt220.md), [xterm-320--dec-vt320](../../../../results/matrix/xterm-320--dec-vt320.md), [xterm-420--dec-vt220](../../../../results/matrix/xterm-420--dec-vt220.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, 4.18.1 Soft Terminal Reset (DECSTR), Table 4-10, Character Sets
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 4, SOFT TERMINAL RESET DECSTR, In Use Table; Designated Sets
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECSTR—Soft Terminal Reset, Table 5–9, All character sets

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt220/reset/decstr-resets-character-sets` · status draft · origin dec-vt220 · home `dec-vt220` · sequences `DECSTR: CSI ! p`, `ESC (0NAMESCS`, `SO`</sub>
