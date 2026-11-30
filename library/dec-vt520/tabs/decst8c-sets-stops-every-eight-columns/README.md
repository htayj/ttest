# Resetting tab stops to every 8 columns in one step

Tab stops are the columns the cursor jumps to when a tab character arrives. Programs that moved them can put back the usual layout, a stop every 8 columns, with one request instead of clearing them and setting each stop again, and anything that relies on tabs lining up depends on the old stops being gone afterwards.

## What you should see

Row 6 shows the letters A to I in columns 9, 17, 25 and so on up to 73, each covering one of the dots drawn there first; each letter was written after a tab. The ^ marks on row 7 sit under columns 5 and 30, where stops had been set before the reset: nothing is written above them. A terminal that ignores the reset leaves dots uncovered and puts letters above the ^ marks or bunched elsewhere on the row.

## The original

![Resetting tab stops to every 8 columns in one step as the original showed it](exemplar.png)

Captured on **xterm acting as a VT520 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-520 412` · run `2026-11-15T221843Z-5be0`, 2026-11-15T22:18:43Z, test `dec-vt520/tabs/decst8c-sets-stops-every-eight-columns#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT520 emulator is available, so this is xterm 412 configured to identify as a VT520 (decTerminalID 520), not DEC VT520 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt520-tabs-decst8c-sets-stops-every-eight-columns)<br><sub>Earlier runs: [2026-11-16T173321Z-6927](../../../../results/ghostty-vt/references/2026-11-16T173321Z-6927/v7-ghostty-vt520.lisp), [2026-11-16T002257Z-2db1](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt520-tabs-decst8c-sets-stops-every-eight-columns), [2026-11-16T001548Z-4d60](../../../../results/ghostty-vt/run-2026-11-16T001548Z.lisp.card.md#dec-vt520-tabs-decst8c-sets-stops-every-eight-columns), [2026-11-15T222038Z-4f40](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt520-tabs-decst8c-sets-stops-every-eight-columns)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt520-tabs-decst8c-sets-stops-every-eight-columns"><img src="../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt520/tabs/decst8c-sets-stops-every-eight-columns--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt520/tabs/decst8c-sets-stops-every-eight-columns--demo.txt) |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt520.card.md#dec-vt520-tabs-decst8c-sets-stops-every-eight-columns)<br><sub>Earlier runs: [2026-11-22T211236Z-b63d](../../../../results/xterm-520/pairs/2026-11-22T211236Z-b63d/run.lisp.card.md), [2026-11-16T011025Z-2859](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt520-tabs-decst8c-sets-stops-every-eight-columns), [2026-11-16T001530Z-0040](../../../../results/xterm-520/run-2026-11-16T001530Z.lisp.card.md#dec-vt520-tabs-decst8c-sets-stops-every-eight-columns), [2026-11-16T000828Z-c5c4](../../../../results/xterm-520/run-2026-11-16T000828Z.lisp.card.md#dec-vt520-tabs-decst8c-sets-stops-every-eight-columns), [2026-11-15T221843Z-5be0](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt520-tabs-decst8c-sets-stops-every-eight-columns)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt520.card.md#dec-vt520-tabs-decst8c-sets-stops-every-eight-columns"><img src="../../../../results/xterm-520/pairs/2026-11-22T222500Z-479a/run.lisp.evidence/2026-11-22T222500Z-479a/1/51/captures/dec-vt520-tabs-decst8c-sets-stops-every-eight-columns--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/dec-vt520.card.md#dec-vt520-tabs-decst8c-sets-stops-every-eight-columns)<br><sub>Earlier runs: [2026-11-16T001917Z-a7db](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt520-tabs-decst8c-sets-stops-every-eight-columns), [2026-11-16T001211Z-c888](../../../../results/xterm-525/run-2026-11-16T001210Z.lisp.card.md#dec-vt520-tabs-decst8c-sets-stops-every-eight-columns), [2026-11-15T221942Z-ea3b](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt520-tabs-decst8c-sets-stops-every-eight-columns)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-525/dec-vt520.card.md#dec-vt520-tabs-decst8c-sets-stops-every-eight-columns"><img src="../../../../results/xterm-525/pairs/2026-11-22T233538Z-edf7/run.lisp.evidence/2026-11-22T233538Z-edf7/1/51/captures/dec-vt520-tabs-decst8c-sets-stops-every-eight-columns--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Documented: a cited passage states the rule.

- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 5 DECST8C, p. 5-149: “The command replaces earlier tab settings with a stop at column 9 and at every eighth column thereafter.”

<sub>Audited 2026-11-27</sub>

## Sources

- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECST8C—Set Tab at Every 8 Columns
- [VT520/VT525 Video Terminal Programmer Information EK-VT520-RM.A01](https://bitsavers.org/pdf/dec/terminal/vt5xx/EK-VT520-RM_VT520_VT525_Programmer_Information_Jul94.pdf), EK-VT520-RM.A01, July 1994 — Chapter 5, DECST8C—Set Tab at Every 8 Columns, p. 5-149
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI ? 5 W, Reset tab stops to start with column 9, every 8 columns (DECST8C), VT510

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt520/tabs/decst8c-sets-stops-every-eight-columns` · status Awaiting re-verification (recorded: verified-provisional) · origin dec-vt510 · home `dec-vt520` · sequences `DECST8C: CSI ?5 W`</sub>
