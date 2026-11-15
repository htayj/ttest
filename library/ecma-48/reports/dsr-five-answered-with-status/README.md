# Asking the terminal whether it is working

A program can ask the terminal whether it is in working order, and the terminal answers with a short coded reply, normally meaning "ready, nothing wrong". Programs use it to check that a terminal is connected and responding before sending it more work.

## What you should see

The terminal was asked whether it is working. The line "Terminal answered:" shows its reply character by character, normally ESC \[ 0 n, meaning ready with no malfunction. Replies with 1 or 2 mean busy and replies with 3 or 4 mean a malfunction; these are also valid answers. "(no answer)" means it never replied.

## The original

![Asking the terminal whether it is working as the original showed it](exemplar.png)

Captured on **Genuine VT100 firmware (emulated)** <sub>`terminal-simulator-vt100 0-unstable-2024-03-03` · run `2026-11-15T211105Z-c0bb`, 2026-11-15T21:11:05Z, test `ecma-48/reports/dsr-five-answered-with-status#demo`</sub>

*Caveat:* Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T211216Z.lisp.card.md#ecma-48-reports-dsr-five-answered-with-status) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T211216Z.lisp.evidence/ecma-48/reports/dsr-five-answered-with-status--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T211216Z.lisp.evidence/ecma-48/reports/dsr-five-answered-with-status--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.card.md#ecma-48-reports-dsr-five-answered-with-status) | DEC VT100 (strict; AVO optional) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.evidence/ecma-48/reports/dsr-five-answered-with-status--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T203641Z.lisp.evidence/ecma-48/reports/dsr-five-answered-with-status--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.card.md#ecma-48-reports-dsr-five-answered-with-status) | DEC VT102 (DEC Level 1) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.evidence/ecma-48/reports/dsr-five-answered-with-status--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T210007Z.lisp.evidence/ecma-48/reports/dsr-five-answered-with-status--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.card.md#ecma-48-reports-dsr-five-answered-with-status) | DEC VT220 (DEC Level 2) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.evidence/ecma-48/reports/dsr-five-answered-with-status--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195250Z.lisp.evidence/ecma-48/reports/dsr-five-answered-with-status--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.card.md#ecma-48-reports-dsr-five-answered-with-status) | DEC VT320 (DEC Level 3) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.evidence/ecma-48/reports/dsr-five-answered-with-status--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T210009Z.lisp.evidence/ecma-48/reports/dsr-five-answered-with-status--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.card.md#ecma-48-reports-dsr-five-answered-with-status) | DEC VT420 (DEC Level 4) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/ecma-48/reports/dsr-five-answered-with-status--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T195711Z.lisp.evidence/ecma-48/reports/dsr-five-answered-with-status--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.card.md#ecma-48-reports-dsr-five-answered-with-status) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/ecma-48/reports/dsr-five-answered-with-status--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T193328Z.lisp.evidence/ecma-48/reports/dsr-five-answered-with-status--demo.txt) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-15T211059Z.lisp.card.md#ecma-48-reports-dsr-five-answered-with-status) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | [screenshot demo](../../../../results/terminal-simulator-vt100/run-2026-11-15T211059Z.lisp.evidence/ecma-48/reports/dsr-five-answered-with-status--demo.png) |
| [Genuine VT100 firmware (emulated)](../../../../results/terminal-simulator-vt100/run-2026-11-15T203316Z.lisp.card.md#ecma-48-reports-dsr-five-answered-with-status) | DEC VT100 (strict; AVO optional) | ✅ pass | [screenshot demo](../../../../results/terminal-simulator-vt100/run-2026-11-15T203316Z.lisp.evidence/ecma-48/reports/dsr-five-answered-with-status--demo.png) |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T205513Z.lisp.card.md#ecma-48-reports-dsr-five-answered-with-status) | DEC VT102 (DEC Level 1) | ✅ pass | [screenshot demo](../../../../results/xterm-102/run-2026-11-15T205513Z.lisp.evidence/ecma-48/reports/dsr-five-answered-with-status--demo.png) |
| [xterm acting as a VT220](../../../../results/xterm-220/v4-mode-observer.lisp.card.md#ecma-48-reports-dsr-five-answered-with-status) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-220/v4-mode-observer.lisp.evidence/ecma-48/reports/dsr-five-answered-with-status--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-15T205547Z.lisp.card.md#ecma-48-reports-dsr-five-answered-with-status) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-320/run-2026-11-15T205547Z.lisp.evidence/ecma-48/reports/dsr-five-answered-with-status--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T211220Z.lisp.card.md#ecma-48-reports-dsr-five-answered-with-status) | ECMA-48 Control Functions for Coded Character Sets (5th edition) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T211220Z.lisp.evidence/ecma-48/reports/dsr-five-answered-with-status--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T205054Z.lisp.card.md#ecma-48-reports-dsr-five-answered-with-status) | DEC VT100 (strict; AVO optional) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T205054Z.lisp.evidence/ecma-48/reports/dsr-five-answered-with-status--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/v4-vt220-checksum.lisp.card.md#ecma-48-reports-dsr-five-answered-with-status) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-420/v4-vt220-checksum.lisp.evidence/ecma-48/reports/dsr-five-answered-with-status--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.card.md#ecma-48-reports-dsr-five-answered-with-status) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-15T195621Z.lisp.evidence/ecma-48/reports/dsr-five-answered-with-status--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.card.md#ecma-48-reports-dsr-five-answered-with-status) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-15T205632Z.lisp.evidence/ecma-48/reports/dsr-five-answered-with-status--demo.png) |

## Sources

- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — 8.3.35 DSR, parameters 0-5, p. 40
- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.3.3, DSR – Device Status Report
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DSR—Operating Status

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`ecma-48/reports/dsr-five-answered-with-status` · status verified · origin ecma-48 · home `ecma-48` · sequences `DSR: CSI 5 n`</sub>
