# Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

## What you should see

The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

## The original

![Jumping past the edge of the screen stops at the edge as the original showed it](exemplar.png)

Captured on **Genuine VT100 firmware (emulated)** <sub>`terminal-simulator-vt100 0-unstable-2024-03-03` · run `2026-11-15T140340Z-ff23`, 2026-11-15T14:03:40Z, test `dec-vt100/cursor/cup-clamps-to-screen#demo`</sub>

*Caveat:* Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.card.md#dec-vt100-cursor-cup-clamps-to-screen) | DEC VT102 (DEC Level 1) | ✅ pass | <a href="../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.evidence/dec-vt100/cursor/cup-clamps-to-screen--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.evidence/dec-vt100/cursor/cup-clamps-to-screen--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.evidence/dec-vt100/cursor/cup-clamps-to-screen--demo.txt) |
| [tmux inside xterm](../../../../results/tmux-in-xterm/run-2026-11-15T140322Z.lisp.card.md#dec-vt100-cursor-cup-clamps-to-screen) | DEC VT102 (DEC Level 1) | ✅ pass | <a href="../../../../results/tmux-in-xterm/run-2026-11-15T140322Z.lisp.evidence/dec-vt100/cursor/cup-clamps-to-screen--demo.png"><img src="../../../../results/tmux-in-xterm/run-2026-11-15T140322Z.lisp.evidence/dec-vt100/cursor/cup-clamps-to-screen--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T140309Z.lisp.card.md#dec-vt100-cursor-cup-clamps-to-screen) | DEC VT102 (DEC Level 1) | ✅ pass | <a href="../../../../results/xterm-102/run-2026-11-15T140309Z.lisp.evidence/dec-vt100/cursor/cup-clamps-to-screen--demo.png"><img src="../../../../results/xterm-102/run-2026-11-15T140309Z.lisp.evidence/dec-vt100/cursor/cup-clamps-to-screen--demo.png" alt="screenshot demo" width="240"></a> |

## Sources

- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00, December 1991 compilation — Chapter 5, 5.4.4, CURSOR POSITION (CUP), note 2

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status verified-provisional · origin unverified · home `dec-vt100` · sequences `CUP: CSI Pl;Pc H`</sub>
