# Switching the line width clears the screen

Switching between 80 and 132 columns wipes the screen, cancels any scrolling region and puts the cursor in the top-left corner. Programs that switch width must redraw everything afterwards, and they can rely on starting from a clean screen.

## What you should see

The screen is in 132-column mode and shows only this explanation: the rows of x's drawn before the switch are gone. The letter H is in the top-left corner (written right after the switch, so the cursor was at home), and the letter B is four places to its right on the same top row: it was written after moving up 99 rows from row 7, which shows that the scrolling region set before the switch (rows 5 to 10) is gone. When the screen is not cleared, x's remain; when the cursor stays put, H appears in the middle of the screen; when the scrolling region survives, B stops on row 5.

## The original

![Switching the line width clears the screen as the original showed it](exemplar.png)

Captured on **Genuine VT100 firmware (emulated)** <sub>`terminal-simulator-vt100 0-unstable-2024-03-03` · run `2026-11-15T203321Z-9f27`, 2026-11-15T20:33:21Z, test `dec-vt100/modes/deccolm-clears-screen-and-homes#demo`</sub>

*Caveat:* Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.card.md#dec-vt100-modes-deccolm-clears-screen-and-homes) | DEC VT100 (strict; AVO optional) | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.evidence/dec-vt100/modes/deccolm-clears-screen-and-homes--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.evidence/dec-vt100/modes/deccolm-clears-screen-and-homes--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.card.md#dec-vt100-modes-deccolm-clears-screen-and-homes) | DEC VT102 (DEC Level 1) | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.evidence/dec-vt100/modes/deccolm-clears-screen-and-homes--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.evidence/dec-vt100/modes/deccolm-clears-screen-and-homes--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.card.md#dec-vt100-modes-deccolm-clears-screen-and-homes) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.evidence/dec-vt100/modes/deccolm-clears-screen-and-homes--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.evidence/dec-vt100/modes/deccolm-clears-screen-and-homes--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.card.md#dec-vt100-modes-deccolm-clears-screen-and-homes) | DEC VT320 (DEC Level 3) | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.evidence/dec-vt100/modes/deccolm-clears-screen-and-homes--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.evidence/dec-vt100/modes/deccolm-clears-screen-and-homes--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.card.md#dec-vt100-modes-deccolm-clears-screen-and-homes) | DEC VT420 (DEC Level 4) | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/dec-vt100/modes/deccolm-clears-screen-and-homes--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/dec-vt100/modes/deccolm-clears-screen-and-homes--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.card.md#dec-vt100-modes-deccolm-clears-screen-and-homes) | DEC VT520 / VT525 (DEC Level 5) | ❔ unobservable | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/dec-vt100/modes/deccolm-clears-screen-and-homes--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/dec-vt100/modes/deccolm-clears-screen-and-homes--demo.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-15T203316Z.lisp.card.md#dec-vt100-modes-deccolm-clears-screen-and-homes) | DEC VT100 (strict; AVO optional) | ❔ unobservable | [screenshot demo](../../../../results/terminal-simulator-vt100/run-2026-11-15T203316Z.lisp.evidence/dec-vt100/modes/deccolm-clears-screen-and-homes--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T205513Z.lisp.card.md#dec-vt100-modes-deccolm-clears-screen-and-homes) | DEC VT102 (DEC Level 1) | ❔ unobservable | [screenshot demo](../../../../results/xterm-102/run-2026-11-15T205513Z.lisp.evidence/dec-vt100/modes/deccolm-clears-screen-and-homes--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/v4-mode-observer.lisp.card.md#dec-vt100-modes-deccolm-clears-screen-and-homes) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screenshot demo](../../../../results/xterm-220/v4-mode-observer.lisp.evidence/dec-vt100/modes/deccolm-clears-screen-and-homes--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-15T205547Z.lisp.card.md#dec-vt100-modes-deccolm-clears-screen-and-homes) | DEC VT320 (DEC Level 3) | ❔ unobservable | [screenshot demo](../../../../results/xterm-320/run-2026-11-15T205547Z.lisp.evidence/dec-vt100/modes/deccolm-clears-screen-and-homes--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T205054Z.lisp.card.md#dec-vt100-modes-deccolm-clears-screen-and-homes) | DEC VT100 (strict; AVO optional) | ❔ unobservable | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T205054Z.lisp.evidence/dec-vt100/modes/deccolm-clears-screen-and-homes--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/v4-vt220-checksum.lisp.card.md#dec-vt100-modes-deccolm-clears-screen-and-homes) | DEC VT220 (DEC Level 2) | ❔ unobservable | [screenshot demo](../../../../results/xterm-420/v4-vt220-checksum.lisp.evidence/dec-vt100/modes/deccolm-clears-screen-and-homes--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.card.md#dec-vt100-modes-deccolm-clears-screen-and-homes) | DEC VT420 (DEC Level 4) | ❔ unobservable | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.evidence/dec-vt100/modes/deccolm-clears-screen-and-homes--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.card.md#dec-vt100-modes-deccolm-clears-screen-and-homes) | DEC VT520 / VT525 (DEC Level 5) | ❔ unobservable | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.evidence/dec-vt100/modes/deccolm-clears-screen-and-homes--demo.png) |

## Sources

- [VT102 Video Terminal User Guide](https://vt100.net/docs/vt102-ug/), EK-VT102-UG-003 — Chapter 5, 5.5.2.7 Columns Per Line, note (the screen is erased and the scrolling region set to the full screen)
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, SET/RESET COLUMN MODE (DECCOLM), Description (display cleared, scrolling region eliminated, cursor to (1,1))

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt100/modes/deccolm-clears-screen-and-homes` · status draft · origin dec-vt100 · home `dec-vt100` · sequences `DECCOLM: CSI ?3 h`, `DECSTBM: CSI Pt;Pb r`</sub>
