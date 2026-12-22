# tmux-in-xterm--dec-vt320

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Putting back a saved list of tab stops](../../library/dec-vt320/reports/decrsps-restores-tab-stops/README.md) · reported <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | fail ×2 | expected the terminal to report the cursor at row 3, column 5; it reported row 3, column 80 |  | [2026-12-22T150139Z-0c3b](../tmux-in-xterm/pairs/2026-12-22T150139Z-0c3b.tar.zst) |
| [Jumping the cursor to a row and column](../../library/ecma-48/cursor/cup/README.md) · positions <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T150139Z-0c3b](../tmux-in-xterm/pairs/2026-12-22T150139Z-0c3b.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/ec/ec09d10d0b4dd28b27773408698d38e6578c24b2037ad9ee832bfb3ff7d95dce.png" alt="Captured terminal output" width="240"> | [2026-12-22T150139Z-0c3b](../tmux-in-xterm/pairs/2026-12-22T150139Z-0c3b.tar.zst) |
| [Asking the terminal where the cursor is](../../library/ecma-48/reports/cpr-reply/README.md) · answered <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T150139Z-0c3b](../tmux-in-xterm/pairs/2026-12-22T150139Z-0c3b.tar.zst) |
| home-is-one-one <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T150139Z-0c3b](../tmux-in-xterm/pairs/2026-12-22T150139Z-0c3b.tar.zst) |
| reports-position <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T150139Z-0c3b](../tmux-in-xterm/pairs/2026-12-22T150139Z-0c3b.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/06/06f8c97ea17a2112e4b520536dce84b3310c7ea7877e9fab6822c1b2460c32b3.png" alt="Captured terminal output" width="240"> | [2026-12-22T150139Z-0c3b](../tmux-in-xterm/pairs/2026-12-22T150139Z-0c3b.tar.zst) |
| [Setting a tab stop](../../library/ecma-48/tabs/hts-sets-tab-stop/README.md) · tab-reaches-stops <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T150139Z-0c3b](../tmux-in-xterm/pairs/2026-12-22T150139Z-0c3b.tar.zst) |
| from-between-stops <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T150139Z-0c3b](../tmux-in-xterm/pairs/2026-12-22T150139Z-0c3b.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/ea/ea38b44adf96fea39eb3feb9db26dceea4f78367f40e1c91bd6ee9a6e388564f.png" alt="Captured terminal output" width="240"> | [2026-12-22T150139Z-0c3b](../tmux-in-xterm/pairs/2026-12-22T150139Z-0c3b.tar.zst) |
| [Removing all tab stops](../../library/ecma-48/tabs/tbc-three-clears-all-stops/README.md) · only-new-stop-remains <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T150139Z-0c3b](../tmux-in-xterm/pairs/2026-12-22T150139Z-0c3b.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/54/54d84f56e3475dcb19c99ab083355acab714cd10c36f7374248ad9a865e92872.png" alt="Captured terminal output" width="240"> | [2026-12-22T150139Z-0c3b](../tmux-in-xterm/pairs/2026-12-22T150139Z-0c3b.tar.zst) |
