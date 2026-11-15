# The VT52 erase to the end of the line

The VT52 clears the rest of the current line with one command and leaves the cursor in place, ready to write a new ending. Programs use it to replace a message that may be longer than the new one.

## What you should see

Row 6 holds x's up to column 39 followed by A at column 40 and then nothing; rows 5 and 7 are still full of x's. Row 6 was erased from column 40 with the VT52 command and A was written straight after. When nothing is erased, x's follow the A; when other rows are erased too, rows 5 or 7 are empty.

## The original

![The VT52 erase to the end of the line as the original showed it](exemplar.png)

Captured on **Genuine VT100 firmware (emulated) (stand-in)** <sub>`terminal-simulator-vt100 0-unstable-2024-03-03` · run `2026-11-15T203716Z-bd7a`, 2026-11-15T20:37:16Z, test `dec-vt52/erase/esc-k-erases-to-end-of-line#demo`</sub>

*Caveat:* Stand-in: the VT52 mode of genuine DEC VT100 firmware running in an emulator (terminal-simulator), not a VT52; MAME's vt52 driver replaces it when ROMs are available. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-v2-final-vt52.lisp.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | DEC VT52 DECscope | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-v2-final-vt52.lisp.evidence/dec-vt52/erase/esc-k-erases-to-end-of-line--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-v2-final-vt52.lisp.evidence/dec-vt52/erase/esc-k-erases-to-end-of-line--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | DEC VT100 (strict; AVO optional) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.evidence/dec-vt52/erase/esc-k-erases-to-end-of-line--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.evidence/dec-vt52/erase/esc-k-erases-to-end-of-line--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | DEC VT102 (DEC Level 1) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.evidence/dec-vt52/erase/esc-k-erases-to-end-of-line--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.evidence/dec-vt52/erase/esc-k-erases-to-end-of-line--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | DEC VT220 (DEC Level 2) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.evidence/dec-vt52/erase/esc-k-erases-to-end-of-line--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.evidence/dec-vt52/erase/esc-k-erases-to-end-of-line--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | DEC VT320 (DEC Level 3) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.evidence/dec-vt52/erase/esc-k-erases-to-end-of-line--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.evidence/dec-vt52/erase/esc-k-erases-to-end-of-line--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | DEC VT420 (DEC Level 4) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/dec-vt52/erase/esc-k-erases-to-end-of-line--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/dec-vt52/erase/esc-k-erases-to-end-of-line--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/dec-vt52/erase/esc-k-erases-to-end-of-line--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/dec-vt52/erase/esc-k-erases-to-end-of-line--demo.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-15T203711Z.lisp.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | DEC VT52 DECscope | ❔ unobservable | [screenshot demo](../../../../results/terminal-simulator-vt100/run-2026-11-15T203711Z.lisp.evidence/dec-vt52/erase/esc-k-erases-to-end-of-line--demo.png) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-15T203316Z.lisp.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | DEC VT100 (strict; AVO optional) | ❔ unobservable | [screenshot demo](../../../../results/terminal-simulator-vt100/run-2026-11-15T203316Z.lisp.evidence/dec-vt52/erase/esc-k-erases-to-end-of-line--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T205513Z.lisp.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | DEC VT102 (DEC Level 1) | ❔ unobservable | [screenshot demo](../../../../results/xterm-102/run-2026-11-15T205513Z.lisp.evidence/dec-vt52/erase/esc-k-erases-to-end-of-line--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/v4-mode-observer.lisp.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screenshot demo](../../../../results/xterm-220/v4-mode-observer.lisp.evidence/dec-vt52/erase/esc-k-erases-to-end-of-line--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-15T205547Z.lisp.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | DEC VT320 (DEC Level 3) | ❔ unobservable | [screenshot demo](../../../../results/xterm-320/run-2026-11-15T205547Z.lisp.evidence/dec-vt52/erase/esc-k-erases-to-end-of-line--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T203843Z.lisp.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | DEC VT52 DECscope | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T203843Z.lisp.evidence/dec-vt52/erase/esc-k-erases-to-end-of-line--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T205054Z.lisp.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | DEC VT100 (strict; AVO optional) | ❔ unobservable | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T205054Z.lisp.evidence/dec-vt52/erase/esc-k-erases-to-end-of-line--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/v4-vt220-checksum.lisp.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screenshot demo](../../../../results/xterm-420/v4-vt220-checksum.lisp.evidence/dec-vt52/erase/esc-k-erases-to-end-of-line--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | DEC VT420 (DEC Level 4) | ❌ fail | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.evidence/dec-vt52/erase/esc-k-erases-to-end-of-line--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.card.md#dec-vt52-erase-esc-k-erases-to-end-of-line) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.evidence/dec-vt52/erase/esc-k-erases-to-end-of-line--demo.png) |

## Sources

- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.3.5 Valid VT52 Mode Control Sequences, Erase to End of Line (the active position is not changed)
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Appendix A, VT52 Emulation, A.7 Control Functions, ERASE TO END OF LINE

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt52/erase/esc-k-erases-to-end-of-line` · status draft · origin dec-vt52 · home `dec-vt52` · sequences `ESC K`</sub>
