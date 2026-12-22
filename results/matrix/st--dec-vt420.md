# st--dec-vt420

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Selective erase of the screen spares protected text](../../library/dec-vt220/erase/decsed-skips-protected-cells/README.md) · above <sub>Awaiting re-verification (recorded: verified)</sub> | fail ×2 | expected the cell at row 3, column 3 to hold “C”; the cell at row 3, column 3 held an empty cell; expected the cell at row 3, column 4 to hold “D”; the cell at row 3, column 4 held an empty cell |  | [2026-12-22T130851Z-f97a](../st/pairs/2026-12-22T130851Z-f97a.tar.zst) |
| all <sub>Awaiting re-verification (recorded: verified)</sub> | fail ×2 | expected the cell at row 3, column 5 to hold “E”; the cell at row 3, column 5 held an empty cell; expected the cell at row 3, column 6 to hold “F”; the cell at row 3, column 6 held an empty cell |  | [2026-12-22T130851Z-f97a](../st/pairs/2026-12-22T130851Z-f97a.tar.zst) |
| below <sub>Awaiting re-verification (recorded: verified)</sub> | fail ×2 | expected the cell at row 3, column 3 to hold “C”; the cell at row 3, column 3 held an empty cell; expected the cell at row 3, column 4 to hold “D”; the cell at row 3, column 4 held an empty cell |  | [2026-12-22T130851Z-f97a](../st/pairs/2026-12-22T130851Z-f97a.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | fail ×2 | expected the cell at row 1, column 1 to hold “S”; the cell at row 1, column 1 held an empty cell; expected the cell at row 6, column 1 to hold “N”; the cell at row 6, column 1 held an empty cell; expected the cell at row 6, column 5 to hold “:”; the cell at row 6, column 5 held an empty cell; expected the cell at row 7, column 1 to hold “C”; the cell at row 7, column 1 held an empty cell | <img src="../media/2c/2c321b52e1d5ffdd5571c846fa3a2fa8c160687f23420d5d4a543cf443ee16f6.png" alt="Captured terminal output" width="240"> | [2026-12-22T130851Z-f97a](../st/pairs/2026-12-22T130851Z-f97a.tar.zst) |
