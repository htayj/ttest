# kitty--terminal-unicode-core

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
| [Adding accents does not advance the cursor](../../library/terminal-unicode-core/width/clusters/README.md) · scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-17T105601Z-729e](../kitty/pairs/2026-11-17T105601Z-729e/run.lisp) |
| demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-17T105601Z-729e](../kitty/pairs/2026-11-17T105601Z-729e/run.lisp) |
| [The cluster switch reports off after disabling](../../library/terminal-unicode-core/width/disable/README.md) · scored <sub>draft</sub> | fail ×2 | expected `(:MODE (:DEC 2027) :SET)`; `(:MODE (:DEC 2027) :NOT-RECOGNISED 0)` |  | [2026-11-17T105601Z-729e](../kitty/pairs/2026-11-17T105601Z-729e/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected `(:MODE (:DEC 2027) :SET)`; `(:MODE (:DEC 2027) :NOT-RECOGNISED 0)` | <a href="../kitty/pairs/2026-11-17T105601Z-729e/run.lisp.evidence/2026-11-17T105601Z-729e/1/4/captures/terminal-unicode-core-width-disable--demo.png"><img src="../kitty/pairs/2026-11-17T105601Z-729e/run.lisp.evidence/2026-11-17T105601Z-729e/1/4/captures/terminal-unicode-core-width-disable--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T105601Z-729e](../kitty/pairs/2026-11-17T105601Z-729e/run.lisp) |
| [The cluster switch reports on after enabling](../../library/terminal-unicode-core/width/enable/README.md) · scored <sub>draft</sub> | fail ×2 | expected `(:MODE (:DEC 2027) :SET)`; `(:MODE (:DEC 2027) :NOT-RECOGNISED 0)` |  | [2026-11-17T105601Z-729e](../kitty/pairs/2026-11-17T105601Z-729e/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected `(:MODE (:DEC 2027) :SET)`; `(:MODE (:DEC 2027) :NOT-RECOGNISED 0)` | <a href="../kitty/pairs/2026-11-17T105601Z-729e/run.lisp.evidence/2026-11-17T105601Z-729e/1/6/captures/terminal-unicode-core-width-enable--demo.png"><img src="../kitty/pairs/2026-11-17T105601Z-729e/run.lisp.evidence/2026-11-17T105601Z-729e/1/6/captures/terminal-unicode-core-width-enable--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T105601Z-729e](../kitty/pairs/2026-11-17T105601Z-729e/run.lisp) |
| [Moving back replaces a cluster instead of extending it](../../library/terminal-unicode-core/width/overwrite/README.md) · scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-17T105601Z-729e](../kitty/pairs/2026-11-17T105601Z-729e/run.lisp) |
| demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-17T105601Z-729e](../kitty/pairs/2026-11-17T105601Z-729e/run.lisp) |
| [Text presentation does not narrow a wide watch](../../library/terminal-unicode-core/width/vs15/README.md) · scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-17T105601Z-729e](../kitty/pairs/2026-11-17T105601Z-729e/run.lisp) |
| demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-17T105601Z-729e](../kitty/pairs/2026-11-17T105601Z-729e/run.lisp) |
| [Emoji presentation expands a heart to two cells](../../library/terminal-unicode-core/width/vs16/README.md) · scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-17T105601Z-729e](../kitty/pairs/2026-11-17T105601Z-729e/run.lisp) |
| demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-17T105601Z-729e](../kitty/pairs/2026-11-17T105601Z-729e/run.lisp) |
| [A joined emoji stays two cells wide](../../library/terminal-unicode-core/width/zwj/README.md) · scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-17T105601Z-729e](../kitty/pairs/2026-11-17T105601Z-729e/run.lisp) |
| demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-17T105601Z-729e](../kitty/pairs/2026-11-17T105601Z-729e/run.lisp) |

## Declared diagnostic; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Adding accents does not advance the cursor](../../library/terminal-unicode-core/width/clusters/README.md) · scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b/run.lisp) |
| demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b/run.lisp) |
| [The cluster switch reports off after disabling](../../library/terminal-unicode-core/width/disable/README.md) · scored <sub>draft</sub> | fail ×2 | expected `(:MODE (:DEC 2027) :SET)`; `(:MODE (:DEC 2027) :NOT-RECOGNISED 0)` |  | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected `(:MODE (:DEC 2027) :SET)`; `(:MODE (:DEC 2027) :NOT-RECOGNISED 0)` | <a href="../kitty/pairs/2026-11-20T221214Z-3a7b/run.lisp.evidence/2026-11-20T221214Z-3a7b/1/4/captures/terminal-unicode-core-width-disable--demo.png"><img src="../kitty/pairs/2026-11-20T221214Z-3a7b/run.lisp.evidence/2026-11-20T221214Z-3a7b/1/4/captures/terminal-unicode-core-width-disable--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b/run.lisp) |
| [The cluster switch reports on after enabling](../../library/terminal-unicode-core/width/enable/README.md) · scored <sub>draft</sub> | fail ×2 | expected `(:MODE (:DEC 2027) :SET)`; `(:MODE (:DEC 2027) :NOT-RECOGNISED 0)` |  | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected `(:MODE (:DEC 2027) :SET)`; `(:MODE (:DEC 2027) :NOT-RECOGNISED 0)` | <a href="../kitty/pairs/2026-11-20T221214Z-3a7b/run.lisp.evidence/2026-11-20T221214Z-3a7b/1/6/captures/terminal-unicode-core-width-enable--demo.png"><img src="../kitty/pairs/2026-11-20T221214Z-3a7b/run.lisp.evidence/2026-11-20T221214Z-3a7b/1/6/captures/terminal-unicode-core-width-enable--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b/run.lisp) |
| [Moving back replaces a cluster instead of extending it](../../library/terminal-unicode-core/width/overwrite/README.md) · scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b/run.lisp) |
| demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b/run.lisp) |
| [Text presentation does not narrow a wide watch](../../library/terminal-unicode-core/width/vs15/README.md) · scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b/run.lisp) |
| demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b/run.lisp) |
| [Emoji presentation expands a heart to two cells](../../library/terminal-unicode-core/width/vs16/README.md) · scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b/run.lisp) |
| demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b/run.lisp) |
| [A joined emoji stays two cells wide](../../library/terminal-unicode-core/width/zwj/README.md) · scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b/run.lisp) |
| demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b/run.lisp) |
