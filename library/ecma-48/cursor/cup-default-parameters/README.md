# Leaving out the row or column of a cursor jump

When a program leaves a number out of a cursor jump, the terminal uses 1 in its place: with no numbers at all the cursor goes to the top-left corner, and with no column it goes to column 1. Programs and terminal libraries send these short forms all the time, for example to return to the top-left corner before redrawing the screen.

## What you should see

On the top row the letters A and B sit in columns 1 and 7, each covering the dot that marked its place, and the letters C and D sit at the start of rows 10 and 12, covering their dots. A legend explains each jump, and the line "Letters that land here missed their jump:" has nothing after the colon. When a missing number is not taken as 1, a dot stays visible and its letter turns up somewhere else, often after that line.

## The original

![Leaving out the row or column of a cursor jump as the original showed it](exemplar.png)

Captured on **Genuine VT100 firmware (emulated)** <sub>`terminal-simulator-vt100 0-unstable-2024-03-03` · run `2026-11-15T140340Z-ff23`, 2026-11-15T14:03:40Z, test `ecma-48/cursor/cup-default-parameters#demo`</sub>

*Caveat:* Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.card.md#ecma-48-cursor-cup-default-parameters) | DEC VT102 (DEC Level 1) | ✅ pass | <a href="../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.evidence/ecma-48/cursor/cup-default-parameters--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.evidence/ecma-48/cursor/cup-default-parameters--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.evidence/ecma-48/cursor/cup-default-parameters--demo.txt) |
| [tmux inside xterm](../../../../results/tmux-in-xterm/run-2026-11-15T140322Z.lisp.card.md#ecma-48-cursor-cup-default-parameters) | DEC VT102 (DEC Level 1) | ✅ pass | <a href="../../../../results/tmux-in-xterm/run-2026-11-15T140322Z.lisp.evidence/ecma-48/cursor/cup-default-parameters--demo.png"><img src="../../../../results/tmux-in-xterm/run-2026-11-15T140322Z.lisp.evidence/ecma-48/cursor/cup-default-parameters--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T140309Z.lisp.card.md#ecma-48-cursor-cup-default-parameters) | DEC VT102 (DEC Level 1) | ✅ pass | <a href="../../../../results/xterm-102/run-2026-11-15T140309Z.lisp.evidence/ecma-48/cursor/cup-default-parameters--demo.png"><img src="../../../../results/xterm-102/run-2026-11-15T140309Z.lisp.evidence/ecma-48/cursor/cup-default-parameters--demo.png" alt="screenshot demo" width="240"></a> |

## Sources

- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — 5.4.2 e, g, h; 8.3.21 CUP
- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.3.3, CUP
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00, December 1991 compilation — Chapter 5, 5.4.4, CURSOR POSITION (CUP)

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`ecma-48/cursor/cup-default-parameters` · status verified-provisional · origin ecma-48 · home `ecma-48` · sequences `CUP: CSI Pl;Pc H`</sub>
