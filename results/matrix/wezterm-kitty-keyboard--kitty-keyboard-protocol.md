# wezterm-kitty-keyboard--kitty-keyboard-protocol

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [When a modifier reports itself](../../library/kitty-keyboard-protocol/keyboard/modifier-as-key/README.md) · scroll-lock <sub>draft</sub> | fail ×2 | expected the terminal to send `ESC [ 5 7 3 5 9 u`; it sent nothing · repeat: input bytes `(empty capture) (fail) [hex: ] (gui)` |  | [2026-11-27T140210Z-574a](../wezterm-kitty-keyboard/pairs/2026-11-27T140210Z-574a/run.lisp) |
