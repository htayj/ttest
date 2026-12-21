# st--dec-vt100

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [The British character set shows a pound sign for #](../../library/dec-vt100/charset/scs-uk-set-shows-pound/README.md) · pound <sub>verified-provisional</sub> | fail ×2 | expected row 3 to read “£1£”; row 3 read “#1#” |  | [2026-12-20T063758Z-5a96](../st/pairs/2026-12-20T063758Z-5a96.tar.zst) |
| demo <sub>verified-provisional</sub> | fail ×2 | expected row 6 to read “£1ABC”; row 6 read “#1ABC” | <img src="../media/f5/f506b89f8b4d45aa6017c9717ef6ed795d0fedfb1cbebf3b9083d92cfdebd46b.png" alt="Captured terminal output" width="240"> | [2026-12-20T063758Z-5a96](../st/pairs/2026-12-20T063758Z-5a96.tar.zst) |
| [Drawing boxes with the line-drawing characters](../../library/dec-vt100/charset/special-graphics-draws-lines/README.md) · line-pieces <sub>verified-provisional</sub> | pass ×2 | Readback: screen grid |  | [2026-12-20T063758Z-5a96](../st/pairs/2026-12-20T063758Z-5a96.tar.zst) |
| ascii-unaffected <sub>verified-provisional</sub> | fail ×2 | expected row 3 to read “ABC”; row 3 read “↑↓→” |  | [2026-12-20T063758Z-5a96](../st/pairs/2026-12-20T063758Z-5a96.tar.zst) |
| demo <sub>verified-provisional</sub> | pass ×2 |  | <img src="../media/61/614e820a852eedd2785ed996e119722d447e1d9d783f7ea66442ec2b15e46d42.png" alt="Captured terminal output" width="240"> | [2026-12-20T063758Z-5a96](../st/pairs/2026-12-20T063758Z-5a96.tar.zst) |
| [Saving and restoring the character set](../../library/dec-vt100/cursor/decsc-saves-character-set/README.md) · restores-line-drawing <sub>verified-provisional</sub> | fail ×2 | expected the cell at row 3, column 1 to hold “─”; the cell at row 3, column 1 held “q” |  | [2026-12-20T063758Z-5a96](../st/pairs/2026-12-20T063758Z-5a96.tar.zst) |
| restores-ascii <sub>verified-provisional</sub> | fail ×2 | expected the cell at row 3, column 1 to hold “q”; the cell at row 3, column 1 held “─” |  | [2026-12-20T063758Z-5a96](../st/pairs/2026-12-20T063758Z-5a96.tar.zst) |
| demo <sub>verified-provisional</sub> | fail ×2 | expected the cell at row 6, column 37 to hold “─”; the cell at row 6, column 37 held “q”; expected the cell at row 6, column 40 to hold “─”; the cell at row 6, column 40 held “q”; expected the cell at row 8, column 37 to hold “q”; the cell at row 8, column 37 held “─” | <img src="../media/ba/ba4a56e91adcff5e377ed0c0f4c4e2284df84104311bfe2c15dc5b0f0dbe1199.png" alt="Captured terminal output" width="240"> | [2026-12-20T063758Z-5a96](../st/pairs/2026-12-20T063758Z-5a96.tar.zst) |
| [Two rows make one tall line](../../library/dec-vt100/rendering/decdhl-draws-two-halves/README.md) · glyph <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T022253Z-21e4](../st/pairs/2026-12-20T022253Z-21e4.tar.zst) |
| [A line of wider letters](../../library/dec-vt100/rendering/decdwl-doubles-glyph-width/README.md) · glyph <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T022253Z-21e4](../st/pairs/2026-12-20T022253Z-21e4.tar.zst) |
| [A wide line drawn at normal width again](../../library/dec-vt100/rendering/decswl-draws-single-width-again/README.md) · glyph <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T022253Z-21e4](../st/pairs/2026-12-20T022253Z-21e4.tar.zst) |
| [An erased wide line drawn at normal width again](../../library/dec-vt100/rendering/erase-draws-single-width-again/README.md) · ed-two <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T022253Z-21e4](../st/pairs/2026-12-20T022253Z-21e4.tar.zst) |
| ed-zero-from-above <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T022253Z-21e4](../st/pairs/2026-12-20T022253Z-21e4.tar.zst) |
| [Asking the terminal where the cursor is](../../library/ecma-48/reports/cpr-reply/README.md) · answered <sub>verified</sub> | pass ×2 |  |  | [2026-12-20T063758Z-5a96](../st/pairs/2026-12-20T063758Z-5a96.tar.zst) |
| home-is-one-one <sub>verified</sub> | pass ×2 |  |  | [2026-12-20T063758Z-5a96](../st/pairs/2026-12-20T063758Z-5a96.tar.zst) |
| reports-position <sub>verified</sub> | pass ×2 |  |  | [2026-12-20T063758Z-5a96](../st/pairs/2026-12-20T063758Z-5a96.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/b1/b133452f19883f9bc8d8715be12957116d23d1573c35a0cdff9d5de398456f2a.png" alt="Captured terminal output" width="240"> | [2026-12-20T063758Z-5a96](../st/pairs/2026-12-20T063758Z-5a96.tar.zst) |
