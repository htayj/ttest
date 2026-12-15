# alacritty--terminal-unicode-core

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
| [Adding accents does not advance the cursor](../../library/terminal-unicode-core/width/clusters/README.md) · scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-16T204408Z-7423](../alacritty/pairs/2026-11-16T204408Z-7423.tar.zst) |
| demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-16T200711Z-7cc0](../alacritty/pairs/2026-11-16T200711Z-7cc0.tar.zst) |
| [The cluster switch reports off after disabling](../../library/terminal-unicode-core/width/disable/README.md) · demo <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said it does not recognise that mode | <img src="../media/7e/7e75db85ff2ecbee22e38ffd7d8b4a76e2d103dcba59756b648b47d8aaba5ac0.png" alt="Captured terminal output" width="240"> | [2026-11-16T204434Z-0166](../alacritty/pairs/2026-11-16T204434Z-0166.tar.zst) |
| scored <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said it does not recognise that mode |  | [2026-11-16T204346Z-a6c8](../alacritty/pairs/2026-11-16T204346Z-a6c8.tar.zst) |
| [The cluster switch reports on after enabling](../../library/terminal-unicode-core/width/enable/README.md) · scored <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said it does not recognise that mode |  | [2026-11-16T204434Z-ca6d](../alacritty/pairs/2026-11-16T204434Z-ca6d.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said it does not recognise that mode | <img src="../media/b3/b305ae5d1ace6bbb5e2cfa46fc3eb9007679b45ad961ed9f7831eafde58f9d80.png" alt="Captured terminal output" width="240"> | [2026-11-16T204433Z-aace](../alacritty/pairs/2026-11-16T204433Z-aace.tar.zst) |
| [Moving back replaces a cluster instead of extending it](../../library/terminal-unicode-core/width/overwrite/README.md) · demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-16T204501Z-7b9a](../alacritty/pairs/2026-11-16T204501Z-7b9a.tar.zst) |
| scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-16T204410Z-d66e](../alacritty/pairs/2026-11-16T204410Z-d66e.tar.zst) |
| [Text presentation does not narrow a wide watch](../../library/terminal-unicode-core/width/vs15/README.md) · demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-16T204500Z-37a6](../alacritty/pairs/2026-11-16T204500Z-37a6.tar.zst) |
| scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-16T204459Z-a62d](../alacritty/pairs/2026-11-16T204459Z-a62d.tar.zst) |
| [Emoji presentation expands a heart to two cells](../../library/terminal-unicode-core/width/vs16/README.md) · demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-16T204526Z-0e55](../alacritty/pairs/2026-11-16T204526Z-0e55.tar.zst) |
| scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-16T204435Z-b59a](../alacritty/pairs/2026-11-16T204435Z-b59a.tar.zst) |
| [A joined emoji stays two cells wide](../../library/terminal-unicode-core/width/zwj/README.md) · demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-16T204525Z-797a](../alacritty/pairs/2026-11-16T204525Z-797a.tar.zst) |
| scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-16T204524Z-1947](../alacritty/pairs/2026-11-16T204524Z-1947.tar.zst) |
