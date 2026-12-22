# ghostty--osc8-hyperlinks

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Closing a link twice leaves ordinary text](../../library/osc8-hyperlinks/cells/close-already-closed/README.md) · demo <sub>draft</sub> | pass ×2 |  | <img src="../media/de/de627922151dfa5f29c773422c1b577e57d338d3168a99365e212772d3fe5134.png" alt="Captured terminal output" width="240"> | [2026-12-22T165723Z-05ff](../ghostty/pairs/2026-12-22T165723Z-05ff.tar.zst) |
| scored <sub>draft</sub> | pass ×2 |  |  | [2026-12-22T165723Z-05ff](../ghostty/pairs/2026-12-22T165723Z-05ff.tar.zst) |
| [Switching directly to a different link](../../library/osc8-hyperlinks/cells/direct-switch-changes-target/README.md) · demo <sub>draft</sub> | pass ×2 |  | <img src="../media/bc/bc7a2f307c36ddde796b53fcbf43a1d8d6109162eefbbcdd756ebfcd84019783.png" alt="Captured terminal output" width="240"> | [2026-12-22T165723Z-05ff](../ghostty/pairs/2026-12-22T165723Z-05ff.tar.zst) |
| scored <sub>draft</sub> | pass ×2 |  |  | [2026-12-22T165723Z-05ff](../ghostty/pairs/2026-12-22T165723Z-05ff.tar.zst) |
| [A link stops before the next letter](../../library/osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor/README.md) · demo <sub>draft</sub> | pass ×2 |  | <img src="../media/09/09e5c144919534753f085b8acb0a588e345ddee55fdc5bbc3bfaf852da6122ba.png" alt="Captured terminal output" width="240"> | [2026-12-22T165723Z-05ff](../ghostty/pairs/2026-12-22T165723Z-05ff.tar.zst) |
| scored <sub>draft</sub> | pass ×2 |  |  | [2026-12-22T165723Z-05ff](../ghostty/pairs/2026-12-22T165723Z-05ff.tar.zst) |
| [Replacing a letter removes its old link](../../library/osc8-hyperlinks/cells/overwrite-clears-link/README.md) · demo <sub>draft</sub> | pass ×2 |  | <img src="../media/23/23115bd64a7893de97d8379ea5c35bf74364ecd740e8ebca45447878436b9f15.png" alt="Captured terminal output" width="240"> | [2026-12-22T165723Z-05ff](../ghostty/pairs/2026-12-22T165723Z-05ff.tar.zst) |
| scored <sub>draft</sub> | pass ×2 |  |  | [2026-12-22T165723Z-05ff](../ghostty/pairs/2026-12-22T165723Z-05ff.tar.zst) |
| [Link instructions stay invisible](../../library/osc8-hyperlinks/parser/st-keeps-control-text-invisible/README.md) · scored <sub>draft</sub> | pass ×2 | Readback: screen checksum (DECRQCRA) |  | [2026-12-01T140150Z-a7f7](../ghostty/pairs/2026-12-01T140150Z-a7f7.tar.zst) |
| demo <sub>draft</sub> | pass ×2 | Readback: screen checksum (DECRQCRA) | <img src="../media/b3/b30d2327a74354ef56357686b2377075fae1028570ee6cd11802315c2131e381.png" alt="Captured terminal output" width="240"> | [2026-12-01T140150Z-a7f7](../ghostty/pairs/2026-12-01T140150Z-a7f7.tar.zst) |
