# Selective erasing leaves the cursor where it is

Erasing parts of the screen must not move the cursor: a program that clears the rest of a form field expects to keep typing at the same place afterwards.

## What you should see

The cursor was put on the dot after "cursor here -&gt;" in row 6, and the rest of the line and then the rest of the screen were selectively erased. A \* was written afterwards and should cover the dot. The line "Terminal answered:" must match the line above it, "Correct answer: row 6, column 40". A terminal whose erase moved the cursor puts the \* somewhere else and answers a different position.

## The original

![Selective erasing leaves the cursor where it is as the original showed it](exemplar.png)

Captured on **xterm acting as a VT220 (stand-in)** <sub>`xterm-220 412` · run `2026-11-15T221136Z-124a`, 2026-11-15T22:11:36Z, test `dec-vt220/erase/selective-erase-leaves-cursor-in-place#demo`</sub>

*Caveat:* Stand-in: no VT220 emulator runs here without ROMs (MAME vt240 needs them), so this is xterm configured to identify as a VT220 (decTerminalID 220), not DEC VT220 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | DEC VT220 (DEC Level 2) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt220/erase/selective-erase-leaves-cursor-in-place--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt220/erase/selective-erase-leaves-cursor-in-place--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | DEC VT320 (DEC Level 3) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/erase/selective-erase-leaves-cursor-in-place--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/erase/selective-erase-leaves-cursor-in-place--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | DEC VT420 (DEC Level 4) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt220/erase/selective-erase-leaves-cursor-in-place--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt220/erase/selective-erase-leaves-cursor-in-place--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt220/erase/selective-erase-leaves-cursor-in-place--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt220/erase/selective-erase-leaves-cursor-in-place--demo.txt) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-16T010752Z.lisp.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-220/run-2026-11-16T010752Z.lisp.evidence/dec-vt220/erase/selective-erase-leaves-cursor-in-place--demo.png) |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/run-2026-11-16T011852Z.lisp.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-220-8bit/run-2026-11-16T011852Z.lisp.evidence/dec-vt220/erase/selective-erase-leaves-cursor-in-place--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T013044Z.lisp.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-320/run-2026-11-16T013044Z.lisp.evidence/dec-vt220/erase/selective-erase-leaves-cursor-in-place--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.evidence/dec-vt220/erase/selective-erase-leaves-cursor-in-place--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010955Z.lisp.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T010955Z.lisp.evidence/dec-vt220/erase/selective-erase-leaves-cursor-in-place--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010753Z.lisp.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T010753Z.lisp.evidence/dec-vt220/erase/selective-erase-leaves-cursor-in-place--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.evidence/dec-vt220/erase/selective-erase-leaves-cursor-in-place--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011330Z.lisp.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011330Z.lisp.evidence/dec-vt220/erase/selective-erase-leaves-cursor-in-place--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011131Z.lisp.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011131Z.lisp.evidence/dec-vt220/erase/selective-erase-leaves-cursor-in-place--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.evidence/dec-vt220/erase/selective-erase-leaves-cursor-in-place--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.evidence/dec-vt220/erase/selective-erase-leaves-cursor-in-place--demo.png) |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt220/erase/selective-erase-leaves-cursor-in-place--demo.png) |

## Sources

- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, 4.12 Erasing ("The cursor position does not change when erasing characters or lines")
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, SELECTIVE ERASE IN DISPLAY DECSED, p. 5-162
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, SELECTIVE ERASE IN LINE DECSEL, p. 5-159

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt220/erase/selective-erase-leaves-cursor-in-place` · status verified-provisional · origin dec-vt220 · home `dec-vt220` · sequences `DECSED: CSI ?Ps J`, `DECSEL: CSI ?Ps K`</sub>
