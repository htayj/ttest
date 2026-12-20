# kitty--ecma-35

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Using character slot G2 until switching back](../../library/ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md) · demo <sub>draft</sub> | fail ×2 | expected row 6 to read “──q”; row 6 read “qqq” | <img src="../media/d7/d7ea7c83d35d124523c55170fb5264526d4cc94ec65121f6743ffe9c15f5a9a2.png" alt="Captured terminal output" width="240"> | [2026-12-20T021733Z-6a2f](../kitty/pairs/2026-12-20T021733Z-6a2f.tar.zst) |
| [Using character slot G3 until switching back](../../library/ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md) · demo <sub>draft</sub> | fail ×2 | expected row 6 to read “──q”; row 6 read “qqq” | <img src="../media/d2/d2f882f7ba18c9d71c23a635a1c9f181cbcb8f52d7aa1aa98f2a0a8c2e97632e.png" alt="Captured terminal output" width="240"> | [2026-12-20T021733Z-6a2f](../kitty/pairs/2026-12-20T021733Z-6a2f.tar.zst) |
| [Using character slot G2 for just one character](../../library/ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md) · demo <sub>draft</sub> | fail ×2 | expected row 6 to read “─qq”; row 6 read “qqq” | <img src="../media/6d/6d7cc11e42fed19a6cf44c77504b5e1bc44865e1d4d15a95e5efac660b2e4d2a.png" alt="Captured terminal output" width="240"> | [2026-12-20T021733Z-6a2f](../kitty/pairs/2026-12-20T021733Z-6a2f.tar.zst) |
| [Using character slot G3 for just one character](../../library/ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md) · demo <sub>draft</sub> | fail ×2 | expected row 6 to read “─qq”; row 6 read “qqq” | <img src="../media/e5/e5eebe8d9cefa416eb7af68fda78387fe1fdd00ffecfc26a867abb9b22c3f308.png" alt="Captured terminal output" width="240"> | [2026-12-20T021733Z-6a2f](../kitty/pairs/2026-12-20T021733Z-6a2f.tar.zst) |
