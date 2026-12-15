# foot--terminal-unicode-core

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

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
| [Adding accents does not advance the cursor](../../library/terminal-unicode-core/width/clusters/README.md) · scored <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 1 |  | [2026-11-16T200355Z-68cb](../foot/pairs/2026-11-16T200355Z-68cb.tar.zst) |
| demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 1 | <img src="../media/c0/c0497186e8b27cf211dd0367ac8d7c8a069670de1a2296f76f1b5c95d1bf4bc4.png" alt="Captured terminal output" width="240"> | [2026-11-16T200355Z-68cb](../foot/pairs/2026-11-16T200355Z-68cb.tar.zst) |
| [The cluster switch reports off after disabling](../../library/terminal-unicode-core/width/disable/README.md) · scored <sub>draft</sub> | pass ×2 |  |  | [2026-11-16T200355Z-68cb](../foot/pairs/2026-11-16T200355Z-68cb.tar.zst) |
| demo <sub>draft</sub> | pass ×2 |  | <img src="../media/af/af9df4c4d76a3580ad058fcd6a9b37affbb74f5cd2f8c5d76f4a210d0e7b515c.png" alt="Captured terminal output" width="240"> | [2026-11-16T200355Z-68cb](../foot/pairs/2026-11-16T200355Z-68cb.tar.zst) |
| [The cluster switch reports on after enabling](../../library/terminal-unicode-core/width/enable/README.md) · scored <sub>draft</sub> | pass ×2 |  |  | [2026-11-16T200355Z-68cb](../foot/pairs/2026-11-16T200355Z-68cb.tar.zst) |
| demo <sub>draft</sub> | pass ×2 |  | <img src="../media/b4/b449b393df7f62b69cc5eaf59e6877e870b76ccd82c211072eb5199e5119a11a.png" alt="Captured terminal output" width="240"> | [2026-11-16T200355Z-68cb](../foot/pairs/2026-11-16T200355Z-68cb.tar.zst) |
| [Moving back replaces a cluster instead of extending it](../../library/terminal-unicode-core/width/overwrite/README.md) · scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :grid |  | [2026-12-01T135746Z-f085](../foot/pairs/2026-12-01T135746Z-f085.tar.zst) |
| demo <sub>draft</sub> | unobservable ×2 | no route: needs one of :grid | <img src="../media/be/bef3d57191cdcfe8005130f293e2bf1480d2d132fd102c7691aca22030b5d346.png" alt="Captured terminal output" width="240"> | [2026-12-01T135746Z-f085](../foot/pairs/2026-12-01T135746Z-f085.tar.zst) |
| [Text presentation does not narrow a wide watch](../../library/terminal-unicode-core/width/vs15/README.md) · scored <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 1 |  | [2026-11-16T200355Z-68cb](../foot/pairs/2026-11-16T200355Z-68cb.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 1 | <img src="../media/ec/ec97ff8de8fde30086a3ef981ea62e83fc327a19deab67e1a52cb27d121d831e.png" alt="Captured terminal output" width="240"> | [2026-11-16T200355Z-68cb](../foot/pairs/2026-11-16T200355Z-68cb.tar.zst) |
| [Emoji presentation expands a heart to two cells](../../library/terminal-unicode-core/width/vs16/README.md) · scored <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 1 |  | [2026-11-16T200355Z-68cb](../foot/pairs/2026-11-16T200355Z-68cb.tar.zst) |
| demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 1 | <img src="../media/8e/8e05c59e57ce92be0b070038ce4d74c5df7aca8ee2bf43c7c4f11c7ad521b60c.png" alt="Captured terminal output" width="240"> | [2026-11-16T200355Z-68cb](../foot/pairs/2026-11-16T200355Z-68cb.tar.zst) |
| [A joined emoji stays two cells wide](../../library/terminal-unicode-core/width/zwj/README.md) · scored <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 1 |  | [2026-11-16T200355Z-68cb](../foot/pairs/2026-11-16T200355Z-68cb.tar.zst) |
| demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 1 | <img src="../media/b1/b14d2695c6742967827ae6cc29d9dbca1d8253d03a76e5d25a19917ea435fed0.png" alt="Captured terminal output" width="240"> | [2026-11-16T200355Z-68cb](../foot/pairs/2026-11-16T200355Z-68cb.tar.zst) |
