# alacritty--osc8-hyperlinks

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Closing a link twice leaves ordinary text](../../library/osc8-hyperlinks/cells/close-already-closed/README.md) · scored <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable |  | [2026-12-01T135042Z-18dc](../alacritty/pairs/2026-12-01T135042Z-18dc.tar.zst) |
| demo <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable | <img src="../media/a9/a9d49c20f53599113448db306004cc3dd2c12403bdd5642ac124cded5cc70170.png" alt="Captured terminal output" width="240"> | [2026-12-01T135042Z-18dc](../alacritty/pairs/2026-12-01T135042Z-18dc.tar.zst) |
| [Switching directly to a different link](../../library/osc8-hyperlinks/cells/direct-switch-changes-target/README.md) · scored <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable |  | [2026-12-01T135042Z-18dc](../alacritty/pairs/2026-12-01T135042Z-18dc.tar.zst) |
| demo <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable | <img src="../media/d3/d37a6db4fd88091f9147e4344dbc266f2f0fa674c0b58b28e2a44ef24b1f06d2.png" alt="Captured terminal output" width="240"> | [2026-12-01T135042Z-18dc](../alacritty/pairs/2026-12-01T135042Z-18dc.tar.zst) |
| [A link stops before the next letter](../../library/osc8-hyperlinks/cells/linked-cell-and-unlinked-neighbor/README.md) · scored <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable |  | [2026-12-01T135042Z-18dc](../alacritty/pairs/2026-12-01T135042Z-18dc.tar.zst) |
| demo <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable | <img src="../media/92/923349545f2860dd783972fb3c190283c84081fef1f1a1ac2e281b40d166baae.png" alt="Captured terminal output" width="240"> | [2026-12-01T135042Z-18dc](../alacritty/pairs/2026-12-01T135042Z-18dc.tar.zst) |
| [Replacing a letter removes its old link](../../library/osc8-hyperlinks/cells/overwrite-clears-link/README.md) · scored <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable |  | [2026-12-01T135042Z-18dc](../alacritty/pairs/2026-12-01T135042Z-18dc.tar.zst) |
| demo <sub>draft</sub> | unobservable ×2 | cell hyperlink metadata is unavailable | <img src="../media/bd/bd5a1219a2aa389b3af96d291c42bf92bf789ee951294bdb00cdeb82a2bc2d51.png" alt="Captured terminal output" width="240"> | [2026-12-01T135042Z-18dc](../alacritty/pairs/2026-12-01T135042Z-18dc.tar.zst) |
| [Link instructions stay invisible](../../library/osc8-hyperlinks/parser/st-keeps-control-text-invisible/README.md) · scored <sub>draft</sub> | unobservable ×2 | grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback) |  | [2026-12-01T135042Z-18dc](../alacritty/pairs/2026-12-01T135042Z-18dc.tar.zst) |
| demo <sub>draft</sub> | unobservable ×2 | grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback) | <img src="../media/94/94979dd59264f4233629dc8488bff5995f6eae7f42b63a159047a11f3def43b0.png" alt="Captured terminal output" width="240"> | [2026-12-01T135042Z-18dc](../alacritty/pairs/2026-12-01T135042Z-18dc.tar.zst) |
