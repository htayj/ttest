# Asking for a compatibility level that does not exist changes nothing

If a program asks a terminal for a compatibility level it does not have, the request must be ignored, not half-obeyed: in particular the terminal must not reset its settings. Programs written for newer terminals can then ask for their level without upsetting older ones.

## What you should see

Rows 5 to 10 were made a scrolling region with positions counted from its top, and the terminal was then asked for compatibility level 69, which no terminal has. Nothing should change: the cursor was then sent to "row 24", which inside the region means its last row, row 10, so the A covers the dot on row 10. The line "Terminal answered:" must match "Correct answer: row 6, column 2", the position after A counted from the top of the region. A terminal that reset itself puts the A on row 24 instead and answers row 24.

## The original

![Asking for a compatibility level that does not exist changes nothing as the original showed it](exemplar.png)

Captured on **xterm acting as a VT220 (stand-in)** <sub>`xterm-220 412` · run `2026-11-15T195225Z-cc07`, 2026-11-15T19:52:25Z, test `dec-vt220/level/decscl-ignores-unsupported-level#demo`</sub>

*Caveat:* Stand-in: no VT220 emulator runs here without ROMs (MAME vt240 needs them), so this is xterm configured to identify as a VT220 (decTerminalID 220), not DEC VT220 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.evidence/dec-vt220/level/decscl-ignores-unsupported-level--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.evidence/dec-vt220/level/decscl-ignores-unsupported-level--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | DEC VT320 (DEC Level 3) | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.evidence/dec-vt220/level/decscl-ignores-unsupported-level--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.evidence/dec-vt220/level/decscl-ignores-unsupported-level--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | DEC VT420 (DEC Level 4) | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/dec-vt220/level/decscl-ignores-unsupported-level--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/dec-vt220/level/decscl-ignores-unsupported-level--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | DEC VT520 / VT525 (DEC Level 5) | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/dec-vt220/level/decscl-ignores-unsupported-level--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/dec-vt220/level/decscl-ignores-unsupported-level--demo.txt) |
| [xterm acting as a VT220](../../../../results/xterm-220/v4-mode-observer.lisp.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-220/v4-mode-observer.lisp.evidence/dec-vt220/level/decscl-ignores-unsupported-level--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-15T205547Z.lisp.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-320/run-2026-11-15T205547Z.lisp.evidence/dec-vt220/level/decscl-ignores-unsupported-level--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/v4-vt220-checksum.lisp.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-420/v4-vt220-checksum.lisp.evidence/dec-vt220/level/decscl-ignores-unsupported-level--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.evidence/dec-vt220/level/decscl-ignores-unsupported-level--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.card.md#dec-vt220-level-decscl-ignores-unsupported-level) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.evidence/dec-vt220/level/decscl-ignores-unsupported-level--demo.png) |

## Sources

- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 4, SELECT CONFORMANCE LEVEL DECSCL, Note 4
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Pl ; Pc " p

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt220/level/decscl-ignores-unsupported-level` · status verified-provisional · origin dec-std-070 · home `dec-vt220` · sequences `DECSCL: CSI Pl;Pc" p`</sub>
