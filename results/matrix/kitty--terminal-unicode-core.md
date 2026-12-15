# kitty--terminal-unicode-core

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cell width: bounded sample agreement

Unicode 18.0.0; terminal Unicode version unknown. Of 330 candidates (budget 512), 286 are eligible for cell measurement and 44 are oracle-only. This selection contains 4 distinct samples. Categories overlap; these are numerical cursor advances, not a score for all Unicode.

| Standard | Category | Agree / observed | Observed / selected |
|---|---|---|---|
| terminal-unicode-core | emoji-zwj | 0 / 0 | 0 / 1 |
| terminal-unicode-core | multiple-marks | 0 / 0 | 0 / 1 |
| terminal-unicode-core | variation | 0 / 0 | 0 / 2 |

## Declared diagnostic; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Adding accents does not advance the cursor](../../library/terminal-unicode-core/width/clusters/README.md) · scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b.tar.zst) |
| demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b.tar.zst) |
| [The cluster switch reports off after disabling](../../library/terminal-unicode-core/width/disable/README.md) · scored <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said it does not recognise that mode |  | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said it does not recognise that mode | <img src="../media/0a/0af1637bc98fb59d5572c98e9dc1a55185e9eec11c733a68844024db671601e3.png" alt="Captured terminal output" width="240"> | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b.tar.zst) |
| [The cluster switch reports on after enabling](../../library/terminal-unicode-core/width/enable/README.md) · scored <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said it does not recognise that mode |  | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said it does not recognise that mode | <img src="../media/22/2219be17f5271e4382de24baa67358f23d882ed7ae3097e8d8b644c86ec5d35f.png" alt="Captured terminal output" width="240"> | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b.tar.zst) |
| [Moving back replaces a cluster instead of extending it](../../library/terminal-unicode-core/width/overwrite/README.md) · scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b.tar.zst) |
| demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b.tar.zst) |
| [Text presentation does not narrow a wide watch](../../library/terminal-unicode-core/width/vs15/README.md) · scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b.tar.zst) |
| demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b.tar.zst) |
| [Emoji presentation expands a heart to two cells](../../library/terminal-unicode-core/width/vs16/README.md) · scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b.tar.zst) |
| demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b.tar.zst) |
| [A joined emoji stays two cells wide](../../library/terminal-unicode-core/width/zwj/README.md) · scored <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b.tar.zst) |
| demo <sub>draft</sub> | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-20T221214Z-3a7b](../kitty/pairs/2026-11-20T221214Z-3a7b.tar.zst) |
