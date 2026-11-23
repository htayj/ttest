# In VT100 mode the newer questions go unanswered

When a VT320 is told to behave like a VT100, it should act like one, including not answering questions a VT100 never knew, such as "is this switch on?" or "give me the full cursor report". Old programs written for the VT100 can then run on it unchanged, and the absence of an answer tells newer programs which mode is in force.

## What you should see

The terminal was told to behave like a VT100, then asked for the full cursor report and whether automatic wrapping is on. Both "Terminal answered:" lines must read "(no answer)", like the correct answers above them. A reply spelled out on either line means the terminal still answers a question that only exists outside VT100 mode. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

## The original

No exemplar has been captured yet; it will come from **xterm acting as a VT320**.

*Caveat:* Stand-in: no VT320 emulator is available, so this is xterm configured to identify as a VT320 (decTerminalID 320), not DEC VT320 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/references/2026-11-19T004320Z-ea33/dec-vt320.lisp.card.md)<br><sub>Earlier runs: [2026-11-15T221839Z-690b](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt320-level-decscl-sixty-one-drops-vt300-reports)</sub> | DEC VT320 (DEC Level 3) | ❔ unobservable | <a href="../../../../results/ghostty-vt/references/2026-11-19T004320Z-ea33/dec-vt320.lisp.evidence/dec-vt320/level/decscl-sixty-one-drops-vt300-reports--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004320Z-ea33/dec-vt320.lisp.evidence/dec-vt320/level/decscl-sixty-one-drops-vt300-reports--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004320Z-ea33/dec-vt320.lisp.evidence/dec-vt320/level/decscl-sixty-one-drops-vt300-reports--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt320-level-decscl-sixty-one-drops-vt300-reports) | DEC VT420 (DEC Level 4) | ❔ unobservable | <a href="../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt320/level/decscl-sixty-one-drops-vt300-reports--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt320/level/decscl-sixty-one-drops-vt300-reports--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt320/level/decscl-sixty-one-drops-vt300-reports--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt320-level-decscl-sixty-one-drops-vt300-reports) | DEC VT520 / VT525 (DEC Level 5) | ❔ unobservable | <a href="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt320/level/decscl-sixty-one-drops-vt300-reports--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt320/level/decscl-sixty-one-drops-vt300-reports--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt320/level/decscl-sixty-one-drops-vt300-reports--demo.txt) |
| [xterm acting as a VT320](../../../../results/xterm-320/pairs/2026-11-21T225858Z-1110/run.lisp.card.md)<br><sub>Earlier runs: [2026-11-15T221758Z-21b6](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.card.md)</sub> | DEC VT320 (DEC Level 3) | ❌ fail | <a href="../../../../results/xterm-320/pairs/2026-11-21T225858Z-1110/run.lisp.evidence/2026-11-21T225858Z-1110/1/32/captures/dec-vt320-level-decscl-sixty-one-drops-vt300-reports--demo.png"><img src="../../../../results/xterm-320/pairs/2026-11-21T225858Z-1110/run.lisp.evidence/2026-11-21T225858Z-1110/1/32/captures/dec-vt320-level-decscl-sixty-one-drops-vt300-reports--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt320-level-decscl-sixty-one-drops-vt300-reports) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | <a href="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt320/level/decscl-sixty-one-drops-vt300-reports--demo.png"><img src="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt320/level/decscl-sixty-one-drops-vt300-reports--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm-320--dec-vt320](../../../../results/matrix/xterm-320--dec-vt320.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [Installing and Using the VT320 Video Terminal EK-VT320-UU-001](https://vt100.net/docs/vt320-uu/), EK-VT320-UU-001 — Appendix E, VT320 Programming Summary, 11 Reports, Presentation State Reports (VT300 Mode Only); Mode Settings (VT300 Mode Only)
- [VT330/VT340 Text Programming EK-VT3XX-TP-002](https://bitsavers.org/pdf/dec/terminal/vt340/EK-VT3XX-TP-002_VT330_VT340_Text_Programming_198805.pdf), EK-VT3XX-TP-002, May 1988 — Chapter 12, VT300 Reports, Presentation State Reports (VT300 Mode Only), p. 210; Mode Settings (VT300 Mode Only), p. 218
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, 5.13.2 Terminal State Interrogation, p. 5-191 (all TSI controls operate at Levels 2, 3 and 4)
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 4 (EL-00070-04), SELECT CONFORMANCE LEVEL DECSCL, Note 1, p. 22 (Level 2 functions only work in Level 2 operation; DECSCL is the exception)

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt320/level/decscl-sixty-one-drops-vt300-reports` · status draft · origin dec-vt320 · home `dec-vt320` · sequences `DECSCL: CSI 61" p`, `DECRQPSR: CSI Ps$ w`, `DECRQM: CSI ?Pd$ p`</sub>
