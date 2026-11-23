# xterm-102--terminal-unicode-core

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cell width: bounded sample agreement

Unicode 18.0.0; terminal Unicode version unknown. Of 330 candidates (budget 512), 286 are eligible for cell measurement and 44 are oracle-only. This selection contains 4 distinct samples. Categories overlap; these are numerical cursor advances, not a score for all Unicode.

| Standard | Category | Agree / observed | Observed / selected |
|---|---|---|---|
| terminal-unicode-core | emoji-zwj | 0 / 0 | 0 / 1 |
| terminal-unicode-core | multiple-marks | 0 / 0 | 0 / 1 |
| terminal-unicode-core | variation | 0 / 0 | 0 / 2 |

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Adding accents does not advance the cursor](../../library/terminal-unicode-core/width/clusters/README.md) · scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-17T144617Z-e8ae](../xterm-102/pairs/2026-11-17T144617Z-e8ae/run.lisp) |
| demo <sub>draft</sub> | unobservable · visual-unconfirmed ×2 | no route: needs one of :decrqm | <img src="../xterm-102/pairs/2026-11-17T144641Z-f413/run.lisp.evidence/2026-11-17T144641Z-f413/1/1/captures/terminal-unicode-core-width-clusters--demo.png" alt="Captured terminal output" width="240"> | [2026-11-17T144641Z-f413](../xterm-102/pairs/2026-11-17T144641Z-f413/run.lisp) |
| [The cluster switch reports off after disabling](../../library/terminal-unicode-core/width/disable/README.md) · scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-17T144707Z-a73b](../xterm-102/pairs/2026-11-17T144707Z-a73b/run.lisp) |
| demo <sub>draft</sub> | unobservable · visual-unconfirmed ×2 | no route: needs one of :decrqm | <img src="../xterm-102/pairs/2026-11-17T144730Z-497b/run.lisp.evidence/2026-11-17T144730Z-497b/1/1/captures/terminal-unicode-core-width-disable--demo.png" alt="Captured terminal output" width="240"> | [2026-11-17T144730Z-497b](../xterm-102/pairs/2026-11-17T144730Z-497b/run.lisp) |
| [The cluster switch reports on after enabling](../../library/terminal-unicode-core/width/enable/README.md) · scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-17T144756Z-4861](../xterm-102/pairs/2026-11-17T144756Z-4861/run.lisp) |
| demo <sub>draft</sub> | unobservable · visual-unconfirmed ×2 | no route: needs one of :decrqm | <img src="../xterm-102/pairs/2026-11-17T144820Z-aa03/run.lisp.evidence/2026-11-17T144820Z-aa03/1/1/captures/terminal-unicode-core-width-enable--demo.png" alt="Captured terminal output" width="240"> | [2026-11-17T144820Z-aa03](../xterm-102/pairs/2026-11-17T144820Z-aa03/run.lisp) |
| [Moving back replaces a cluster instead of extending it](../../library/terminal-unicode-core/width/overwrite/README.md) · scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-17T144845Z-9829](../xterm-102/pairs/2026-11-17T144845Z-9829/run.lisp) |
| demo <sub>draft</sub> | unobservable · visual-unconfirmed ×2 | no route: needs one of :decrqm | <img src="../xterm-102/pairs/2026-11-17T144908Z-f063/run.lisp.evidence/2026-11-17T144908Z-f063/1/1/captures/terminal-unicode-core-width-overwrite--demo.png" alt="Captured terminal output" width="240"> | [2026-11-17T144908Z-f063](../xterm-102/pairs/2026-11-17T144908Z-f063/run.lisp) |
| [Text presentation does not narrow a wide watch](../../library/terminal-unicode-core/width/vs15/README.md) · scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-17T144934Z-1dcc](../xterm-102/pairs/2026-11-17T144934Z-1dcc/run.lisp) |
| demo <sub>draft</sub> | unobservable · visual-unconfirmed ×2 | no route: needs one of :decrqm | <img src="../xterm-102/pairs/2026-11-17T144958Z-cce9/run.lisp.evidence/2026-11-17T144958Z-cce9/1/1/captures/terminal-unicode-core-width-vs15--demo.png" alt="Captured terminal output" width="240"> | [2026-11-17T144958Z-cce9](../xterm-102/pairs/2026-11-17T144958Z-cce9/run.lisp) |
| [Emoji presentation expands a heart to two cells](../../library/terminal-unicode-core/width/vs16/README.md) · scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-17T145024Z-7d56](../xterm-102/pairs/2026-11-17T145024Z-7d56/run.lisp) |
| demo <sub>draft</sub> | unobservable · visual-unconfirmed ×2 | no route: needs one of :decrqm | <img src="../xterm-102/pairs/2026-11-17T145047Z-3571/run.lisp.evidence/2026-11-17T145047Z-3571/1/1/captures/terminal-unicode-core-width-vs16--demo.png" alt="Captured terminal output" width="240"> | [2026-11-17T145047Z-3571](../xterm-102/pairs/2026-11-17T145047Z-3571/run.lisp) |
| [A joined emoji stays two cells wide](../../library/terminal-unicode-core/width/zwj/README.md) · scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-17T145112Z-541f](../xterm-102/pairs/2026-11-17T145112Z-541f/run.lisp) |
| demo <sub>draft</sub> | unobservable · visual-unconfirmed ×2 | no route: needs one of :decrqm | <img src="../xterm-102/pairs/2026-11-17T145137Z-64c6/run.lisp.evidence/2026-11-17T145137Z-64c6/1/1/captures/terminal-unicode-core-width-zwj--demo.png" alt="Captured terminal output" width="240"> | [2026-11-17T145137Z-64c6](../xterm-102/pairs/2026-11-17T145137Z-64c6/run.lisp) |
