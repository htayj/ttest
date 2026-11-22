# Asking whether one of DEC's own switches is on or off

Besides the standard switches, DEC terminals have switches of their own, such as automatic wrapping at the end of a line and origin mode, which makes cursor positions count from the top of a scrolling area. A program can ask whether each is on, so that it can restore the terminal exactly as it found it when it finishes.

## What you should see

Automatic wrapping (DEC switch number 7) was switched off and the terminal was asked about it: the line "Terminal answered:" must match "Correct answer: DECRQM says ?7 is reset (2)" above it. Then wrapping was switched back on and the second pair of lines must match, ending in "set (1)". The wrong word or number means the terminal reports the switch wrongly; "(no answer)" means it did not answer. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

## The original

![Asking whether one of DEC's own switches is on or off as the original showed it](exemplar.png)

Captured on **xterm acting as a VT320 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-320 412` · run `2026-11-15T221758Z-21b6`, 2026-11-15T22:17:58Z, test `dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT320 emulator is available, so this is xterm configured to identify as a VT320 (decTerminalID 320), not DEC VT320 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt320-reports-decrqm-dec-mode-reports-set-or-reset)<br><sub>Earlier runs: [2026-11-15T221839Z-690b](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt320-reports-decrqm-dec-mode-reports-set-or-reset)</sub> | DEC VT320 (DEC Level 3) | ✅ pass | <a href="../../../../results/ghostty-vt/references/2026-11-19T004320Z-ea33/dec-vt320.lisp.evidence/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004320Z-ea33/dec-vt320.lisp.evidence/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004320Z-ea33/dec-vt320.lisp.evidence/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt320-reports-decrqm-dec-mode-reports-set-or-reset) | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt320-reports-decrqm-dec-mode-reports-set-or-reset) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset--demo.txt) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.card.md#dec-vt320-reports-decrqm-dec-mode-reports-set-or-reset)<br><sub>Earlier runs: [2026-11-15T221758Z-21b6](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.card.md)</sub> | DEC VT320 (DEC Level 3) | ✅ pass | <a href="../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.evidence/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset--demo.png"><img src="../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.evidence/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010753Z.lisp.card.md#dec-vt320-reports-decrqm-dec-mode-reports-set-or-reset) | DEC VT320 (DEC Level 3) | ✅ pass | <a href="../../../../results/xterm-420/run-2026-11-16T010753Z.lisp.evidence/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset--demo.png"><img src="../../../../results/xterm-420/run-2026-11-16T010753Z.lisp.evidence/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt320-reports-decrqm-dec-mode-reports-set-or-reset) | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.evidence/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset--demo.png"><img src="../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.evidence/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011131Z.lisp.card.md#dec-vt320-reports-decrqm-dec-mode-reports-set-or-reset) | DEC VT320 (DEC Level 3) | ✅ pass | <a href="../../../../results/xterm-520/run-2026-11-16T011131Z.lisp.evidence/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset--demo.png"><img src="../../../../results/xterm-520/run-2026-11-16T011131Z.lisp.evidence/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.card.md#dec-vt320-reports-decrqm-dec-mode-reports-set-or-reset) | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.evidence/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset--demo.png"><img src="../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.evidence/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt320-reports-decrqm-dec-mode-reports-set-or-reset) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.evidence/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset--demo.png"><img src="../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.evidence/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt320-reports-decrqm-dec-mode-reports-set-or-reset) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset--demo.png"><img src="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset--demo.png" alt="screenshot demo" width="240"></a> |

## Sources

- [Installing and Using the VT320 Video Terminal EK-VT320-UU-001](https://vt100.net/docs/vt320-uu/), EK-VT320-UU-001 — Appendix E, VT320 Programming Summary, 11 Reports, Mode Settings (VT300 Mode Only); Table 3 DEC Private Modes for DECRQM, DECRPM, SM, and RM
- [VT330/VT340 Text Programming EK-VT3XX-TP-002](https://bitsavers.org/pdf/dec/terminal/vt340/EK-VT3XX-TP-002_VT330_VT340_Text_Programming_198805.pdf), EK-VT3XX-TP-002, May 1988 — Chapter 12, VT300 Reports, Request Mode (DECRQM), p. 218; Report Mode (DECRPM), p. 221
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, 5.13.2 Terminal State Interrogation, DECRQM, p. 5-193; DECRPM, p. 5-195
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI ? Ps $ p

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset` · status Awaiting re-verification (recorded: verified-provisional) · origin dec-vt320 · home `dec-vt320` · sequences `DECRQM: CSI ?Pd$ p`, `DECRPM: CSI ?Pd;Ps$ y`, `DECOM: CSI ?6 h`, `DECAWM: CSI ?7 h`</sub>
