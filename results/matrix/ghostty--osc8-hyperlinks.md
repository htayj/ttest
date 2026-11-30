# ghostty--osc8-hyperlinks

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Closing a link twice leaves ordinary text](../../library/osc8-hyperlinks/cells/close-already-closed/README.md) · scored <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable |  | [2026-11-17T115026Z-9428](../ghostty/pairs/2026-11-17T115026Z-9428/run.lisp) |
| demo <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable | <img src="../ghostty/pairs/2026-11-17T115026Z-9428/run.lisp.evidence/2026-11-17T115026Z-9428/1/2/captures/osc8-hyperlinks-cells-close-already-closed--demo.png" alt="Captured terminal output" width="240"> | [2026-11-17T115026Z-9428](../ghostty/pairs/2026-11-17T115026Z-9428/run.lisp) |
| [Switching directly to a different link](../../library/osc8-hyperlinks/cells/direct-switch-changes-target/README.md) · scored <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable |  | [2026-11-17T115026Z-9428](../ghostty/pairs/2026-11-17T115026Z-9428/run.lisp) |
| demo <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable | <img src="../ghostty/pairs/2026-11-17T115026Z-9428/run.lisp.evidence/2026-11-17T115026Z-9428/1/4/captures/osc8-hyperlinks-cells-direct-switch-changes-target--demo.png" alt="Captured terminal output" width="240"> | [2026-11-17T115026Z-9428](../ghostty/pairs/2026-11-17T115026Z-9428/run.lisp) |
| [A link stops before the next letter](../../library/osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor/README.md) · scored <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable |  | [2026-11-17T115026Z-9428](../ghostty/pairs/2026-11-17T115026Z-9428/run.lisp) |
| demo <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable | <img src="../ghostty/pairs/2026-11-17T115026Z-9428/run.lisp.evidence/2026-11-17T115026Z-9428/1/6/captures/osc8-hyperlinks-cells-linked-cell-and-unlinked-neighbor--demo.png" alt="Captured terminal output" width="240"> | [2026-11-17T115026Z-9428](../ghostty/pairs/2026-11-17T115026Z-9428/run.lisp) |
| [Replacing a letter removes its old link](../../library/osc8-hyperlinks/cells/overwrite-clears-link/README.md) · scored <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable |  | [2026-11-17T115026Z-9428](../ghostty/pairs/2026-11-17T115026Z-9428/run.lisp) |
| demo <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable | <img src="../ghostty/pairs/2026-11-17T115026Z-9428/run.lisp.evidence/2026-11-17T115026Z-9428/1/8/captures/osc8-hyperlinks-cells-overwrite-clears-link--demo.png" alt="Captured terminal output" width="240"> | [2026-11-17T115026Z-9428](../ghostty/pairs/2026-11-17T115026Z-9428/run.lisp) |
| [Link instructions stay invisible](../../library/osc8-hyperlinks/parser/st-keeps-control-text-invisible/README.md) · scored <sub>draft</sub> | pass ×2 | Readback: screen checksum (DECRQCRA) |  | [2026-11-17T115026Z-9428](../ghostty/pairs/2026-11-17T115026Z-9428/run.lisp) |
| demo <sub>draft</sub> | pass ×2 | Readback: screen checksum (DECRQCRA) | <img src="../ghostty/pairs/2026-11-17T115026Z-9428/run.lisp.evidence/2026-11-17T115026Z-9428/1/10/captures/osc8-hyperlinks-parser-st-keeps-control-text-invisible--demo.png" alt="Captured terminal output" width="240"> | [2026-11-17T115026Z-9428](../ghostty/pairs/2026-11-17T115026Z-9428/run.lisp) |
