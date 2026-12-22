# foot--dec-vt320

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Putting back a saved list of tab stops](../../library/dec-vt320/reports/decrsps-restores-tab-stops/README.md) · reported <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | fail ×2 | expected the terminal to report the cursor at row 3, column 5; it reported row 3, column 80 |  | [2026-12-22T145047Z-333a](../foot/pairs/2026-12-22T145047Z-333a.tar.zst) |
| [Jumping the cursor to a row and column](../../library/ecma-48/cursor/cup/README.md) · positions <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T145047Z-333a](../foot/pairs/2026-12-22T145047Z-333a.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/f0/f04154634198331e4bf63b0c2e89a5f4fafc7467401ff9288531dda0a80e8544.png" alt="Captured terminal output" width="240"> | [2026-12-22T145047Z-333a](../foot/pairs/2026-12-22T145047Z-333a.tar.zst) |
| [Asking the terminal where the cursor is](../../library/ecma-48/reports/cpr-reply/README.md) · answered <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T145047Z-333a](../foot/pairs/2026-12-22T145047Z-333a.tar.zst) |
| home-is-one-one <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T145047Z-333a](../foot/pairs/2026-12-22T145047Z-333a.tar.zst) |
| reports-position <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T145047Z-333a](../foot/pairs/2026-12-22T145047Z-333a.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/91/91ee0b4974dbd29be9b98fbd303352d73d5669d96c247301deb957ae35df3592.png" alt="Captured terminal output" width="240"> | [2026-12-22T145047Z-333a](../foot/pairs/2026-12-22T145047Z-333a.tar.zst) |
| [Setting a tab stop](../../library/ecma-48/tabs/hts-sets-tab-stop/README.md) · tab-reaches-stops <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T145047Z-333a](../foot/pairs/2026-12-22T145047Z-333a.tar.zst) |
| from-between-stops <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T145047Z-333a](../foot/pairs/2026-12-22T145047Z-333a.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/f9/f9b2ae188f3f1408d52ae97d64b8cd96ef447570e62f94eaa3801f6953072264.png" alt="Captured terminal output" width="240"> | [2026-12-22T145047Z-333a](../foot/pairs/2026-12-22T145047Z-333a.tar.zst) |
| [Removing all tab stops](../../library/ecma-48/tabs/tbc-three-clears-all-stops/README.md) · only-new-stop-remains <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T145047Z-333a](../foot/pairs/2026-12-22T145047Z-333a.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/8d/8df4f3df7094885b689dbea7c375a3c553d88362f32dd3d3397767cb636fd1c1.png" alt="Captured terminal output" width="240"> | [2026-12-22T145047Z-333a](../foot/pairs/2026-12-22T145047Z-333a.tar.zst) |
