# xterm-520--osc8-hyperlinks

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Closing a link twice leaves ordinary text](../../library/osc8-hyperlinks/cells/close-already-closed/README.md) · demo <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable | <img src="../xterm-520/pairs/2026-11-18T182057Z-c888/run.lisp.evidence/2026-11-18T182057Z-c888/1/1/captures/osc8-hyperlinks-cells-close-already-closed--demo.png" alt="Captured terminal output" width="240"> | [2026-11-18T182057Z-c888](../xterm-520/pairs/2026-11-18T182057Z-c888/run.lisp) |
| scored <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable |  | [2026-11-18T182034Z-5db3](../xterm-520/pairs/2026-11-18T182034Z-5db3/run.lisp) |
| [Switching directly to a different link](../../library/osc8-hyperlinks/cells/direct-switch-changes-target/README.md) · demo <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable | <img src="../xterm-520/pairs/2026-11-18T182145Z-e3e7/run.lisp.evidence/2026-11-18T182145Z-e3e7/1/1/captures/osc8-hyperlinks-cells-direct-switch-changes-target--demo.png" alt="Captured terminal output" width="240"> | [2026-11-18T182145Z-e3e7](../xterm-520/pairs/2026-11-18T182145Z-e3e7/run.lisp) |
| scored <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable |  | [2026-11-18T182122Z-292b](../xterm-520/pairs/2026-11-18T182122Z-292b/run.lisp) |
| [A link stops before the next letter](../../library/osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor/README.md) · demo <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable | <img src="../xterm-520/pairs/2026-11-18T182233Z-dce7/run.lisp.evidence/2026-11-18T182233Z-dce7/1/1/captures/osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor--demo.png" alt="Captured terminal output" width="240"> | [2026-11-18T182233Z-dce7](../xterm-520/pairs/2026-11-18T182233Z-dce7/run.lisp) |
| scored <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable |  | [2026-11-18T182210Z-0903](../xterm-520/pairs/2026-11-18T182210Z-0903/run.lisp) |
| [Replacing a letter removes its old link](../../library/osc8-hyperlinks/cells/overwrite-clears-link/README.md) · demo <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable | <img src="../xterm-520/pairs/2026-11-18T182322Z-8b92/run.lisp.evidence/2026-11-18T182322Z-8b92/1/1/captures/osc8-hyperlinks-cells-overwrite-clears-link--demo.png" alt="Captured terminal output" width="240"> | [2026-11-18T182322Z-8b92](../xterm-520/pairs/2026-11-18T182322Z-8b92/run.lisp) |
| scored <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable |  | [2026-11-18T182258Z-daff](../xterm-520/pairs/2026-11-18T182258Z-daff/run.lisp) |
| [Link instructions stay invisible](../../library/osc8-hyperlinks/parser/st-keeps-control-text-invisible/README.md) · demo <sub>draft</sub> | pass ×2 | Readback: screen checksum (DECRQCRA) | <img src="../xterm-520/pairs/2026-11-18T182410Z-63d5/run.lisp.evidence/2026-11-18T182410Z-63d5/1/1/captures/osc8-hyperlinks-parser-st-keeps-control-text-invisible--demo.png" alt="Captured terminal output" width="240"> | [2026-11-18T182410Z-63d5](../xterm-520/pairs/2026-11-18T182410Z-63d5/run.lisp) |
| scored <sub>draft</sub> | pass ×2 | Readback: screen checksum (DECRQCRA) |  | [2026-11-18T182346Z-0747](../xterm-520/pairs/2026-11-18T182346Z-0747/run.lisp) |
