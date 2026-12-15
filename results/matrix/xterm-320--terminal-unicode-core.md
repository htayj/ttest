# xterm-320--terminal-unicode-core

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
| [Adding accents does not advance the cursor](../../library/terminal-unicode-core/width/clusters/README.md) · demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-17T212837Z-a10e](../xterm-320/pairs/2026-11-17T212837Z-a10e.tar.zst) |
| scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-17T212813Z-5d20](../xterm-320/pairs/2026-11-17T212813Z-5d20.tar.zst) |
| [The cluster switch reports off after disabling](../../library/terminal-unicode-core/width/disable/README.md) · demo <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said it does not recognise that mode | <img src="../media/7e/7e75db85ff2ecbee22e38ffd7d8b4a76e2d103dcba59756b648b47d8aaba5ac0.png" alt="Captured terminal output" width="240"> | [2026-11-17T212926Z-5021](../xterm-320/pairs/2026-11-17T212926Z-5021.tar.zst) |
| scored <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said it does not recognise that mode |  | [2026-11-17T212901Z-65a5](../xterm-320/pairs/2026-11-17T212901Z-65a5.tar.zst) |
| [The cluster switch reports on after enabling](../../library/terminal-unicode-core/width/enable/README.md) · demo <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said it does not recognise that mode | <img src="../media/b3/b305ae5d1ace6bbb5e2cfa46fc3eb9007679b45ad961ed9f7831eafde58f9d80.png" alt="Captured terminal output" width="240"> | [2026-11-17T213017Z-2772](../xterm-320/pairs/2026-11-17T213017Z-2772.tar.zst) |
| scored <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said it does not recognise that mode |  | [2026-11-17T212952Z-240b](../xterm-320/pairs/2026-11-17T212952Z-240b.tar.zst) |
| [Moving back replaces a cluster instead of extending it](../../library/terminal-unicode-core/width/overwrite/README.md) · demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-17T213107Z-0645](../xterm-320/pairs/2026-11-17T213107Z-0645.tar.zst) |
| scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-17T213043Z-d804](../xterm-320/pairs/2026-11-17T213043Z-d804.tar.zst) |
| [Text presentation does not narrow a wide watch](../../library/terminal-unicode-core/width/vs15/README.md) · demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-17T213153Z-b3f9](../xterm-320/pairs/2026-11-17T213153Z-b3f9.tar.zst) |
| scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-17T213130Z-8ee0](../xterm-320/pairs/2026-11-17T213130Z-8ee0.tar.zst) |
| [Emoji presentation expands a heart to two cells](../../library/terminal-unicode-core/width/vs16/README.md) · demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-17T213239Z-b174](../xterm-320/pairs/2026-11-17T213239Z-b174.tar.zst) |
| scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-17T213216Z-97e1](../xterm-320/pairs/2026-11-17T213216Z-97e1.tar.zst) |
| [A joined emoji stays two cells wide](../../library/terminal-unicode-core/width/zwj/README.md) · demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-17T213326Z-8e45](../xterm-320/pairs/2026-11-17T213326Z-8e45.tar.zst) |
| scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-17T213303Z-d505](../xterm-320/pairs/2026-11-17T213303Z-d505.tar.zst) |
