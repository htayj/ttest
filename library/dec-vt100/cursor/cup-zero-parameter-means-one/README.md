# A zero row or column in a cursor jump means 1

DEC terminals read a 0 in a cursor jump as 1, so row 0 is the top row and column 0 the first column. The first edition of the ECMA-48 standard said the same and later editions dropped the rule, but software written for DEC terminals still sends 0 and expects this.

## What you should see

On the top row the letters A and B sit in columns 1 and 6, each covering the dot that marked its place, and the letter C sits at the start of row 10, covering its dot. A legend explains each jump, and the line "Letters that land here missed their jump:" has nothing after the colon. When 0 is not taken as 1, a dot stays visible and its letter turns up somewhere else, often after that line.

## The original

![A zero row or column in a cursor jump means 1 as the original showed it](exemplar.png)

Captured on **Genuine VT100 firmware (emulated)** <sub>`terminal-simulator-vt100 0-unstable-2024-03-03` · run `2026-11-15T203321Z-9f27`, 2026-11-15T20:33:21Z, test `dec-vt100/cursor/cup-zero-parameter-means-one#demo`</sub>

*Caveat:* Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.card.md#dec-vt100-cursor-cup-zero-parameter-means-one) | DEC VT100 (strict; AVO optional) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.evidence/dec-vt100/cursor/cup-zero-parameter-means-one--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.evidence/dec-vt100/cursor/cup-zero-parameter-means-one--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.card.md#dec-vt100-cursor-cup-zero-parameter-means-one) | DEC VT102 (DEC Level 1) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.evidence/dec-vt100/cursor/cup-zero-parameter-means-one--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.evidence/dec-vt100/cursor/cup-zero-parameter-means-one--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.card.md#dec-vt100-cursor-cup-zero-parameter-means-one) | DEC VT220 (DEC Level 2) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.evidence/dec-vt100/cursor/cup-zero-parameter-means-one--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.evidence/dec-vt100/cursor/cup-zero-parameter-means-one--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.card.md#dec-vt100-cursor-cup-zero-parameter-means-one) | DEC VT320 (DEC Level 3) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.evidence/dec-vt100/cursor/cup-zero-parameter-means-one--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.evidence/dec-vt100/cursor/cup-zero-parameter-means-one--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.card.md#dec-vt100-cursor-cup-zero-parameter-means-one) | DEC VT420 (DEC Level 4) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/dec-vt100/cursor/cup-zero-parameter-means-one--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/dec-vt100/cursor/cup-zero-parameter-means-one--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.card.md#dec-vt100-cursor-cup-zero-parameter-means-one) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/dec-vt100/cursor/cup-zero-parameter-means-one--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/dec-vt100/cursor/cup-zero-parameter-means-one--demo.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-15T203316Z.lisp.card.md#dec-vt100-cursor-cup-zero-parameter-means-one) | DEC VT100 (strict; AVO optional) | ✅ pass | [screenshot demo](../../../../results/terminal-simulator-vt100/run-2026-11-15T203316Z.lisp.evidence/dec-vt100/cursor/cup-zero-parameter-means-one--demo.png) |
| [tmux inside xterm](../../../../results/tmux-in-xterm/run-2026-11-15T140322Z.lisp.card.md#dec-vt100-cursor-cup-zero-parameter-means-one) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/tmux-in-xterm/run-2026-11-15T140322Z.lisp.evidence/dec-vt100/cursor/cup-zero-parameter-means-one--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T205513Z.lisp.card.md#dec-vt100-cursor-cup-zero-parameter-means-one) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/xterm-102/run-2026-11-15T205513Z.lisp.evidence/dec-vt100/cursor/cup-zero-parameter-means-one--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/v4-mode-observer.lisp.card.md#dec-vt100-cursor-cup-zero-parameter-means-one) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-220/v4-mode-observer.lisp.evidence/dec-vt100/cursor/cup-zero-parameter-means-one--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-15T205547Z.lisp.card.md#dec-vt100-cursor-cup-zero-parameter-means-one) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-320/run-2026-11-15T205547Z.lisp.evidence/dec-vt100/cursor/cup-zero-parameter-means-one--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T205054Z.lisp.card.md#dec-vt100-cursor-cup-zero-parameter-means-one) | DEC VT100 (strict; AVO optional) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T205054Z.lisp.evidence/dec-vt100/cursor/cup-zero-parameter-means-one--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/v4-vt220-checksum.lisp.card.md#dec-vt100-cursor-cup-zero-parameter-means-one) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-420/v4-vt220-checksum.lisp.evidence/dec-vt100/cursor/cup-zero-parameter-means-one--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.card.md#dec-vt100-cursor-cup-zero-parameter-means-one) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.evidence/dec-vt100/cursor/cup-zero-parameter-means-one--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.card.md#dec-vt100-cursor-cup-zero-parameter-means-one) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.evidence/dec-vt100/cursor/cup-zero-parameter-means-one--demo.png) |

## Sources

- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.3.3, CUP (a value of 0 or 1 moves to the first line or column)
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, 5.4.4, CURSOR POSITION (CUP)
- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — F.4.2 ZDM, note 1 (zero as default in the first edition)

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt100/cursor/cup-zero-parameter-means-one` · status verified · origin ecma-48 · home `dec-vt100` · sequences `CUP: CSI Pl;Pc H`</sub>
