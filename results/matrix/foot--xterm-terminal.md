# foot--xterm-terminal

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Turning to the next page of the terminal's memory](../../library/dec-vt420/pages/np-moves-to-home-of-next-page/README.md) · demo <sub>draft</sub> | not-applicable ×2 | detection: DECRQM says ?64 is not recognised (0) |  | [2026-12-23T050307Z-d6c2](../foot/pairs/2026-12-23T050307Z-d6c2.tar.zst) |
| home-of-next-page <sub>draft</sub> | not-applicable ×2 | detection: DECRQM says ?64 is not recognised (0) |  | [2026-12-23T050307Z-d6c2](../foot/pairs/2026-12-23T050307Z-d6c2.tar.zst) |
| [Turning back to the previous page of the terminal's memory](../../library/dec-vt420/pages/pp-moves-to-home-of-preceding-page/README.md) · demo <sub>draft</sub> | not-applicable ×2 | detection: DECRQM says ?64 is not recognised (0) |  | [2026-12-23T050307Z-d6c2](../foot/pairs/2026-12-23T050307Z-d6c2.tar.zst) |
| home-of-preceding-page <sub>draft</sub> | not-applicable ×2 | detection: DECRQM says ?64 is not recognised (0) |  | [2026-12-23T050307Z-d6c2](../foot/pairs/2026-12-23T050307Z-d6c2.tar.zst) |
| [Asking where the cursor is, including the page](../../library/dec-vt420/reports/decxcpr-reports-page/README.md) · position-and-page <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-12-23T050307Z-d6c2](../foot/pairs/2026-12-23T050307Z-d6c2.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/b1/b1207f38eac097fabc669534d9b7c6e3404a4c9c9f26cc17f4cfc9ce75c6fcb0.png" alt="Captured terminal output" width="240"> | [2026-12-23T050307Z-d6c2](../foot/pairs/2026-12-23T050307Z-d6c2.tar.zst) |
| [Asking the terminal where the cursor is](../../library/ecma-48/reports/cpr-reply/README.md) · answered <sub>verified</sub> | pass ×2 |  |  | [2026-12-23T050307Z-d6c2](../foot/pairs/2026-12-23T050307Z-d6c2.tar.zst) |
| home-is-one-one <sub>verified</sub> | pass ×2 |  |  | [2026-12-23T050307Z-d6c2](../foot/pairs/2026-12-23T050307Z-d6c2.tar.zst) |
| reports-position <sub>verified</sub> | pass ×2 |  |  | [2026-12-23T050307Z-d6c2](../foot/pairs/2026-12-23T050307Z-d6c2.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/91/91ee0b4974dbd29be9b98fbd303352d73d5669d96c247301deb957ae35df3592.png" alt="Captured terminal output" width="240"> | [2026-12-23T050307Z-d6c2](../foot/pairs/2026-12-23T050307Z-d6c2.tar.zst) |
| [Copying to the clipboard from a program, and reading it back](../../library/osc-52-clipboard/clipboard/osc-fifty-two-sets-and-reads-selection/README.md) · clipboard <sub>Awaiting re-verification (recorded: verified)</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-12-20T111025Z-9209](../foot/pairs/2026-12-20T111025Z-9209.tar.zst) |
| primary <sub>Awaiting re-verification (recorded: verified)</sub> | unsupported ×2 | no reply before the sentinel |  | [2026-12-20T111025Z-9209](../foot/pairs/2026-12-20T111025Z-9209.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | unsupported ×2 | no reply before the sentinel | <img src="../media/dc/dcfa62738fa155238c855c82a36d8f6f12782f2756b1be8cd4b08e9aee831c8f.png" alt="Captured terminal output" width="240"> | [2026-12-20T111025Z-9209](../foot/pairs/2026-12-20T111025Z-9209.tar.zst) |
