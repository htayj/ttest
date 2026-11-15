# Leaving VT52 mode

A terminal in VT52 mode returns to its normal command set when it receives a short "enter ANSI mode" command. Without it, a program that switched to VT52 commands could never get the normal commands back.

## What you should see

The letter A covers the dot on row 6, column 11. The terminal was switched to VT52 commands, the cursor placed on row 6, column 10 with a VT52 jump, the terminal switched back with the VT52 "enter ANSI mode" command, and the cursor moved right one column with the normal command before A was written. When the switch back fails, the normal command shows up as stray characters and A is elsewhere.

## The original

![Leaving VT52 mode as the original showed it](exemplar.png)

Captured on **Genuine VT100 firmware (emulated) (stand-in)** <sub>`terminal-simulator-vt100 0-unstable-2024-03-03` · run `2026-11-15T203716Z-bd7a`, 2026-11-15T20:37:16Z, test `dec-vt52/modes/esc-less-than-returns-to-ansi-mode#demo`</sub>

*Caveat:* Stand-in: the VT52 mode of genuine DEC VT100 firmware running in an emulator (terminal-simulator), not a VT52; MAME's vt52 driver replaces it when ROMs are available. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-v2-final-vt52.lisp.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | DEC VT52 DECscope | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-v2-final-vt52.lisp.evidence/dec-vt52/modes/esc-less-than-returns-to-ansi-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-v2-final-vt52.lisp.evidence/dec-vt52/modes/esc-less-than-returns-to-ansi-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | DEC VT100 (strict; AVO optional) | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.evidence/dec-vt52/modes/esc-less-than-returns-to-ansi-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.evidence/dec-vt52/modes/esc-less-than-returns-to-ansi-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | DEC VT102 (DEC Level 1) | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.evidence/dec-vt52/modes/esc-less-than-returns-to-ansi-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.evidence/dec-vt52/modes/esc-less-than-returns-to-ansi-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.evidence/dec-vt52/modes/esc-less-than-returns-to-ansi-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.evidence/dec-vt52/modes/esc-less-than-returns-to-ansi-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | DEC VT320 (DEC Level 3) | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.evidence/dec-vt52/modes/esc-less-than-returns-to-ansi-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.evidence/dec-vt52/modes/esc-less-than-returns-to-ansi-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | DEC VT420 (DEC Level 4) | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/dec-vt52/modes/esc-less-than-returns-to-ansi-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/dec-vt52/modes/esc-less-than-returns-to-ansi-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | DEC VT520 / VT525 (DEC Level 5) | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/dec-vt52/modes/esc-less-than-returns-to-ansi-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/dec-vt52/modes/esc-less-than-returns-to-ansi-mode--demo.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-15T203711Z.lisp.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | DEC VT52 DECscope | ✅ pass | [screenshot demo](../../../../results/terminal-simulator-vt100/run-2026-11-15T203711Z.lisp.evidence/dec-vt52/modes/esc-less-than-returns-to-ansi-mode--demo.png) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-15T203316Z.lisp.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | DEC VT100 (strict; AVO optional) | ✅ pass | [screenshot demo](../../../../results/terminal-simulator-vt100/run-2026-11-15T203316Z.lisp.evidence/dec-vt52/modes/esc-less-than-returns-to-ansi-mode--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T205513Z.lisp.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/xterm-102/run-2026-11-15T205513Z.lisp.evidence/dec-vt52/modes/esc-less-than-returns-to-ansi-mode--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/v4-mode-observer.lisp.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-220/v4-mode-observer.lisp.evidence/dec-vt52/modes/esc-less-than-returns-to-ansi-mode--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-15T205547Z.lisp.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-320/run-2026-11-15T205547Z.lisp.evidence/dec-vt52/modes/esc-less-than-returns-to-ansi-mode--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T203843Z.lisp.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | DEC VT52 DECscope | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T203843Z.lisp.evidence/dec-vt52/modes/esc-less-than-returns-to-ansi-mode--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T205054Z.lisp.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | DEC VT100 (strict; AVO optional) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T205054Z.lisp.evidence/dec-vt52/modes/esc-less-than-returns-to-ansi-mode--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/v4-vt220-checksum.lisp.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screenshot demo](../../../../results/xterm-420/v4-vt220-checksum.lisp.evidence/dec-vt52/modes/esc-less-than-returns-to-ansi-mode--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.evidence/dec-vt52/modes/esc-less-than-returns-to-ansi-mode--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.card.md#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.evidence/dec-vt52/modes/esc-less-than-returns-to-ansi-mode--demo.png) |

## Sources

- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.3.5 Valid VT52 Mode Control Sequences, Enter ANSI Mode
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Appendix A, VT52 Emulation, A.7 Control Functions, EXIT VT52 EMULATION MODE

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt52/modes/esc-less-than-returns-to-ansi-mode` · status verified-provisional · origin dec-vt100 · home `dec-vt52` · sequences `ESC <`</sub>
