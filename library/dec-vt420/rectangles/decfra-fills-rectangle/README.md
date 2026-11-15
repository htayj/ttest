# Filling a block of the screen with one character

A program can ask the terminal to fill a rectangular block of the screen with one repeated character, such as a shading pattern or the background of a window, by sending a single short request instead of every character.

## What you should see

A frame of + - and | characters is filled solid with # signs, from edge to edge and top to bottom. Before the fill, the inside of the frame held rows of dots; any dot still visible, or # signs outside the frame, means the fill missed its rectangle.

## The original

![Filling a block of the screen with one character as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420 (stand-in)** <sub>`xterm-420 412` · run `2026-11-15T195622Z-4c31`, 2026-11-15T19:56:22Z, test `dec-vt420/rectangles/decfra-fills-rectangle#demo`</sub>

*Caveat:* Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.card.md#dec-vt420-rectangles-decfra-fills-rectangle) | DEC VT420 (DEC Level 4) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/dec-vt420/rectangles/decfra-fills-rectangle--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/dec-vt420/rectangles/decfra-fills-rectangle--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.card.md#dec-vt420-rectangles-decfra-fills-rectangle) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/dec-vt420/rectangles/decfra-fills-rectangle--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/dec-vt420/rectangles/decfra-fills-rectangle--demo.txt) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.card.md#dec-vt420-rectangles-decfra-fills-rectangle) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.evidence/dec-vt420/rectangles/decfra-fills-rectangle--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.card.md#dec-vt420-rectangles-decfra-fills-rectangle) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.evidence/dec-vt420/rectangles/decfra-fills-rectangle--demo.png) |

## Sources

- [VT420 Programmer Reference Manual EK-VT420-RM.002](https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf), EK-VT420-RM.002, second edition, February 1992 — Chapter 9, Fill Rectangular Area (DECFRA), p. 162 to 163, and Notes on DECFRA, p. 163
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, DECFRA, p. 5-170
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECFRA—Fill Rectangular Area

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt420/rectangles/decfra-fills-rectangle` · status verified-provisional · origin dec-vt420 · home `dec-vt420` · sequences `DECFRA: CSI Pch;Pt;Pl;Pb;Pr$ x`</sub>
