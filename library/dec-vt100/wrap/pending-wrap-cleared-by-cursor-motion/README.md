# Moving the cursor away cancels a waiting wrap

After a character lands in the last column, the terminal waits to wrap until the next character arrives. If the program moves the cursor away from that column in between, for example back to the start of the line, the waiting wrap is cancelled and the next character goes where the cursor now is. Programs that redraw a full-width line rely on this to avoid an unwanted jump to the next line.

## What you should see

Row 5 starts with Y and ends with X: X was written in the last column, the cursor went back to the start of the line, and Y was written there. Row 8 ends with "YX": after X the cursor stepped one place left and Y was written there. The dots at the start of rows 6 and 9 stay uncovered. When the wrap is not cancelled, Y appears on row 6 or row 9 instead.

## The original

![Moving the cursor away cancels a waiting wrap as the original showed it](exemplar.png)

Captured on **Genuine VT100 firmware (emulated)** <sub>`terminal-simulator-vt100 0-unstable-2024-03-03` · run `2026-11-15T203321Z-9f27`, 2026-11-15T20:33:21Z, test `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#demo`</sub>

*Caveat:* Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.card.md#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) | DEC VT100 (strict; AVO optional) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.evidence/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.evidence/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.card.md#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) | DEC VT102 (DEC Level 1) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.evidence/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.evidence/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.card.md#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) | DEC VT220 (DEC Level 2) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.evidence/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.evidence/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.card.md#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) | DEC VT320 (DEC Level 3) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.evidence/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.evidence/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.card.md#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) | DEC VT420 (DEC Level 4) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.card.md#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion--demo.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-15T203316Z.lisp.card.md#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) | DEC VT100 (strict; AVO optional) | ✅ pass | [screenshot demo](../../../../results/terminal-simulator-vt100/run-2026-11-15T203316Z.lisp.evidence/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T205513Z.lisp.card.md#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/xterm-102/run-2026-11-15T205513Z.lisp.evidence/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/v4-mode-observer.lisp.card.md#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-220/v4-mode-observer.lisp.evidence/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-15T205547Z.lisp.card.md#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-320/run-2026-11-15T205547Z.lisp.evidence/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T205054Z.lisp.card.md#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) | DEC VT100 (strict; AVO optional) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T205054Z.lisp.evidence/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/v4-vt220-checksum.lisp.card.md#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-420/v4-vt220-checksum.lisp.evidence/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.card.md#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.evidence/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.card.md#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.evidence/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion--demo.png) |

## Sources

- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Appendix D, D.6.1 Auto Wrap Mode (Last Column Flag): reset by controls that move the cursor from the end of the line, including CR, CUB and CUP
- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.3.3, DECAWM

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion` · status verified · origin dec-vt100 · home `dec-vt100` · sequences `DECAWM: CSI ?7 h`, `CUP: CSI Pl;Pc H`, `CUB: CSI Pn D`</sub>
