# xterm-220-8bit--dec-vt100

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [The British character set shows a pound sign for #](../../library/dec-vt100/charset/scs-uk-set-shows-pound/README.md) · pound <sub>verified-provisional</sub> | unobservable ×2 | Readback: screen grid read through the screen print route; screen print cannot read U+00A3; Readback: screen grid read through the screen print route; Readback: printed screen contents |  | [2026-12-19T150746Z-1801](../xterm-220-8bit/pairs/2026-12-19T150746Z-1801.tar.zst) |
| demo <sub>verified-provisional</sub> | unobservable ×2 | Readback: screen grid read through the screen print route; screen print cannot read U+00A3; Readback: screen grid read through the screen print route; Readback: printed screen contents | <img src="../media/1f/1f20aceb873b3c15c25ff78c3349d3149f8106aa84c28dfbc339d4dea32bd413.png" alt="Captured terminal output" width="240"> | [2026-12-19T150746Z-1801](../xterm-220-8bit/pairs/2026-12-19T150746Z-1801.tar.zst) |
| [Drawing boxes with the line-drawing characters](../../library/dec-vt100/charset/special-graphics-draws-lines/README.md) · line-pieces <sub>verified-provisional</sub> | unobservable ×2 | Readback: screen grid read through the screen print route; screen print cannot read U+2518; Readback: screen grid read through the screen print route; Readback: printed screen contents |  | [2026-12-20T025203Z-17d8](../xterm-220-8bit/pairs/2026-12-20T025203Z-17d8.tar.zst) |
| ascii-unaffected <sub>verified-provisional</sub> | pass ×2 | Readback: screen grid read through the screen print route; Readback: printed screen contents |  | [2026-12-20T025203Z-17d8](../xterm-220-8bit/pairs/2026-12-20T025203Z-17d8.tar.zst) |
| [Saving and restoring the character set](../../library/dec-vt100/cursor/decsc-saves-character-set/README.md) · restores-line-drawing <sub>verified-provisional</sub> | unobservable ×2 | Readback: screen grid read through the screen print route; screen print cannot read U+2500; Readback: screen grid read through the screen print route; Readback: printed screen contents |  | [2026-12-20T025203Z-17d8](../xterm-220-8bit/pairs/2026-12-20T025203Z-17d8.tar.zst) |
| restores-ascii <sub>verified-provisional</sub> | pass ×2 | Readback: screen grid read through the screen print route; Readback: printed screen contents |  | [2026-12-20T025203Z-17d8](../xterm-220-8bit/pairs/2026-12-20T025203Z-17d8.tar.zst) |
| [Two rows make one tall line](../../library/dec-vt100/rendering/decdhl-draws-two-halves/README.md) · glyph <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T025203Z-17d8](../xterm-220-8bit/pairs/2026-12-20T025203Z-17d8.tar.zst) |
| [A line of wider letters](../../library/dec-vt100/rendering/decdwl-doubles-glyph-width/README.md) · glyph <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T025203Z-17d8](../xterm-220-8bit/pairs/2026-12-20T025203Z-17d8.tar.zst) |
| [A wide line drawn at normal width again](../../library/dec-vt100/rendering/decswl-draws-single-width-again/README.md) · glyph <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T025203Z-17d8](../xterm-220-8bit/pairs/2026-12-20T025203Z-17d8.tar.zst) |
| [An erased wide line drawn at normal width again](../../library/dec-vt100/rendering/erase-draws-single-width-again/README.md) · ed-two <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T025203Z-17d8](../xterm-220-8bit/pairs/2026-12-20T025203Z-17d8.tar.zst) |
| ed-zero-from-above <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T025203Z-17d8](../xterm-220-8bit/pairs/2026-12-20T025203Z-17d8.tar.zst) |
| [Asking the terminal where the cursor is](../../library/ecma-48/reports/cpr-reply/README.md) · answered <sub>verified</sub> | pass ×2 |  |  | [2026-12-20T025203Z-17d8](../xterm-220-8bit/pairs/2026-12-20T025203Z-17d8.tar.zst) |
| home-is-one-one <sub>verified</sub> | pass ×2 |  |  | [2026-12-20T025203Z-17d8](../xterm-220-8bit/pairs/2026-12-20T025203Z-17d8.tar.zst) |
| reports-position <sub>verified</sub> | pass ×2 |  |  | [2026-12-20T025203Z-17d8](../xterm-220-8bit/pairs/2026-12-20T025203Z-17d8.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/4f/4f189ed11fb89ba98990f1beb7343285de9930651395680440f23394e3214ec3.png" alt="Captured terminal output" width="240"> | [2026-12-20T025203Z-17d8](../xterm-220-8bit/pairs/2026-12-20T025203Z-17d8.tar.zst) |

## Declared diagnostic; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Arrow keys switch their reports](../../library/dec-vt100/keyboard/decckm-selects-cursor-encoding/README.md) · demo <sub>draft</sub> | pass ×2 | input bytes `ESC O A ESC O B ESC O C ESC O D [hex: 1B 4F 41 1B 4F 42 1B 4F 43 1B 4F 44] (gui)` | <img src="../media/e8/e8d57597e1ddbf88f918e4a086e2005b618cd8e11b53cf94368cc33db9c2dfcb.png" alt="Captured terminal output" width="240"> | [2026-11-16T201310Z-e06c](../xterm-220-8bit/pairs/2026-11-16T201310Z-e06c.tar.zst) |
