# Jumping the cursor to a row and column

A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. Full-screen programs such as text editors, file managers and status bars depend on it to put each piece of text exactly where it belongs.

## What you should see

A rectangular frame with + corners, - along the top and bottom and | down both sides, with the sentence "This line should be inside the box" inside it, and the cursor resting in the gap of the brackets at the end of "The cursor should rest between these brackets: \[ \]". When jumps go to the wrong place the frame comes out broken or scattered, the sentence lands outside it, and the cursor sits somewhere else.

## The original

![Jumping the cursor to a row and column as the original showed it](exemplar.png)

Captured on **Genuine VT100 firmware (emulated)** <sub>`terminal-simulator-vt100 0-unstable-2024-03-03` · run `2026-11-15T140340Z-ff23`, 2026-11-15T14:03:40Z, test `ecma-48/cursor/cup#demo`</sub>

*Caveat:* Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.card.md#ecma-48-cursor-cup) | DEC VT102 (DEC Level 1) | ✅ pass | <a href="../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.evidence/ecma-48/cursor/cup--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.evidence/ecma-48/cursor/cup--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.evidence/ecma-48/cursor/cup--demo.txt) |
| [tmux inside xterm](../../../../results/tmux-in-xterm/run-2026-11-15T140322Z.lisp.card.md#ecma-48-cursor-cup) | DEC VT102 (DEC Level 1) | ✅ pass | <a href="../../../../results/tmux-in-xterm/run-2026-11-15T140322Z.lisp.evidence/ecma-48/cursor/cup--demo.png"><img src="../../../../results/tmux-in-xterm/run-2026-11-15T140322Z.lisp.evidence/ecma-48/cursor/cup--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T140309Z.lisp.card.md#ecma-48-cursor-cup) | DEC VT102 (DEC Level 1) | ✅ pass | <a href="../../../../results/xterm-102/run-2026-11-15T140309Z.lisp.evidence/ecma-48/cursor/cup--demo.png"><img src="../../../../results/xterm-102/run-2026-11-15T140309Z.lisp.evidence/ecma-48/cursor/cup--demo.png" alt="screenshot demo" width="240"></a> |

## Sources

- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — 8.3.21 CUP
- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.3.3, CUP
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #411 (2026/08/23) — CSI Ps ; Ps H

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`ecma-48/cursor/cup` · status verified-provisional · origin ecma-48 · home `ecma-48` · sequences `CUP: CSI Pl;Pc H`</sub>
