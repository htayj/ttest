# xterm-420--terminal-unicode-core

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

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
| [Adding accents does not advance the cursor](../../library/terminal-unicode-core/width/clusters/README.md) · demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T000708Z-37aa](../xterm-420/pairs/2026-11-18T000708Z-37aa.tar.zst) |
| scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T000542Z-17d5](../xterm-420/pairs/2026-11-18T000542Z-17d5.tar.zst) |
| [The cluster switch reports off after disabling](../../library/terminal-unicode-core/width/disable/README.md) · demo <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said it does not recognise that mode | <img src="../media/7e/7e75db85ff2ecbee22e38ffd7d8b4a76e2d103dcba59756b648b47d8aaba5ac0.png" alt="Captured terminal output" width="240"> | [2026-11-18T000800Z-6a12](../xterm-420/pairs/2026-11-18T000800Z-6a12.tar.zst) |
| scored <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said it does not recognise that mode |  | [2026-11-18T000734Z-c279](../xterm-420/pairs/2026-11-18T000734Z-c279.tar.zst) |
| [The cluster switch reports on after enabling](../../library/terminal-unicode-core/width/enable/README.md) · demo <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said it does not recognise that mode | <img src="../media/b3/b305ae5d1ace6bbb5e2cfa46fc3eb9007679b45ad961ed9f7831eafde58f9d80.png" alt="Captured terminal output" width="240"> | [2026-11-18T000953Z-b839](../xterm-420/pairs/2026-11-18T000953Z-b839.tar.zst) |
| scored <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said it does not recognise that mode |  | [2026-11-18T000827Z-c755](../xterm-420/pairs/2026-11-18T000827Z-c755.tar.zst) |
| [Moving back replaces a cluster instead of extending it](../../library/terminal-unicode-core/width/overwrite/README.md) · demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T001046Z-3a54](../xterm-420/pairs/2026-11-18T001046Z-3a54.tar.zst) |
| scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T001020Z-d35e](../xterm-420/pairs/2026-11-18T001020Z-d35e.tar.zst) |
| [Text presentation does not narrow a wide watch](../../library/terminal-unicode-core/width/vs15/README.md) · demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T001138Z-4e12](../xterm-420/pairs/2026-11-18T001138Z-4e12.tar.zst) |
| scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T001112Z-f604](../xterm-420/pairs/2026-11-18T001112Z-f604.tar.zst) |
| [Emoji presentation expands a heart to two cells](../../library/terminal-unicode-core/width/vs16/README.md) · demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T001258Z-1c2c](../xterm-420/pairs/2026-11-18T001258Z-1c2c.tar.zst) |
| scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T001204Z-3af4](../xterm-420/pairs/2026-11-18T001204Z-3af4.tar.zst) |
| [A joined emoji stays two cells wide](../../library/terminal-unicode-core/width/zwj/README.md) · demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T001350Z-b7ac](../xterm-420/pairs/2026-11-18T001350Z-b7ac.tar.zst) |
| scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T001323Z-e4dd](../xterm-420/pairs/2026-11-18T001323Z-e4dd.tar.zst) |
