# ghostty--terminal-unicode-core

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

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
| [Adding accents does not advance the cursor](../../library/terminal-unicode-core/width/clusters/README.md) · scored <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 1 |  | [2026-11-17T115943Z-80cc](../ghostty/pairs/2026-11-17T115943Z-80cc/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 1 | <img src="../ghostty/pairs/2026-11-17T115943Z-80cc/run.lisp.evidence/2026-11-17T115943Z-80cc/1/2/captures/terminal-unicode-core-width-clusters--demo.png" alt="Captured terminal output" width="240"> | [2026-11-17T115943Z-80cc](../ghostty/pairs/2026-11-17T115943Z-80cc/run.lisp) |
| scored <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 1 |  | [2026-11-20T191011Z-358f](../ghostty/pairs/2026-11-20T191011Z-358f/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 1 | <img src="../ghostty/pairs/2026-11-20T191011Z-358f/run.lisp.evidence/2026-11-20T191011Z-358f/1/2/captures/terminal-unicode-core-width-clusters--demo.png" alt="Captured terminal output" width="240"> | [2026-11-20T191011Z-358f](../ghostty/pairs/2026-11-20T191011Z-358f/run.lisp) |
| [The cluster switch reports off after disabling](../../library/terminal-unicode-core/width/disable/README.md) · scored <sub>draft</sub> | pass ×2 |  |  | [2026-11-17T115943Z-80cc](../ghostty/pairs/2026-11-17T115943Z-80cc/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 |  | <img src="../ghostty/pairs/2026-11-17T115943Z-80cc/run.lisp.evidence/2026-11-17T115943Z-80cc/1/4/captures/terminal-unicode-core-width-disable--demo.png" alt="Captured terminal output" width="240"> | [2026-11-17T115943Z-80cc](../ghostty/pairs/2026-11-17T115943Z-80cc/run.lisp) |
| scored <sub>draft</sub> | pass ×2 |  |  | [2026-11-20T191011Z-358f](../ghostty/pairs/2026-11-20T191011Z-358f/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 |  | <img src="../ghostty/pairs/2026-11-20T191011Z-358f/run.lisp.evidence/2026-11-20T191011Z-358f/1/4/captures/terminal-unicode-core-width-disable--demo.png" alt="Captured terminal output" width="240"> | [2026-11-20T191011Z-358f](../ghostty/pairs/2026-11-20T191011Z-358f/run.lisp) |
| [The cluster switch reports on after enabling](../../library/terminal-unicode-core/width/enable/README.md) · scored <sub>draft</sub> | pass ×2 |  |  | [2026-11-17T115943Z-80cc](../ghostty/pairs/2026-11-17T115943Z-80cc/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 |  | <img src="../ghostty/pairs/2026-11-17T115943Z-80cc/run.lisp.evidence/2026-11-17T115943Z-80cc/1/6/captures/terminal-unicode-core-width-enable--demo.png" alt="Captured terminal output" width="240"> | [2026-11-17T115943Z-80cc](../ghostty/pairs/2026-11-17T115943Z-80cc/run.lisp) |
| scored <sub>draft</sub> | pass ×2 |  |  | [2026-11-20T191011Z-358f](../ghostty/pairs/2026-11-20T191011Z-358f/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 |  | <img src="../ghostty/pairs/2026-11-20T191011Z-358f/run.lisp.evidence/2026-11-20T191011Z-358f/1/6/captures/terminal-unicode-core-width-enable--demo.png" alt="Captured terminal output" width="240"> | [2026-11-20T191011Z-358f](../ghostty/pairs/2026-11-20T191011Z-358f/run.lisp) |
| [Moving back replaces a cluster instead of extending it](../../library/terminal-unicode-core/width/overwrite/README.md) · scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :grid |  | [2026-11-17T115943Z-80cc](../ghostty/pairs/2026-11-17T115943Z-80cc/run.lisp) |
| demo <sub>draft</sub> | unobservable · visual-unconfirmed ×2 | no route: needs one of :grid | <img src="../ghostty/pairs/2026-11-17T115943Z-80cc/run.lisp.evidence/2026-11-17T115943Z-80cc/1/8/captures/terminal-unicode-core-width-overwrite--demo.png" alt="Captured terminal output" width="240"> | [2026-11-17T115943Z-80cc](../ghostty/pairs/2026-11-17T115943Z-80cc/run.lisp) |
| scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :grid |  | [2026-11-20T191011Z-358f](../ghostty/pairs/2026-11-20T191011Z-358f/run.lisp) |
| demo <sub>draft</sub> | unobservable · visual-unconfirmed ×2 | no route: needs one of :grid | <img src="../ghostty/pairs/2026-11-20T191011Z-358f/run.lisp.evidence/2026-11-20T191011Z-358f/1/8/captures/terminal-unicode-core-width-overwrite--demo.png" alt="Captured terminal output" width="240"> | [2026-11-20T191011Z-358f](../ghostty/pairs/2026-11-20T191011Z-358f/run.lisp) |
| [Text presentation does not narrow a wide watch](../../library/terminal-unicode-core/width/vs15/README.md) · demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 1 | <img src="../ghostty/pairs/2026-11-16T201444Z-eb87/run.lisp.evidence/2026-11-16T201444Z-eb87/1/1/captures/terminal-unicode-core-width-vs15--demo.png" alt="Captured terminal output" width="240"> | [2026-11-16T201444Z-eb87](../ghostty/pairs/2026-11-16T201444Z-eb87/run.lisp) |
| scored <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 1 |  | [2026-11-17T115943Z-80cc](../ghostty/pairs/2026-11-17T115943Z-80cc/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 1 | <img src="../ghostty/pairs/2026-11-17T115943Z-80cc/run.lisp.evidence/2026-11-17T115943Z-80cc/1/10/captures/terminal-unicode-core-width-vs15--demo.png" alt="Captured terminal output" width="240"> | [2026-11-17T115943Z-80cc](../ghostty/pairs/2026-11-17T115943Z-80cc/run.lisp) |
| scored <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 1 |  | [2026-11-20T191011Z-358f](../ghostty/pairs/2026-11-20T191011Z-358f/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 1 | <img src="../ghostty/pairs/2026-11-20T191011Z-358f/run.lisp.evidence/2026-11-20T191011Z-358f/1/10/captures/terminal-unicode-core-width-vs15--demo.png" alt="Captured terminal output" width="240"> | [2026-11-20T191011Z-358f](../ghostty/pairs/2026-11-20T191011Z-358f/run.lisp) |
| [Emoji presentation expands a heart to two cells](../../library/terminal-unicode-core/width/vs16/README.md) · scored <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 1 |  | [2026-11-17T115943Z-80cc](../ghostty/pairs/2026-11-17T115943Z-80cc/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 1 | <img src="../ghostty/pairs/2026-11-17T115943Z-80cc/run.lisp.evidence/2026-11-17T115943Z-80cc/1/12/captures/terminal-unicode-core-width-vs16--demo.png" alt="Captured terminal output" width="240"> | [2026-11-17T115943Z-80cc](../ghostty/pairs/2026-11-17T115943Z-80cc/run.lisp) |
| scored <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 1 |  | [2026-11-20T191011Z-358f](../ghostty/pairs/2026-11-20T191011Z-358f/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 1 | <img src="../ghostty/pairs/2026-11-20T191011Z-358f/run.lisp.evidence/2026-11-20T191011Z-358f/1/12/captures/terminal-unicode-core-width-vs16--demo.png" alt="Captured terminal output" width="240"> | [2026-11-20T191011Z-358f](../ghostty/pairs/2026-11-20T191011Z-358f/run.lisp) |
| [A joined emoji stays two cells wide](../../library/terminal-unicode-core/width/zwj/README.md) · scored <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 1 |  | [2026-11-17T115943Z-80cc](../ghostty/pairs/2026-11-17T115943Z-80cc/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 1 | <img src="../ghostty/pairs/2026-11-17T115943Z-80cc/run.lisp.evidence/2026-11-17T115943Z-80cc/1/14/captures/terminal-unicode-core-width-zwj--demo.png" alt="Captured terminal output" width="240"> | [2026-11-17T115943Z-80cc](../ghostty/pairs/2026-11-17T115943Z-80cc/run.lisp) |
| scored <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 1 |  | [2026-11-20T191011Z-358f](../ghostty/pairs/2026-11-20T191011Z-358f/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 1 | <img src="../ghostty/pairs/2026-11-20T191011Z-358f/run.lisp.evidence/2026-11-20T191011Z-358f/1/14/captures/terminal-unicode-core-width-zwj--demo.png" alt="Captured terminal output" width="240"> | [2026-11-20T191011Z-358f](../ghostty/pairs/2026-11-20T191011Z-358f/run.lisp) |
