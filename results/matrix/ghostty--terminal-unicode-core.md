# ghostty--terminal-unicode-core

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
| [Adding accents does not advance the cursor](../../library/terminal-unicode-core/width/clusters/README.md) · scored <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 1 |  | [2026-11-20T191011Z-358f](../ghostty/pairs/2026-11-20T191011Z-358f.tar.zst) |
| demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 1 | <img src="../media/67/676da7533ce78c97dea6b6c3215b2f614c9a57435ce1ca880ed748a9b958c662.png" alt="Captured terminal output" width="240"> | [2026-11-20T191011Z-358f](../ghostty/pairs/2026-11-20T191011Z-358f.tar.zst) |
| [The cluster switch reports off after disabling](../../library/terminal-unicode-core/width/disable/README.md) · scored <sub>draft</sub> | pass ×2 |  |  | [2026-11-20T191011Z-358f](../ghostty/pairs/2026-11-20T191011Z-358f.tar.zst) |
| demo <sub>draft</sub> | pass ×2 |  | <img src="../media/da/da0bca87f9403ec4f25fc031785c28a730f665fa7257a60c90ddf36cf1cb2c31.png" alt="Captured terminal output" width="240"> | [2026-11-20T191011Z-358f](../ghostty/pairs/2026-11-20T191011Z-358f.tar.zst) |
| [The cluster switch reports on after enabling](../../library/terminal-unicode-core/width/enable/README.md) · scored <sub>draft</sub> | pass ×2 |  |  | [2026-11-20T191011Z-358f](../ghostty/pairs/2026-11-20T191011Z-358f.tar.zst) |
| demo <sub>draft</sub> | pass ×2 |  | <img src="../media/ce/ce0f7588f6e83d746b2cd5194a472ef412cb9a6ff8a869b5fcc37a016f215a42.png" alt="Captured terminal output" width="240"> | [2026-11-20T191011Z-358f](../ghostty/pairs/2026-11-20T191011Z-358f.tar.zst) |
| [Moving back replaces a cluster instead of extending it](../../library/terminal-unicode-core/width/overwrite/README.md) · scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :grid |  | [2026-12-01T140551Z-1425](../ghostty/pairs/2026-12-01T140551Z-1425.tar.zst) |
| demo <sub>draft</sub> | unobservable ×2 | no route: needs one of :grid | <img src="../media/bc/bc50d23da0725e54a30eb3d9aebc3650d6f4f8348cdc44d1b0dcb67242ad7d62.png" alt="Captured terminal output" width="240"> | [2026-12-01T140551Z-1425](../ghostty/pairs/2026-12-01T140551Z-1425.tar.zst) |
| [Text presentation does not narrow a wide watch](../../library/terminal-unicode-core/width/vs15/README.md) · scored <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 1 |  | [2026-11-20T191011Z-358f](../ghostty/pairs/2026-11-20T191011Z-358f.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 1 | <img src="../media/09/09348d0de06ef69cf5c2a1e67612425a37c704ef8a75840fda2884ee9f26fd4e.png" alt="Captured terminal output" width="240"> | [2026-11-20T191011Z-358f](../ghostty/pairs/2026-11-20T191011Z-358f.tar.zst) |
| [Emoji presentation expands a heart to two cells](../../library/terminal-unicode-core/width/vs16/README.md) · scored <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 1 |  | [2026-11-20T191011Z-358f](../ghostty/pairs/2026-11-20T191011Z-358f.tar.zst) |
| demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 1 | <img src="../media/8b/8b29ec0e438047582aaa9d97a076fb73d938908e04d6c3a157403d8467314935.png" alt="Captured terminal output" width="240"> | [2026-11-20T191011Z-358f](../ghostty/pairs/2026-11-20T191011Z-358f.tar.zst) |
| [A joined emoji stays two cells wide](../../library/terminal-unicode-core/width/zwj/README.md) · scored <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 1 |  | [2026-11-20T191011Z-358f](../ghostty/pairs/2026-11-20T191011Z-358f.tar.zst) |
| demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 1 | <img src="../media/9f/9f9200077ba2279285bdc287cf16f54eaf906faf8e38bbcf26bba8b1c3946aae.png" alt="Captured terminal output" width="240"> | [2026-11-20T191011Z-358f](../ghostty/pairs/2026-11-20T191011Z-358f.tar.zst) |
