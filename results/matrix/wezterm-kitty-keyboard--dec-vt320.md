# wezterm-kitty-keyboard--dec-vt320

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Jumping past the edge of the screen stops at the edge](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md) · row-overflow <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-20T235035Z-54b3](../wezterm-kitty-keyboard/pairs/2026-12-20T235035Z-54b3.tar.zst) |
| col-overflow <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-20T235035Z-54b3](../wezterm-kitty-keyboard/pairs/2026-12-20T235035Z-54b3.tar.zst) |
| both-overflow <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-20T235035Z-54b3](../wezterm-kitty-keyboard/pairs/2026-12-20T235035Z-54b3.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | fail ×2 | expected the cell at row 1, column 80 to hold “R”; the cell at row 1, column 80 held an empty cell; expected the cell at row 24, column 80 to hold “C”; the cell at row 24, column 80 held an empty cell | <img src="../media/54/548d8865c47fce46dd5ce4a6e55c98ae1717838fe418f6d443caa1cd2851fcc3.png" alt="Captured terminal output" width="240"> | [2026-12-20T235035Z-54b3](../wezterm-kitty-keyboard/pairs/2026-12-20T235035Z-54b3.tar.zst) |
| [Cursor jumps inside a scrolling region (origin mode)](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md) · clamped-to-region <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-20T105636Z-4f59](../wezterm-kitty-keyboard/pairs/2026-12-20T105636Z-4f59.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../media/fd/fd057533eb0a3479d5c05a3a06a206603d64d4f9049a3729276e08ac749f7533.png" alt="Captured terminal output" width="240"> | [2026-12-20T105636Z-4f59](../wezterm-kitty-keyboard/pairs/2026-12-20T105636Z-4f59.tar.zst) |
| relative-line <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-20T105636Z-4f59](../wezterm-kitty-keyboard/pairs/2026-12-20T105636Z-4f59.tar.zst) |
| [Cursor reports inside a scrolling region (origin mode)](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md) · home-of-region <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-20T105636Z-4f59](../wezterm-kitty-keyboard/pairs/2026-12-20T105636Z-4f59.tar.zst) |
| after-relative-motion <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-20T105636Z-4f59](../wezterm-kitty-keyboard/pairs/2026-12-20T105636Z-4f59.tar.zst) |
| after-margin-clamp <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-20T105636Z-4f59](../wezterm-kitty-keyboard/pairs/2026-12-20T105636Z-4f59.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../media/92/927b8a659f7efaca9d2de279852a2b7ed58dfe68b6b58c0a7bd36c7057c294ee.png" alt="Captured terminal output" width="240"> | [2026-12-20T105636Z-4f59](../wezterm-kitty-keyboard/pairs/2026-12-20T105636Z-4f59.tar.zst) |
| [Setting a scrolling region sends the cursor home](../../library/dec-vt100/scroll/decstbm-homes-cursor/README.md) · origin-mode-reset <sub>verified</sub> | pass ×2 |  |  | [2026-12-20T235035Z-54b3](../wezterm-kitty-keyboard/pairs/2026-12-20T235035Z-54b3.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/bc/bcd7fbf3af867df4c6b38a3f39e69f9788f2f5d918f2285351678bcd9db3b0f9.png" alt="Captured terminal output" width="240"> | [2026-12-20T235035Z-54b3](../wezterm-kitty-keyboard/pairs/2026-12-20T235035Z-54b3.tar.zst) |
| [Writing in the last column waits before wrapping](../../library/dec-vt100/wrap/decawm-pending-wrap/README.md) · advance <sub>Awaiting re-verification (recorded: verified)</sub> | unobservable ×2 | assumes dec-vt100/cursor/cup-clamps-to-screen, which came out fail |  | [2026-12-20T235035Z-54b3](../wezterm-kitty-keyboard/pairs/2026-12-20T235035Z-54b3.tar.zst) |
| mid-screen <sub>Awaiting re-verification (recorded: verified)</sub> | unobservable ×2 | assumes dec-vt100/cursor/cup-clamps-to-screen, which came out fail |  | [2026-12-20T235035Z-54b3](../wezterm-kitty-keyboard/pairs/2026-12-20T235035Z-54b3.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | unobservable ×2 | assumes dec-vt100/cursor/cup-clamps-to-screen, which came out fail |  | [2026-12-20T235035Z-54b3](../wezterm-kitty-keyboard/pairs/2026-12-20T235035Z-54b3.tar.zst) |
| [Asking the terminal where the cursor is](../../library/ecma-48/reports/cpr-reply/README.md) · answered <sub>verified</sub> | pass ×2 |  |  | [2026-12-20T235035Z-54b3](../wezterm-kitty-keyboard/pairs/2026-12-20T235035Z-54b3.tar.zst) |
| home-is-one-one <sub>verified</sub> | pass ×2 |  |  | [2026-12-20T235035Z-54b3](../wezterm-kitty-keyboard/pairs/2026-12-20T235035Z-54b3.tar.zst) |
| reports-position <sub>verified</sub> | pass ×2 |  |  | [2026-12-20T235035Z-54b3](../wezterm-kitty-keyboard/pairs/2026-12-20T235035Z-54b3.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/db/db1355a6f81a80d44292211bb2a5f8671c6e99388bc3f083371d04f0a6d3b8a0.png" alt="Captured terminal output" width="240"> | [2026-12-20T235035Z-54b3](../wezterm-kitty-keyboard/pairs/2026-12-20T235035Z-54b3.tar.zst) |
