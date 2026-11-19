# st--terminal-unicode-core

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links on the site show the primary run scored with current rule statuses. In the repository they open the raw results of that run.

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
| [Adding accents does not advance the cursor](../../library/terminal-unicode-core/width/clusters/README.md) · demo <sub>draft</sub> | unobservable · visual-unconfirmed ×2 | no route: needs one of :decrqm | <a href="../st/pairs/2026-11-16T200738Z-c719/run.lisp.evidence/2026-11-16T200738Z-c719/1/1/captures/terminal-unicode-core-width-clusters--demo.png"><img src="../st/pairs/2026-11-16T200738Z-c719/run.lisp.evidence/2026-11-16T200738Z-c719/1/1/captures/terminal-unicode-core-width-clusters--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T200738Z-c719](../st/pairs/2026-11-16T200738Z-c719/run.lisp) |
| scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-16T214656Z-b991](../st/pairs/2026-11-16T214656Z-b991/run.lisp) |
| [The cluster switch reports off after disabling](../../library/terminal-unicode-core/width/disable/README.md) · scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-16T214522Z-7d98](../st/pairs/2026-11-16T214522Z-7d98/run.lisp) |
| demo <sub>draft</sub> | unobservable · visual-unconfirmed ×2 | no route: needs one of :decrqm | <a href="../st/pairs/2026-11-16T214629Z-8ea1/run.lisp.evidence/2026-11-16T214629Z-8ea1/1/1/captures/terminal-unicode-core-width-disable--demo.png"><img src="../st/pairs/2026-11-16T214629Z-8ea1/run.lisp.evidence/2026-11-16T214629Z-8ea1/1/1/captures/terminal-unicode-core-width-disable--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T214629Z-8ea1](../st/pairs/2026-11-16T214629Z-8ea1/run.lisp) |
| [The cluster switch reports on after enabling](../../library/terminal-unicode-core/width/enable/README.md) · demo <sub>draft</sub> | unobservable · visual-unconfirmed ×2 | no route: needs one of :decrqm | <a href="../st/pairs/2026-11-16T214724Z-6775/run.lisp.evidence/2026-11-16T214724Z-6775/1/1/captures/terminal-unicode-core-width-enable--demo.png"><img src="../st/pairs/2026-11-16T214724Z-6775/run.lisp.evidence/2026-11-16T214724Z-6775/1/1/captures/terminal-unicode-core-width-enable--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T214724Z-6775](../st/pairs/2026-11-16T214724Z-6775/run.lisp) |
| scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-16T214754Z-90b6](../st/pairs/2026-11-16T214754Z-90b6/run.lisp) |
| [Moving back replaces a cluster instead of extending it](../../library/terminal-unicode-core/width/overwrite/README.md) · scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-16T214548Z-3dfd](../st/pairs/2026-11-16T214548Z-3dfd/run.lisp) |
| demo <sub>draft</sub> | unobservable · visual-unconfirmed ×2 | no route: needs one of :decrqm | <a href="../st/pairs/2026-11-16T214658Z-d80e/run.lisp.evidence/2026-11-16T214658Z-d80e/1/1/captures/terminal-unicode-core-width-overwrite--demo.png"><img src="../st/pairs/2026-11-16T214658Z-d80e/run.lisp.evidence/2026-11-16T214658Z-d80e/1/1/captures/terminal-unicode-core-width-overwrite--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T214658Z-d80e](../st/pairs/2026-11-16T214658Z-d80e/run.lisp) |
| [Text presentation does not narrow a wide watch](../../library/terminal-unicode-core/width/vs15/README.md) · demo <sub>draft</sub> | unobservable · visual-unconfirmed ×2 | no route: needs one of :decrqm | <a href="../st/pairs/2026-11-16T214753Z-715e/run.lisp.evidence/2026-11-16T214753Z-715e/1/1/captures/terminal-unicode-core-width-vs15--demo.png"><img src="../st/pairs/2026-11-16T214753Z-715e/run.lisp.evidence/2026-11-16T214753Z-715e/1/1/captures/terminal-unicode-core-width-vs15--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T214753Z-715e](../st/pairs/2026-11-16T214753Z-715e/run.lisp) |
| scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-16T214820Z-d382](../st/pairs/2026-11-16T214820Z-d382/run.lisp) |
| [Emoji presentation expands a heart to two cells](../../library/terminal-unicode-core/width/vs16/README.md) · scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-16T214613Z-c594](../st/pairs/2026-11-16T214613Z-c594/run.lisp) |
| demo <sub>draft</sub> | unobservable · visual-unconfirmed ×2 | no route: needs one of :decrqm | <a href="../st/pairs/2026-11-16T214727Z-97c6/run.lisp.evidence/2026-11-16T214727Z-97c6/1/1/captures/terminal-unicode-core-width-vs16--demo.png"><img src="../st/pairs/2026-11-16T214727Z-97c6/run.lisp.evidence/2026-11-16T214727Z-97c6/1/1/captures/terminal-unicode-core-width-vs16--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T214727Z-97c6](../st/pairs/2026-11-16T214727Z-97c6/run.lisp) |
| [A joined emoji stays two cells wide](../../library/terminal-unicode-core/width/zwj/README.md) · demo <sub>draft</sub> | unobservable · visual-unconfirmed ×2 | no route: needs one of :decrqm | <a href="../st/pairs/2026-11-16T214821Z-0d40/run.lisp.evidence/2026-11-16T214821Z-0d40/1/1/captures/terminal-unicode-core-width-zwj--demo.png"><img src="../st/pairs/2026-11-16T214821Z-0d40/run.lisp.evidence/2026-11-16T214821Z-0d40/1/1/captures/terminal-unicode-core-width-zwj--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T214821Z-0d40](../st/pairs/2026-11-16T214821Z-0d40/run.lisp) |
| scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-16T214845Z-a1d2](../st/pairs/2026-11-16T214845Z-a1d2/run.lisp) |
