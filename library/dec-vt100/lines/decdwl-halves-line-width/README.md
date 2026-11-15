# Double-width lines hold half as many characters

A DEC terminal can show a whole line in characters twice as wide, for headings. Such a line holds only half as many characters, so the cursor cannot go past its middle; making the line single-width again restores the full width.

## What you should see

Row 5 shows "WIDE LETTERS" in double-width characters, ending in a Z that sits in the line's last position, at the right edge of the screen. Row 7 is an ordinary line whose Z, written in its last column, is also at the right edge. When double width is not supported, row 5 has ordinary letters and its Z sits in the middle of the screen, in column 40.

## The original

![Double-width lines hold half as many characters as the original showed it](exemplar.png)

Captured on **Genuine VT100 firmware (emulated)** <sub>`terminal-simulator-vt100 0-unstable-2024-03-03` · run `2026-11-15T221032Z-3803`, 2026-11-15T22:10:32Z, test `dec-vt100/lines/decdwl-halves-line-width#demo`</sub>

*Caveat:* Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.card.md#dec-vt100-lines-decdwl-halves-line-width) | DEC VT100 (strict; AVO optional) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.evidence/dec-vt100/lines/decdwl-halves-line-width--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.evidence/dec-vt100/lines/decdwl-halves-line-width--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-m2c-integration-vt102.lisp.card.md#dec-vt100-lines-decdwl-halves-line-width) | DEC VT102 (DEC Level 1) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-m2c-integration-vt102.lisp.evidence/dec-vt100/lines/decdwl-halves-line-width--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-m2c-integration-vt102.lisp.evidence/dec-vt100/lines/decdwl-halves-line-width--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.card.md#dec-vt100-lines-decdwl-halves-line-width) | DEC VT220 (DEC Level 2) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.evidence/dec-vt100/lines/decdwl-halves-line-width--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.evidence/dec-vt100/lines/decdwl-halves-line-width--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt100-lines-decdwl-halves-line-width) | DEC VT320 (DEC Level 3) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt100/lines/decdwl-halves-line-width--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt100/lines/decdwl-halves-line-width--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md#dec-vt100-lines-decdwl-halves-line-width) | DEC VT420 (DEC Level 4) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.evidence/dec-vt100/lines/decdwl-halves-line-width--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.evidence/dec-vt100/lines/decdwl-halves-line-width--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt100-lines-decdwl-halves-line-width) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.evidence/dec-vt100/lines/decdwl-halves-line-width--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.evidence/dec-vt100/lines/decdwl-halves-line-width--demo.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.card.md#dec-vt100-lines-decdwl-halves-line-width) | DEC VT100 (strict; AVO optional) | ✅ pass | [screenshot demo](../../../../results/terminal-simulator-vt100/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.evidence/dec-vt100/lines/decdwl-halves-line-width--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T221353Z.lisp.card.md#dec-vt100-lines-decdwl-halves-line-width) | DEC VT100 (strict; AVO optional) | ❌ fail | [screenshot demo](../../../../results/xterm-102/run-2026-11-15T221353Z.lisp.evidence/dec-vt100/lines/decdwl-halves-line-width--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T221101Z.lisp.card.md#dec-vt100-lines-decdwl-halves-line-width) | DEC VT102 (DEC Level 1) | ❌ fail | [screenshot demo](../../../../results/xterm-102/run-2026-11-15T221101Z.lisp.evidence/dec-vt100/lines/decdwl-halves-line-width--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-15T221135Z.lisp.card.md#dec-vt100-lines-decdwl-halves-line-width) | DEC VT220 (DEC Level 2) | ❌ fail | [screenshot demo](../../../../results/xterm-220/run-2026-11-15T221135Z.lisp.evidence/dec-vt100/lines/decdwl-halves-line-width--demo.png) |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/run-2026-11-15T221217Z.lisp.card.md#dec-vt100-lines-decdwl-halves-line-width) | DEC VT220 (DEC Level 2) | ❌ fail | [screenshot demo](../../../../results/xterm-220-8bit/run-2026-11-15T221217Z.lisp.evidence/dec-vt100/lines/decdwl-halves-line-width--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.card.md#dec-vt100-lines-decdwl-halves-line-width) | DEC VT320 (DEC Level 3) | ❌ fail | [screenshot demo](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.evidence/dec-vt100/lines/decdwl-halves-line-width--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T222125Z.lisp.card.md#dec-vt100-lines-decdwl-halves-line-width) | DEC VT100 (strict; AVO optional) | ❌ fail | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T222125Z.lisp.evidence/dec-vt100/lines/decdwl-halves-line-width--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T221107Z.lisp.card.md#dec-vt100-lines-decdwl-halves-line-width) | DEC VT102 (DEC Level 1) | ❌ fail | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T221107Z.lisp.evidence/dec-vt100/lines/decdwl-halves-line-width--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T221141Z.lisp.card.md#dec-vt100-lines-decdwl-halves-line-width) | DEC VT220 (DEC Level 2) | ❌ fail | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T221141Z.lisp.evidence/dec-vt100/lines/decdwl-halves-line-width--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md#dec-vt100-lines-decdwl-halves-line-width) | DEC VT420 (DEC Level 4) | ❌ fail | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.evidence/dec-vt100/lines/decdwl-halves-line-width--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt100-lines-decdwl-halves-line-width) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.evidence/dec-vt100/lines/decdwl-halves-line-width--demo.png) |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt100-lines-decdwl-halves-line-width) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | [screenshot demo](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.evidence/dec-vt100/lines/decdwl-halves-line-width--demo.png) |

## Sources

- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.3.3, DECDWL (the use of double-width characters reduces the number of characters per line by half; the cursor moves to the right margin if it would be beyond it)
- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.3.3, DECSWL
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, DOUBLE-WIDTH LINE (DECDWL)

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt100/lines/decdwl-halves-line-width` · status verified · origin dec-vt100 · home `dec-vt100` · sequences `ESC #6NAMEDECDWL`, `ESC #5NAMEDECSWL`</sub>
