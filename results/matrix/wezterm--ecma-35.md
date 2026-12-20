# wezterm--ecma-35

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Using character slot G2 until switching back](../../library/ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md) · demo <sub>draft</sub> | fail ×2 | expected row 6 to read “──q”; row 6 read “qqq” | <img src="../media/13/137554be01f58ff7e59184bf8eb6f719d08a9245627302515c341cb9cc6b04fd.png" alt="Captured terminal output" width="240"> | [2026-12-20T023444Z-80e6](../wezterm/pairs/2026-12-20T023444Z-80e6.tar.zst) |
| [Using character slot G3 until switching back](../../library/ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md) · demo <sub>draft</sub> | fail ×2 | expected row 6 to read “──q”; row 6 read “qqq” | <img src="../media/ff/ff754922a5e45d7bbb4a241c370dfee075a8db943e55fe530f105b0c2542a56d.png" alt="Captured terminal output" width="240"> | [2026-12-20T023444Z-80e6](../wezterm/pairs/2026-12-20T023444Z-80e6.tar.zst) |
| [Using character slot G2 for just one character](../../library/ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md) · demo <sub>draft</sub> | fail ×2 | expected row 6 to read “─qq”; row 6 read “qqq” | <img src="../media/44/442141fbaf1c6af9f4aee1820a49a93c0d02187a22935f800fa680f199ead3d6.png" alt="Captured terminal output" width="240"> | [2026-12-20T023444Z-80e6](../wezterm/pairs/2026-12-20T023444Z-80e6.tar.zst) |
| [Using character slot G3 for just one character](../../library/ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md) · demo <sub>draft</sub> | fail ×2 | expected row 6 to read “─qq”; row 6 read “qqq” | <img src="../media/d0/d07b969aa2deea24e4aee0e0c44c9b6daeb586cf24f2ea3feb453190e9bc4a4c.png" alt="Captured terminal output" width="240"> | [2026-12-20T023444Z-80e6](../wezterm/pairs/2026-12-20T023444Z-80e6.tar.zst) |
