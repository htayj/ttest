# Cursor jumps inside a scrolling region (origin mode)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

## What you should see

Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

## The original

![Cursor jumps inside a scrolling region (origin mode) as the original showed it](exemplar.png)

Captured on **Genuine VT100 firmware (emulated)** <sub>`terminal-simulator-vt100 0-unstable-2024-03-03` · run `2026-11-15T140340Z-ff23`, 2026-11-15T14:03:40Z, test `dec-vt100/cursor/cup-honours-origin-mode#demo`</sub>

*Caveat:* Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.card.md#dec-vt100-cursor-cup-honours-origin-mode) | DEC VT102 (DEC Level 1) | ✅ pass | <a href="../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.evidence/dec-vt100/cursor/cup-honours-origin-mode--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.evidence/dec-vt100/cursor/cup-honours-origin-mode--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.evidence/dec-vt100/cursor/cup-honours-origin-mode--demo.txt) |
| [tmux inside xterm](../../../../results/tmux-in-xterm/run-2026-11-15T140322Z.lisp.card.md#dec-vt100-cursor-cup-honours-origin-mode) | DEC VT102 (DEC Level 1) | ❔ unobservable | <a href="../../../../results/tmux-in-xterm/run-2026-11-15T140322Z.lisp.evidence/dec-vt100/cursor/cup-honours-origin-mode--demo.png"><img src="../../../../results/tmux-in-xterm/run-2026-11-15T140322Z.lisp.evidence/dec-vt100/cursor/cup-honours-origin-mode--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T140309Z.lisp.card.md#dec-vt100-cursor-cup-honours-origin-mode) | DEC VT102 (DEC Level 1) | ✅ pass | <a href="../../../../results/xterm-102/run-2026-11-15T140309Z.lisp.evidence/dec-vt100/cursor/cup-honours-origin-mode--demo.png"><img src="../../../../results/xterm-102/run-2026-11-15T140309Z.lisp.evidence/dec-vt100/cursor/cup-honours-origin-mode--demo.png" alt="screenshot demo" width="240"></a> |

## Sources

- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.3.3, CUP and DECOM
- [VT102 Video Terminal User Guide](https://vt100.net/docs/vt102-ug/), EK-VT102-UG-003 — Chapter 5, 5.5.2.5 Origin and 5.5.2.6 Cursor Positioning
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00, December 1991 compilation — Chapter 5, 5.4.4, CURSOR POSITION (CUP), notes 1 and 2

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt100/cursor/cup-honours-origin-mode` · status verified-provisional · origin dec-vt100 · home `dec-vt100` · sequences `CUP: CSI Pl;Pc H`, `DECOM: CSI ?6 h`, `DECSTBM: CSI Pt;Pb r`</sub>
