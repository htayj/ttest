# Saving and restoring the character set

The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. A program can switch to plain letters to write a label and return to drawing lines just by restoring.

## What you should see

Row 6 ends in a horizontal line of four line-drawing segments (────) and row 8 ends in the four letters qqqq. The line was written after restoring a cursor saved while the line-drawing set was selected (plain letters were selected in between); the letters after restoring a cursor saved with plain letters selected. When the set is not restored, row 6 shows qqqq, or row 8 shows a line.

## The original

![Saving and restoring the character set as the original showed it](exemplar.png)

Captured on **Genuine VT100 firmware (emulated)** <sub>`terminal-simulator-vt100 0-unstable-2024-03-03` · run `2026-11-15T221032Z-3803`, 2026-11-15T22:10:32Z, test `dec-vt100/cursor/decsc-saves-character-set#demo`</sub>

*Caveat:* Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.card.md#dec-vt100-cursor-decsc-saves-character-set) | DEC VT100 (strict; AVO optional) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.evidence/dec-vt100/cursor/decsc-saves-character-set--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.evidence/dec-vt100/cursor/decsc-saves-character-set--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-m2c-integration-vt102.lisp.card.md#dec-vt100-cursor-decsc-saves-character-set) | DEC VT102 (DEC Level 1) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-m2c-integration-vt102.lisp.evidence/dec-vt100/cursor/decsc-saves-character-set--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-m2c-integration-vt102.lisp.evidence/dec-vt100/cursor/decsc-saves-character-set--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.card.md#dec-vt100-cursor-decsc-saves-character-set) | DEC VT220 (DEC Level 2) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.evidence/dec-vt100/cursor/decsc-saves-character-set--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.evidence/dec-vt100/cursor/decsc-saves-character-set--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt100-cursor-decsc-saves-character-set) | DEC VT320 (DEC Level 3) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt100/cursor/decsc-saves-character-set--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt100/cursor/decsc-saves-character-set--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md#dec-vt100-cursor-decsc-saves-character-set) | DEC VT420 (DEC Level 4) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.evidence/dec-vt100/cursor/decsc-saves-character-set--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.evidence/dec-vt100/cursor/decsc-saves-character-set--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt100-cursor-decsc-saves-character-set) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.evidence/dec-vt100/cursor/decsc-saves-character-set--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.evidence/dec-vt100/cursor/decsc-saves-character-set--demo.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.card.md#dec-vt100-cursor-decsc-saves-character-set) | DEC VT100 (strict; AVO optional) | ❔ unobservable | [screenshot demo](../../../../results/terminal-simulator-vt100/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.evidence/dec-vt100/cursor/decsc-saves-character-set--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T221353Z.lisp.card.md#dec-vt100-cursor-decsc-saves-character-set) | DEC VT100 (strict; AVO optional) | ❔ unobservable | [screenshot demo](../../../../results/xterm-102/run-2026-11-15T221353Z.lisp.evidence/dec-vt100/cursor/decsc-saves-character-set--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T221101Z.lisp.card.md#dec-vt100-cursor-decsc-saves-character-set) | DEC VT102 (DEC Level 1) | ❔ unobservable | [screenshot demo](../../../../results/xterm-102/run-2026-11-15T221101Z.lisp.evidence/dec-vt100/cursor/decsc-saves-character-set--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-15T221135Z.lisp.card.md#dec-vt100-cursor-decsc-saves-character-set) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screenshot demo](../../../../results/xterm-220/run-2026-11-15T221135Z.lisp.evidence/dec-vt100/cursor/decsc-saves-character-set--demo.png) |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/run-2026-11-15T221217Z.lisp.card.md#dec-vt100-cursor-decsc-saves-character-set) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screenshot demo](../../../../results/xterm-220-8bit/run-2026-11-15T221217Z.lisp.evidence/dec-vt100/cursor/decsc-saves-character-set--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.card.md#dec-vt100-cursor-decsc-saves-character-set) | DEC VT320 (DEC Level 3) | ❔ unobservable | [screenshot demo](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.evidence/dec-vt100/cursor/decsc-saves-character-set--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T222125Z.lisp.card.md#dec-vt100-cursor-decsc-saves-character-set) | DEC VT100 (strict; AVO optional) | ❔ unobservable | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T222125Z.lisp.evidence/dec-vt100/cursor/decsc-saves-character-set--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T221107Z.lisp.card.md#dec-vt100-cursor-decsc-saves-character-set) | DEC VT102 (DEC Level 1) | ❔ unobservable | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T221107Z.lisp.evidence/dec-vt100/cursor/decsc-saves-character-set--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T221141Z.lisp.card.md#dec-vt100-cursor-decsc-saves-character-set) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T221141Z.lisp.evidence/dec-vt100/cursor/decsc-saves-character-set--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md#dec-vt100-cursor-decsc-saves-character-set) | DEC VT420 (DEC Level 4) | ❔ unobservable | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.evidence/dec-vt100/cursor/decsc-saves-character-set--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt100-cursor-decsc-saves-character-set) | DEC VT520 / VT525 (DEC Level 5) | ❔ unobservable | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.evidence/dec-vt100/cursor/decsc-saves-character-set--demo.png) |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt100-cursor-decsc-saves-character-set) | DEC VT520 / VT525 (DEC Level 5) | ❔ unobservable | [screenshot demo](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.evidence/dec-vt100/cursor/decsc-saves-character-set--demo.png) |

## Sources

- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.3.3, DECSC and DECRC (character set saved and restored)
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, SAVE CURSOR (DECSC) and RESTORE CURSOR (DECRC), designated G0-G3 sets

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt100/cursor/decsc-saves-character-set` · status verified-provisional · origin dec-vt100 · home `dec-vt100` · sequences `ESC 7NAMEDECSC`, `ESC 8NAMEDECRC`, `ESC (FNAMESCS`</sub>
