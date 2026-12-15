# ghostty-vt--dec-vt52

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [The VT52 jump to a row and column](../../library/dec-vt52/cursor/esc-y-addresses-line-and-column/README.md) · middle <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | fail ×2 | expected the terminal to report the cursor at row 5, column 20; it reported row 1, column 3 |  | [2026-12-01T061116Z-e9e2](../ghostty-vt/pairs/2026-12-01T061116Z-e9e2.tar.zst) |
| home-with-spaces <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | fail ×2 | expected the terminal to report the cursor at row 1, column 1; it reported row 9, column 11 |  | [2026-12-01T061116Z-e9e2](../ghostty-vt/pairs/2026-12-01T061116Z-e9e2.tar.zst) |
| bottom-right <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | fail ×2 | expected the terminal to report the cursor at row 24, column 80; it reported row 1, column 3 |  | [2026-12-01T061116Z-e9e2](../ghostty-vt/pairs/2026-12-01T061116Z-e9e2.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | fail ×2 | expected the terminal to report the cursor at row 18, column 70; it reported row 19, column 79 | [Open capture](../media/07/0789e6e6ce9e12e549110c09247eafcb1f0a90351c8a608aa79d1973dce1c646.txt)<img src="../media/38/382270226bcb3524e8f7d44f35f0882dfd9263837fbd5695eb70d78f57c02e2b.svg" alt="Captured terminal output" width="240"> | [2026-12-01T061116Z-e9e2](../ghostty-vt/pairs/2026-12-01T061116Z-e9e2.tar.zst) |
