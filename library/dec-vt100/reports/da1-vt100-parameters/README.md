# Identifying as a VT100

Asked what kind of device it is, a VT100 answers with the code for a VT100 followed by its options: 0 for none, 2 for the Advanced Video Option, an add-on board that gives more character styles. Programs written for DEC terminals read this answer to decide which features they can use.

## What you should see

The terminal was asked what kind of device it is. The line "Terminal answered:" shows ESC \[ ? 1 ; 0 c (a VT100 without options) or ESC \[ ? 1 ; 2 c (a VT100 with the Advanced Video Option), matching one of the two correct answers printed below it. Any other code means the terminal is not identifying as a plain VT100 or one with the Advanced Video Option (the VT100 has other option codes, for its processor and graphics options, but this standard does not accept them).

## The original

![Identifying as a VT100 as the original showed it](exemplar.png)

Captured on **Genuine VT100 firmware (emulated)** <sub>`terminal-simulator-vt100 0-unstable-2024-03-03` · run `2026-11-15T140340Z-ff23`, 2026-11-15T14:03:40Z, test `dec-vt100/reports/da1-vt100-parameters#demo`</sub>

*Caveat:* Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.

<a id="in-dec-vt102"></a>

## In DEC VT102 (DEC Level 1) <sub>`dec-vt102`</sub>

`dec-vt102` replaces this behaviour's tests and description for this standard.

**Identifying as a VT102**

Asked what kind of device it is, a VT102 answers with the code for a VT102. Programs use the answer to tell a VT102 from a VT100, and so to know they can use the VT102's extra editing functions: deleting characters, inserting and deleting lines, and insert mode.

**What you should see:** The terminal was asked what kind of device it is. The line "Terminal answered:" shows ESC \[ ? 6 c, matching the correct answer printed below it. A VT100-style answer such as ESC \[ ? 1 ; 2 c, or any other code, means the terminal is not identifying as a VT102.

![Identifying as a VT102 as the original showed it](in-dec-vt102/exemplar.png)

Captured on **xterm acting as a VT102 (stand-in)** <sub>`xterm-102 412` · run `2026-11-15T140401Z-9886`, 2026-11-15T14:04:01Z, test `dec-vt100/reports/da1-vt100-parameters#demo`</sub>

*Caveat:* Stand-in: no VT102 emulator is available, so this is xterm configured to identify as a VT102 (decTerminalID 102), not DEC VT102 firmware.

### Sources

- [VT102 Video Terminal User Guide](https://vt100.net/docs/vt102-ug/), EK-VT102-UG-003 — Chapter 5, 5.5.2.26 Reports, DA
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #411 (2026/08/23) — CSI Ps c

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters) | DEC VT102 (DEC Level 1) (scored by [its own version](#in-dec-vt102) above) | ❌ fail | <a href="../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.evidence/dec-vt100/reports/da1-vt100-parameters--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.evidence/dec-vt100/reports/da1-vt100-parameters--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.evidence/dec-vt100/reports/da1-vt100-parameters--demo.txt) |
| [tmux inside xterm](../../../../results/tmux-in-xterm/run-2026-11-15T140322Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters) | DEC VT102 (DEC Level 1) (scored by [its own version](#in-dec-vt102) above) | ❌ fail | <a href="../../../../results/tmux-in-xterm/run-2026-11-15T140322Z.lisp.evidence/dec-vt100/reports/da1-vt100-parameters--demo.png"><img src="../../../../results/tmux-in-xterm/run-2026-11-15T140322Z.lisp.evidence/dec-vt100/reports/da1-vt100-parameters--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T140309Z.lisp.card.md#dec-vt100-reports-da1-vt100-parameters) | DEC VT102 (DEC Level 1) (scored by [its own version](#in-dec-vt102) above) | ✅ pass | <a href="../../../../results/xterm-102/run-2026-11-15T140309Z.lisp.evidence/dec-vt100/reports/da1-vt100-parameters--demo.png"><img src="../../../../results/xterm-102/run-2026-11-15T140309Z.lisp.evidence/dec-vt100/reports/da1-vt100-parameters--demo.png" alt="screenshot demo" width="240"></a> |

## Sources

- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.3.3, DA (option table)
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #411 (2026/08/23) — CSI Ps c

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt100/reports/da1-vt100-parameters` · status verified-provisional · origin dec-vt100 · home `dec-vt100` · sequences `DA: CSI c`</sub>
