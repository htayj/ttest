# kitty--dec-vt100

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Drawing boxes with the line-drawing characters](../../library/dec-vt100/charset/special-graphics-draws-lines/README.md) · demo <sub>verified-provisional</sub> | pass ×2 |  | <img src="../media/d7/d71a6e801cc726f956d92e99ed0b8e480ddda0f9168efac50740dbeef2075166.png" alt="Captured terminal output" width="240"> | [2026-12-21T043035Z-3ad3](../kitty/pairs/2026-12-21T043035Z-3ad3.tar.zst) |
| [Saving and restoring the character set](../../library/dec-vt100/cursor/decsc-saves-character-set/README.md) · demo <sub>verified-provisional</sub> | pass ×2 |  | <img src="../media/1e/1edafe1f18ea0493dc32d4df4a8a340a739dc87c0e149716d36e384eb525563a.png" alt="Captured terminal output" width="240"> | [2026-12-21T043035Z-3ad3](../kitty/pairs/2026-12-21T043035Z-3ad3.tar.zst) |
| [Two rows make one tall line](../../library/dec-vt100/rendering/decdhl-draws-two-halves/README.md) · glyph <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-19T150525Z-9398](../kitty/pairs/2026-12-19T150525Z-9398.tar.zst) |
| [A line of wider letters](../../library/dec-vt100/rendering/decdwl-doubles-glyph-width/README.md) · glyph <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-19T150525Z-9398](../kitty/pairs/2026-12-19T150525Z-9398.tar.zst) |
| [A wide line drawn at normal width again](../../library/dec-vt100/rendering/decswl-draws-single-width-again/README.md) · glyph <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T021802Z-c690](../kitty/pairs/2026-12-20T021802Z-c690.tar.zst) |
| [An erased wide line drawn at normal width again](../../library/dec-vt100/rendering/erase-draws-single-width-again/README.md) · ed-two <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T021802Z-c690](../kitty/pairs/2026-12-20T021802Z-c690.tar.zst) |
| ed-zero-from-above <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T021802Z-c690](../kitty/pairs/2026-12-20T021802Z-c690.tar.zst) |
| [Asking the terminal where the cursor is](../../library/ecma-48/reports/cpr-reply/README.md) · answered <sub>verified</sub> | pass ×2 |  |  | [2026-12-21T043035Z-3ad3](../kitty/pairs/2026-12-21T043035Z-3ad3.tar.zst) |
| home-is-one-one <sub>verified</sub> | pass ×2 |  |  | [2026-12-21T043035Z-3ad3](../kitty/pairs/2026-12-21T043035Z-3ad3.tar.zst) |
| reports-position <sub>verified</sub> | pass ×2 |  |  | [2026-12-21T043035Z-3ad3](../kitty/pairs/2026-12-21T043035Z-3ad3.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/97/97263c476846e689fe20ebbc309dcc62930511dabfe3be82a2f73773a8ada677.png" alt="Captured terminal output" width="240"> | [2026-12-21T043035Z-3ad3](../kitty/pairs/2026-12-21T043035Z-3ad3.tar.zst) |
