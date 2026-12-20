# wezterm-kitty-keyboard--dec-vt102

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Jumping past the edge of the screen stops at the edge](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md) · row-overflow <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-19T190059Z-6590](../wezterm-kitty-keyboard/pairs/2026-12-19T190059Z-6590.tar.zst) |
| col-overflow <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-19T190059Z-6590](../wezterm-kitty-keyboard/pairs/2026-12-19T190059Z-6590.tar.zst) |
| both-overflow <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-19T190059Z-6590](../wezterm-kitty-keyboard/pairs/2026-12-19T190059Z-6590.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | fail ×2 | expected the cell at row 1, column 80 to hold “R”; the cell at row 1, column 80 held an empty cell; expected the cell at row 24, column 80 to hold “C”; the cell at row 24, column 80 held an empty cell | <img src="../media/54/548d8865c47fce46dd5ce4a6e55c98ae1717838fe418f6d443caa1cd2851fcc3.png" alt="Captured terminal output" width="240"> | [2026-12-19T190059Z-6590](../wezterm-kitty-keyboard/pairs/2026-12-19T190059Z-6590.tar.zst) |
| [Deleting more characters than the line has left](../../library/dec-vt102/edit/dch-clamps-at-line-end/README.md) · past-line-end <sub>Awaiting re-verification (recorded: verified)</sub> | unobservable ×2 | assumes dec-vt100/cursor/cup-clamps-to-screen, which came out fail |  | [2026-12-19T190059Z-6590](../wezterm-kitty-keyboard/pairs/2026-12-19T190059Z-6590.tar.zst) |
| near-right-edge <sub>Awaiting re-verification (recorded: verified)</sub> | unobservable ×2 | assumes dec-vt100/cursor/cup-clamps-to-screen, which came out fail |  | [2026-12-19T190059Z-6590](../wezterm-kitty-keyboard/pairs/2026-12-19T190059Z-6590.tar.zst) |
| [Insert mode drops what is pushed off the right edge](../../library/dec-vt102/edit/irm-drops-characters-past-right-edge/README.md) · at-right-edge <sub>Awaiting re-verification (recorded: verified)</sub> | unobservable ×2 | assumes dec-vt100/cursor/cup-clamps-to-screen, which came out fail |  | [2026-12-19T190059Z-6590](../wezterm-kitty-keyboard/pairs/2026-12-19T190059Z-6590.tar.zst) |
| full-line <sub>Awaiting re-verification (recorded: verified)</sub> | unobservable ×2 | assumes dec-vt100/cursor/cup-clamps-to-screen, which came out fail |  | [2026-12-19T190059Z-6590](../wezterm-kitty-keyboard/pairs/2026-12-19T190059Z-6590.tar.zst) |
| [Jumping the cursor to a row and column](../../library/ecma-48/cursor/cup/README.md) · positions <sub>verified</sub> | pass ×2 |  |  | [2026-12-19T190059Z-6590](../wezterm-kitty-keyboard/pairs/2026-12-19T190059Z-6590.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/eb/eb6a08924141de9e283342e021fccfe3c8ccdd289dadcbc580b3e668b2f9b766.png" alt="Captured terminal output" width="240"> | [2026-12-19T190059Z-6590](../wezterm-kitty-keyboard/pairs/2026-12-19T190059Z-6590.tar.zst) |
| [Asking the terminal where the cursor is](../../library/ecma-48/reports/cpr-reply/README.md) · answered <sub>verified</sub> | pass ×2 |  |  | [2026-12-19T190059Z-6590](../wezterm-kitty-keyboard/pairs/2026-12-19T190059Z-6590.tar.zst) |
| home-is-one-one <sub>verified</sub> | pass ×2 |  |  | [2026-12-19T190059Z-6590](../wezterm-kitty-keyboard/pairs/2026-12-19T190059Z-6590.tar.zst) |
| reports-position <sub>verified</sub> | pass ×2 |  |  | [2026-12-19T190059Z-6590](../wezterm-kitty-keyboard/pairs/2026-12-19T190059Z-6590.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/db/db1355a6f81a80d44292211bb2a5f8671c6e99388bc3f083371d04f0a6d3b8a0.png" alt="Captured terminal output" width="240"> | [2026-12-19T190059Z-6590](../wezterm-kitty-keyboard/pairs/2026-12-19T190059Z-6590.tar.zst) |
