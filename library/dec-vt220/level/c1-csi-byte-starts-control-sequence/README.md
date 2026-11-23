# The one-byte form of the command prefix works

Most terminal commands start with the two characters ESC and \[. VT220-class terminals also accept a single special byte that means the same thing, which 8-bit programs use to save a character per command. A terminal with this ability must treat the one-byte form exactly like the two-character one.

## What you should see

The cursor was moved with the one-byte form of the command prefix to row 6, column 40, and a \* was written there, so it covers the dot after "one-byte jump here -&gt;". The line "Terminal answered:" must match "Correct answer: row 6, column 41", the place after the \*. A terminal that does not accept the one-byte form prints the rest of the command as text, "6;40H", near the top-left, and the \* lands next to it.

## The original

![The one-byte form of the command prefix works as the original showed it](exemplar.png)

Legacy capture: rendering environment unpinned.

Captured on **xterm acting as an eight-bit VT220 (stand-in)** <sub>`xterm-220-8bit 412` · run `2026-11-15T221217Z-1afc`, 2026-11-15T22:12:17Z, test `dec-vt220/level/c1-csi-byte-starts-control-sequence#demo`</sub>

*Caveat:* Stand-in: xterm configured as a VT220 with UTF-8 disabled for raw eight-bit controls, not DEC VT220 firmware.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | DEC VT220 (DEC Level 2) | ❌ fail | <a href="../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | DEC VT320 (DEC Level 3) | ❌ fail | <a href="../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | DEC VT420 (DEC Level 4) | ❌ fail | <a href="../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | <a href="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.svg"><img src="../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.txt) |
| [xterm acting as a VT220](../../../../results/xterm-220/run-2026-11-16T010752Z.lisp.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | DEC VT220 (DEC Level 2) | ➖ not-applicable |  |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/pairs/2026-11-21T221141Z-bace/run.lisp.card.md)<br><sub>Earlier runs: [2026-11-16T011852Z-9b6c](../../../../results/xterm-220-8bit/run-2026-11-16T011852Z.lisp.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence)</sub> | DEC VT220 (DEC Level 2) | ✅ pass | <a href="../../../../results/xterm-220-8bit/pairs/2026-11-21T221141Z-bace/run.lisp.evidence/2026-11-21T221141Z-bace/1/59/captures/dec-vt220-level-c1-csi-byte-starts-control-sequence--demo.png"><img src="../../../../results/xterm-220-8bit/pairs/2026-11-21T221141Z-bace/run.lisp.evidence/2026-11-21T221141Z-bace/1/59/captures/dec-vt220-level-c1-csi-byte-starts-control-sequence--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T013044Z.lisp.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | DEC VT220 (DEC Level 2) | ➖ not-applicable |  |
| [xterm acting as a VT320](../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | DEC VT320 (DEC Level 3) | ➖ not-applicable |  |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010955Z.lisp.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | DEC VT220 (DEC Level 2) | ➖ not-applicable |  |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010753Z.lisp.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | DEC VT320 (DEC Level 3) | ➖ not-applicable |  |
| [xterm acting as a VT420](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | DEC VT420 (DEC Level 4) | ➖ not-applicable |  |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011330Z.lisp.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | DEC VT220 (DEC Level 2) | ➖ not-applicable |  |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011131Z.lisp.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | DEC VT320 (DEC Level 3) | ➖ not-applicable |  |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | DEC VT420 (DEC Level 4) | ➖ not-applicable |  |
| [xterm acting as a VT520](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | DEC VT520 / VT525 (DEC Level 5) | ➖ not-applicable |  |
| [xterm acting as a colour VT525](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt220-level-c1-csi-byte-starts-control-sequence) | DEC VT520 / VT525 (DEC Level 5) | ❌ fail | <a href="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.png"><img src="../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.png" alt="screenshot demo" width="240"></a> |

Selected cold-run evidence: [xterm-220--dec-vt220](../../../../results/matrix/xterm-220--dec-vt220.md), [xterm-220-8bit--dec-vt220](../../../../results/matrix/xterm-220-8bit--dec-vt220.md), [xterm-320--dec-vt320](../../../../results/matrix/xterm-320--dec-vt320.md), [xterm-420--dec-vt220](../../../../results/matrix/xterm-420--dec-vt220.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## Sources

- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, 4.2 Control Characters, Table 4-2 C1 Control Characters Recognized, CSI
- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, 4.3 Compatibility Level (DECSCL), Table 4-3, 7 or 8 bits
- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, 4.5 Select C1 Controls ("The terminal always accepts 7-bit or 8-bit forms for C1 controls")

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt220/level/c1-csi-byte-starts-control-sequence` · status verified-provisional · origin dec-vt220 · home `dec-vt220` · sequences `9B NAME CSI`</sub>
