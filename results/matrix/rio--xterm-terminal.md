# rio--xterm-terminal

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Turning to the next page of the terminal's memory](../../library/dec-vt420/pages/np-moves-to-home-of-next-page/README.md) · demo <sub>draft</sub> | not-applicable ×2 | detection: DECRQM says ?64 is not recognised (0) |  | [2026-12-23T051000Z-5f21](../rio/pairs/2026-12-23T051000Z-5f21.tar.zst) |
| home-of-next-page <sub>draft</sub> | not-applicable ×2 | detection: DECRQM says ?64 is not recognised (0) |  | [2026-12-23T051000Z-5f21](../rio/pairs/2026-12-23T051000Z-5f21.tar.zst) |
| [Turning back to the previous page of the terminal's memory](../../library/dec-vt420/pages/pp-moves-to-home-of-preceding-page/README.md) · demo <sub>draft</sub> | not-applicable ×2 | detection: DECRQM says ?64 is not recognised (0) |  | [2026-12-23T051000Z-5f21](../rio/pairs/2026-12-23T051000Z-5f21.tar.zst) |
| home-of-preceding-page <sub>draft</sub> | not-applicable ×2 | detection: DECRQM says ?64 is not recognised (0) |  | [2026-12-23T051000Z-5f21](../rio/pairs/2026-12-23T051000Z-5f21.tar.zst) |
| [Asking where the cursor is, including the page](../../library/dec-vt420/reports/decxcpr-reports-page/README.md) · position-and-page <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-12-23T051000Z-5f21](../rio/pairs/2026-12-23T051000Z-5f21.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/1b/1b3690c51c7e833dc0272bcb166774b17028a044aba1771bb8c0b47dff6071bf.png" alt="Captured terminal output" width="240"> | [2026-12-23T051000Z-5f21](../rio/pairs/2026-12-23T051000Z-5f21.tar.zst) |
| [Asking the terminal where the cursor is](../../library/ecma-48/reports/cpr-reply/README.md) · answered <sub>verified</sub> | pass ×2 |  |  | [2026-12-23T051000Z-5f21](../rio/pairs/2026-12-23T051000Z-5f21.tar.zst) |
| home-is-one-one <sub>verified</sub> | pass ×2 |  |  | [2026-12-23T051000Z-5f21](../rio/pairs/2026-12-23T051000Z-5f21.tar.zst) |
| reports-position <sub>verified</sub> | pass ×2 |  |  | [2026-12-23T051000Z-5f21](../rio/pairs/2026-12-23T051000Z-5f21.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/59/5960b36786470052b65233f26d6e89165ab08b4a23959d9f226ac65edf293d51.png" alt="Captured terminal output" width="240"> | [2026-12-23T051000Z-5f21](../rio/pairs/2026-12-23T051000Z-5f21.tar.zst) |
