# wezterm-kitty-keyboard--dec-vt520

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Cursor jumps inside a scrolling region (origin mode)](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md) · clamped-to-region <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-20T105921Z-c7cf](../wezterm-kitty-keyboard/pairs/2026-12-20T105921Z-c7cf.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../media/fd/fd057533eb0a3479d5c05a3a06a206603d64d4f9049a3729276e08ac749f7533.png" alt="Captured terminal output" width="240"> | [2026-12-20T105921Z-c7cf](../wezterm-kitty-keyboard/pairs/2026-12-20T105921Z-c7cf.tar.zst) |
| relative-line <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-20T105921Z-c7cf](../wezterm-kitty-keyboard/pairs/2026-12-20T105921Z-c7cf.tar.zst) |
| [Cursor reports inside a scrolling region (origin mode)](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md) · home-of-region <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-20T105921Z-c7cf](../wezterm-kitty-keyboard/pairs/2026-12-20T105921Z-c7cf.tar.zst) |
| after-relative-motion <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-20T105921Z-c7cf](../wezterm-kitty-keyboard/pairs/2026-12-20T105921Z-c7cf.tar.zst) |
| after-margin-clamp <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-20T105921Z-c7cf](../wezterm-kitty-keyboard/pairs/2026-12-20T105921Z-c7cf.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../media/92/927b8a659f7efaca9d2de279852a2b7ed58dfe68b6b58c0a7bd36c7057c294ee.png" alt="Captured terminal output" width="240"> | [2026-12-20T105921Z-c7cf](../wezterm-kitty-keyboard/pairs/2026-12-20T105921Z-c7cf.tar.zst) |
| [Asking the terminal where the cursor is](../../library/ecma-48/reports/cpr-reply/README.md) · answered <sub>verified</sub> | pass ×2 |  |  | [2026-12-20T105921Z-c7cf](../wezterm-kitty-keyboard/pairs/2026-12-20T105921Z-c7cf.tar.zst) |
| home-is-one-one <sub>verified</sub> | pass ×2 |  |  | [2026-12-20T105921Z-c7cf](../wezterm-kitty-keyboard/pairs/2026-12-20T105921Z-c7cf.tar.zst) |
| reports-position <sub>verified</sub> | pass ×2 |  |  | [2026-12-20T105921Z-c7cf](../wezterm-kitty-keyboard/pairs/2026-12-20T105921Z-c7cf.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/db/db1355a6f81a80d44292211bb2a5f8671c6e99388bc3f083371d04f0a6d3b8a0.png" alt="Captured terminal output" width="240"> | [2026-12-20T105921Z-c7cf](../wezterm-kitty-keyboard/pairs/2026-12-20T105921Z-c7cf.tar.zst) |
