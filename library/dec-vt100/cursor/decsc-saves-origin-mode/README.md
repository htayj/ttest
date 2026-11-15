# Saving and restoring origin mode

When origin mode is on, cursor jumps count from the top of the scrolling region. The terminal remembers whether that mode was on when a program saves the cursor and switches it back on restore, so a program that saved its place inside the region can return to it with its counting unchanged.

## What you should see

Two bars of = mark the scrolling region, rows 5 to 10. The letter A covers the dot on row 10, the region's last row: it was written after restoring a cursor saved with origin mode on (origin mode was switched off in between) and jumping to row 99, which stops at the region's bottom only while origin mode is on. When origin mode is not restored, A lands on the bottom row of the screen and the dot stays visible.

## The original

![Saving and restoring origin mode as the original showed it](exemplar.png)

Captured on **Genuine VT100 firmware (emulated)** <sub>`terminal-simulator-vt100 0-unstable-2024-03-03` · run `2026-11-15T221032Z-3803`, 2026-11-15T22:10:32Z, test `dec-vt100/cursor/decsc-saves-origin-mode#demo`</sub>

*Caveat:* Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.card.md#dec-vt100-cursor-decsc-saves-origin-mode) | DEC VT100 (strict; AVO optional) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.evidence/dec-vt100/cursor/decsc-saves-origin-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.evidence/dec-vt100/cursor/decsc-saves-origin-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-m2c-integration-vt102.lisp.card.md#dec-vt100-cursor-decsc-saves-origin-mode) | DEC VT102 (DEC Level 1) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-m2c-integration-vt102.lisp.evidence/dec-vt100/cursor/decsc-saves-origin-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-m2c-integration-vt102.lisp.evidence/dec-vt100/cursor/decsc-saves-origin-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.card.md#dec-vt100-cursor-decsc-saves-origin-mode) | DEC VT220 (DEC Level 2) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.evidence/dec-vt100/cursor/decsc-saves-origin-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.evidence/dec-vt100/cursor/decsc-saves-origin-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt100-cursor-decsc-saves-origin-mode) | DEC VT320 (DEC Level 3) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt100/cursor/decsc-saves-origin-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt100/cursor/decsc-saves-origin-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md#dec-vt100-cursor-decsc-saves-origin-mode) | DEC VT420 (DEC Level 4) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.evidence/dec-vt100/cursor/decsc-saves-origin-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.evidence/dec-vt100/cursor/decsc-saves-origin-mode--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt100-cursor-decsc-saves-origin-mode) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.evidence/dec-vt100/cursor/decsc-saves-origin-mode--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.evidence/dec-vt100/cursor/decsc-saves-origin-mode--demo.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.card.md#dec-vt100-cursor-decsc-saves-origin-mode) | DEC VT100 (strict; AVO optional) | ✅ pass | [screenshot demo](../../../../results/terminal-simulator-vt100/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.evidence/dec-vt100/cursor/decsc-saves-origin-mode--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T221353Z.lisp.card.md#dec-vt100-cursor-decsc-saves-origin-mode) | DEC VT100 (strict; AVO optional) | ✅ pass | [screenshot demo](../../../../results/xterm-102/run-2026-11-15T221353Z.lisp.evidence/dec-vt100/cursor/decsc-saves-origin-mode--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T221101Z.lisp.card.md#dec-vt100-cursor-decsc-saves-origin-mode) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/xterm-102/run-2026-11-15T221101Z.lisp.evidence/dec-vt100/cursor/decsc-saves-origin-mode--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-15T221135Z.lisp.card.md#dec-vt100-cursor-decsc-saves-origin-mode) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-220/run-2026-11-15T221135Z.lisp.evidence/dec-vt100/cursor/decsc-saves-origin-mode--demo.png) |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/run-2026-11-15T221217Z.lisp.card.md#dec-vt100-cursor-decsc-saves-origin-mode) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-220-8bit/run-2026-11-15T221217Z.lisp.evidence/dec-vt100/cursor/decsc-saves-origin-mode--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.card.md#dec-vt100-cursor-decsc-saves-origin-mode) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.evidence/dec-vt100/cursor/decsc-saves-origin-mode--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T222125Z.lisp.card.md#dec-vt100-cursor-decsc-saves-origin-mode) | DEC VT100 (strict; AVO optional) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T222125Z.lisp.evidence/dec-vt100/cursor/decsc-saves-origin-mode--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T221107Z.lisp.card.md#dec-vt100-cursor-decsc-saves-origin-mode) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T221107Z.lisp.evidence/dec-vt100/cursor/decsc-saves-origin-mode--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T221141Z.lisp.card.md#dec-vt100-cursor-decsc-saves-origin-mode) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T221141Z.lisp.evidence/dec-vt100/cursor/decsc-saves-origin-mode--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md#dec-vt100-cursor-decsc-saves-origin-mode) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.evidence/dec-vt100/cursor/decsc-saves-origin-mode--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt100-cursor-decsc-saves-origin-mode) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.evidence/dec-vt100/cursor/decsc-saves-origin-mode--demo.png) |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt100-cursor-decsc-saves-origin-mode) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.evidence/dec-vt100/cursor/decsc-saves-origin-mode--demo.png) |

## Sources

- [VT102 Video Terminal User Guide](https://vt100.net/docs/vt102-ug/), EK-VT102-UG-003 — Chapter 5, 5.5.2.6 Cursor Positioning, Save Cursor (DECSC) and Restore Cursor (DECRC) (origin mode selection saved and restored)
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, SAVE CURSOR (DECSC), Description (Origin Mode stored at Level 1)

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt100/cursor/decsc-saves-origin-mode` · status verified · origin dec-vt100 · home `dec-vt100` · sequences `ESC 7NAMEDECSC`, `ESC 8NAMEDECRC`, `DECOM: CSI ?6 h`, `DECSTBM: CSI Pt;Pb r`</sub>
