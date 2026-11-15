# Asking the terminal what kind of device it is

A program can ask the terminal to identify itself, and the terminal answers with a short coded reply describing what kind of device it is. Editors and terminal libraries use the answer to decide which features they can rely on, and some ask while starting up, so a terminal that never answers can leave them waiting.

## What you should see

The terminal was asked to identify itself. The line "Terminal answered:" shows its reply character by character: ESC \[, possibly a mark such as ?, numbers separated by ; and a final c, for example ESC \[ ? 1 ; 0 c from a VT100 without options. "(no answer)", or a reply that does not end in c, means the terminal did not identify itself.

## The original

![Asking the terminal what kind of device it is as the original showed it](exemplar.png)

Captured on **Genuine VT100 firmware (emulated)** <sub>`terminal-simulator-vt100 0-unstable-2024-03-03` · run `2026-11-15T140340Z-ff23`, 2026-11-15T14:03:40Z, test `ecma-48/reports/da-request-answered#demo`</sub>

*Caveat:* Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows. The VT100 is the first widely used implementer of these ECMA-48 / ANSI X3.64 functions, not the standard itself.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.card.md#ecma-48-reports-da-request-answered) | DEC VT102 (DEC Level 1) | ✅ pass | <a href="../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.evidence/ecma-48/reports/da-request-answered--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.evidence/ecma-48/reports/da-request-answered--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.evidence/ecma-48/reports/da-request-answered--demo.txt) |
| [tmux inside xterm](../../../../results/tmux-in-xterm/run-2026-11-15T140322Z.lisp.card.md#ecma-48-reports-da-request-answered) | DEC VT102 (DEC Level 1) | ✅ pass | <a href="../../../../results/tmux-in-xterm/run-2026-11-15T140322Z.lisp.evidence/ecma-48/reports/da-request-answered--demo.png"><img src="../../../../results/tmux-in-xterm/run-2026-11-15T140322Z.lisp.evidence/ecma-48/reports/da-request-answered--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T140309Z.lisp.card.md#ecma-48-reports-da-request-answered) | DEC VT102 (DEC Level 1) | ✅ pass | <a href="../../../../results/xterm-102/run-2026-11-15T140309Z.lisp.evidence/ecma-48/reports/da-request-answered--demo.png"><img src="../../../../results/xterm-102/run-2026-11-15T140309Z.lisp.evidence/ecma-48/reports/da-request-answered--demo.png" alt="screenshot demo" width="240"></a> |

## Sources

- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — 8.3.24 DA
- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.3.3, DA
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #411 (2026/08/23) — CSI Ps c

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`ecma-48/reports/da-request-answered` · status verified-provisional · origin ecma-48 · home `ecma-48` · sequences `DA: CSI c`</sub>
