# Making room for "zero" characters makes room for one

When a program asks the terminal to open a gap of zero characters, DEC terminals treat the zero as one and open a one-character gap. Programs that compute the size of the gap rely on this being consistent.

## What you should see

Row 6 held 0123456789. With the cursor on the 4, a gap of "0" characters was opened. Row 6 must read 0123 456789: one blank before the 4, and the line one character longer. A terminal that takes zero literally leaves 0123456789 unchanged.

## The original

<details><summary>The screen as text</summary>

```
24 rows x 80 columns; cursor at row 8, column 1
+--------------------------------------------------------------------------------+
|Making room for "zero" characters makes room for one                            |
|                                                                                |
|Row 6 held 0123456789. With the cursor on the 4, a gap of zero                  |
|characters was opened. Row 6 must read 0123 456789.                             |
|                                                                                |
|0123 456789                                                                     |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

![Making room for "zero" characters makes room for one as the original showed it](exemplar.svg)

Captured on **libghostty-vt, Ghostty's terminal library (no window) (stand-in)**.

<details><summary>About this capture</summary>

- `ghostty-vt 0.1.0-unstable-2026-08-06` · run `2026-11-15T221456Z-d481`, 2026-11-15T22:14:56Z, test `dec-vt220/edit/ich-zero-parameter-inserts-one#demo`
- Legacy capture: rendering environment unpinned.

</details>

