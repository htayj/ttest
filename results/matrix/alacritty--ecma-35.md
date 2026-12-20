# alacritty--ecma-35

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Using character slot G2 until switching back](../../library/ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md) · demo <sub>draft</sub> | fail ×2 | expected row 6 to read “──q”; row 6 read “qqq” | <img src="../media/25/25f5691f22921228943309a58697299e660c53bea32003cde43fd8b5ea6537cf.png" alt="Captured terminal output" width="240"> | [2026-12-20T011914Z-cc69](../alacritty/pairs/2026-12-20T011914Z-cc69.tar.zst) |
| [Using character slot G3 until switching back](../../library/ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md) · demo <sub>draft</sub> | fail ×2 | expected row 6 to read “──q”; row 6 read “qqq” | <img src="../media/0f/0f985ed21e871e0235bb271e761a26bdacdcfc22a1bc8c979175b4c7bd102f87.png" alt="Captured terminal output" width="240"> | [2026-12-20T011914Z-cc69](../alacritty/pairs/2026-12-20T011914Z-cc69.tar.zst) |
| [Using character slot G2 for just one character](../../library/ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md) · demo <sub>draft</sub> | fail ×2 | expected row 6 to read “─qq”; row 6 read “qqq” | <img src="../media/d3/d334888bb59cdd4aad756c376be609a0dc598b9755e490ceffc79f0c18e71cac.png" alt="Captured terminal output" width="240"> | [2026-12-20T011914Z-cc69](../alacritty/pairs/2026-12-20T011914Z-cc69.tar.zst) |
| [Using character slot G3 for just one character](../../library/ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md) · demo <sub>draft</sub> | fail ×2 | expected row 6 to read “─qq”; row 6 read “qqq” | <img src="../media/a3/a31e4b81237436096789fbf61f271f5163d30afdc11c09d347acc81b5323d16f.png" alt="Captured terminal output" width="240"> | [2026-12-20T011914Z-cc69](../alacritty/pairs/2026-12-20T011914Z-cc69.tar.zst) |
