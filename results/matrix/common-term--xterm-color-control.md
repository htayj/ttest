# common-term--xterm-color-control

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Asking what colour a palette entry really is](../../library/xterm-color-control/colour/osc-four-reports-palette-colour/README.md) · bel-terminator <sub>Awaiting re-verification (recorded: verified)</sub> | fail ×2 | expected an answer like `ESC ] 4 ; 1 ; r g b : … ESC \ (BEL terminator)`; it answered `ESC ] 4 ; 1 ; r g b : 8 0 8 0 / 0 0 0 0 / 0 0 0 0 ESC \` |  | [2026-12-19T174328Z-cf42](../common-term/pairs/2026-12-19T174328Z-cf42.tar.zst) |
| colour-two-hundred <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-19T174328Z-cf42](../common-term/pairs/2026-12-19T174328Z-cf42.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../media/14/14e143e385eb236047f84deee559d561367b28e5ef118449cc85765ebbe74224.png" alt="Captured terminal output" width="240"> | [2026-12-19T174328Z-cf42](../common-term/pairs/2026-12-19T174328Z-cf42.tar.zst) |
| colour-one <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-19T100753Z-93a0](../common-term/pairs/2026-12-19T100753Z-93a0.tar.zst) |
| [Changing a colour of the terminal's palette](../../library/xterm-color-control/colour/osc-four-sets-palette-colour/README.md) · hash-form <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-19T174328Z-cf42](../common-term/pairs/2026-12-19T174328Z-cf42.tar.zst) |
| rgb-form <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-19T174328Z-cf42](../common-term/pairs/2026-12-19T174328Z-cf42.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../media/82/82f4a7cff58a993947a4c36546b2d5311e1c99a838c3ecd2ea3a17fc24589193.png" alt="Captured terminal output" width="240"> | [2026-12-19T174328Z-cf42](../common-term/pairs/2026-12-19T174328Z-cf42.tar.zst) |
| [Changing the terminal's own text and background colours](../../library/xterm-color-control/colour/osc-ten-eleven-set-default-colours/README.md) · foreground <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-19T174328Z-cf42](../common-term/pairs/2026-12-19T174328Z-cf42.tar.zst) |
| background <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-12-19T174328Z-cf42](../common-term/pairs/2026-12-19T174328Z-cf42.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../media/99/99ef83e29c221f3425e3fb3bd742d6f191a217cb4d6b7a40476da4614d75ec2e.png" alt="Captured terminal output" width="240"> | [2026-12-19T174328Z-cf42](../common-term/pairs/2026-12-19T174328Z-cf42.tar.zst) |
