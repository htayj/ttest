# Going to the start of the next row in one step

A program can move the cursor to the start of the next row with a single code, doing the work of a carriage return and a line feed together. Some systems end their lines with it instead of the usual pair of characters.

## What you should see

A was written after one next-line step from row 5, column 40 and covers the dot at the start of row 6. B was written after two next-line steps from row 10, column 40 and covers the dot at the start of row 12. The line "Terminal answered:" matches the line above it, "Correct answer: row 6, column 1". When the step goes wrong, a dot stays visible and its letter lands elsewhere, often still in column 40 or one row too far.

## The original

![Going to the start of the next row in one step as the original showed it](exemplar.png)

Captured on **Genuine VT100 firmware (emulated)** <sub>`terminal-simulator-vt100 0-unstable-2024-03-03` · run `2026-11-15T211105Z-c0bb`, 2026-11-15T21:11:05Z, test `ecma-48/scroll/nel-moves-to-start-of-next-line#demo`</sub>

*Caveat:* Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T211216Z.lisp.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T211216Z.lisp.evidence/ecma-48/scroll/nel-moves-to-start-of-next-line--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T211216Z.lisp.evidence/ecma-48/scroll/nel-moves-to-start-of-next-line--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | DEC VT100 (strict; AVO optional) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.evidence/ecma-48/scroll/nel-moves-to-start-of-next-line--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.evidence/ecma-48/scroll/nel-moves-to-start-of-next-line--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | DEC VT102 (DEC Level 1) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.evidence/ecma-48/scroll/nel-moves-to-start-of-next-line--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.evidence/ecma-48/scroll/nel-moves-to-start-of-next-line--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | DEC VT220 (DEC Level 2) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.evidence/ecma-48/scroll/nel-moves-to-start-of-next-line--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.evidence/ecma-48/scroll/nel-moves-to-start-of-next-line--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | DEC VT320 (DEC Level 3) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.evidence/ecma-48/scroll/nel-moves-to-start-of-next-line--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.evidence/ecma-48/scroll/nel-moves-to-start-of-next-line--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | DEC VT420 (DEC Level 4) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/ecma-48/scroll/nel-moves-to-start-of-next-line--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/ecma-48/scroll/nel-moves-to-start-of-next-line--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/ecma-48/scroll/nel-moves-to-start-of-next-line--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/ecma-48/scroll/nel-moves-to-start-of-next-line--demo.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-15T211059Z.lisp.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | [screenshot demo](../../../../results/terminal-simulator-vt100/run-2026-11-15T211059Z.lisp.evidence/ecma-48/scroll/nel-moves-to-start-of-next-line--demo.png) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-15T203316Z.lisp.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | DEC VT100 (strict; AVO optional) | ✅ pass | [screenshot demo](../../../../results/terminal-simulator-vt100/run-2026-11-15T203316Z.lisp.evidence/ecma-48/scroll/nel-moves-to-start-of-next-line--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T205513Z.lisp.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/xterm-102/run-2026-11-15T205513Z.lisp.evidence/ecma-48/scroll/nel-moves-to-start-of-next-line--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/v4-mode-observer.lisp.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-220/v4-mode-observer.lisp.evidence/ecma-48/scroll/nel-moves-to-start-of-next-line--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-15T205547Z.lisp.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-320/run-2026-11-15T205547Z.lisp.evidence/ecma-48/scroll/nel-moves-to-start-of-next-line--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T211220Z.lisp.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T211220Z.lisp.evidence/ecma-48/scroll/nel-moves-to-start-of-next-line--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T205054Z.lisp.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | DEC VT100 (strict; AVO optional) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T205054Z.lisp.evidence/ecma-48/scroll/nel-moves-to-start-of-next-line--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/v4-vt220-checksum.lisp.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-420/v4-vt220-checksum.lisp.evidence/ecma-48/scroll/nel-moves-to-start-of-next-line--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.evidence/ecma-48/scroll/nel-moves-to-start-of-next-line--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.evidence/ecma-48/scroll/nel-moves-to-start-of-next-line--demo.png) |

## Sources

- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — 8.3.86 NEL, p. 51
- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.3.3, NEL – Next Line

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`ecma-48/scroll/nel-moves-to-start-of-next-line` · status verified · origin ecma-48 · home `ecma-48` · sequences `ESC ENAMENEL`</sub>