*Caveat:* Stand-in: no VT220 emulator runs here without ROMs, and xterm's checksum report misreads a line after an insertion, so this is ttest's drawing of the screen of libghostty-vt (Ghostty's terminal library), not DEC VT220 firmware and not a screenshot.

## How scored terminals did

| terminal | scored against | outcome | evidence |
|---|---|---|---|
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one)<br><sub>Earlier runs: [2026-11-16T173304Z-e426](../../../../results/ghostty-vt/references/2026-11-16T173304Z-e426/v7-ghostty-vt220.lisp), [2026-11-16T000530Z-5430](../../../../results/ghostty-vt/run-2026-11-16T000529Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one), [2026-11-15T221254Z-2075](../../../../results/ghostty-vt/run-2026-11-15T221254Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one)</sub> | DEC VT220 (DEC Level 2) | ✅ pass | <a href="../../../../results/ghostty-vt/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one"><img src="../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.evidence/dec-vt220/edit/ich-zero-parameter-inserts-one--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004315Z-36b5/dec-vt220.lisp.evidence/dec-vt220/edit/ich-zero-parameter-inserts-one--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt320.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one)<br><sub>Earlier runs: [2026-11-16T173309Z-2432](../../../../results/ghostty-vt/references/2026-11-16T173309Z-2432/v7-ghostty-vt320.lisp), [2026-11-15T221839Z-690b](../../../../results/ghostty-vt/run-2026-11-15T221839Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one), [2026-11-15T221456Z-d481](../../../../results/ghostty-vt/run-2026-11-15T221456Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one)</sub> | DEC VT320 (DEC Level 3) | ✅ pass | <a href="../../../../results/ghostty-vt/dec-vt320.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one"><img src="../../../../results/ghostty-vt/references/2026-11-19T004320Z-ea33/dec-vt320.lisp.evidence/dec-vt220/edit/ich-zero-parameter-inserts-one--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004320Z-ea33/dec-vt320.lisp.evidence/dec-vt220/edit/ich-zero-parameter-inserts-one--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one)<br><sub>Earlier runs: [2026-11-16T173314Z-0951](../../../../results/ghostty-vt/references/2026-11-16T173314Z-0951/v7-ghostty-vt420.lisp), [2026-11-16T001526Z-a5a0](../../../../results/ghostty-vt/run-2026-11-16T001526Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one), [2026-11-16T000824Z-f3df](../../../../results/ghostty-vt/run-2026-11-16T000824Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one), [2026-11-15T220109Z-862f](../../../../results/ghostty-vt/run-2026-11-15T220109Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one)</sub> | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/ghostty-vt/dec-vt420.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one"><img src="../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.evidence/dec-vt220/edit/ich-zero-parameter-inserts-one--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004326Z-c3a7/dec-vt420.lisp.evidence/dec-vt220/edit/ich-zero-parameter-inserts-one--demo.txt) |
| [libghostty-vt, Ghostty's terminal library (no window)](../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one)<br><sub>Earlier runs: [2026-11-16T173321Z-6927](../../../../results/ghostty-vt/references/2026-11-16T173321Z-6927/v7-ghostty-vt520.lisp), [2026-11-16T002257Z-2db1](../../../../results/ghostty-vt/run-2026-11-16T002256Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one), [2026-11-16T001548Z-4d60](../../../../results/ghostty-vt/run-2026-11-16T001548Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one), [2026-11-15T222038Z-4f40](../../../../results/ghostty-vt/run-2026-11-15T222037Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/ghostty-vt/dec-vt520.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one"><img src="../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt220/edit/ich-zero-parameter-inserts-one--demo.svg" alt="screen render demo" width="240"></a><br>[screen as text demo](../../../../results/ghostty-vt/references/2026-11-19T004334Z-19fd/dec-vt520.lisp.evidence/dec-vt220/edit/ich-zero-parameter-inserts-one--demo.txt) |
| [xterm acting as a VT220](../../../../results/xterm-220/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one)<br><sub>Earlier runs: [2026-11-21T194936Z-e88f](../../../../results/xterm-220/pairs/2026-11-21T194936Z-e88f/run.lisp.card.md), [2026-11-16T010752Z-22c0](../../../../results/xterm-220/run-2026-11-16T010752Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one), [2026-11-16T000114Z-82bd](../../../../results/xterm-220/run-2026-11-16T000114Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one), [2026-11-15T221136Z-124a](../../../../results/xterm-220/run-2026-11-15T221135Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one), [2026-11-15T195225Z-cc07](../../../../results/xterm-220/v4-mode-observer.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one)</sub> | DEC VT220 (DEC Level 2) | ❔ unobservable |  |
| [xterm acting as an eight-bit VT220](../../../../results/xterm-220-8bit/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one)<br><sub>Earlier runs: [2026-11-21T212450Z-9e17](../../../../results/xterm-220-8bit/pairs/2026-11-21T212450Z-9e17/run.lisp.card.md), [2026-11-16T011852Z-9b6c](../../../../results/xterm-220-8bit/run-2026-11-16T011852Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one), [2026-11-16T000324Z-11be](../../../../results/xterm-220-8bit/run-2026-11-16T000324Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one), [2026-11-15T221217Z-1afc](../../../../results/xterm-220-8bit/run-2026-11-15T221217Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one)</sub> | DEC VT220 (DEC Level 2) | ❔ unobservable |  |
| [xterm acting as a VT320](../../../../results/xterm-320/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) | DEC VT220 (DEC Level 2) | ❔ unobservable | <a href="../../../../results/xterm-320/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one"><img src="../../../../results/xterm-320/run-2026-11-16T013044Z.lisp.evidence/dec-vt220/edit/ich-zero-parameter-inserts-one--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT320](../../../../results/xterm-320/dec-vt320.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one)<br><sub>Earlier runs: [2026-11-21T225858Z-1110](../../../../results/xterm-320/pairs/2026-11-21T225858Z-1110/run.lisp.card.md), [2026-11-16T012845Z-e80b](../../../../results/xterm-320/run-2026-11-16T012843Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one), [2026-11-15T221758Z-21b6](../../../../results/xterm-320/run-2026-11-15T221757Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one)</sub> | DEC VT320 (DEC Level 3) | ❔ unobservable |  |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one)<br><sub>Earlier runs: [2026-11-16T010955Z-ec09](../../../../results/xterm-420/run-2026-11-16T010955Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one), [2026-11-15T235613Z-8a8c](../../../../results/xterm-420/run-2026-11-15T235613Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one), [2026-11-15T221141Z-5742](../../../../results/xterm-420/run-2026-11-15T221141Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one)</sub> | DEC VT220 (DEC Level 2) | ✅ pass | <a href="../../../../results/xterm-420/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one"><img src="../../../../results/xterm-420/pairs/2026-11-22T023608Z-b465/run.lisp.evidence/2026-11-22T023608Z-b465/1/13/captures/dec-vt220-edit-ich-zero-parameter-inserts-one--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt320.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) | DEC VT320 (DEC Level 3) | ✅ pass | <a href="../../../../results/xterm-420/dec-vt320.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one"><img src="../../../../results/xterm-420/run-2026-11-16T010753Z.lisp.evidence/dec-vt220/edit/ich-zero-parameter-inserts-one--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT420](../../../../results/xterm-420/dec-vt420.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one)<br><sub>Earlier runs: [2026-11-22T032414Z-44f2](../../../../results/xterm-420/pairs/2026-11-22T032414Z-44f2/run.lisp.card.md), [2026-11-16T010513Z-efb6](../../../../results/xterm-420/run-2026-11-16T010511Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one), [2026-11-16T001237Z-9dd1](../../../../results/xterm-420/run-2026-11-16T001237Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one), [2026-11-16T000534Z-d98e](../../../../results/xterm-420/run-2026-11-16T000534Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one), [2026-11-15T220018Z-2a5d](../../../../results/xterm-420/run-2026-11-15T220017Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one)</sub> | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-420/dec-vt420.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one"><img src="../../../../results/xterm-420/pairs/2026-11-22T042740Z-865a/run.lisp.evidence/2026-11-22T042740Z-865a/1/212/captures/dec-vt220-edit-ich-zero-parameter-inserts-one--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) | DEC VT220 (DEC Level 2) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt220.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one"><img src="../../../../results/xterm-520/run-2026-11-16T011330Z.lisp.evidence/dec-vt220/edit/ich-zero-parameter-inserts-one--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt320.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) | DEC VT320 (DEC Level 3) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt320.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one"><img src="../../../../results/xterm-520/run-2026-11-16T011131Z.lisp.evidence/dec-vt220/edit/ich-zero-parameter-inserts-one--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt420.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one) | DEC VT420 (DEC Level 4) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt420.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one"><img src="../../../../results/xterm-520/run-2026-11-16T010846Z.lisp.evidence/dec-vt220/edit/ich-zero-parameter-inserts-one--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a VT520](../../../../results/xterm-520/dec-vt520.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one)<br><sub>Earlier runs: [2026-11-22T211236Z-b63d](../../../../results/xterm-520/pairs/2026-11-22T211236Z-b63d/run.lisp.card.md), [2026-11-16T011025Z-2859](../../../../results/xterm-520/run-2026-11-16T011023Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one), [2026-11-16T001530Z-0040](../../../../results/xterm-520/run-2026-11-16T001530Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one), [2026-11-16T000828Z-c5c4](../../../../results/xterm-520/run-2026-11-16T000828Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one), [2026-11-15T221843Z-5be0](../../../../results/xterm-520/run-2026-11-15T221843Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one)</sub> | DEC VT520 / VT525 (DEC Level 5) | ✅ pass | <a href="../../../../results/xterm-520/dec-vt520.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one"><img src="../../../../results/xterm-520/pairs/2026-11-22T222500Z-479a/run.lisp.evidence/2026-11-22T222500Z-479a/1/243/captures/dec-vt220-edit-ich-zero-parameter-inserts-one--demo.png" alt="screenshot demo" width="240"></a> |
| [xterm acting as a colour VT525](../../../../results/xterm-525/dec-vt520.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one)<br><sub>Earlier runs: [2026-11-16T001917Z-a7db](../../../../results/xterm-525/run-2026-11-16T001917Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one), [2026-11-16T001211Z-c888](../../../../results/xterm-525/run-2026-11-16T001210Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one), [2026-11-15T221942Z-ea3b](../../../../results/xterm-525/run-2026-11-15T221942Z.lisp.card.md#dec-vt220-edit-ich-zero-parameter-inserts-one)</sub> | DEC VT520 / VT525 (DEC Level 5) | ❔ unobservable |  |

Selected cold-run evidence: [xterm-220--dec-vt220](../../../../results/matrix/xterm-220--dec-vt220.md), [xterm-220-8bit--dec-vt220](../../../../results/matrix/xterm-220-8bit--dec-vt220.md), [xterm-320--dec-vt320](../../../../results/matrix/xterm-320--dec-vt320.md), [xterm-420--dec-vt220](../../../../results/matrix/xterm-420--dec-vt220.md), [xterm-420--dec-vt420](../../../../results/matrix/xterm-420--dec-vt420.md), [xterm-520--dec-vt520](../../../../results/matrix/xterm-520--dec-vt520.md), [xterm-525--dec-vt520](../../../../results/matrix/xterm-525--dec-vt520.md). In ratchet selections, cases blocked by a prerequisite did not execute; the matrix lists them separately.

## How we know

Not yet audited: nobody has checked whether a document, the original or a test suite supports this.

## Sources

- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, 4.11 Editing, Insert Characters (ICH)
- [VT220 Programmer Reference Manual EK-VT220-RM-002](https://vt100.net/docs/vt220-rm/contents.html), EK-VT220-RM-002 — Chapter 4, 4.11 Editing ("If you select no parameter or a parameter value of 0, the terminal assumes a parameter value of 1")
- [DEC STD 070 Video Systems Reference Manual](https://bitsavers.org/pdf/dec/standards/EL-SM070-00_DEC_STD_070_Video_Systems_Reference_Manual_Dec91.pdf), EL-SM070-00 (document A-MN-ELSM070-00-0000 Rev H), 3 December 1991 — Chapter 5, INSERT CHARACTER ICH, p. 5-142
- [ECMA-48 Control Functions for Coded Character Sets](https://ecma-international.org/wp-content/uploads/ECMA-48_5th_edition_june_1991.pdf), 5th edition, June 1991 — 8.3.64 ICH, p. 46

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

[All behaviours](../../../README.md) · [all standards](../../../standards.md)

<sub>`dec-vt220/edit/ich-zero-parameter-inserts-one` · status Awaiting re-verification (recorded: verified) · origin dec-vt220 · home `dec-vt220` · sequences `ICH: CSI Pn @`</sub>
