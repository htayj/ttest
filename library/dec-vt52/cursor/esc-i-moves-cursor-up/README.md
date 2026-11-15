# The VT52 reverse line feed moves up a row

The VT52's reverse line feed moves the cursor up one row, keeping its column; it differs from the plain "cursor up" command only at the top of the screen, where it scrolls instead of stopping.

## What you should see

The letter A covers the dot on row 9, column 20: it was written after one VT52 reverse line feed from row 10. When the command is ignored, A sits on row 10 under the dot.

## The original

![The VT52 reverse line feed moves up a row as the original showed it](exemplar.png)

Captured on **Genuine VT100 firmware (emulated) (stand-in)** <sub>`terminal-simulator-vt100 0-unstable-2024-03-03` · run `2026-11-15T221032Z-3803`, 2026-11-15T22:10:32Z, test `dec-vt52/cursor/esc-i-moves-cursor-up#demo`</sub>

*Caveat:* Stand-in: the VT52 mode of genuine DEC VT100 firmware running in an emulator (terminal-simulator), not a VT52; MAME's vt52 driver replaces it when ROMs are available. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-m2c1-vt52-2026-11-15T220547Z.lisp.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | DEC VT52 DECscope | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-m2c1-vt52-2026-11-15T220547Z.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-m2c1-vt52-2026-11-15T220547Z.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | DEC VT100 (strict; AVO optional) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-m2c-integration-vt102.lisp.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | DEC VT102 (DEC Level 1) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-m2c-integration-vt102.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-m2c-integration-vt102.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | DEC VT220 (DEC Level 2) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | DEC VT320 (DEC Level 3) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | DEC VT420 (DEC Level 4) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-15T220337Z.lisp.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | DEC VT52 DECscope | ✅ pass | [screenshot demo](../../../../results/terminal-simulator-vt100/run-2026-11-15T220337Z.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.png) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | DEC VT100 (strict; AVO optional) | ✅ pass | [screenshot demo](../../../../results/terminal-simulator-vt100/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T220503Z.lisp.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | DEC VT52 DECscope | ✅ pass | [screenshot demo](../../../../results/xterm-102/run-2026-11-15T220503Z.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T221353Z.lisp.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | DEC VT100 (strict; AVO optional) | ✅ pass | [screenshot demo](../../../../results/xterm-102/run-2026-11-15T221353Z.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T221101Z.lisp.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/xterm-102/run-2026-11-15T221101Z.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-15T221135Z.lisp.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-220/run-2026-11-15T221135Z.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.png) |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/run-2026-11-15T221217Z.lisp.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-220-8bit/run-2026-11-15T221217Z.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T220543Z.lisp.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | DEC VT52 DECscope | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T220543Z.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T222125Z.lisp.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | DEC VT100 (strict; AVO optional) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T222125Z.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T221107Z.lisp.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T221107Z.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T221141Z.lisp.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T221141Z.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.png) |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt52-cursor-esc-i-moves-cursor-up) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.png) |

## Sources

- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.3.5 Valid VT52 Mode Control Sequences, Reverse Line Feed
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Appendix A, VT52 Emulation, A.7 Control Functions, REVERSE LINE FEED

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt52/cursor/esc-i-moves-cursor-up` · status verified-provisional · origin dec-vt52 · home `dec-vt52` · sequences `ESC I`</sub>
