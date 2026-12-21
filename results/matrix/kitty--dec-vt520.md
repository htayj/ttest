# kitty--dec-vt520

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Cursor reports inside a scrolling region (origin mode)](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md) · demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../media/3a/3ac00e5e462d639c7a7474896c4863999d9d701eae831f89fb8efd94468ba050.png" alt="Captured terminal output" width="240"> | [2026-12-20T104614Z-998c](../kitty/pairs/2026-12-20T104614Z-998c.tar.zst) |
| [Resetting tab stops to every 8 columns in one step](../../library/dec-vt520/tabs/decst8c-sets-stops-every-eight-columns/README.md) · demo <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 |  | <img src="../media/0b/0b8641e38d12a83aeaf17d08ac2ecfd0918dce7dbd47a3fb89d2cd67c6b29bec.png" alt="Captured terminal output" width="240"> <sub>Screen measurements</sub> <img src="../media/c4/c4348bb7106f3c26810108f1762e2df12c6eb6d609fce054e663a54f021e8082.png" alt="cursor on a space" width="240"><img src="../media/64/6425d5431be2f61af73e953f780006237d8a71c3f09f5ee0ac118e522697cd6b.png" alt="cursor on A" width="240"><img src="../media/b0/b05a09bad97688e6dff7221c020c1bb23ada28945b6c5779385efed7f0e5347d.png" alt="cleared screen" width="240"><img src="../media/5a/5adae2f31c6044a75ee2d6133c7e39ad348a89d98f3421fa6c88265ae6a1a6a0.png" alt="before reading the screen" width="240"><img src="../media/5a/5adae2f31c6044a75ee2d6133c7e39ad348a89d98f3421fa6c88265ae6a1a6a0.png" alt="after reading the screen" width="240"> | [2026-12-21T062555Z-7c7f](../kitty/pairs/2026-12-21T062555Z-7c7f.tar.zst) |
| [Asking the terminal where the cursor is](../../library/ecma-48/reports/cpr-reply/README.md) · answered <sub>verified</sub> | pass ×2 |  |  | [2026-12-21T062555Z-7c7f](../kitty/pairs/2026-12-21T062555Z-7c7f.tar.zst) |
| home-is-one-one <sub>verified</sub> | pass ×2 |  |  | [2026-12-21T062555Z-7c7f](../kitty/pairs/2026-12-21T062555Z-7c7f.tar.zst) |
| reports-position <sub>verified</sub> | pass ×2 |  |  | [2026-12-21T062555Z-7c7f](../kitty/pairs/2026-12-21T062555Z-7c7f.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/97/97263c476846e689fe20ebbc309dcc62930511dabfe3be82a2f73773a8ada677.png" alt="Captured terminal output" width="240"> | [2026-12-21T062555Z-7c7f](../kitty/pairs/2026-12-21T062555Z-7c7f.tar.zst) |
