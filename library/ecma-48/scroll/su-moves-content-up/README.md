# Scrolling the screen content up

A program can make everything on the screen move up by a given number of rows, as if the page were pushed up: the top rows disappear and empty rows appear at the bottom. Programs that show a scrolling log or chat in part of the screen use it to make room for new lines without moving the cursor.

## What you should see

Four lines, each saying which row it was written on (rows 10, 12, 14 and 24), were written and the screen content was then moved up 3 rows. Each line now sits 3 rows higher, next to a marker on its right that names the row it is on: row 7, 9, 11 and 21. Rows 22 to 24 are new and empty. When scrolling fails, the lines stay where they were written and do not line up with the markers; a scroll in the wrong direction or by the wrong amount leaves them next to blank space.

## The original

![Scrolling the screen content up as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420 (stand-in)** <sub>`xterm-420 412` · run `2026-11-15T220435Z-1a8c`, 2026-11-15T22:04:35Z, test `ecma-48/scroll/su-moves-content-up#demo`</sub>

*Caveat:* No emulator of the DEC VT420, the first DEC terminal on the VT spine to offer this ECMA-48 function, is available, so xterm set up to identify as a VT420 stands in for it: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T010748Z.lisp.card.md#ecma-48-scroll-su-moves-content-up) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T010748Z.lisp.evidence/ecma-48/scroll/su-moves-content-up--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T010748Z.lisp.evidence/ecma-48/scroll/su-moves-content-up--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#ecma-48-scroll-su-moves-content-up) | DEC VT420 (DEC Level 4) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/ecma-48/scroll/su-moves-content-up--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/ecma-48/scroll/su-moves-content-up--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#ecma-48-scroll-su-moves-content-up) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/ecma-48/scroll/su-moves-content-up--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/ecma-48/scroll/su-moves-content-up--demo.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-15T235152Z.lisp.card.md#ecma-48-scroll-su-moves-content-up) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ❔ unobservable | [screenshot demo](../../../../results/terminal-simulator-vt100/run-2026-11-15T235152Z.lisp.evidence/ecma-48/scroll/su-moves-content-up--demo.png) |
| [tmux inside xterm](../../../../results/tmux-in-xterm/run-2026-11-16T011021Z.lisp.card.md#ecma-48-scroll-su-moves-content-up) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ❔ unobservable | [screenshot demo](../../../../results/tmux-in-xterm/run-2026-11-16T011021Z.lisp.evidence/ecma-48/scroll/su-moves-content-up--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-16T010647Z.lisp.card.md#ecma-48-scroll-su-moves-content-up) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ❔ unobservable | [screenshot demo](../../../../results/xterm-102/run-2026-11-16T010647Z.lisp.evidence/ecma-48/scroll/su-moves-content-up--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-16T011127Z.lisp.card.md#ecma-48-scroll-su-moves-content-up) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ❔ unobservable | [screenshot demo](../../../../results/xterm-220/run-2026-11-16T011127Z.lisp.evidence/ecma-48/scroll/su-moves-content-up--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T013407Z.lisp.card.md#ecma-48-scroll-su-moves-content-up) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ❔ unobservable | [screenshot demo](../../../../results/xterm-320/run-2026-11-16T013407Z.lisp.evidence/ecma-48/scroll/su-moves-content-up--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T011327Z.lisp.card.md#ecma-48-scroll-su-moves-content-up) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T011327Z.lisp.evidence/ecma-48/scroll/su-moves-content-up--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#ecma-48-scroll-su-moves-content-up) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.evidence/ecma-48/scroll/su-moves-content-up--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011656Z.lisp.card.md#ecma-48-scroll-su-moves-content-up) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011656Z.lisp.evidence/ecma-48/scroll/su-moves-content-up--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.card.md#ecma-48-scroll-su-moves-content-up) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.evidence/ecma-48/scroll/su-moves-content-up--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#ecma-48-scroll-su-moves-content-up) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.evidence/ecma-48/scroll/su-moves-content-up--demo.png) |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#ecma-48-scroll-su-moves-content-up) | DEC VT520 / VT525 (DEC Level 5) | 🔒 refused-by-policy | [screenshot demo](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/ecma-48/scroll/su-moves-content-up--demo.png) |

## Sources

- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — 8.3.147 SU, p. 71
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — SU—Pan Down
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Ps S

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`ecma-48/scroll/su-moves-content-up` · status verified-provisional · origin ecma-48 · home `ecma-48` · sequences `SU: CSI Pn S`</sub>
