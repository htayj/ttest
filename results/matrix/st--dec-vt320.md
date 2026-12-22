# st--dec-vt320

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Putting back a saved list of tab stops](../../library/dec-vt320/reports/decrsps-restores-tab-stops/README.md) · reported <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | fail ×2 | expected the terminal to report the cursor at row 3, column 5; it reported row 3, column 80 |  | [2026-12-22T145939Z-f75c](../st/pairs/2026-12-22T145939Z-f75c.tar.zst) |
| [Jumping the cursor to a row and column](../../library/ecma-48/cursor/cup/README.md) · positions <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T145939Z-f75c](../st/pairs/2026-12-22T145939Z-f75c.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/f9/f97a7f5e1a1359ad2f75849d820348c402e35ed8f3c5dbc896cb10a11cda784e.png" alt="Captured terminal output" width="240"> | [2026-12-22T145939Z-f75c](../st/pairs/2026-12-22T145939Z-f75c.tar.zst) |
| [Asking the terminal where the cursor is](../../library/ecma-48/reports/cpr-reply/README.md) · answered <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T145939Z-f75c](../st/pairs/2026-12-22T145939Z-f75c.tar.zst) |
| home-is-one-one <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T145939Z-f75c](../st/pairs/2026-12-22T145939Z-f75c.tar.zst) |
| reports-position <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T145939Z-f75c](../st/pairs/2026-12-22T145939Z-f75c.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/f9/f9ee1da2b401f0a7d4ebaee0988b09b21888cd793e70b5281fef072a3a9395ed.png" alt="Captured terminal output" width="240"> | [2026-12-22T145939Z-f75c](../st/pairs/2026-12-22T145939Z-f75c.tar.zst) |
| [Setting a tab stop](../../library/ecma-48/tabs/hts-sets-tab-stop/README.md) · tab-reaches-stops <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T145939Z-f75c](../st/pairs/2026-12-22T145939Z-f75c.tar.zst) |
| from-between-stops <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T145939Z-f75c](../st/pairs/2026-12-22T145939Z-f75c.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/6b/6b9e369b3dd63b117bf2080e563c4282923aab872e59d82c7270148530ae719d.png" alt="Captured terminal output" width="240"> | [2026-12-22T145939Z-f75c](../st/pairs/2026-12-22T145939Z-f75c.tar.zst) |
| [Removing all tab stops](../../library/ecma-48/tabs/tbc-three-clears-all-stops/README.md) · only-new-stop-remains <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T145939Z-f75c](../st/pairs/2026-12-22T145939Z-f75c.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/39/39ed2ecebfab063200cfef3cad735a9fa778656afaeacecf8c0cd406bb701ad1.png" alt="Captured terminal output" width="240"> | [2026-12-22T145939Z-f75c](../st/pairs/2026-12-22T145939Z-f75c.tar.zst) |
