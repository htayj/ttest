# wezterm-kitty-keyboard--dec-vt100

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [The British character set shows a pound sign for #](../../library/dec-vt100/charset/scs-uk-set-shows-pound/README.md) · pound <sub>verified-provisional</sub> | pass ×2 | Readback: screen grid |  | [2026-12-20T023707Z-cfc4](../wezterm-kitty-keyboard/pairs/2026-12-20T023707Z-cfc4.tar.zst) |
| demo <sub>verified-provisional</sub> | pass ×2 | Readback: screen grid | <img src="../media/bc/bc54031aba348c42fe30ca1e0cf77e4097cd2f81bdb4771002c326c96850ecad.png" alt="Captured terminal output" width="240"> | [2026-12-20T023707Z-cfc4](../wezterm-kitty-keyboard/pairs/2026-12-20T023707Z-cfc4.tar.zst) |
| [Drawing boxes with the line-drawing characters](../../library/dec-vt100/charset/special-graphics-draws-lines/README.md) · line-pieces <sub>verified-provisional</sub> | pass ×2 | Readback: screen grid |  | [2026-12-20T023707Z-cfc4](../wezterm-kitty-keyboard/pairs/2026-12-20T023707Z-cfc4.tar.zst) |
| ascii-unaffected <sub>verified-provisional</sub> | pass ×2 | Readback: screen grid |  | [2026-12-20T023707Z-cfc4](../wezterm-kitty-keyboard/pairs/2026-12-20T023707Z-cfc4.tar.zst) |
| [Saving and restoring the character set](../../library/dec-vt100/cursor/decsc-saves-character-set/README.md) · restores-line-drawing <sub>verified-provisional</sub> | pass ×2 | Readback: screen grid |  | [2026-12-20T023707Z-cfc4](../wezterm-kitty-keyboard/pairs/2026-12-20T023707Z-cfc4.tar.zst) |
| restores-ascii <sub>verified-provisional</sub> | pass ×2 | Readback: screen grid |  | [2026-12-20T023707Z-cfc4](../wezterm-kitty-keyboard/pairs/2026-12-20T023707Z-cfc4.tar.zst) |
| [Two rows make one tall line](../../library/dec-vt100/rendering/decdhl-draws-two-halves/README.md) · glyph <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T023707Z-cfc4](../wezterm-kitty-keyboard/pairs/2026-12-20T023707Z-cfc4.tar.zst) |
| [A line of wider letters](../../library/dec-vt100/rendering/decdwl-doubles-glyph-width/README.md) · glyph <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T023707Z-cfc4](../wezterm-kitty-keyboard/pairs/2026-12-20T023707Z-cfc4.tar.zst) |
| [A wide line drawn at normal width again](../../library/dec-vt100/rendering/decswl-draws-single-width-again/README.md) · glyph <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T023707Z-cfc4](../wezterm-kitty-keyboard/pairs/2026-12-20T023707Z-cfc4.tar.zst) |
| [An erased wide line drawn at normal width again](../../library/dec-vt100/rendering/erase-draws-single-width-again/README.md) · ed-two <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T023707Z-cfc4](../wezterm-kitty-keyboard/pairs/2026-12-20T023707Z-cfc4.tar.zst) |
| ed-zero-from-above <sub>draft</sub> | unobservable ×2 | no route: :glyph-scaled needs one of the eight UTF-8 xterm subjects |  | [2026-12-20T023707Z-cfc4](../wezterm-kitty-keyboard/pairs/2026-12-20T023707Z-cfc4.tar.zst) |
| [Asking the terminal where the cursor is](../../library/ecma-48/reports/cpr-reply/README.md) · answered <sub>verified</sub> | pass ×2 |  |  | [2026-12-20T023707Z-cfc4](../wezterm-kitty-keyboard/pairs/2026-12-20T023707Z-cfc4.tar.zst) |
| home-is-one-one <sub>verified</sub> | pass ×2 |  |  | [2026-12-20T023707Z-cfc4](../wezterm-kitty-keyboard/pairs/2026-12-20T023707Z-cfc4.tar.zst) |
| reports-position <sub>verified</sub> | pass ×2 |  |  | [2026-12-20T023707Z-cfc4](../wezterm-kitty-keyboard/pairs/2026-12-20T023707Z-cfc4.tar.zst) |
| demo <sub>verified</sub> | pass ×2 |  | <img src="../media/88/8856d2d578ca32329c3fc441ed4a75160ce8817c2694f87811921e6047c9ff4c.png" alt="Captured terminal output" width="240"> | [2026-12-20T023707Z-cfc4](../wezterm-kitty-keyboard/pairs/2026-12-20T023707Z-cfc4.tar.zst) |
