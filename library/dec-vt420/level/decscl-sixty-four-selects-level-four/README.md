# Choosing to work as a VT420

A VT420 can imitate older DEC terminals. A program chooses the level it wants; asking for level 4 turns on everything a VT420 can do. The terminal can then be asked which level it is working at, and must name level 4.

## What you should see

The terminal was told to work at level 4, as a VT420, sending 7-bit replies, and was then asked which level it is working at. The line "Terminal answered:" must match the line "Correct answer:" above it, apart from a flag the terminal may add at the end: the important part is 64;1, meaning level 4 (the VT420 level) with 7-bit replies. A different first number means another level; "answered nothing" or "(no answer)" means the terminal does not report its level.

## The original

![Choosing to work as a VT420 as the original showed it](exemplar.png)

Legacy capture: rendering environment unpinned.

Captured on **xterm acting as a VT420 (stand-in)** <sub>`xterm-420 412` · run `2026-11-15T220018Z-2a5d`, 2026-11-15T22:00:18Z, test `dec-vt420/level/decscl-sixty-four-selects-level-four#demo`</sub>

*Caveat:* Stand-in: no VT420 emulator is available, so this is xterm configured to identify as a VT420 (decTerminalID 420), not DEC VT420 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.card.md)<br><sub>Earlier runs: [2026-11-16T001526Z-a5a0](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four), [2026-11-15T220109Z-862f](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md)</sub> | DEC VT420 (DEC Level 4) | ❔ unobservable | <a href="../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.evidence/dec-vt420/level/decscl-sixty-four-selects-level-four--demo.svg"><img src="../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.evidence/dec-vt420/level/decscl-sixty-four-selects-level-four--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.evidence/dec-vt420/level/decscl-sixty-four-selects-level-four--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four) | DEC VT520 / VT525 (DEC Level 5) | ❔ unobservable | <a href="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt420/level/decscl-sixty-four-selects-level-four--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt420/level/decscl-sixty-four-selects-level-four--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt420/level/decscl-sixty-four-selects-level-four--demo.txt) |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four) | DEC VT420 (DEC Level 4) · all levels | ✅ pass | <a href="../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.evidence/dec-vt420/level/decscl-sixty-four-selects-level-four--demo.png"><img src="../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.evidence/dec-vt420/level/decscl-sixty-four-selects-level-four--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/pairs/2026-11-22T032414Z-44f2/run.lisp.card.md)<br><sub>Earlier runs: [2026-11-15T220018Z-2a5d](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md)</sub> | DEC VT420 (DEC Level 4) · capped at level 4 | ✅ pass | <a href="../../../../results/xterm-420/pairs/2026-11-22T032414Z-44f2/run.lisp.evidence/2026-11-22T032414Z-44f2/1/45/captures/dec-vt420-level-decscl-sixty-four-selects-level-four--demo.png"><img src="../../../../results/xterm-420/pairs/2026-11-22T032414Z-44f2/run.lisp.evidence/2026-11-22T032414Z-44f2/1/45/captures/dec-vt420-level-decscl-sixty-four-selects-level-four--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four) | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.evidence/dec-vt420/level/decscl-sixty-four-selects-level-four--demo.png"><img src="../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.evidence/dec-vt420/level/decscl-sixty-four-selects-level-four--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.evidence/dec-vt420/level/decscl-sixty-four-selects-level-four--demo.png"><img src="../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.evidence/dec-vt420/level/decscl-sixty-four-selects-level-four--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt420-level-decscl-sixty-four-selects-level-four) | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt420/level/decscl-sixty-four-selects-level-four--demo.png"><img src="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt420/level/decscl-sixty-four-selects-level-four--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [VT420 Programmer Reference Manual EK-VT420-RM.002](https://vt100.net/mirror/mds-199909/cd3/term/vt420rm2.pdf), EK-VT420-RM.002, second edition, February 1992 — Chapter 4, Selecting an Operating Level (DECSCL), p. 87
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECSCL—Select Conformance Level
- [VT510 Video Terminal Programmer Information EK-VT510-RM.B01](https://vt100.net/docs/vt510-rm/contents.html), EK-VT510-RM.B01 — DECRQSS—Request Selection or Setting, DECSCL selector "p

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt420/level/decscl-sixty-four-selects-level-four` · status verified-provisional · origin dec-vt420 · home `dec-vt420` · sequences `DECSCL: CSI Pl;Pc" p`</sub>
