# ghostty-vt--dec-vt52

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [The VT52 jump to a row and column](../../library/dec-vt52/cursor/esc-y-addresses-line-and-column/README.md) · middle <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | fail ×2 | expected the terminal to report the cursor at row 5, column 20; it reported row 1, column 3 |  | [2026-12-01T061116Z-e9e2](../ghostty-vt/pairs/2026-12-01T061116Z-e9e2/run.lisp) |
| home-with-spaces <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | fail ×2 | expected the terminal to report the cursor at row 1, column 1; it reported row 9, column 11 |  | [2026-12-01T061116Z-e9e2](../ghostty-vt/pairs/2026-12-01T061116Z-e9e2/run.lisp) |
| bottom-right <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | fail ×2 | expected the terminal to report the cursor at row 24, column 80; it reported row 1, column 3 |  | [2026-12-01T061116Z-e9e2](../ghostty-vt/pairs/2026-12-01T061116Z-e9e2/run.lisp) |
| demo <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | fail ×2 | expected the terminal to report the cursor at row 18, column 70; it reported row 19, column 79 | [Open capture](../ghostty-vt/pairs/2026-12-01T061116Z-e9e2/run.lisp.evidence/instances/1/4/run.lisp.evidence/dec-vt52/cursor/esc-y-addresses-line-and-column--demo.txt)<img src="../ghostty-vt/pairs/2026-12-01T061116Z-e9e2/run.lisp.evidence/instances/1/4/run.lisp.evidence/dec-vt52/cursor/esc-y-addresses-line-and-column--demo.svg" alt="Captured terminal output" width="240"> | [2026-12-01T061116Z-e9e2](../ghostty-vt/pairs/2026-12-01T061116Z-e9e2/run.lisp) |
