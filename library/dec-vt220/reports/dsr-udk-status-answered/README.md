# Asking whether the programmable keys are locked

On a VT220 a program can load its own text into the function keys, unless the user has locked them in the terminal's set-up. A program asks first whether the keys are locked, and the terminal answers with one of two coded replies: unlocked or locked.

## What you should see

The terminal was asked whether its programmable keys are locked. The line "Terminal answered:" must show ESC \[ ? 2 0 n (unlocked) or ESC \[ ? 2 1 n (locked), as listed under it. "(no answer)" or anything else is a failure.

## The original

![Asking whether the programmable keys are locked as the original showed it](exemplar.png)

Captured on **xterm acting as a VT220 (stand-in)** <sub>`xterm-220 412` · run `2026-11-15T221136Z-124a`, 2026-11-15T22:11:36Z, test `dec-vt220/reports/dsr-udk-status-answered#demo`</sub>

*Caveat:* Stand-in: no VT220 emulator runs here without ROMs (MAME vt240 needs them), so this is xterm configured to identify as a VT220 (decTerminalID 220), not DEC VT220 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.card.md#dec-vt220-reports-dsr-udk-status-answered) | DEC VT220 (DEC Level 2) | 🚫 unsupported | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt220/reports/dsr-udk-status-answered--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt220/reports/dsr-udk-status-answered--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt220-reports-dsr-udk-status-answered) | DEC VT320 (DEC Level 3) | 🚫 unsupported | [screen render demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/reports/dsr-udk-status-answered--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/reports/dsr-udk-status-answered--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt220-reports-dsr-udk-status-answered) | DEC VT420 (DEC Level 4) | 🚫 unsupported | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt220/reports/dsr-udk-status-answered--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt220/reports/dsr-udk-status-answered--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt220-reports-dsr-udk-status-answered) | DEC VT520 / VT525 (DEC Level 5) | 🚫 unsupported | [screen render demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt220/reports/dsr-udk-status-answered--demo.svg) · [screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt220/reports/dsr-udk-status-answered--demo.txt) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-16T010752Z.lisp.card.md#dec-vt220-reports-dsr-udk-status-answered) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-220/run-2026-11-16T010752Z.lisp.evidence/dec-vt220/reports/dsr-udk-status-answered--demo.png) |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/run-2026-11-16T011852Z.lisp.card.md#dec-vt220-reports-dsr-udk-status-answered) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-220-8bit/run-2026-11-16T011852Z.lisp.evidence/dec-vt220/reports/dsr-udk-status-answered--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T013044Z.lisp.card.md#dec-vt220-reports-dsr-udk-status-answered) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-320/run-2026-11-16T013044Z.lisp.evidence/dec-vt220/reports/dsr-udk-status-answered--demo.png) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.card.md#dec-vt220-reports-dsr-udk-status-answered) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.evidence/dec-vt220/reports/dsr-udk-status-answered--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010955Z.lisp.card.md#dec-vt220-reports-dsr-udk-status-answered) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T010955Z.lisp.evidence/dec-vt220/reports/dsr-udk-status-answered--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010753Z.lisp.card.md#dec-vt220-reports-dsr-udk-status-answered) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T010753Z.lisp.evidence/dec-vt220/reports/dsr-udk-status-answered--demo.png) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt220-reports-dsr-udk-status-answered) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.evidence/dec-vt220/reports/dsr-udk-status-answered--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011330Z.lisp.card.md#dec-vt220-reports-dsr-udk-status-answered) | DEC VT220 (DEC Level 2) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011330Z.lisp.evidence/dec-vt220/reports/dsr-udk-status-answered--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011131Z.lisp.card.md#dec-vt220-reports-dsr-udk-status-answered) | DEC VT320 (DEC Level 3) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011131Z.lisp.evidence/dec-vt220/reports/dsr-udk-status-answered--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.card.md#dec-vt220-reports-dsr-udk-status-answered) | DEC VT420 (DEC Level 4) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.evidence/dec-vt220/reports/dsr-udk-status-answered--demo.png) |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt220-reports-dsr-udk-status-answered) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.evidence/dec-vt220/reports/dsr-udk-status-answered--demo.png) |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt220-reports-dsr-udk-status-answered) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | [screenshot demo](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt220/reports/dsr-udk-status-answered--demo.png) |

## Sources

- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, 4.17.2 Device Status Report (DSR), DSR – User Defined Keys (VT220 mode only)
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DSR—User-Defined Keys (VT Level 4 Only)
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI ? Ps n, Ps = 2 5

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt220/reports/dsr-udk-status-answered` · status verified-provisional · origin dec-vt220 · home `dec-vt220` · sequences `DSR: CSI ?25 n`</sub>
