# Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

## What you should see

Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

## The original

![Cursor reports inside a scrolling region (origin mode) as the original showed it](exemplar.png)

Captured on **Genuine VT100 firmware (emulated)** <sub>`terminal-simulator-vt100 0-unstable-2024-03-03` · run `2026-11-15T140340Z-ff23`, 2026-11-15T14:03:40Z, test `dec-vt100/reports/cpr-honours-origin-mode#demo`</sub>

*Caveat:* Genuine DEC VT100 firmware running in an emulator (terminal-simulator), not the physical terminal, and a base VT100 without the Advanced Video Option. The picture comes through the simulator's CRT effect, so it is slightly curved and glows.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.card.md#dec-vt100-reports-cpr-honours-origin-mode) | DEC VT102 (DEC Level 1) | ✅ pass | <a href="../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.evidence/dec-vt100/reports/cpr-honours-origin-mode--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.evidence/dec-vt100/reports/cpr-honours-origin-mode--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T140326Z.lisp.evidence/dec-vt100/reports/cpr-honours-origin-mode--demo.txt) |
| [tmux inside xterm](../../../../results/tmux-in-xterm/run-2026-11-15T140322Z.lisp.card.md#dec-vt100-reports-cpr-honours-origin-mode) | DEC VT102 (DEC Level 1) | ❌ fail | <a href="../../../../results/tmux-in-xterm/run-2026-11-15T140322Z.lisp.evidence/dec-vt100/reports/cpr-honours-origin-mode--demo.png"><img src="../../../../results/tmux-in-xterm/run-2026-11-15T140322Z.lisp.evidence/dec-vt100/reports/cpr-honours-origin-mode--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT102](../../../../results/xterm-102/run-2026-11-15T140309Z.lisp.card.md#dec-vt100-reports-cpr-honours-origin-mode) | DEC VT102 (DEC Level 1) | ✅ pass | <a href="../../../../results/xterm-102/run-2026-11-15T140309Z.lisp.evidence/dec-vt100/reports/cpr-honours-origin-mode--demo.png"><img src="../../../../results/xterm-102/run-2026-11-15T140309Z.lisp.evidence/dec-vt100/reports/cpr-honours-origin-mode--demo.png" alt="screenshot demo" width="240"></a> |

## Sources

- [VT100 User Guide](https://vt100.net/docs/vt100-ug/), EK-VT100-UG-003 — Chapter 3, 3.3.3, CPR and DECOM
- [VT102 Video Terminal User Guide](https://vt100.net/docs/vt102-ug/), EK-VT102-UG-003 — Chapter 5, 5.5.2.26 Reports, CPR
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00, December 1991 compilation — Chapter 5, 5.4.4, CURSOR POSITION REPORT (CPR), note 1

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status verified-provisional · origin dec-vt100 · home `dec-vt100` · sequences `DSR: CSI 6 n`, `CPR: CSI Pl;Pc R`, `DECOM: CSI ?6 h`, `DECSTBM: CSI Pt;Pb r`</sub>
