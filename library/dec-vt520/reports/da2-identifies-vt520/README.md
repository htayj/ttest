# Telling programs it is a VT520 when asked for model details

Besides the basic identification, a program can ask DEC terminals for a second, more detailed one: the exact model, its firmware version and the keyboard attached. The VT520 has its own model number in that answer, so programs can tell it from a VT420 or VT510.

## What you should see

The terminal was asked for its model, firmware version and keyboard. The line "Terminal answered:" must start ESC \[ &gt; 6 4 (or 6 5 for the colour VT525), followed by the firmware version, then 0 or 1 for the keyboard and a final c, as the "Correct answer:" line above it describes. Another model number, such as 4 1 for a VT420 or 6 1 for a VT510, or no answer, means the terminal is not identifying as a VT520.

## The original

![Telling programs it is a VT520 when asked for model details as the original showed it](exemplar.png)

Captured on **xterm acting as a VT520 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-520 412` · run `2026-11-15T221843Z-5be0`, 2026-11-15T22:18:43Z, test `dec-vt520/reports/da2-identifies-vt520#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT520 emulator is available, so this is xterm 412 configured to identify as a VT520 (decTerminalID 520), not DEC VT520 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt520-reports-da2-identifies-vt520)<br><sub>Earlier runs: [2026-11-16T173321Z-6927](../../../../results/ghostty-vt/references/2026-11-16T173321Z-6927/v7-ghostty-vt520.lisp), [2026-11-16T002257Z-2db1](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt520-reports-da2-identifies-vt520), [2026-11-16T001548Z-4d60](../../../../results/ghostty-vt/run-2026-11-16T001548Z.lisp.card.md#dec-vt520-reports-da2-identifies-vt520), [2026-11-15T222038Z-4f40](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt520-reports-da2-identifies-vt520)</sub> | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | <a href="../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt520-reports-da2-identifies-vt520"><img src="../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt520/reports/da2-identifies-vt520--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt520/reports/da2-identifies-vt520--demo.txt) |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt520.card.md#dec-vt520-reports-da2-identifies-vt520)<br><sub>Earlier runs: [2026-11-22T211236Z-b63d](../../../../results/xterm-520/pairs/2026-11-22T211236Z-b63d/run.lisp.card.md), [2026-11-16T011025Z-2859](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt520-reports-da2-identifies-vt520), [2026-11-16T001530Z-0040](../../../../results/xterm-520/run-2026-11-16T001530Z.lisp.card.md#dec-vt520-reports-da2-identifies-vt520), [2026-11-16T000828Z-c5c4](../../../../results/xterm-520/run-2026-11-16T000828Z.lisp.card.md#dec-vt520-reports-da2-identifies-vt520), [2026-11-15T221843Z-5be0](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt520-reports-da2-identifies-vt520)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt520.card.md#dec-vt520-reports-da2-identifies-vt520"><img src="../../../../results/xterm-520/pairs/2026-11-22T222500Z-479a/run.lisp.evidence/2026-11-22T222500Z-479a/1/48/captures/dec-vt520-reports-da2-identifies-vt520--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/dec-vt520.card.md#dec-vt520-reports-da2-identifies-vt520)<br><sub>Earlier runs: [2026-11-16T001917Z-a7db](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt520-reports-da2-identifies-vt520), [2026-11-16T001211Z-c888](../../../../results/xterm-525/run-2026-11-16T001210Z.lisp.card.md#dec-vt520-reports-da2-identifies-vt520), [2026-11-15T221942Z-ea3b](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt520-reports-da2-identifies-vt520)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-525/dec-vt520.card.md#dec-vt520-reports-da2-identifies-vt520"><img src="../../../../results/xterm-525/pairs/2026-11-22T233538Z-edf7/run.lisp.evidence/2026-11-22T233538Z-edf7/1/48/captures/dec-vt520-reports-da2-identifies-vt520--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Documented: a cited passage states the rule.

- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 5 DA2, p. 5-11: “Secondary identification distinguishes 64 (VT520) from 65 (color model), then reports firmware and keyboard type, 0 for VT and 1 for PC.”

<sub>Audited 2026-11-27</sub>

## Sources

- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 5, DA2—Secondary Device Attributes, p. 5-11
- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 4, 4.7 ANSI Control Function Tables, Device Attributes, Secondary Device Attributes, p. 4-35
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI &gt; Ps c, Send Device Attributes (Secondary DA): Pp = 64 VT520, 65 VT525

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt520/reports/da2-identifies-vt520` · status Awaiting re-verification (recorded: verified-provisional) · origin dec-vt520 · home `dec-vt520` · sequences `DA2: CSI > c`</sub>
