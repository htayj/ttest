# Returning to the start of a line

With the line starting at the left edge, a carriage return sends the cursor back there without moving down. It lets a program rewrite a progress message in place.

## What you should see

A covers the dot at row 8, column 1. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 8, column 1. If the move fails, the dot remains and A lands elsewhere.

## The original

![Returning to the start of a line as the original showed it](exemplar.png)

Captured on **Genuine VT100 firmware (emulated)** <sub>`terminal-simulator-vt100 0-unstable-2024-03-03` · run `2026-11-15T220308Z-7f0d`, 2026-11-15T22:03:08Z, test `ecma-48/controls/cr-moves-to-line-home#demo`</sub>

*Caveat:* Genuine DEC VT100 firmware in terminal-simulator, not physical hardware. The VT100 is an early implementer, not ECMA-48 itself. Its CRT effect curves and glows slightly.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221439Z.lisp.card.md#ecma-48-controls-cr-moves-to-line-home) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221439Z.lisp.evidence/ecma-48/controls/cr-moves-to-line-home--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221439Z.lisp.evidence/ecma-48/controls/cr-moves-to-line-home--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.card.md#ecma-48-controls-cr-moves-to-line-home) | DEC VT100 (strict; AVO optional) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.evidence/ecma-48/controls/cr-moves-to-line-home--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.evidence/ecma-48/controls/cr-moves-to-line-home--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-m2c-integration-vt102.lisp.card.md#ecma-48-controls-cr-moves-to-line-home) | DEC VT102 (DEC Level 1) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-m2c-integration-vt102.lisp.evidence/ecma-48/controls/cr-moves-to-line-home--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-m2c-integration-vt102.lisp.evidence/ecma-48/controls/cr-moves-to-line-home--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.card.md#ecma-48-controls-cr-moves-to-line-home) | DEC VT220 (DEC Level 2) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.evidence/ecma-48/controls/cr-moves-to-line-home--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.evidence/ecma-48/controls/cr-moves-to-line-home--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#ecma-48-controls-cr-moves-to-line-home) | DEC VT320 (DEC Level 3) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/ecma-48/controls/cr-moves-to-line-home--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/ecma-48/controls/cr-moves-to-line-home--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#ecma-48-controls-cr-moves-to-line-home) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.evidence/ecma-48/controls/cr-moves-to-line-home--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.evidence/ecma-48/controls/cr-moves-to-line-home--demo.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-15T221315Z.lisp.card.md#ecma-48-controls-cr-moves-to-line-home) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | [screenshot demo](../../../../results/terminal-simulator-vt100/run-2026-11-15T221315Z.lisp.evidence/ecma-48/controls/cr-moves-to-line-home--demo.png) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.card.md#ecma-48-controls-cr-moves-to-line-home) | DEC VT100 (strict; AVO optional) | ✅ pass | [screenshot demo](../../../../results/terminal-simulator-vt100/run-m2c1-lnm-final-2026-11-15T222100Z.lisp.evidence/ecma-48/controls/cr-moves-to-line-home--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T221353Z.lisp.card.md#ecma-48-controls-cr-moves-to-line-home) | DEC VT100 (strict; AVO optional) | ✅ pass | [screenshot demo](../../../../results/xterm-102/run-2026-11-15T221353Z.lisp.evidence/ecma-48/controls/cr-moves-to-line-home--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T221101Z.lisp.card.md#ecma-48-controls-cr-moves-to-line-home) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/xterm-102/run-2026-11-15T221101Z.lisp.evidence/ecma-48/controls/cr-moves-to-line-home--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-15T221135Z.lisp.card.md#ecma-48-controls-cr-moves-to-line-home) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-220/run-2026-11-15T221135Z.lisp.evidence/ecma-48/controls/cr-moves-to-line-home--demo.png) |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/run-2026-11-15T221217Z.lisp.card.md#ecma-48-controls-cr-moves-to-line-home) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-220-8bit/run-2026-11-15T221217Z.lisp.evidence/ecma-48/controls/cr-moves-to-line-home--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.card.md#ecma-48-controls-cr-moves-to-line-home) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.evidence/ecma-48/controls/cr-moves-to-line-home--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T221443Z.lisp.card.md#ecma-48-controls-cr-moves-to-line-home) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T221443Z.lisp.evidence/ecma-48/controls/cr-moves-to-line-home--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T222125Z.lisp.card.md#ecma-48-controls-cr-moves-to-line-home) | DEC VT100 (strict; AVO optional) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T222125Z.lisp.evidence/ecma-48/controls/cr-moves-to-line-home--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T221107Z.lisp.card.md#ecma-48-controls-cr-moves-to-line-home) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T221107Z.lisp.evidence/ecma-48/controls/cr-moves-to-line-home--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T221141Z.lisp.card.md#ecma-48-controls-cr-moves-to-line-home) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T221141Z.lisp.evidence/ecma-48/controls/cr-moves-to-line-home--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#ecma-48-controls-cr-moves-to-line-home) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.evidence/ecma-48/controls/cr-moves-to-line-home--demo.png) |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#ecma-48-controls-cr-moves-to-line-home) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.evidence/ecma-48/controls/cr-moves-to-line-home--demo.png) |

## Sources

- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — 8.3.15 CR - CARRIAGE RETURN, p. 35

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`ecma-48/controls/cr-moves-to-line-home` · status verified · origin ecma-48 · home `ecma-48` · sequences `(:C0 :CR :NAME "CR")`</sub>
