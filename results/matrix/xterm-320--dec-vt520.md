# xterm-320--dec-vt520

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Turning to the next page of the terminal's memory](../../library/dec-vt420/pages/np-moves-to-home-of-next-page/README.md) · demo <sub>draft</sub> | not-applicable ×2 | detection: DECRQM says ?64 is permanently reset (4) |  | [2026-12-23T045418Z-7165](../xterm-320/pairs/2026-12-23T045418Z-7165.tar.zst) |
| home-of-next-page <sub>draft</sub> | not-applicable ×2 | detection: DECRQM says ?64 is permanently reset (4) |  | [2026-12-23T045418Z-7165](../xterm-320/pairs/2026-12-23T045418Z-7165.tar.zst) |
| [Turning back to the previous page of the terminal's memory](../../library/dec-vt420/pages/pp-moves-to-home-of-preceding-page/README.md) · demo <sub>draft</sub> | not-applicable ×2 | detection: DECRQM says ?64 is permanently reset (4) |  | [2026-12-23T045418Z-7165](../xterm-320/pairs/2026-12-23T045418Z-7165.tar.zst) |
| home-of-preceding-page <sub>draft</sub> | not-applicable ×2 | detection: DECRQM says ?64 is permanently reset (4) |  | [2026-12-23T045418Z-7165](../xterm-320/pairs/2026-12-23T045418Z-7165.tar.zst) |
| [Asking where the cursor is, including the page](../../library/dec-vt420/reports/decxcpr-reports-page/README.md) · position-and-page <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | fail ×2 | expected an answer like `ESC [ ? 5 ; 1 0 ; 1 R`; it answered `ESC [ ? 5 ; 1 0 R` |  | [2026-12-23T045418Z-7165](../xterm-320/pairs/2026-12-23T045418Z-7165.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified-provisional)</sub> | fail ×2 | expected an answer like `ESC [ ? 5 ; 1 0 ; 1 R`; it answered `ESC [ ? 5 ; 1 0 R` | <img src="../media/4b/4b67155a253cc6ed1bee8e7a7c151a66281c54e0a8ee8f4afcaf75adca0e8768.png" alt="Captured terminal output" width="240"> | [2026-12-23T045418Z-7165](../xterm-320/pairs/2026-12-23T045418Z-7165.tar.zst) |
| [A block cursor and an underline cursor](../../library/dec-vt520/rendering/decscusr-selects-visible-shape/README.md) · demo <sub>draft</sub> | visual-unconfirmed ×2 |  | <img src="../media/57/57a0d3387ecbc3075e50595fdf9a3c6dec9e6055aa98172aa27cbab64b2415d2.png" alt="Captured terminal output" width="240"><img src="../media/be/becf3c70b99941f1f87f53f519aa270dd0e3ca8682e0af7ba6fe6610b65fe160.png" alt="Captured terminal output" width="240"> | [2026-12-23T093147Z-9424](../xterm-320/pairs/2026-12-23T093147Z-9424.tar.zst) |
| scored <sub>draft</sub> | visual-unconfirmed ×2 |  | <img src="../media/57/57a0d3387ecbc3075e50595fdf9a3c6dec9e6055aa98172aa27cbab64b2415d2.png" alt="Captured terminal output" width="240"><img src="../media/be/becf3c70b99941f1f87f53f519aa270dd0e3ca8682e0af7ba6fe6610b65fe160.png" alt="Captured terminal output" width="240"> | [2026-12-23T093147Z-9424](../xterm-320/pairs/2026-12-23T093147Z-9424.tar.zst) |
| [Asking the terminal where the cursor is](../../library/ecma-48/reports/cpr-reply/README.md) · answered <sub>verified</sub> | pass ×2 |  |  | [2026-12-23T045418Z-7165](../xterm-320/pairs/2026-12-23T045418Z-7165.tar.zst) |
| home-is-one-one <sub>verified</sub> | pass ×2 |  |  | [2026-12-23T045418Z-7165](../xterm-320/pairs/2026-12-23T045418Z-7165.tar.zst) |
| reports-position <sub>verified</sub> | pass ×2 |  |  | [2026-12-23T045418Z-7165](../xterm-320/pairs/2026-12-23T045418Z-7165.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/06/06f8c97ea17a2112e4b520536dce84b3310c7ea7877e9fab6822c1b2460c32b3.png" alt="Captured terminal output" width="240"> | [2026-12-23T045418Z-7165](../xterm-320/pairs/2026-12-23T045418Z-7165.tar.zst) |
