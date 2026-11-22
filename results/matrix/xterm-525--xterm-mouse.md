# xterm-525--xterm-mouse

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Asking to be told when the window gains or loses focus](../../library/xterm-mouse/modes/focus-event-mode-is-stored/README.md) · stored <sub>verified</sub> | pass ×2 |  |  | [2026-11-18T210655Z-2f29](../xterm-525/pairs/2026-11-18T210655Z-2f29/run.lisp) |
| demo <sub>verified</sub> | pass · visual-unconfirmed ×2 |  | <a href="../xterm-525/pairs/2026-11-18T210720Z-ac6f/run.lisp.evidence/2026-11-18T210720Z-ac6f/1/1/captures/xterm-mouse-modes-focus-event-mode-is-stored--demo.png"><img src="../xterm-525/pairs/2026-11-18T210720Z-ac6f/run.lisp.evidence/2026-11-18T210720Z-ac6f/1/1/captures/xterm-mouse-modes-focus-event-mode-is-stored--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T210720Z-ac6f](../xterm-525/pairs/2026-11-18T210720Z-ac6f/run.lisp) |
| [Choosing how mouse reports are spelled](../../library/xterm-mouse/modes/mouse-encodings-are-mutually-exclusive/README.md) · sgr-stored <sub>verified</sub> | pass ×2 |  |  | [2026-11-18T210541Z-3d67](../xterm-525/pairs/2026-11-18T210541Z-3d67/run.lisp) |
| urxvt-replaces-sgr <sub>verified</sub> | pass ×2 |  |  | [2026-11-18T210606Z-e7a3](../xterm-525/pairs/2026-11-18T210606Z-e7a3/run.lisp) |
| demo <sub>verified</sub> | pass · visual-unconfirmed ×2 |  | <a href="../xterm-525/pairs/2026-11-18T210630Z-57d2/run.lisp.evidence/2026-11-18T210630Z-57d2/1/1/captures/xterm-mouse-modes-mouse-encodings-are-mutually-exclusive--demo.png"><img src="../xterm-525/pairs/2026-11-18T210630Z-57d2/run.lisp.evidence/2026-11-18T210630Z-57d2/1/1/captures/xterm-mouse-modes-mouse-encodings-are-mutually-exclusive--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T210630Z-57d2](../xterm-525/pairs/2026-11-18T210630Z-57d2/run.lisp) |
| [Only one kind of mouse reporting at a time](../../library/xterm-mouse/modes/mouse-protocols-are-mutually-exclusive/README.md) · button-then-motion <sub>verified</sub> | pass ×2 |  |  | [2026-11-18T210427Z-f006](../xterm-525/pairs/2026-11-18T210427Z-f006/run.lisp) |
| motion-then-any <sub>verified</sub> | pass ×2 |  |  | [2026-11-18T210451Z-fedc](../xterm-525/pairs/2026-11-18T210451Z-fedc/run.lisp) |
| demo <sub>verified</sub> | pass · visual-unconfirmed ×2 |  | <a href="../xterm-525/pairs/2026-11-18T210515Z-4957/run.lisp.evidence/2026-11-18T210515Z-4957/1/1/captures/xterm-mouse-modes-mouse-protocols-are-mutually-exclusive--demo.png"><img src="../xterm-525/pairs/2026-11-18T210515Z-4957/run.lisp.evidence/2026-11-18T210515Z-4957/1/1/captures/xterm-mouse-modes-mouse-protocols-are-mutually-exclusive--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T210515Z-4957](../xterm-525/pairs/2026-11-18T210515Z-4957/run.lisp) |
| [Turning mouse reporting on and off](../../library/xterm-mouse/modes/mouse-tracking-modes-are-stored/README.md) · button-tracking <sub>verified</sub> | pass ×2 |  |  | [2026-11-18T210249Z-578b](../xterm-525/pairs/2026-11-18T210249Z-578b/run.lisp) |
| button-motion <sub>verified</sub> | pass ×2 |  |  | [2026-11-18T210313Z-90b1](../xterm-525/pairs/2026-11-18T210313Z-90b1/run.lisp) |
| any-motion <sub>verified</sub> | pass ×2 |  |  | [2026-11-18T210337Z-f567](../xterm-525/pairs/2026-11-18T210337Z-f567/run.lisp) |
| demo <sub>verified</sub> | pass · visual-unconfirmed ×2 |  | <a href="../xterm-525/pairs/2026-11-18T210402Z-1239/run.lisp.evidence/2026-11-18T210402Z-1239/1/1/captures/xterm-mouse-modes-mouse-tracking-modes-are-stored--demo.png"><img src="../xterm-525/pairs/2026-11-18T210402Z-1239/run.lisp.evidence/2026-11-18T210402Z-1239/1/1/captures/xterm-mouse-modes-mouse-tracking-modes-are-stored--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T210402Z-1239](../xterm-525/pairs/2026-11-18T210402Z-1239/run.lisp) |
