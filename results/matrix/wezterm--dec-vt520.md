# wezterm--dec-vt520

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Jumping past the edge of the screen stops at the edge](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md) · demo <sub>Awaiting re-verification (recorded: verified)</sub> | fail ×2 | expected the cell at row 1, column 80 to hold “R”; the cell at row 1, column 80 held an empty cell; expected the cell at row 24, column 80 to hold “C”; the cell at row 24, column 80 held an empty cell | <img src="../media/54/548d8865c47fce46dd5ce4a6e55c98ae1717838fe418f6d443caa1cd2851fcc3.png" alt="Captured terminal output" width="240"> | [2026-12-21T093228Z-c8f3](../wezterm/pairs/2026-12-21T093228Z-c8f3.tar.zst) |
| [Cursor jumps inside a scrolling region (origin mode)](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md) · clamped-to-region <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-20T105235Z-5edc](../wezterm/pairs/2026-12-20T105235Z-5edc.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../media/fd/fd057533eb0a3479d5c05a3a06a206603d64d4f9049a3729276e08ac749f7533.png" alt="Captured terminal output" width="240"> | [2026-12-20T105235Z-5edc](../wezterm/pairs/2026-12-20T105235Z-5edc.tar.zst) |
| relative-line <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-20T105235Z-5edc](../wezterm/pairs/2026-12-20T105235Z-5edc.tar.zst) |
| [Cursor reports inside a scrolling region (origin mode)](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md) · home-of-region <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-20T105235Z-5edc](../wezterm/pairs/2026-12-20T105235Z-5edc.tar.zst) |
| after-relative-motion <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-20T105235Z-5edc](../wezterm/pairs/2026-12-20T105235Z-5edc.tar.zst) |
| after-margin-clamp <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-20T105235Z-5edc](../wezterm/pairs/2026-12-20T105235Z-5edc.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../media/92/927b8a659f7efaca9d2de279852a2b7ed58dfe68b6b58c0a7bd36c7057c294ee.png" alt="Captured terminal output" width="240"> | [2026-12-20T105235Z-5edc](../wezterm/pairs/2026-12-20T105235Z-5edc.tar.zst) |
| [Asking the terminal where the cursor is](../../library/ecma-48/reports/cpr-reply/README.md) · answered <sub>verified</sub> | pass ×2 |  |  | [2026-12-21T093228Z-c8f3](../wezterm/pairs/2026-12-21T093228Z-c8f3.tar.zst) |
| home-is-one-one <sub>verified</sub> | pass ×2 |  |  | [2026-12-21T093228Z-c8f3](../wezterm/pairs/2026-12-21T093228Z-c8f3.tar.zst) |
| reports-position <sub>verified</sub> | pass ×2 |  |  | [2026-12-21T093228Z-c8f3](../wezterm/pairs/2026-12-21T093228Z-c8f3.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/db/db1355a6f81a80d44292211bb2a5f8671c6e99388bc3f083371d04f0a6d3b8a0.png" alt="Captured terminal output" width="240"> | [2026-12-21T093228Z-c8f3](../wezterm/pairs/2026-12-21T093228Z-c8f3.tar.zst) |
