# foot--terminal-unicode-core

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Each generation link opens the original text scorecard for that selection.

## Cell width: bounded sample agreement

Unicode 18.0.0; terminal Unicode version unknown. Of 330 candidates (budget 512), 286 are eligible for cell measurement and 44 are oracle-only. This selection contains 4 distinct samples. Categories overlap; these are numerical cursor advances, not a score for all Unicode.

| Standard | Category | Agree / observed | Observed / selected |
|---|---|---|---|
| terminal-unicode-core | emoji-zwj | 1 / 1 | 1 / 1 |
| terminal-unicode-core | multiple-marks | 1 / 1 | 1 / 1 |
| terminal-unicode-core | variation | 1 / 2 | 2 / 2 |

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Adding accents does not advance the cursor](../../library/terminal-unicode-core/width/clusters/README.md) · scored | pass ×2 | Observed advance: 1 cells; mode 2027: 1 |  | [2026-11-16T200355Z-68cb](../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 1 | <a href="../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.evidence/2026-11-16T200355Z-68cb/1/2/captures/terminal-unicode-core-width-clusters--demo.png"><img src="../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.evidence/2026-11-16T200355Z-68cb/1/2/captures/terminal-unicode-core-width-clusters--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T200355Z-68cb](../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.card.txt) |
| [The cluster switch reports off after disabling](../../library/terminal-unicode-core/width/disable/README.md) · scored | pass ×2 |  |  | [2026-11-16T200355Z-68cb](../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 |  | <a href="../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.evidence/2026-11-16T200355Z-68cb/1/4/captures/terminal-unicode-core-width-disable--demo.png"><img src="../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.evidence/2026-11-16T200355Z-68cb/1/4/captures/terminal-unicode-core-width-disable--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T200355Z-68cb](../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.card.txt) |
| [The cluster switch reports on after enabling](../../library/terminal-unicode-core/width/enable/README.md) · scored | pass ×2 |  |  | [2026-11-16T200355Z-68cb](../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 |  | <a href="../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.evidence/2026-11-16T200355Z-68cb/1/6/captures/terminal-unicode-core-width-enable--demo.png"><img src="../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.evidence/2026-11-16T200355Z-68cb/1/6/captures/terminal-unicode-core-width-enable--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T200355Z-68cb](../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.card.txt) |
| [Moving back replaces a cluster instead of extending it](../../library/terminal-unicode-core/width/overwrite/README.md) · scored | unobservable ×2 | no route: needs one of :grid |  | [2026-11-16T200355Z-68cb](../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.card.txt) |
| demo | unobservable · visual-unconfirmed ×2 | no route: needs one of :grid | <a href="../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.evidence/2026-11-16T200355Z-68cb/1/8/captures/terminal-unicode-core-width-overwrite--demo.png"><img src="../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.evidence/2026-11-16T200355Z-68cb/1/8/captures/terminal-unicode-core-width-overwrite--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T200355Z-68cb](../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.card.txt) |
| [Text presentation does not narrow a wide watch](../../library/terminal-unicode-core/width/vs15/README.md) · scored | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 1 |  | [2026-11-16T200355Z-68cb](../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 1 | <a href="../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.evidence/2026-11-16T200355Z-68cb/1/10/captures/terminal-unicode-core-width-vs15--demo.png"><img src="../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.evidence/2026-11-16T200355Z-68cb/1/10/captures/terminal-unicode-core-width-vs15--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T200355Z-68cb](../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.card.txt) |
| [Emoji presentation expands a heart to two cells](../../library/terminal-unicode-core/width/vs16/README.md) · scored | pass ×2 | Observed advance: 2 cells; mode 2027: 1 |  | [2026-11-16T200355Z-68cb](../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 1 | <a href="../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.evidence/2026-11-16T200355Z-68cb/1/12/captures/terminal-unicode-core-width-vs16--demo.png"><img src="../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.evidence/2026-11-16T200355Z-68cb/1/12/captures/terminal-unicode-core-width-vs16--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T200355Z-68cb](../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.card.txt) |
| [A joined emoji stays two cells wide](../../library/terminal-unicode-core/width/zwj/README.md) · scored | pass ×2 | Observed advance: 2 cells; mode 2027: 1 |  | [2026-11-16T200355Z-68cb](../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 1 | <a href="../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.evidence/2026-11-16T200355Z-68cb/1/14/captures/terminal-unicode-core-width-zwj--demo.png"><img src="../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.evidence/2026-11-16T200355Z-68cb/1/14/captures/terminal-unicode-core-width-zwj--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T200355Z-68cb](../foot/pairs/2026-11-16T200355Z-68cb/run.lisp.card.txt) |
