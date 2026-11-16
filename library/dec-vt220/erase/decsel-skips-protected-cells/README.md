# Selective erase of a line spares protected text

Like selective erase of the screen, but limited to the line the cursor is on: unprotected text on that line disappears, protected text on it stays, and other lines are not touched. A form-filling program uses it to clear one answer field without redrawing its label.

## What you should see

Rows 6 and 7 each hold a protected label and an unprotected answer. Only row 6 was selectively erased. Row 6 must show just "Name:" and the protected "(required)" after the gap where the answer was; row 7 must still read "City: London", because erasing a line must not touch other lines. If "Ada Lovelace" is still on row 6, the erase did nothing; if "Name:" or "(required)" is gone, it erased protected text; if "London" is gone, it erased more than one line.

## The original

![Selective erase of a line spares protected text as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420 (stand-in)** <sub>`xterm-420 412` · run `2026-11-15T221141Z-5742`, 2026-11-15T22:11:41Z, test `dec-vt220/erase/decsel-skips-protected-cells#demo`</sub>

*Caveat:* Stand-in: no VT220 emulator runs here without ROMs, and reading back what is on the screen needs the VT420's checksum report, so this is xterm configured as a VT420 (decTerminalID 420), not DEC VT220 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.card.md#dec-vt220-erase-decsel-skips-protected-cells) | DEC VT220 (DEC Level 2) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt220/erase/decsel-skips-protected-cells--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt220/erase/decsel-skips-protected-cells--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt220-erase-decsel-skips-protected-cells) | DEC VT320 (DEC Level 3) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/erase/decsel-skips-protected-cells--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/erase/decsel-skips-protected-cells--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt220-erase-decsel-skips-protected-cells) | DEC VT420 (DEC Level 4) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt220/erase/decsel-skips-protected-cells--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt220/erase/decsel-skips-protected-cells--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt220-erase-decsel-skips-protected-cells) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt220/erase/decsel-skips-protected-cells--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt220/erase/decsel-skips-protected-cells--demo.txt) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-16T010752Z.lisp.card.md#dec-vt220-erase-decsel-skips-protected-cells) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screenshot demo](../../../../results/xterm-220/run-2026-11-16T010752Z.lisp.evidence/dec-vt220/erase/decsel-skips-protected-cells--demo.png) |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/run-2026-11-16T011852Z.lisp.card.md#dec-vt220-erase-decsel-skips-protected-cells) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screenshot demo](../../../../results/xterm-220-8bit/run-2026-11-16T011852Z.lisp.evidence/dec-vt220/erase/decsel-skips-protected-cells--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T013044Z.lisp.card.md#dec-vt220-erase-decsel-skips-protected-cells) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screenshot demo](../../../../results/xterm-320/run-2026-11-16T013044Z.lisp.evidence/dec-vt220/erase/decsel-skips-protected-cells--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.card.md#dec-vt220-erase-decsel-skips-protected-cells) | DEC VT320 (DEC Level 3) | ❔ unobservable | [screenshot demo](../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.evidence/dec-vt220/erase/decsel-skips-protected-cells--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010955Z.lisp.card.md#dec-vt220-erase-decsel-skips-protected-cells) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T010955Z.lisp.evidence/dec-vt220/erase/decsel-skips-protected-cells--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010753Z.lisp.card.md#dec-vt220-erase-decsel-skips-protected-cells) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T010753Z.lisp.evidence/dec-vt220/erase/decsel-skips-protected-cells--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt220-erase-decsel-skips-protected-cells) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.evidence/dec-vt220/erase/decsel-skips-protected-cells--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011330Z.lisp.card.md#dec-vt220-erase-decsel-skips-protected-cells) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011330Z.lisp.evidence/dec-vt220/erase/decsel-skips-protected-cells--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011131Z.lisp.card.md#dec-vt220-erase-decsel-skips-protected-cells) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011131Z.lisp.evidence/dec-vt220/erase/decsel-skips-protected-cells--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.card.md#dec-vt220-erase-decsel-skips-protected-cells) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.evidence/dec-vt220/erase/decsel-skips-protected-cells--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt220-erase-decsel-skips-protected-cells) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.evidence/dec-vt220/erase/decsel-skips-protected-cells--demo.png) |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt220-erase-decsel-skips-protected-cells) | DEC VT520 / VT525 (DEC Level 5) | 🔒 refused-by-policy | [screenshot demo](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt220/erase/decsel-skips-protected-cells--demo.png) |

## Sources

- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, 4.12 Erasing, Selective Erase In Line (DECSEL)
- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, 4.9.2 Select Character Attributes (DECSCA)
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, SELECTIVE ERASE IN LINE DECSEL, p. 5-159
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECSEL—Selective Erase in Line
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI ? Ps K

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt220/erase/decsel-skips-protected-cells` · status verified-provisional · origin dec-vt220 · home `dec-vt220` · sequences `DECSEL: CSI ?Ps K`, `DECSCA: CSI Ps" q`</sub>
