# Impossible side margins are ignored

If a program asks for a left margin that is not to the left of the right margin, the terminal ignores the request and keeps the margins it had. Ignoring a mistaken request is safer than squeezing all the text into a strip that makes no sense.

## What you should see

The alphabet is written between two columns of bars at columns 9 and 21: abcdefghijk on row 8, lmnopqrstuv on row 9 and wxyz on row 10, all inside the bars. Margins at columns 10 and 20 were set first, then two impossible requests were sent, which must be ignored. If one of them was obeyed, the alphabet runs straight across the bars instead of wrapping inside them.

## The original

![Impossible side margins are ignored as the original showed it](exemplar.png)

Legacy capture: rendering environment unpinned.

Captured on **xterm acting as a VT420 (stand-in)** <sub>`xterm-420 412` · run `2026-11-15T220018Z-2a5d`, 2026-11-15T22:00:18Z, test `dec-vt420/margins/decslrm-ignores-invalid-margins#demo`</sub>

*Caveat:* Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.card.md)<br><sub>Earlier runs: [2026-11-16T001526Z-a5a0](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt420-margins-decslrm-ignores-invalid-margins), [2026-11-15T220109Z-862f](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md)</sub> | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.evidence/dec-vt420/margins/decslrm-ignores-invalid-margins--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.evidence/dec-vt420/margins/decslrm-ignores-invalid-margins--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.evidence/dec-vt420/margins/decslrm-ignores-invalid-margins--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt420-margins-decslrm-ignores-invalid-margins) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt420/margins/decslrm-ignores-invalid-margins--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt420/margins/decslrm-ignores-invalid-margins--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt420/margins/decslrm-ignores-invalid-margins--demo.txt) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt420-margins-decslrm-ignores-invalid-margins) | DEC VT420 (DEC Level 4) · all levels | ✅ pass | <a href="../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.evidence/dec-vt420/margins/decslrm-ignores-invalid-margins--demo.png"><img src="../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.evidence/dec-vt420/margins/decslrm-ignores-invalid-margins--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/pairs/2026-11-22T032414Z-44f2/run.lisp.card.md)<br><sub>Earlier runs: [2026-11-15T220018Z-2a5d](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md)</sub> | DEC VT420 (DEC Level 4) · capped at level 4 | ✅ pass | <a href="../../../../results/xterm-420/pairs/2026-11-22T032414Z-44f2/run.lisp.evidence/2026-11-22T032414Z-44f2/1/58/captures/dec-vt420-margins-decslrm-ignores-invalid-margins--demo.png"><img src="../../../../results/xterm-420/pairs/2026-11-22T032414Z-44f2/run.lisp.evidence/2026-11-22T032414Z-44f2/1/58/captures/dec-vt420-margins-decslrm-ignores-invalid-margins--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.card.md#dec-vt420-margins-decslrm-ignores-invalid-margins) | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.evidence/dec-vt420/margins/decslrm-ignores-invalid-margins--demo.png"><img src="../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.evidence/dec-vt420/margins/decslrm-ignores-invalid-margins--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt420-margins-decslrm-ignores-invalid-margins) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.evidence/dec-vt420/margins/decslrm-ignores-invalid-margins--demo.png"><img src="../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.evidence/dec-vt420/margins/decslrm-ignores-invalid-margins--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt420-margins-decslrm-ignores-invalid-margins) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt420/margins/decslrm-ignores-invalid-margins--demo.png"><img src="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt420/margins/decslrm-ignores-invalid-margins--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [VT420 Programmer Reference Manual EK-VT420-RM.002](https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf), EK-VT420-RM.002, second edition, February 1992 — Chapter 6, Set Left and Right Margins (DECSLRM), Notes on DECSLRM, p. 133
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, 5.4.3, SET LEFT AND RIGHT MARGINS DECSLRM, Note 2 and algorithm, p. 5-27 to 5-28
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECSLRM—Set Left and Right Margins, Notes on DECSLRM

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt420/margins/decslrm-ignores-invalid-margins` · status verified-provisional · origin dec-vt420 · home `dec-vt420` · sequences `DECSLRM: CSI Pl;Pr s`, `DECLRMM: CSI ?69 h`</sub>
