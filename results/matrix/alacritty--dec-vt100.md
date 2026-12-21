# alacritty--dec-vt100

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Two rows make one tall line](../../library/dec-vt100/rendering/decdhl-draws-two-halves/README.md) · glyph <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-19T150440Z-4e30](../alacritty/pairs/2026-12-19T150440Z-4e30.tar.zst) |
| [A line of wider letters](../../library/dec-vt100/rendering/decdwl-doubles-glyph-width/README.md) · glyph <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-19T150440Z-4e30](../alacritty/pairs/2026-12-19T150440Z-4e30.tar.zst) |
| [A wide line drawn at normal width again](../../library/dec-vt100/rendering/decswl-draws-single-width-again/README.md) · glyph <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T012005Z-03bc](../alacritty/pairs/2026-12-20T012005Z-03bc.tar.zst) |
| [An erased wide line drawn at normal width again](../../library/dec-vt100/rendering/erase-draws-single-width-again/README.md) · ed-two <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T012005Z-03bc](../alacritty/pairs/2026-12-20T012005Z-03bc.tar.zst) |
| ed-zero-from-above <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T012005Z-03bc](../alacritty/pairs/2026-12-20T012005Z-03bc.tar.zst) |
| [Cursor reports inside a scrolling region (origin mode)](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md) · after-margin-clamp <sub>Awaiting re-verification (recorded: verified)</sub> | fail ×2 | expected the cursor at row 5, column 1; the cursor was at row 1, column 1 |  <sub>Screen measurements</sub> <img src="../media/6b/6ba0ad3a53ed37e2c233f72cd1ce149265eadb8c1e4bb77f9f53da24e01db8cd.png" alt="cursor on a space" width="240"><img src="../media/8d/8d013ed115250584c75b247267a77fd5d2a3995883330667146db6609a297fb9.png" alt="cursor on A" width="240"><img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"><img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="before reading the screen" width="240"><img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="after reading the screen" width="240"> | [2026-12-21T074942Z-b5d8](../alacritty/pairs/2026-12-21T074942Z-b5d8.tar.zst) |
| [Asking the terminal where the cursor is](../../library/ecma-48/reports/cpr-reply/README.md) · answered <sub>verified</sub> | pass ×2 |  |  | [2026-12-21T074942Z-b5d8](../alacritty/pairs/2026-12-21T074942Z-b5d8.tar.zst) |
| home-is-one-one <sub>verified</sub> | pass ×2 |  |  | [2026-12-21T074942Z-b5d8](../alacritty/pairs/2026-12-21T074942Z-b5d8.tar.zst) |
| reports-position <sub>verified</sub> | pass ×2 |  |  | [2026-12-21T074942Z-b5d8](../alacritty/pairs/2026-12-21T074942Z-b5d8.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/06/06f8c97ea17a2112e4b520536dce84b3310c7ea7877e9fab6822c1b2460c32b3.png" alt="Captured terminal output" width="240"> | [2026-12-21T074942Z-b5d8](../alacritty/pairs/2026-12-21T074942Z-b5d8.tar.zst) |
