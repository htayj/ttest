# Scrolling the screen content down

A program can make everything on the screen move down by a given number of rows: the bottom rows disappear and empty rows appear at the top. Pagers and editors use it when you scroll back towards the start of a file, so that only the new top rows have to be drawn.

## What you should see

Four lines, each saying which row it was written on (rows 5, 7, 9 and 23), were written and the screen content was then moved down 3 rows. The first three lines now sit 3 rows lower, next to markers on their right naming rows 8, 10 and 12; the line written on row 23 was pushed off the bottom and is gone. When scrolling fails, the lines stay where they were written and do not line up with the markers; a scroll the wrong way or by the wrong amount leaves them next to blank space.

## The original

![Scrolling the screen content down as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420 (stand-in)** <sub>`xterm-420 412` · run `2026-11-15T220435Z-1a8c`, 2026-11-15T22:04:35Z, test `ecma-48/scroll/sd-moves-content-down#demo`</sub>

*Caveat:* No emulator of the DEC VT420, the first DEC terminal on the VT spine to offer this ECMA-48 function, is available, so xterm set up to identify as a VT420 stands in for it: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T010748Z.lisp.card.md#ecma-48-scroll-sd-moves-content-down) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T010748Z.lisp.evidence/ecma-48/scroll/sd-moves-content-down--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T010748Z.lisp.evidence/ecma-48/scroll/sd-moves-content-down--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#ecma-48-scroll-sd-moves-content-down) | DEC VT420 (DEC Level 4) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/ecma-48/scroll/sd-moves-content-down--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/ecma-48/scroll/sd-moves-content-down--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#ecma-48-scroll-sd-moves-content-down) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/ecma-48/scroll/sd-moves-content-down--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/ecma-48/scroll/sd-moves-content-down--demo.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-15T235152Z.lisp.card.md#ecma-48-scroll-sd-moves-content-down) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ❔ unobservable | [screenshot demo](../../../../results/terminal-simulator-vt100/run-2026-11-15T235152Z.lisp.evidence/ecma-48/scroll/sd-moves-content-down--demo.png) |
| [tmux inside xterm](../../../../results/tmux-in-xterm/run-2026-11-16T011021Z.lisp.card.md#ecma-48-scroll-sd-moves-content-down) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ❔ unobservable | [screenshot demo](../../../../results/tmux-in-xterm/run-2026-11-16T011021Z.lisp.evidence/ecma-48/scroll/sd-moves-content-down--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-16T010647Z.lisp.card.md#ecma-48-scroll-sd-moves-content-down) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ❔ unobservable | [screenshot demo](../../../../results/xterm-102/run-2026-11-16T010647Z.lisp.evidence/ecma-48/scroll/sd-moves-content-down--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-16T011127Z.lisp.card.md#ecma-48-scroll-sd-moves-content-down) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ❔ unobservable | [screenshot demo](../../../../results/xterm-220/run-2026-11-16T011127Z.lisp.evidence/ecma-48/scroll/sd-moves-content-down--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T013407Z.lisp.card.md#ecma-48-scroll-sd-moves-content-down) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ❔ unobservable | [screenshot demo](../../../../results/xterm-320/run-2026-11-16T013407Z.lisp.evidence/ecma-48/scroll/sd-moves-content-down--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T011327Z.lisp.card.md#ecma-48-scroll-sd-moves-content-down) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T011327Z.lisp.evidence/ecma-48/scroll/sd-moves-content-down--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#ecma-48-scroll-sd-moves-content-down) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.evidence/ecma-48/scroll/sd-moves-content-down--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011656Z.lisp.card.md#ecma-48-scroll-sd-moves-content-down) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011656Z.lisp.evidence/ecma-48/scroll/sd-moves-content-down--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.card.md#ecma-48-scroll-sd-moves-content-down) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.evidence/ecma-48/scroll/sd-moves-content-down--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#ecma-48-scroll-sd-moves-content-down) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.evidence/ecma-48/scroll/sd-moves-content-down--demo.png) |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#ecma-48-scroll-sd-moves-content-down) | DEC VT520 / VT525 (DEC Level 5) | 🔒 refused-by-policy | [screenshot demo](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/ecma-48/scroll/sd-moves-content-down--demo.png) |

## Sources

- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — 8.3.113 SD, p. 59
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — SD—Pan Up
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Ps T

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`ecma-48/scroll/sd-moves-content-down` · status verified-provisional · origin ecma-48 · home `ecma-48` · sequences `SD: CSI Pn T`</sub>
