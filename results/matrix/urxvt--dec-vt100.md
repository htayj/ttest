# urxvt--dec-vt100

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [The British character set shows a pound sign for #](../../library/dec-vt100/charset/scs-uk-set-shows-pound/README.md) · pound <sub>verified-provisional</sub> | fail ×2 | expected row 3 to read “£1£”; row 3 read “#1#” |  | [2026-12-20T070254Z-e95d](../urxvt/pairs/2026-12-20T070254Z-e95d.tar.zst) |
| demo <sub>verified-provisional</sub> | fail ×2 | expected row 6 to read “£1ABC”; row 6 read “#1ABC” | <img src="../media/1f/1f20aceb873b3c15c25ff78c3349d3149f8106aa84c28dfbc339d4dea32bd413.png" alt="Captured terminal output" width="240"> | [2026-12-20T070254Z-e95d](../urxvt/pairs/2026-12-20T070254Z-e95d.tar.zst) |
| [Drawing boxes with the line-drawing characters](../../library/dec-vt100/charset/special-graphics-draws-lines/README.md) · line-pieces <sub>verified-provisional</sub> | pass ×2 | Readback: screen grid |  | [2026-12-20T070254Z-e95d](../urxvt/pairs/2026-12-20T070254Z-e95d.tar.zst) |
| ascii-unaffected <sub>verified-provisional</sub> | fail ×2 | expected row 3 to read “ABC”; row 3 read “↑↓→” |  | [2026-12-20T070254Z-e95d](../urxvt/pairs/2026-12-20T070254Z-e95d.tar.zst) |
| demo <sub>verified-provisional</sub> | pass ×2 |  | <img src="../media/25/2525d3e78b24412307cc77c5988066df47c840544fbdbeb6d384b7b1acf754e1.png" alt="Captured terminal output" width="240"> | [2026-12-20T070254Z-e95d](../urxvt/pairs/2026-12-20T070254Z-e95d.tar.zst) |
| [Saving and restoring the character set](../../library/dec-vt100/cursor/decsc-saves-character-set/README.md) · restores-line-drawing <sub>verified-provisional</sub> | pass ×2 | Readback: screen grid |  | [2026-12-20T070254Z-e95d](../urxvt/pairs/2026-12-20T070254Z-e95d.tar.zst) |
| restores-ascii <sub>verified-provisional</sub> | pass ×2 | Readback: screen grid |  | [2026-12-20T070254Z-e95d](../urxvt/pairs/2026-12-20T070254Z-e95d.tar.zst) |
| demo <sub>verified-provisional</sub> | pass ×2 |  | <img src="../media/d9/d9b993b86d89fcb899519f986f4334faccccc1abad55e00d338095c203477519.png" alt="Captured terminal output" width="240"> | [2026-12-20T070254Z-e95d](../urxvt/pairs/2026-12-20T070254Z-e95d.tar.zst) |
| [Two rows make one tall line](../../library/dec-vt100/rendering/decdhl-draws-two-halves/README.md) · glyph <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T023102Z-3282](../urxvt/pairs/2026-12-20T023102Z-3282.tar.zst) |
| [A line of wider letters](../../library/dec-vt100/rendering/decdwl-doubles-glyph-width/README.md) · glyph <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T023102Z-3282](../urxvt/pairs/2026-12-20T023102Z-3282.tar.zst) |
| [A wide line drawn at normal width again](../../library/dec-vt100/rendering/decswl-draws-single-width-again/README.md) · glyph <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T023102Z-3282](../urxvt/pairs/2026-12-20T023102Z-3282.tar.zst) |
| [An erased wide line drawn at normal width again](../../library/dec-vt100/rendering/erase-draws-single-width-again/README.md) · ed-two <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T023102Z-3282](../urxvt/pairs/2026-12-20T023102Z-3282.tar.zst) |
| ed-zero-from-above <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T023102Z-3282](../urxvt/pairs/2026-12-20T023102Z-3282.tar.zst) |
| [Asking the terminal where the cursor is](../../library/ecma-48/reports/cpr-reply/README.md) · answered <sub>verified</sub> | pass ×2 |  |  | [2026-12-20T070254Z-e95d](../urxvt/pairs/2026-12-20T070254Z-e95d.tar.zst) |
| home-is-one-one <sub>verified</sub> | pass ×2 |  |  | [2026-12-20T070254Z-e95d](../urxvt/pairs/2026-12-20T070254Z-e95d.tar.zst) |
| reports-position <sub>verified</sub> | pass ×2 |  |  | [2026-12-20T070254Z-e95d](../urxvt/pairs/2026-12-20T070254Z-e95d.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/4f/4f189ed11fb89ba98990f1beb7343285de9930651395680440f23394e3214ec3.png" alt="Captured terminal output" width="240"> | [2026-12-20T070254Z-e95d](../urxvt/pairs/2026-12-20T070254Z-e95d.tar.zst) |
