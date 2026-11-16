# Asking whether a printer is attached

A VT220 has a socket for a local printer, and a program can ask the terminal whether a printer is attached and ready before sending it anything to print. The terminal answers with one of three coded replies: ready, not ready, or no printer. (Later DEC terminals that can serve two sessions at once have two more: busy, and in use by the other session.)

## What you should see

The terminal was asked about its printer. The line "Terminal answered:" must show one of the answers listed under it: ESC \[ ? 1 0 n (ready), ESC \[ ? 1 1 n (not ready) or ESC \[ ? 1 3 n (no printer), or the two-session answers ESC \[ ? 1 8 n and ESC \[ ? 1 9 n; a terminal with no printer port at all would normally say ESC \[ ? 1 3 n. "(no answer)" or anything else is a failure.

## The original

![Asking whether a printer is attached as the original showed it](exemplar.png)

Captured on **xterm acting as a VT220 (stand-in)** <sub>`xterm-220 412` · run `2026-11-15T221136Z-124a`, 2026-11-15T22:11:36Z, test `dec-vt220/reports/dsr-printer-status-answered#demo`</sub>

*Caveat:* Stand-in: no VT220 emulator runs here without ROMs (MAME vt240 needs them), so this is xterm configured to identify as a VT220 (decTerminalID 220), not DEC VT220 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.card.md#dec-vt220-reports-dsr-printer-status-answered) | DEC VT220 (DEC Level 2) | 🚫 unsupported | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt220/reports/dsr-printer-status-answered--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt220/reports/dsr-printer-status-answered--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt220-reports-dsr-printer-status-answered) | DEC VT320 (DEC Level 3) | 🚫 unsupported | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/reports/dsr-printer-status-answered--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/reports/dsr-printer-status-answered--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt220-reports-dsr-printer-status-answered) | DEC VT420 (DEC Level 4) | 🚫 unsupported | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt220/reports/dsr-printer-status-answered--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt220/reports/dsr-printer-status-answered--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt220-reports-dsr-printer-status-answered) | DEC VT520 / VT525 (DEC Level 5) | 🚫 unsupported | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt220/reports/dsr-printer-status-answered--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt220/reports/dsr-printer-status-answered--demo.txt) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-16T010752Z.lisp.card.md#dec-vt220-reports-dsr-printer-status-answered) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-220/run-2026-11-16T010752Z.lisp.evidence/dec-vt220/reports/dsr-printer-status-answered--demo.png) |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/run-2026-11-16T011852Z.lisp.card.md#dec-vt220-reports-dsr-printer-status-answered) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-220-8bit/run-2026-11-16T011852Z.lisp.evidence/dec-vt220/reports/dsr-printer-status-answered--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T013044Z.lisp.card.md#dec-vt220-reports-dsr-printer-status-answered) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-320/run-2026-11-16T013044Z.lisp.evidence/dec-vt220/reports/dsr-printer-status-answered--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.card.md#dec-vt220-reports-dsr-printer-status-answered) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.evidence/dec-vt220/reports/dsr-printer-status-answered--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010955Z.lisp.card.md#dec-vt220-reports-dsr-printer-status-answered) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T010955Z.lisp.evidence/dec-vt220/reports/dsr-printer-status-answered--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010753Z.lisp.card.md#dec-vt220-reports-dsr-printer-status-answered) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T010753Z.lisp.evidence/dec-vt220/reports/dsr-printer-status-answered--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt220-reports-dsr-printer-status-answered) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.evidence/dec-vt220/reports/dsr-printer-status-answered--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011330Z.lisp.card.md#dec-vt220-reports-dsr-printer-status-answered) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011330Z.lisp.evidence/dec-vt220/reports/dsr-printer-status-answered--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011131Z.lisp.card.md#dec-vt220-reports-dsr-printer-status-answered) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011131Z.lisp.evidence/dec-vt220/reports/dsr-printer-status-answered--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.card.md#dec-vt220-reports-dsr-printer-status-answered) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.evidence/dec-vt220/reports/dsr-printer-status-answered--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt220-reports-dsr-printer-status-answered) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.evidence/dec-vt220/reports/dsr-printer-status-answered--demo.png) |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt220-reports-dsr-printer-status-answered) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt220/reports/dsr-printer-status-answered--demo.png) |

## Sources

- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, 4.17.2 Device Status Report (DSR), DSR – Printer Port
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DSR—Printer Port (adds CSI ? 18 n and CSI ? 19 n)
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI ? Ps n, Ps = 1 5

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt220/reports/dsr-printer-status-answered` · status verified-provisional · origin dec-vt220 · home `dec-vt220` · sequences `DSR: CSI ?15 n`</sub>
