# xterm-420--terminal-unicode-core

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
| [Adding accents does not advance the cursor](../../library/terminal-unicode-core/width/clusters/README.md) · scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T000542Z-17d5](../xterm-420/pairs/2026-11-18T000542Z-17d5/run.lisp) |
| demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T000708Z-37aa](../xterm-420/pairs/2026-11-18T000708Z-37aa/run.lisp) |
| [The cluster switch reports off after disabling](../../library/terminal-unicode-core/width/disable/README.md) · scored <sub>draft</sub> | fail ×2 | expected `(:MODE (:DEC 2027) :SET)`; `(:MODE (:DEC 2027) :NOT-RECOGNISED 0)` |  | [2026-11-18T000734Z-c279](../xterm-420/pairs/2026-11-18T000734Z-c279/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected `(:MODE (:DEC 2027) :SET)`; `(:MODE (:DEC 2027) :NOT-RECOGNISED 0)` | <a href="../xterm-420/pairs/2026-11-18T000800Z-6a12/run.lisp.evidence/2026-11-18T000800Z-6a12/1/1/captures/terminal-unicode-core-width-disable--demo.png"><img src="../xterm-420/pairs/2026-11-18T000800Z-6a12/run.lisp.evidence/2026-11-18T000800Z-6a12/1/1/captures/terminal-unicode-core-width-disable--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T000800Z-6a12](../xterm-420/pairs/2026-11-18T000800Z-6a12/run.lisp) |
| [The cluster switch reports on after enabling](../../library/terminal-unicode-core/width/enable/README.md) · scored <sub>draft</sub> | fail ×2 | expected `(:MODE (:DEC 2027) :SET)`; `(:MODE (:DEC 2027) :NOT-RECOGNISED 0)` |  | [2026-11-18T000827Z-c755](../xterm-420/pairs/2026-11-18T000827Z-c755/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected `(:MODE (:DEC 2027) :SET)`; `(:MODE (:DEC 2027) :NOT-RECOGNISED 0)` | <a href="../xterm-420/pairs/2026-11-18T000953Z-b839/run.lisp.evidence/2026-11-18T000953Z-b839/1/1/captures/terminal-unicode-core-width-enable--demo.png"><img src="../xterm-420/pairs/2026-11-18T000953Z-b839/run.lisp.evidence/2026-11-18T000953Z-b839/1/1/captures/terminal-unicode-core-width-enable--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T000953Z-b839](../xterm-420/pairs/2026-11-18T000953Z-b839/run.lisp) |
| [Moving back replaces a cluster instead of extending it](../../library/terminal-unicode-core/width/overwrite/README.md) · scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T001020Z-d35e](../xterm-420/pairs/2026-11-18T001020Z-d35e/run.lisp) |
| demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T001046Z-3a54](../xterm-420/pairs/2026-11-18T001046Z-3a54/run.lisp) |
| [Text presentation does not narrow a wide watch](../../library/terminal-unicode-core/width/vs15/README.md) · scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T001112Z-f604](../xterm-420/pairs/2026-11-18T001112Z-f604/run.lisp) |
| demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T001138Z-4e12](../xterm-420/pairs/2026-11-18T001138Z-4e12/run.lisp) |
| [Emoji presentation expands a heart to two cells](../../library/terminal-unicode-core/width/vs16/README.md) · scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T001204Z-3af4](../xterm-420/pairs/2026-11-18T001204Z-3af4/run.lisp) |
| demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T001258Z-1c2c](../xterm-420/pairs/2026-11-18T001258Z-1c2c/run.lisp) |
| [A joined emoji stays two cells wide](../../library/terminal-unicode-core/width/zwj/README.md) · scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T001323Z-e4dd](../xterm-420/pairs/2026-11-18T001323Z-e4dd/run.lisp) |
| demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T001350Z-b7ac](../xterm-420/pairs/2026-11-18T001350Z-b7ac/run.lisp) |
