# xterm-420--osc8-hyperlinks

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Closing a link twice leaves ordinary text](../../library/osc8-hyperlinks/cells/close-already-closed/README.md) · demo <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable | <img src="../xterm-420/pairs/2026-11-18T162618Z-a165/run.lisp.evidence/2026-11-18T162618Z-a165/1/1/captures/osc8-hyperlinks-cells-close-already-closed--demo.png" alt="Captured terminal output" width="240"> | [2026-11-18T162618Z-a165](../xterm-420/pairs/2026-11-18T162618Z-a165/run.lisp) |
| scored <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable |  | [2026-11-18T162554Z-9e43](../xterm-420/pairs/2026-11-18T162554Z-9e43/run.lisp) |
| [Switching directly to a different link](../../library/osc8-hyperlinks/cells/direct-switch-changes-target/README.md) · demo <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable | <img src="../xterm-420/pairs/2026-11-18T162706Z-1f80/run.lisp.evidence/2026-11-18T162706Z-1f80/1/1/captures/osc8-hyperlinks-cells-direct-switch-changes-target--demo.png" alt="Captured terminal output" width="240"> | [2026-11-18T162706Z-1f80](../xterm-420/pairs/2026-11-18T162706Z-1f80/run.lisp) |
| scored <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable |  | [2026-11-18T162642Z-5b52](../xterm-420/pairs/2026-11-18T162642Z-5b52/run.lisp) |
| [A link stops before the next letter](../../library/osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor/README.md) · demo <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable | <img src="../xterm-420/pairs/2026-11-18T162755Z-c84a/run.lisp.evidence/2026-11-18T162755Z-c84a/1/1/captures/osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor--demo.png" alt="Captured terminal output" width="240"> | [2026-11-18T162755Z-c84a](../xterm-420/pairs/2026-11-18T162755Z-c84a/run.lisp) |
| scored <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable |  | [2026-11-18T162731Z-01a6](../xterm-420/pairs/2026-11-18T162731Z-01a6/run.lisp) |
| [Replacing a letter removes its old link](../../library/osc8-hyperlinks/cells/overwrite-clears-link/README.md) · demo <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable | <img src="../xterm-420/pairs/2026-11-18T162845Z-b8a6/run.lisp.evidence/2026-11-18T162845Z-b8a6/1/1/captures/osc8-hyperlinks-cells-overwrite-clears-link--demo.png" alt="Captured terminal output" width="240"> | [2026-11-18T162845Z-b8a6](../xterm-420/pairs/2026-11-18T162845Z-b8a6/run.lisp) |
| scored <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable |  | [2026-11-18T162821Z-98e2](../xterm-420/pairs/2026-11-18T162821Z-98e2/run.lisp) |
| [Link instructions stay invisible](../../library/osc8-hyperlinks/parser/st-keeps-control-text-invisible/README.md) · demo <sub>draft</sub> | pass ×2 | Readback: screen checksum (DECRQCRA) | <img src="../xterm-420/pairs/2026-11-18T162936Z-5288/run.lisp.evidence/2026-11-18T162936Z-5288/1/1/captures/osc8-hyperlinks-parser-st-keeps-control-text-invisible--demo.png" alt="Captured terminal output" width="240"> | [2026-11-18T162936Z-5288](../xterm-420/pairs/2026-11-18T162936Z-5288/run.lisp) |
| scored <sub>draft</sub> | pass ×2 | Readback: screen checksum (DECRQCRA) |  | [2026-11-18T162911Z-7a8b](../xterm-420/pairs/2026-11-18T162911Z-7a8b/run.lisp) |
