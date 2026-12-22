# common-term--xterm-terminal

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Asking to have pasted text marked as pasted](../../library/bracketed-paste/modes/bracketed-paste-mode-is-stored/README.md) · stored <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-20T072842Z-e0a2](../common-term/pairs/2026-12-20T072842Z-e0a2.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../media/e0/e0c5b3ec9c582fe8a16346bab7039b82fe40d276062a87caae3b2744c4192484.png" alt="Captured terminal output" width="240"> | [2026-12-20T072842Z-e0a2](../common-term/pairs/2026-12-20T072842Z-e0a2.tar.zst) |
| [Turning to the next page of the terminal's memory](../../library/dec-vt420/pages/np-moves-to-home-of-next-page/README.md) · demo <sub>draft</sub> | not-applicable ×2 | detection: DECRQM says ?64 is not recognised (0) |  | [2026-12-22T134333Z-50e8](../common-term/pairs/2026-12-22T134333Z-50e8.tar.zst) |
| home-of-next-page <sub>draft</sub> | not-applicable ×2 | detection: DECRQM says ?64 is not recognised (0) |  | [2026-12-22T134333Z-50e8](../common-term/pairs/2026-12-22T134333Z-50e8.tar.zst) |
| [Turning back to the previous page of the terminal's memory](../../library/dec-vt420/pages/pp-moves-to-home-of-preceding-page/README.md) · demo <sub>draft</sub> | not-applicable ×2 | detection: DECRQM says ?64 is not recognised (0) |  | [2026-12-22T134333Z-50e8](../common-term/pairs/2026-12-22T134333Z-50e8.tar.zst) |
| home-of-preceding-page <sub>draft</sub> | not-applicable ×2 | detection: DECRQM says ?64 is not recognised (0) |  | [2026-12-22T134333Z-50e8](../common-term/pairs/2026-12-22T134333Z-50e8.tar.zst) |
| [Asking where the cursor is, including the page](../../library/dec-vt420/reports/decxcpr-reports-page/README.md) · position-and-page <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | fail ×2 | expected an answer like `ESC [ ? 5 ; 1 0 ; 1 R`; it answered `ESC [ 5 ; 1 0 R` |  | [2026-12-22T134333Z-50e8](../common-term/pairs/2026-12-22T134333Z-50e8.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | fail ×2 | expected an answer like `ESC [ ? 5 ; 1 0 ; 1 R`; it answered `ESC [ 5 ; 1 0 R` | <img src="../media/ae/ae5bae49479c4b8b513d72d98c174337005565830cf71ffe88f387601fc50cb7.png" alt="Captured terminal output" width="240"> | [2026-12-22T134333Z-50e8](../common-term/pairs/2026-12-22T134333Z-50e8.tar.zst) |
| [Asking the terminal where the cursor is](../../library/ecma-48/reports/cpr-reply/README.md) · answered <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T134333Z-50e8](../common-term/pairs/2026-12-22T134333Z-50e8.tar.zst) |
| home-is-one-one <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T134333Z-50e8](../common-term/pairs/2026-12-22T134333Z-50e8.tar.zst) |
| reports-position <sub>verified</sub> | pass ×2 |  |  | [2026-12-22T134333Z-50e8](../common-term/pairs/2026-12-22T134333Z-50e8.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/62/62af7740e5c4891a82e48b8b4acaa941b790e881b2b3d48e72e1f7668ccbf793.png" alt="Captured terminal output" width="240"> | [2026-12-22T134333Z-50e8](../common-term/pairs/2026-12-22T134333Z-50e8.tar.zst) |
