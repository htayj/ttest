# Scrolling the content leaves the cursor where it was

When a program moves the screen content up or down, the cursor stays at the same row and column on the screen; only the text moves under it. Programs rely on this to keep writing at the place they expect after scrolling part of the display.

## What you should see

The cursor was put on row 12, column 40, the content was moved up 5 rows, and the terminal was asked where the cursor is: the line "Terminal answered:" matches "Correct answer: row 12, column 40". Then the content was moved up 3 and down 3 rows and an X was written at the cursor; the X sits between the brackets, which were drawn afterwards around row 12, column 40. When the scroll drags the cursor along, the answer names another row and the X lands above or below the brackets.

## The original

![Scrolling the content leaves the cursor where it was as the original showed it](exemplar.png)

Captured on **xterm acting as a VT420 (stand-in)** <sub>`xterm-420 412` · run `2026-11-15T220435Z-1a8c`, 2026-11-15T22:04:35Z, test `ecma-48/scroll/su-sd-leave-cursor-in-place#demo`</sub>

*Caveat:* No emulator of the DEC VT420, the first DEC terminal on the VT spine to offer this ECMA-48 function, is available, so xterm set up to identify as a VT420 stands in for it: a modern reimplementation, not DEC firmware. Neither terminal is the standard itself.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T010748Z.lisp.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T010748Z.lisp.evidence/ecma-48/scroll/su-sd-leave-cursor-in-place--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T010748Z.lisp.evidence/ecma-48/scroll/su-sd-leave-cursor-in-place--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | DEC VT420 (DEC Level 4) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/ecma-48/scroll/su-sd-leave-cursor-in-place--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/ecma-48/scroll/su-sd-leave-cursor-in-place--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/ecma-48/scroll/su-sd-leave-cursor-in-place--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/ecma-48/scroll/su-sd-leave-cursor-in-place--demo.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-15T235152Z.lisp.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ❔ unobservable | [screenshot demo](../../../../results/terminal-simulator-vt100/run-2026-11-15T235152Z.lisp.evidence/ecma-48/scroll/su-sd-leave-cursor-in-place--demo.png) |
| [tmux inside xterm](../../../../results/tmux-in-xterm/run-2026-11-16T011021Z.lisp.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ❔ unobservable | [screenshot demo](../../../../results/tmux-in-xterm/run-2026-11-16T011021Z.lisp.evidence/ecma-48/scroll/su-sd-leave-cursor-in-place--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-16T010647Z.lisp.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ❔ unobservable | [screenshot demo](../../../../results/xterm-102/run-2026-11-16T010647Z.lisp.evidence/ecma-48/scroll/su-sd-leave-cursor-in-place--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-16T011127Z.lisp.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ❔ unobservable | [screenshot demo](../../../../results/xterm-220/run-2026-11-16T011127Z.lisp.evidence/ecma-48/scroll/su-sd-leave-cursor-in-place--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T013407Z.lisp.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ❔ unobservable | [screenshot demo](../../../../results/xterm-320/run-2026-11-16T013407Z.lisp.evidence/ecma-48/scroll/su-sd-leave-cursor-in-place--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T011327Z.lisp.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T011327Z.lisp.evidence/ecma-48/scroll/su-sd-leave-cursor-in-place--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.evidence/ecma-48/scroll/su-sd-leave-cursor-in-place--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011656Z.lisp.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011656Z.lisp.evidence/ecma-48/scroll/su-sd-leave-cursor-in-place--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.evidence/ecma-48/scroll/su-sd-leave-cursor-in-place--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.evidence/ecma-48/scroll/su-sd-leave-cursor-in-place--demo.png) |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | DEC VT520 / VT525 (DEC Level 5) | ❔ unobservable | [screenshot demo](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/ecma-48/scroll/su-sd-leave-cursor-in-place--demo.png) |

## Sources

- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — 8.3.147 SU, p. 71
- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — 8.3.113 SD, p. 59
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI Ps S

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`ecma-48/scroll/su-sd-leave-cursor-in-place` · status verified-provisional · origin ecma-48 · home `ecma-48` · sequences `SU: CSI Pn S`, `SD: CSI Pn T`</sub>
