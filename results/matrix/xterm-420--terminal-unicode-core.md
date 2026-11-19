# xterm-420--terminal-unicode-core

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Each generation link opens the original text scorecard for that selection.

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
| [Adding accents does not advance the cursor](../../library/terminal-unicode-core/width/clusters/README.md) · scored | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T000542Z-17d5](../xterm-420/pairs/2026-11-18T000542Z-17d5/run.lisp.card.txt) |
| demo | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T000708Z-37aa](../xterm-420/pairs/2026-11-18T000708Z-37aa/run.lisp.card.txt) |
| [The cluster switch reports off after disabling](../../library/terminal-unicode-core/width/disable/README.md) · scored | fail ×2 | expected `(:MODE (:DEC 2027) :SET)`; `(:MODE (:DEC 2027) :NOT-RECOGNISED 0)` |  | [2026-11-18T000734Z-c279](../xterm-420/pairs/2026-11-18T000734Z-c279/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected `(:MODE (:DEC 2027) :SET)`; `(:MODE (:DEC 2027) :NOT-RECOGNISED 0)` | <a href="../xterm-420/pairs/2026-11-18T000800Z-6a12/run.lisp.evidence/2026-11-18T000800Z-6a12/1/1/captures/terminal-unicode-core-width-disable--demo.png"><img src="../xterm-420/pairs/2026-11-18T000800Z-6a12/run.lisp.evidence/2026-11-18T000800Z-6a12/1/1/captures/terminal-unicode-core-width-disable--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T000800Z-6a12](../xterm-420/pairs/2026-11-18T000800Z-6a12/run.lisp.card.txt) |
| [The cluster switch reports on after enabling](../../library/terminal-unicode-core/width/enable/README.md) · scored | fail ×2 | expected `(:MODE (:DEC 2027) :SET)`; `(:MODE (:DEC 2027) :NOT-RECOGNISED 0)` |  | [2026-11-18T000827Z-c755](../xterm-420/pairs/2026-11-18T000827Z-c755/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected `(:MODE (:DEC 2027) :SET)`; `(:MODE (:DEC 2027) :NOT-RECOGNISED 0)` | <a href="../xterm-420/pairs/2026-11-18T000953Z-b839/run.lisp.evidence/2026-11-18T000953Z-b839/1/1/captures/terminal-unicode-core-width-enable--demo.png"><img src="../xterm-420/pairs/2026-11-18T000953Z-b839/run.lisp.evidence/2026-11-18T000953Z-b839/1/1/captures/terminal-unicode-core-width-enable--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T000953Z-b839](../xterm-420/pairs/2026-11-18T000953Z-b839/run.lisp.card.txt) |
| [Moving back replaces a cluster instead of extending it](../../library/terminal-unicode-core/width/overwrite/README.md) · scored | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T001020Z-d35e](../xterm-420/pairs/2026-11-18T001020Z-d35e/run.lisp.card.txt) |
| demo | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T001046Z-3a54](../xterm-420/pairs/2026-11-18T001046Z-3a54/run.lisp.card.txt) |
| [Text presentation does not narrow a wide watch](../../library/terminal-unicode-core/width/vs15/README.md) · scored | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T001112Z-f604](../xterm-420/pairs/2026-11-18T001112Z-f604/run.lisp.card.txt) |
| demo | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T001138Z-4e12](../xterm-420/pairs/2026-11-18T001138Z-4e12/run.lisp.card.txt) |
| [Emoji presentation expands a heart to two cells](../../library/terminal-unicode-core/width/vs16/README.md) · scored | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T001204Z-3af4](../xterm-420/pairs/2026-11-18T001204Z-3af4/run.lisp.card.txt) |
| demo | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T001258Z-1c2c](../xterm-420/pairs/2026-11-18T001258Z-1c2c/run.lisp.card.txt) |
| [A joined emoji stays two cells wide](../../library/terminal-unicode-core/width/zwj/README.md) · scored | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T001323Z-e4dd](../xterm-420/pairs/2026-11-18T001323Z-e4dd/run.lisp.card.txt) |
| demo | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T001350Z-b7ac](../xterm-420/pairs/2026-11-18T001350Z-b7ac/run.lisp.card.txt) |
