# wezterm--dec-vt100

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Drawing boxes with the line-drawing characters](../../library/dec-vt100/charset/special-graphics-draws-lines/README.md) · demo <sub>verified-provisional</sub> | pass ×2 |  | <img src="../media/05/05b54eb682d29a1147d378de079f21e4695895e61443bf06cbf06b8e2b3ea87e.png" alt="Captured terminal output" width="240"> | [2026-12-21T043218Z-2250](../wezterm/pairs/2026-12-21T043218Z-2250.tar.zst) |
| [Jumping past the edge of the screen stops at the edge](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md) · demo <sub>Awaiting re-verification (recorded: verified)</sub> | fail ×2 | expected the cell at row 1, column 80 to hold “R”; the cell at row 1, column 80 held an empty cell; expected the cell at row 24, column 80 to hold “C”; the cell at row 24, column 80 held an empty cell | <img src="../media/54/548d8865c47fce46dd5ce4a6e55c98ae1717838fe418f6d443caa1cd2851fcc3.png" alt="Captured terminal output" width="240"> | [2026-12-21T092434Z-cd21](../wezterm/pairs/2026-12-21T092434Z-cd21.tar.zst) |
| [Saving and restoring the character set](../../library/dec-vt100/cursor/decsc-saves-character-set/README.md) · demo <sub>verified-provisional</sub> | pass ×2 |  | <img src="../media/dd/ddb5fff60dfe29b4b3b2895b694876adc8bd446cc6e23d1927c85c312bbbecd8.png" alt="Captured terminal output" width="240"> | [2026-12-21T043218Z-2250](../wezterm/pairs/2026-12-21T043218Z-2250.tar.zst) |
| [Two rows make one tall line](../../library/dec-vt100/rendering/decdhl-draws-two-halves/README.md) · glyph <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-19T150733Z-da60](../wezterm/pairs/2026-12-19T150733Z-da60.tar.zst) |
| [A line of wider letters](../../library/dec-vt100/rendering/decdwl-doubles-glyph-width/README.md) · glyph <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-19T150733Z-da60](../wezterm/pairs/2026-12-19T150733Z-da60.tar.zst) |
| [A wide line drawn at normal width again](../../library/dec-vt100/rendering/decswl-draws-single-width-again/README.md) · glyph <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T023510Z-0abc](../wezterm/pairs/2026-12-20T023510Z-0abc.tar.zst) |
| [An erased wide line drawn at normal width again](../../library/dec-vt100/rendering/erase-draws-single-width-again/README.md) · ed-two <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T023510Z-0abc](../wezterm/pairs/2026-12-20T023510Z-0abc.tar.zst) |
| ed-zero-from-above <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T023510Z-0abc](../wezterm/pairs/2026-12-20T023510Z-0abc.tar.zst) |
| [Asking the terminal where the cursor is](../../library/ecma-48/reports/cpr-reply/README.md) · answered <sub>verified</sub> | pass ×2 |  |  | [2026-12-21T092434Z-cd21](../wezterm/pairs/2026-12-21T092434Z-cd21.tar.zst) |
| home-is-one-one <sub>verified</sub> | pass ×2 |  |  | [2026-12-21T092434Z-cd21](../wezterm/pairs/2026-12-21T092434Z-cd21.tar.zst) |
| reports-position <sub>verified</sub> | pass ×2 |  |  | [2026-12-21T092434Z-cd21](../wezterm/pairs/2026-12-21T092434Z-cd21.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/db/db1355a6f81a80d44292211bb2a5f8671c6e99388bc3f083371d04f0a6d3b8a0.png" alt="Captured terminal output" width="240"> | [2026-12-21T092434Z-cd21](../wezterm/pairs/2026-12-21T092434Z-cd21.tar.zst) |
