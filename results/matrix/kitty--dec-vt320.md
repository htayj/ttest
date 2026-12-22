# kitty--dec-vt320

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Jumping past the edge of the screen stops at the edge](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md) · row-overflow <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-20T231528Z-88a8](../kitty/pairs/2026-12-20T231528Z-88a8.tar.zst) |
| both-overflow <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-20T231528Z-88a8](../kitty/pairs/2026-12-20T231528Z-88a8.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../media/74/745563af6d5aa7221decca6245836c37378ba96541305ecba6a46d53ae97c99e.png" alt="Captured terminal output" width="240"> | [2026-12-20T231528Z-88a8](../kitty/pairs/2026-12-20T231528Z-88a8.tar.zst) |
| [Cursor reports inside a scrolling region (origin mode)](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md) · demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../media/3a/3ac00e5e462d639c7a7474896c4863999d9d701eae831f89fb8efd94468ba050.png" alt="Captured terminal output" width="240"> | [2026-12-20T104451Z-0cf5](../kitty/pairs/2026-12-20T104451Z-0cf5.tar.zst) |
| [Setting a scrolling region sends the cursor home](../../library/dec-vt100/scroll/decstbm-homes-cursor/README.md) · origin-mode-reset <sub>verified</sub> | pass ×2 |  |  | [2026-12-20T231528Z-88a8](../kitty/pairs/2026-12-20T231528Z-88a8.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/4c/4c58a1ffecb608da86910306dbe3f7edd4f533dcda66ce06f4fba98d0fed5130.png" alt="Captured terminal output" width="240"> | [2026-12-20T231528Z-88a8](../kitty/pairs/2026-12-20T231528Z-88a8.tar.zst) |
| [Putting back a saved list of tab stops](../../library/dec-vt320/reports/decrsps-restores-tab-stops/README.md) · reported <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | fail ×2 | expected the terminal to report the cursor at row 3, column 5; it reported row 3, column 80 |  | [2026-12-22T145528Z-7151](../kitty/pairs/2026-12-22T145528Z-7151.tar.zst) |
| [Jumping the cursor to a row and column](../../library/ecma-48/cursor/cup/README.md) · positions <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T145528Z-7151](../kitty/pairs/2026-12-22T145528Z-7151.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/0b/0b11bb38481afe7164331f5be003e333d182d9c19913e5334c56b8ba023532f6.png" alt="Captured terminal output" width="240"> | [2026-12-22T145528Z-7151](../kitty/pairs/2026-12-22T145528Z-7151.tar.zst) |
| [Asking the terminal where the cursor is](../../library/ecma-48/reports/cpr-reply/README.md) · answered <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T145528Z-7151](../kitty/pairs/2026-12-22T145528Z-7151.tar.zst) |
| home-is-one-one <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T145528Z-7151](../kitty/pairs/2026-12-22T145528Z-7151.tar.zst) |
| reports-position <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T145528Z-7151](../kitty/pairs/2026-12-22T145528Z-7151.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/97/97263c476846e689fe20ebbc309dcc62930511dabfe3be82a2f73773a8ada677.png" alt="Captured terminal output" width="240"> | [2026-12-22T145528Z-7151](../kitty/pairs/2026-12-22T145528Z-7151.tar.zst) |
| [Setting a tab stop](../../library/ecma-48/tabs/hts-sets-tab-stop/README.md) · tab-reaches-stops <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T145528Z-7151](../kitty/pairs/2026-12-22T145528Z-7151.tar.zst) |
| from-between-stops <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T145528Z-7151](../kitty/pairs/2026-12-22T145528Z-7151.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/63/634db3a38814cbf4cfb9971823597ac92b2f5a39fb90f1e784bfdaf16bbee6d1.png" alt="Captured terminal output" width="240"> | [2026-12-22T145528Z-7151](../kitty/pairs/2026-12-22T145528Z-7151.tar.zst) |
| [Removing all tab stops](../../library/ecma-48/tabs/tbc-three-clears-all-stops/README.md) · only-new-stop-remains <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T145528Z-7151](../kitty/pairs/2026-12-22T145528Z-7151.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/68/688cf4fa3d2f8cc8c67be213524d306a07a06b92dace9fc96448dd2e1d569ef6.png" alt="Captured terminal output" width="240"> | [2026-12-22T145528Z-7151](../kitty/pairs/2026-12-22T145528Z-7151.tar.zst) |
