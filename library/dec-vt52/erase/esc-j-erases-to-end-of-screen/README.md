# The VT52 erase to the end of the screen

The VT52 clears the rest of the screen from the cursor onwards with one command, leaving everything before the cursor in place, and leaves the cursor where it was. Programs use it to clear the area below a menu before redrawing it.

## What you should see

Rows 1 to 8 still hold their text, row 9 holds x's up to column 39 followed by an A at column 40, and everything below row 9 is empty: the screen was full of x's and was erased from row 9, column 40 with the VT52 command, then A was written. When the command erases nothing, x's remain below row 9; when it moves the cursor, A is elsewhere.

## The original

![The VT52 erase to the end of the screen as the original showed it](exemplar.png)

Captured on **Genuine VT100 firmware (emulated) (stand-in)** <sub>`terminal-simulator-vt100 0-unstable-2024-03-03` · run `2026-11-15T221032Z-3803`, 2026-11-15T22:10:32Z, test `dec-vt52/erase/esc-j-erases-to-end-of-screen#demo`</sub>

*Caveat:* Stand-in: the VT52 mode of genuine DEC VT100 firmware running in an emulator (terminal-simulator), not a VT52; MAME's vt52 driver replaces it when ROMs are available. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-m2c1-vt52-2026-11-15T220547Z.lisp.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | DEC VT52 DECscope | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-m2c1-vt52-2026-11-15T220547Z.lisp.evidence/dec-vt52/erase/esc-j-erases-to-end-of-screen--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-m2c1-vt52-2026-11-15T220547Z.lisp.evidence/dec-vt52/erase/esc-j-erases-to-end-of-screen--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T011123Z.lisp.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | DEC VT100 (strict; AVO optional) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T011123Z.lisp.evidence/dec-vt52/erase/esc-j-erases-to-end-of-screen--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T011123Z.lisp.evidence/dec-vt52/erase/esc-j-erases-to-end-of-screen--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-m2c5-dec-vt102.lisp.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | DEC VT102 (DEC Level 1) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-m2c5-dec-vt102.lisp.evidence/dec-vt52/erase/esc-j-erases-to-end-of-screen--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-m2c5-dec-vt102.lisp.evidence/dec-vt52/erase/esc-j-erases-to-end-of-screen--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | DEC VT220 (DEC Level 2) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt52/erase/esc-j-erases-to-end-of-screen--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt52/erase/esc-j-erases-to-end-of-screen--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | DEC VT320 (DEC Level 3) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt52/erase/esc-j-erases-to-end-of-screen--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt52/erase/esc-j-erases-to-end-of-screen--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | DEC VT420 (DEC Level 4) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt52/erase/esc-j-erases-to-end-of-screen--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt52/erase/esc-j-erases-to-end-of-screen--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt52/erase/esc-j-erases-to-end-of-screen--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt52/erase/esc-j-erases-to-end-of-screen--demo.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-15T220337Z.lisp.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | DEC VT52 DECscope | ❔ unobservable | [screenshot demo](../../../../results/terminal-simulator-vt100/run-2026-11-15T220337Z.lisp.evidence/dec-vt52/erase/esc-j-erases-to-end-of-screen--demo.png) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-16T010750Z.lisp.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | DEC VT100 (strict; AVO optional) | ❔ unobservable | [screenshot demo](../../../../results/terminal-simulator-vt100/run-2026-11-16T010750Z.lisp.evidence/dec-vt52/erase/esc-j-erases-to-end-of-screen--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T220503Z.lisp.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | DEC VT52 DECscope | ❔ unobservable | [screenshot demo](../../../../results/xterm-102/run-2026-11-15T220503Z.lisp.evidence/dec-vt52/erase/esc-j-erases-to-end-of-screen--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T235306Z.lisp.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | DEC VT100 (strict; AVO optional) | ❔ unobservable | [screenshot demo](../../../../results/xterm-102/run-2026-11-15T235306Z.lisp.evidence/dec-vt52/erase/esc-j-erases-to-end-of-screen--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T220543Z.lisp.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | DEC VT52 DECscope | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T220543Z.lisp.evidence/dec-vt52/erase/esc-j-erases-to-end-of-screen--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T011128Z.lisp.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | DEC VT100 (strict; AVO optional) | ❔ unobservable | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T011128Z.lisp.evidence/dec-vt52/erase/esc-j-erases-to-end-of-screen--demo.png) |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt52-erase-esc-j-erases-to-end-of-screen) | DEC VT520 / VT525 (DEC Level 5) | 🔒 refused-by-policy | [screenshot demo](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt52/erase/esc-j-erases-to-end-of-screen--demo.png) |

## Sources

- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.3.5 Valid VT52 Mode Control Sequences, Erase to End of Screen (the active position is not changed)
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Appendix A, VT52 Emulation, A.7 Control Functions, ERASE TO END OF SCREEN

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt52/erase/esc-j-erases-to-end-of-screen` · status draft · origin dec-vt52 · home `dec-vt52` · sequences `ESC J`</sub>
