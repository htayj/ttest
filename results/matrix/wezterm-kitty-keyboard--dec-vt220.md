# wezterm-kitty-keyboard--dec-vt220

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Jumping past the edge of the screen stops at the edge](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md) · demo <sub>Awaiting re-verification (recorded: verified)</sub> | fail ×2 | expected the cell at row 1, column 80 to hold “R”; the cell at row 1, column 80 held an empty cell; expected the cell at row 24, column 80 to hold “C”; the cell at row 24, column 80 held an empty cell | <img src="../media/54/548d8865c47fce46dd5ce4a6e55c98ae1717838fe418f6d443caa1cd2851fcc3.png" alt="Captured terminal output" width="240"> | [2026-12-19T185648Z-9ef9](../wezterm-kitty-keyboard/pairs/2026-12-19T185648Z-9ef9.tar.zst) |
| [A soft reset brings back ordinary letters](../../library/dec-vt220/reset/decstr-resets-character-sets/README.md) · g0-designation <sub>draft</sub> | pass ×2 | Readback: screen grid |  | [2026-12-19T185156Z-c4bb](../wezterm-kitty-keyboard/pairs/2026-12-19T185156Z-c4bb.tar.zst) |
| locking-shift <sub>draft</sub> | fail ×2 | expected row 3 to read “qx”; row 3 read “─│” |  | [2026-12-19T185156Z-c4bb](../wezterm-kitty-keyboard/pairs/2026-12-19T185156Z-c4bb.tar.zst) |
| designation-and-shift <sub>draft</sub> | fail ×2 | expected row 9 to read “lqqk”; row 9 read “┌──┐” |  | [2026-12-19T185156Z-c4bb](../wezterm-kitty-keyboard/pairs/2026-12-19T185156Z-c4bb.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected row 5 to read “lqqk”; row 5 read “┌──┐” | <img src="../media/22/22fba5e6cde93bd88b7f93dc70d7555fadd7fe8f9799a68dbe0bb115a1ef2fe8.png" alt="Captured terminal output" width="240"> | [2026-12-19T185156Z-c4bb](../wezterm-kitty-keyboard/pairs/2026-12-19T185156Z-c4bb.tar.zst) |
| [Flipping between the two character sets](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md) · so-then-si <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-19T185156Z-c4bb](../wezterm-kitty-keyboard/pairs/2026-12-19T185156Z-c4bb.tar.zst) |
| shift-lasts <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-19T185156Z-c4bb](../wezterm-kitty-keyboard/pairs/2026-12-19T185156Z-c4bb.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 |  | <img src="../media/d0/d085a4ce98432b86eb28da2510915d737209b3298b89c45e4e0d66d59374b317.png" alt="Captured terminal output" width="240"> | [2026-12-19T185156Z-c4bb](../wezterm-kitty-keyboard/pairs/2026-12-19T185156Z-c4bb.tar.zst) |
| [Switching the main character set](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md) · designate-special-graphics <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-19T185156Z-c4bb](../wezterm-kitty-keyboard/pairs/2026-12-19T185156Z-c4bb.tar.zst) |
| designate-ascii-again <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-19T185156Z-c4bb](../wezterm-kitty-keyboard/pairs/2026-12-19T185156Z-c4bb.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | pass ×2 |  | <img src="../media/af/af36581b29e3b0430be907da68137abea3f69169a5f894f5ea76512ac245039c.png" alt="Captured terminal output" width="240"> | [2026-12-19T185156Z-c4bb](../wezterm-kitty-keyboard/pairs/2026-12-19T185156Z-c4bb.tar.zst) |
| [Asking the terminal where the cursor is](../../library/ecma-48/reports/cpr-reply/README.md) · answered <sub>verified</sub> | pass ×2 |  |  | [2026-12-19T185648Z-9ef9](../wezterm-kitty-keyboard/pairs/2026-12-19T185648Z-9ef9.tar.zst) |
| home-is-one-one <sub>verified</sub> | pass ×2 |  |  | [2026-12-19T185648Z-9ef9](../wezterm-kitty-keyboard/pairs/2026-12-19T185648Z-9ef9.tar.zst) |
| reports-position <sub>verified</sub> | pass ×2 |  |  | [2026-12-19T185648Z-9ef9](../wezterm-kitty-keyboard/pairs/2026-12-19T185648Z-9ef9.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/db/db1355a6f81a80d44292211bb2a5f8671c6e99388bc3f083371d04f0a6d3b8a0.png" alt="Captured terminal output" width="240"> | [2026-12-19T185648Z-9ef9](../wezterm-kitty-keyboard/pairs/2026-12-19T185648Z-9ef9.tar.zst) |
