# wezterm--osc8-hyperlinks

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Closing a link twice leaves ordinary text](../../library/osc8-hyperlinks/cells/close-already-closed/README.md) · scored <sub>draft</sub> | pass ×2 |  |  | [2026-12-01T141133Z-717c](../wezterm/pairs/2026-12-01T141133Z-717c.tar.zst) |
| demo <sub>draft</sub> | pass ×2 |  | <img src="../media/95/95c5fb1db15393746b623a36f42edb0665b87f51dd05fa845a5f54b4ce5bf3b5.png" alt="Captured terminal output" width="240"> | [2026-12-01T141133Z-717c](../wezterm/pairs/2026-12-01T141133Z-717c.tar.zst) |
| [Switching directly to a different link](../../library/osc8-hyperlinks/cells/direct-switch-changes-target/README.md) · scored <sub>draft</sub> | pass ×2 |  |  | [2026-12-01T141133Z-717c](../wezterm/pairs/2026-12-01T141133Z-717c.tar.zst) |
| demo <sub>draft</sub> | pass ×2 |  | <img src="../media/2c/2cebd61b225d3ed230c8ccfccc8bfa2f8df102f28400b92eb79715b216cea20b.png" alt="Captured terminal output" width="240"> | [2026-12-01T141133Z-717c](../wezterm/pairs/2026-12-01T141133Z-717c.tar.zst) |
| [A link stops before the next letter](../../library/osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor/README.md) · scored <sub>draft</sub> | pass ×2 |  |  | [2026-12-01T141133Z-717c](../wezterm/pairs/2026-12-01T141133Z-717c.tar.zst) |
| demo <sub>draft</sub> | pass ×2 |  | <img src="../media/54/5435c2c87508176975427c16185ba80b234c003df7a1ed111826fa0a7c4e0990.png" alt="Captured terminal output" width="240"> | [2026-12-01T141133Z-717c](../wezterm/pairs/2026-12-01T141133Z-717c.tar.zst) |
| [Replacing a letter removes its old link](../../library/osc8-hyperlinks/cells/overwrite-clears-link/README.md) · scored <sub>draft</sub> | pass ×2 |  |  | [2026-12-01T141133Z-717c](../wezterm/pairs/2026-12-01T141133Z-717c.tar.zst) |
| demo <sub>draft</sub> | pass ×2 |  | <img src="../media/52/52da3648cddc6af624612ec2725aeb1e6881e44b8f4461df3d783cadc09c4c2f.png" alt="Captured terminal output" width="240"> | [2026-12-01T141133Z-717c](../wezterm/pairs/2026-12-01T141133Z-717c.tar.zst) |
| [Link instructions stay invisible](../../library/osc8-hyperlinks/parser/st-keeps-control-text-invisible/README.md) · scored <sub>draft</sub> | pass ×2 |  |  | [2026-12-01T141133Z-717c](../wezterm/pairs/2026-12-01T141133Z-717c.tar.zst) |
| demo <sub>draft</sub> | pass ×2 |  | <img src="../media/34/34bc47222fb3ed6aee9a334b53bd4d2d9c5ca6470f6e541b4bc312f3c884b695.png" alt="Captured terminal output" width="240"> | [2026-12-01T141133Z-717c](../wezterm/pairs/2026-12-01T141133Z-717c.tar.zst) |
