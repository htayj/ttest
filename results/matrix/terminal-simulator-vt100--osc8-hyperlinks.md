# terminal-simulator-vt100--osc8-hyperlinks

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Link instructions stay invisible](../../library/osc8-hyperlinks/parser/st-keeps-control-text-invisible/README.md) · scored <sub>draft</sub> | fail ×2 | expected row 6 to read “ABC”; row 6 read “A8;;https://example.invalid/aB8;;C” |  | [2026-12-19T185519Z-062c](../terminal-simulator-vt100/pairs/2026-12-19T185519Z-062c.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected row 6 to read “ABC”; row 6 read “A8;;https://example.invalid/aB8;;C” | <img src="../media/70/70b80f5e1dddf68bd1f88d6994229c022115431bbd794520ff4f728d89802dc9.png" alt="Captured terminal output" width="240"> | [2026-12-19T185519Z-062c](../terminal-simulator-vt100/pairs/2026-12-19T185519Z-062c.tar.zst) |
