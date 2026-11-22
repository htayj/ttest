# Asking where the scrolling area is

A program can fence off part of the screen as a scrolling area, so that text scrolls inside it while the lines above and below stay put. It can also ask the terminal where that area currently is, which lets it borrow the screen, change the area, and put it back afterwards.

## What you should see

The scrolling area was set to rows 6 to 12, shown by the bracket on the right, and the terminal was asked where it is: the line "Terminal answered:" must start with "DECRQSS "r" answered "6;12r"", like the correct answer above it (a "(flag …)" number after it is not part of this check). Other numbers mean the terminal reports the wrong area; "answered nothing" or "(no answer)" means it did not report it.

## The original

![Asking where the scrolling area is as the original showed it](exemplar.png)

Captured on **xterm acting as a VT320 (stand-in)**.

<details><summary>About this capture</summary>

- `xterm-320 412` · run `2026-11-15T221758Z-21b6`, 2026-11-15T22:17:58Z, test `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT320 emulator is available, so this is xterm configured to identify as a VT320 (decTerminalID 320), not DEC VT320 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt320-reports-decrqss-reports-top-and-bottom-margins)<br><sub>Earlier runs: [2026-11-15T221839Z-690b](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt320-reports-decrqss-reports-top-and-bottom-margins)</sub> | DEC VT320 (DEC Level 3) | ✅ pass | <a href="../../../../results/ghostty-vt/references/2026-11-19T004320Z-ea33/dec-vt320.lisp.evidence/dec-vt320/reports/decrqss-reports-top-and-bottom-margins--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004320Z-ea33/dec-vt320.lisp.evidence/dec-vt320/reports/decrqss-reports-top-and-bottom-margins--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004320Z-ea33/dec-vt320.lisp.evidence/dec-vt320/reports/decrqss-reports-top-and-bottom-margins--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt320-reports-decrqss-reports-top-and-bottom-margins) | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt320/reports/decrqss-reports-top-and-bottom-margins--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt320/reports/decrqss-reports-top-and-bottom-margins--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt320/reports/decrqss-reports-top-and-bottom-margins--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt320-reports-decrqss-reports-top-and-bottom-margins) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt320/reports/decrqss-reports-top-and-bottom-margins--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt320/reports/decrqss-reports-top-and-bottom-margins--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt320/reports/decrqss-reports-top-and-bottom-margins--demo.txt) |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.card.md#dec-vt320-reports-decrqss-reports-top-and-bottom-margins)<br><sub>Earlier runs: [2026-11-15T221758Z-21b6](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.card.md)</sub> | DEC VT320 (DEC Level 3) | ✅ pass | <a href="../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.evidence/dec-vt320/reports/decrqss-reports-top-and-bottom-margins--demo.png"><img src="../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.evidence/dec-vt320/reports/decrqss-reports-top-and-bottom-margins--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010753Z.lisp.card.md#dec-vt320-reports-decrqss-reports-top-and-bottom-margins) | DEC VT320 (DEC Level 3) | ✅ pass | <a href="../../../../results/xterm-420/run-2026-11-16T010753Z.lisp.evidence/dec-vt320/reports/decrqss-reports-top-and-bottom-margins--demo.png"><img src="../../../../results/xterm-420/run-2026-11-16T010753Z.lisp.evidence/dec-vt320/reports/decrqss-reports-top-and-bottom-margins--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt320-reports-decrqss-reports-top-and-bottom-margins) | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.evidence/dec-vt320/reports/decrqss-reports-top-and-bottom-margins--demo.png"><img src="../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.evidence/dec-vt320/reports/decrqss-reports-top-and-bottom-margins--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011131Z.lisp.card.md#dec-vt320-reports-decrqss-reports-top-and-bottom-margins) | DEC VT320 (DEC Level 3) | ✅ pass | <a href="../../../../results/xterm-520/run-2026-11-16T011131Z.lisp.evidence/dec-vt320/reports/decrqss-reports-top-and-bottom-margins--demo.png"><img src="../../../../results/xterm-520/run-2026-11-16T011131Z.lisp.evidence/dec-vt320/reports/decrqss-reports-top-and-bottom-margins--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.card.md#dec-vt320-reports-decrqss-reports-top-and-bottom-margins) | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.evidence/dec-vt320/reports/decrqss-reports-top-and-bottom-margins--demo.png"><img src="../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.evidence/dec-vt320/reports/decrqss-reports-top-and-bottom-margins--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt320-reports-decrqss-reports-top-and-bottom-margins) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.evidence/dec-vt320/reports/decrqss-reports-top-and-bottom-margins--demo.png"><img src="../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.evidence/dec-vt320/reports/decrqss-reports-top-and-bottom-margins--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt320-reports-decrqss-reports-top-and-bottom-margins) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt320/reports/decrqss-reports-top-and-bottom-margins--demo.png"><img src="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt320/reports/decrqss-reports-top-and-bottom-margins--demo.png" alt="screenshot demo" width="240"></a> |

## Sources

- [Installing and Using the VT320 Video Terminal EK-VT320-UU-001](https://vt100.net/docs/vt320-uu/), EK-VT320-UU-001 — Appendix E, VT320 Programming Summary, 11 Reports, Control Function Settings (VT300 Mode Only); Table 4 Control Functions for DECRQSS Requests, DECSTBM r
- [VT330/VT340 Text Programming EK-VT3XX-TP-002](https://bitsavers.org/pdf/dec/terminal/vt340/EK-VT3XX-TP-002_VT330_VT340_Text_Programming_198805.pdf), EK-VT3XX-TP-002, May 1988 — Chapter 12, VT300 Reports, Report Selection or Setting (DECRPSS), DECSTBM example, p. 228
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, 5.13.2 Terminal State Interrogation, DECRPSS, p. 5-197
- [XTerm Control Sequences](https://invisible-island.net/xterm/ctlseqs/ctlseqs.txt), XTerm Patch #412 snapshot, 2026-10-11 (header still reads Patch #411) — DCS $ q Pt ST

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt320/reports/decrqss-reports-top-and-bottom-margins` · status Awaiting re-verification (recorded: verified-provisional) · origin dec-vt320 · home `dec-vt320` · sequences `DCS $qr ST`, `DCS Ps$rPt;Pbr ST`, `DECSTBM: CSI Pt;Pb r`</sub>
