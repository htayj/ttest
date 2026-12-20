# common-term--kitty

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Turning off bold without turning off faint](../../library/kitty/sgr/sgr-221-resets-only-bold/README.md) · scored <sub>verified</sub> | fail ×2 | expected an answer like `ESC P … ESC \`; it answered `ESC P 1 $ r 0 ; 1 ; 2 m ESC \` |  | [2026-12-19T175100Z-4edf](../common-term/pairs/2026-12-19T175100Z-4edf.tar.zst) |
| demo <sub>verified</sub> | fail ×2 | expected an answer like `ESC P … ESC \`; it answered `ESC P 1 $ r 0 ; 1 ; 2 m ESC \` | <img src="../media/b1/b1c249ec55e56a623ebac219cce9a62beec72ddf43bbc97467d143a30a775d21.png" alt="Captured terminal output" width="240"> | [2026-12-19T175100Z-4edf](../common-term/pairs/2026-12-19T175100Z-4edf.tar.zst) |
| [Turning off faint without turning off bold](../../library/kitty/sgr/sgr-222-resets-only-faint/README.md) · scored <sub>verified</sub> | fail ×2 | expected an answer like `ESC P … ESC \`; it answered `ESC P 1 $ r 0 ; 1 ; 2 m ESC \` |  | [2026-12-19T175100Z-4edf](../common-term/pairs/2026-12-19T175100Z-4edf.tar.zst) |
| demo <sub>verified</sub> | fail ×2 | expected an answer like `ESC P … ESC \`; it answered `ESC P 1 $ r 0 ; 1 ; 2 m ESC \` | <img src="../media/3e/3ec4b701a5d1fba736b769fd4a73cab94b31852922a538d50ac2f0f91c229c06.png" alt="Captured terminal output" width="240"> | [2026-12-19T175100Z-4edf](../common-term/pairs/2026-12-19T175100Z-4edf.tar.zst) |
