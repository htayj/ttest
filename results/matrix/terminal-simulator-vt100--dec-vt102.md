# terminal-simulator-vt100--dec-vt102

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Jumping past the edge of the screen stops at the edge](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md) · row-overflow <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-21T015853Z-33f7](../terminal-simulator-vt100/pairs/2026-12-21T015853Z-33f7.tar.zst) |
| col-overflow <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-21T015853Z-33f7](../terminal-simulator-vt100/pairs/2026-12-21T015853Z-33f7.tar.zst) |
| both-overflow <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-21T015853Z-33f7](../terminal-simulator-vt100/pairs/2026-12-21T015853Z-33f7.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../media/83/83ff01c0fd62264ebe0a8913168f5921d6be668d8728e0497459b1c506c2e939.png" alt="Captured terminal output" width="240"> | [2026-12-21T015853Z-33f7](../terminal-simulator-vt100/pairs/2026-12-21T015853Z-33f7.tar.zst) |
| [Setting a scrolling region sends the cursor home](../../library/dec-vt100/scroll/decstbm-homes-cursor/README.md) · origin-mode-reset <sub>verified</sub> | pass ×2 |  |  | [2026-12-21T015853Z-33f7](../terminal-simulator-vt100/pairs/2026-12-21T015853Z-33f7.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/36/364985f3a591e87c659ea6e500c59647075c3eeca9f481632c6cdb40c2568634.png" alt="Captured terminal output" width="240"> | [2026-12-21T015853Z-33f7](../terminal-simulator-vt100/pairs/2026-12-21T015853Z-33f7.tar.zst) |
| [Writing in the last column waits before wrapping](../../library/dec-vt100/wrap/decawm-pending-wrap/README.md) · demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../media/25/25faa5f7548ac7b01e1fc0424859c7e505cdc272974058c4f5f36b4e8a39ec17.png" alt="Captured terminal output" width="240"> | [2026-12-21T015853Z-33f7](../terminal-simulator-vt100/pairs/2026-12-21T015853Z-33f7.tar.zst) |
| [Inserting or deleting lines outside the scrolling region does nothing](../../library/dec-vt102/edit/il-dl-ignored-outside-scrolling-region/README.md) · demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../media/23/23316f75f852853ef72a5c9869842a900b3a900c4d526187118830a98394616d.png" alt="Captured terminal output" width="240"> | [2026-12-21T015853Z-33f7](../terminal-simulator-vt100/pairs/2026-12-21T015853Z-33f7.tar.zst) |
| [A full reset turns insert mode off](../../library/dec-vt102/reset/ris-resets-insert-mode/README.md) · replace-after-reset <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 | Readback: screen grid |  | [2026-12-20T013318Z-cb2e](../terminal-simulator-vt100/pairs/2026-12-20T013318Z-cb2e.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../media/0e/0e3fe7484e6e38c8e50118f136bcd855d2d087ae914e8f14788ce443e15cfc98.png" alt="Captured terminal output" width="240"> | [2026-12-20T013318Z-cb2e](../terminal-simulator-vt100/pairs/2026-12-20T013318Z-cb2e.tar.zst) |
| [Jumping the cursor to a row and column](../../library/ecma-48/cursor/cup/README.md) · positions <sub>verified</sub> | pass ×2 |  |  | [2026-12-20T013318Z-cb2e](../terminal-simulator-vt100/pairs/2026-12-20T013318Z-cb2e.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/4f/4f0ac7f5ee3fad620db61de4aea0990f3c1920f9335ff24083e86a37b1076417.png" alt="Captured terminal output" width="240"> | [2026-12-20T013318Z-cb2e](../terminal-simulator-vt100/pairs/2026-12-20T013318Z-cb2e.tar.zst) |
| [Asking the terminal where the cursor is](../../library/ecma-48/reports/cpr-reply/README.md) · answered <sub>verified</sub> | pass ×2 |  |  | [2026-12-21T015853Z-33f7](../terminal-simulator-vt100/pairs/2026-12-21T015853Z-33f7.tar.zst) |
| home-is-one-one <sub>verified</sub> | pass ×2 |  |  | [2026-12-21T015853Z-33f7](../terminal-simulator-vt100/pairs/2026-12-21T015853Z-33f7.tar.zst) |
| reports-position <sub>verified</sub> | pass ×2 |  |  | [2026-12-21T015853Z-33f7](../terminal-simulator-vt100/pairs/2026-12-21T015853Z-33f7.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/56/5635de2ad33024bf005af2fa84ff5c6f715513f6dd5542e5525a348b24e1b590.png" alt="Captured terminal output" width="240"> | [2026-12-21T015853Z-33f7](../terminal-simulator-vt100/pairs/2026-12-21T015853Z-33f7.tar.zst) |
