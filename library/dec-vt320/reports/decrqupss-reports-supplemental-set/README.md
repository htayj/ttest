# Asking which set of accented letters the user prefers

A VT320 has two extra character sets for accented letters and symbols, DEC's own and the international Latin-1 set; the user picks one in the terminal's settings, and DEC's is the factory choice. A program can ask which one is picked, so that it sends accented letters in the codes the terminal will show correctly.

## What you should see

The terminal, with its factory settings, was asked which extra character set the user prefers. The line "Terminal answered:" must match the correct answer above it, ESC P 0 ! u % 5 ESC \\, which names DEC's own set. ESC P 1 ! u A ESC \\ names the equally valid Latin-1 preference; any other letters after the u name a set that is not a supplemental set at all; "(no answer)" means the terminal does not answer the question.

## The original

No exemplar has been captured yet; it will come from **xterm acting as a VT320**.

*Caveat:* Stand-in: no VT320 emulator is available, so this is xterm configured to identify as a VT320 (decTerminalID 320), not DEC VT320 firmware. In UTF-8 xterm reports ASCII here, so its picture shows a wrong answer.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/references/2026-11-19T004320Z-ea33/dec-vt320.lisp.card.md)<br><sub>Earlier runs: [2026-11-15T221839Z-690b](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt320-reports-decrqupss-reports-supplemental-set)</sub> | DEC VT320 (DEC Level 3) | 🚫 unsupported | <a href="../../../../results/ghostty-vt/references/2026-11-19T004320Z-ea33/dec-vt320.lisp.evidence/dec-vt320/reports/decrqupss-reports-supplemental-set--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004320Z-ea33/dec-vt320.lisp.evidence/dec-vt320/reports/decrqupss-reports-supplemental-set--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004320Z-ea33/dec-vt320.lisp.evidence/dec-vt320/reports/decrqupss-reports-supplemental-set--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt320-reports-decrqupss-reports-supplemental-set) | DEC VT420 (DEC Level 4) | 🚫 unsupported | <a href="../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt320/reports/decrqupss-reports-supplemental-set--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt320/reports/decrqupss-reports-supplemental-set--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt320/reports/decrqupss-reports-supplemental-set--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt320-reports-decrqupss-reports-supplemental-set) | DEC VT520 / VT525 (DEC Level 5) | 🚫 unsupported | <a href="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt320/reports/decrqupss-reports-supplemental-set--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt320/reports/decrqupss-reports-supplemental-set--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt320/reports/decrqupss-reports-supplemental-set--demo.txt) |
| [xterm acting as a VT320](../../../../results/xterm-320/pairs/2026-11-21T225858Z-1110/run.lisp.card.md)<br><sub>Earlier runs: [2026-11-15T221758Z-21b6](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.card.md)</sub> | DEC VT320 (DEC Level 3) | ❌ fail | <a href="../../../../results/xterm-320/pairs/2026-11-21T225858Z-1110/run.lisp.evidence/2026-11-21T225858Z-1110/1/91/captures/dec-vt320-reports-decrqupss-reports-supplemental-set--demo.png"><img src="../../../../results/xterm-320/pairs/2026-11-21T225858Z-1110/run.lisp.evidence/2026-11-21T225858Z-1110/1/91/captures/dec-vt320-reports-decrqupss-reports-supplemental-set--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt320-reports-decrqupss-reports-supplemental-set) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | <a href="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt320/reports/decrqupss-reports-supplemental-set--demo.png"><img src="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt320/reports/decrqupss-reports-supplemental-set--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm-320--dec-vt320](../../../../results/matrix/xterm-320--dec-vt320.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [Installing and Using the VT320 Video Terminal EK-VT320-UU-001](https://vt100.net/docs/vt320-uu/), EK-VT320-UU-001 — Appendix E, VT320 Programming Summary, 11 Reports, User-Preferred Supplemental Set (VT300 Mode)
- [Installing and Using the VT320 Video Terminal EK-VT320-UU-001](https://vt100.net/docs/vt320-uu/), EK-VT320-UU-001 — Chapter 4, General Set-Up, User-Preferred Character Set (UPSS DEC Supplemental is the default)
- [VT330/VT340 Text Programming EK-VT3XX-TP-002](https://bitsavers.org/pdf/dec/terminal/vt340/EK-VT3XX-TP-002_VT330_VT340_Text_Programming_198805.pdf), EK-VT3XX-TP-002, May 1988 — Chapter 12, VT300 Reports, User-Preferred Supplemental Set (DECRQUPSS), pp. 231-232
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, DECRQUPSS, p. 5-125
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — CSI &amp; u

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt320/reports/decrqupss-reports-supplemental-set` · status draft · origin dec-vt320 · home `dec-vt320` · sequences `DECRQUPSS: CSI & u`, `DCS 0!u%5 ST`</sub>
