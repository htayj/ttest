# A soft reset turns automatic wrapping off

With automatic wrapping off, text that reaches the right edge of the screen does not continue on the next line: each further character overwrites the last column. DEC's terminals switch wrapping off on a soft reset, so a program that wants wrapping after a soft reset has to turn it back on.

## What you should see

After the soft reset, the letters ABCDE were written starting in column 77 of row 5. With wrapping off, the row ends in ABCE: D and then E both land in the last column, E on top of D, and the dot at the start of row 6 stays visible. A terminal that leaves wrapping on shows ABCD at the end of row 5 and puts the E over the dot on row 6.

## The original

No exemplar has been captured yet; it will come from **xterm acting as a VT220**.

*Caveat:* Stand-in: no VT220 emulator runs here without ROMs (MAME vt240 needs them), so this is xterm configured to identify as a VT220 (decTerminalID 220), not DEC VT220 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.card.md#dec-vt220-reset-decstr-turns-autowrap-off) | DEC VT220 (DEC Level 2) | ❌ fail | <a href="../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt220/reset/decstr-turns-autowrap-off--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt220/reset/decstr-turns-autowrap-off--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt220/reset/decstr-turns-autowrap-off--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt220-reset-decstr-turns-autowrap-off) | DEC VT320 (DEC Level 3) | ❌ fail | <a href="../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/reset/decstr-turns-autowrap-off--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/reset/decstr-turns-autowrap-off--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/reset/decstr-turns-autowrap-off--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt220-reset-decstr-turns-autowrap-off) | DEC VT420 (DEC Level 4) | ❌ fail | <a href="../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt220/reset/decstr-turns-autowrap-off--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt220/reset/decstr-turns-autowrap-off--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt220/reset/decstr-turns-autowrap-off--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt220-reset-decstr-turns-autowrap-off) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | <a href="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt220/reset/decstr-turns-autowrap-off--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt220/reset/decstr-turns-autowrap-off--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt220/reset/decstr-turns-autowrap-off--demo.txt) |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt220-reset-decstr-turns-autowrap-off) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | <a href="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt220/reset/decstr-turns-autowrap-off--demo.png"><img src="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt220/reset/decstr-turns-autowrap-off--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm-220--dec-vt220](../../../../results/matrix/xterm-220--dec-vt220.md), [xterm-220-8bit--dec-vt220](../../../../results/matrix/xterm-220-8bit--dec-vt220.md), [xterm-320--dec-vt320](../../../../results/matrix/xterm-320--dec-vt320.md), [xterm-420--dec-vt220](../../../../results/matrix/xterm-420--dec-vt220.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, 4.18.1 Soft Terminal Reset (DECSTR), Table 4-10, Auto wrap
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 4, SOFT TERMINAL RESET DECSTR, Auto Wrap Mode
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECSTR—Soft Terminal Reset, Table 5–9, Autowrap DECAWM

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt220/reset/decstr-turns-autowrap-off` · status draft · origin dec-vt220 · home `dec-vt220` · sequences `DECSTR: CSI ! p`, `DECAWM: CSI ?7 h`</sub>
