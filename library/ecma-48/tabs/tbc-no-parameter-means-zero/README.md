# Removing one tab stop with the short form

When a program sends the code for removing tab stops without a number, the terminal must treat it as "remove the stop at the cursor" and leave all other stops alone. Terminal libraries usually send this short form, so getting the default wrong removes the wrong stops or none.

## What you should see

Tab stops were set at columns 12, 30 and 51, marked v on row 6, and the one at column 30 was then removed with the short form, which gives no number (the x mark). On row 8, A and B were each written after one tab from column 1: A covers the dot at column 12 and B covers the dot at column 51; nothing lands on the x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 51", where the second tab ended. When the stop is not removed, B lands under the x at column 30 and the dot at column 51 stays visible.

## The original

![Removing one tab stop with the short form as the original showed it](exemplar.png)

Captured on **Genuine VT100 firmware (emulated)** <sub>`terminal-simulator-vt100 0-unstable-2024-03-03` · run `2026-11-15T211105Z-c0bb`, 2026-11-15T21:11:05Z, test `ecma-48/tabs/tbc-no-parameter-means-zero#demo`</sub>

*Caveat:* Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T211216Z.lisp.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T211216Z.lisp.evidence/ecma-48/tabs/tbc-no-parameter-means-zero--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T211216Z.lisp.evidence/ecma-48/tabs/tbc-no-parameter-means-zero--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | DEC VT100 (strict; AVO optional) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.evidence/ecma-48/tabs/tbc-no-parameter-means-zero--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.evidence/ecma-48/tabs/tbc-no-parameter-means-zero--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | DEC VT102 (DEC Level 1) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.evidence/ecma-48/tabs/tbc-no-parameter-means-zero--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.evidence/ecma-48/tabs/tbc-no-parameter-means-zero--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | DEC VT220 (DEC Level 2) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.evidence/ecma-48/tabs/tbc-no-parameter-means-zero--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.evidence/ecma-48/tabs/tbc-no-parameter-means-zero--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | DEC VT320 (DEC Level 3) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.evidence/ecma-48/tabs/tbc-no-parameter-means-zero--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.evidence/ecma-48/tabs/tbc-no-parameter-means-zero--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | DEC VT420 (DEC Level 4) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/ecma-48/tabs/tbc-no-parameter-means-zero--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/ecma-48/tabs/tbc-no-parameter-means-zero--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/ecma-48/tabs/tbc-no-parameter-means-zero--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/ecma-48/tabs/tbc-no-parameter-means-zero--demo.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-15T211059Z.lisp.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | [screenshot demo](../../../../results/terminal-simulator-vt100/run-2026-11-15T211059Z.lisp.evidence/ecma-48/tabs/tbc-no-parameter-means-zero--demo.png) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-15T203316Z.lisp.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | DEC VT100 (strict; AVO optional) | ✅ pass | [screenshot demo](../../../../results/terminal-simulator-vt100/run-2026-11-15T203316Z.lisp.evidence/ecma-48/tabs/tbc-no-parameter-means-zero--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T205513Z.lisp.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/xterm-102/run-2026-11-15T205513Z.lisp.evidence/ecma-48/tabs/tbc-no-parameter-means-zero--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/v4-mode-observer.lisp.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-220/v4-mode-observer.lisp.evidence/ecma-48/tabs/tbc-no-parameter-means-zero--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-15T205547Z.lisp.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-320/run-2026-11-15T205547Z.lisp.evidence/ecma-48/tabs/tbc-no-parameter-means-zero--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T211220Z.lisp.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T211220Z.lisp.evidence/ecma-48/tabs/tbc-no-parameter-means-zero--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T205054Z.lisp.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | DEC VT100 (strict; AVO optional) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T205054Z.lisp.evidence/ecma-48/tabs/tbc-no-parameter-means-zero--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/v4-vt220-checksum.lisp.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-420/v4-vt220-checksum.lisp.evidence/ecma-48/tabs/tbc-no-parameter-means-zero--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.evidence/ecma-48/tabs/tbc-no-parameter-means-zero--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.evidence/ecma-48/tabs/tbc-no-parameter-means-zero--demo.png) |

## Sources

- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — 8.3.154 TBC, parameter default value, p. 73
- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — 5.4.2 Parameter string format, e, p. 12
- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.3.3, TBC – Tabulation Clear

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`ecma-48/tabs/tbc-no-parameter-means-zero` · status verified · origin ecma-48 · home `ecma-48` · sequences `TBC: CSI g`</sub>
