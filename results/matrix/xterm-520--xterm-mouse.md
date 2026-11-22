# xterm-520--xterm-mouse

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Asking to be told when the window gains or loses focus](../../library/xterm-mouse/modes/focus-event-mode-is-stored/README.md) · stored <sub>verified</sub> | pass ×2 |  |  | [2026-11-18T190443Z-cc4f](../xterm-520/pairs/2026-11-18T190443Z-cc4f/run.lisp) |
| demo <sub>verified</sub> | pass · visual-unconfirmed ×2 |  | <a href="../xterm-520/pairs/2026-11-18T190507Z-9a31/run.lisp.evidence/2026-11-18T190507Z-9a31/1/1/captures/xterm-mouse-modes-focus-event-mode-is-stored--demo.png"><img src="../xterm-520/pairs/2026-11-18T190507Z-9a31/run.lisp.evidence/2026-11-18T190507Z-9a31/1/1/captures/xterm-mouse-modes-focus-event-mode-is-stored--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T190507Z-9a31](../xterm-520/pairs/2026-11-18T190507Z-9a31/run.lisp) |
| [Choosing how mouse reports are spelled](../../library/xterm-mouse/modes/mouse-encodings-are-mutually-exclusive/README.md) · sgr-stored <sub>verified</sub> | pass ×2 |  |  | [2026-11-18T190328Z-69e5](../xterm-520/pairs/2026-11-18T190328Z-69e5/run.lisp) |
| urxvt-replaces-sgr <sub>verified</sub> | pass ×2 |  |  | [2026-11-18T190352Z-3c21](../xterm-520/pairs/2026-11-18T190352Z-3c21/run.lisp) |
| demo <sub>verified</sub> | pass · visual-unconfirmed ×2 |  | <a href="../xterm-520/pairs/2026-11-18T190417Z-1f26/run.lisp.evidence/2026-11-18T190417Z-1f26/1/1/captures/xterm-mouse-modes-mouse-encodings-are-mutually-exclusive--demo.png"><img src="../xterm-520/pairs/2026-11-18T190417Z-1f26/run.lisp.evidence/2026-11-18T190417Z-1f26/1/1/captures/xterm-mouse-modes-mouse-encodings-are-mutually-exclusive--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T190417Z-1f26](../xterm-520/pairs/2026-11-18T190417Z-1f26/run.lisp) |
| [Only one kind of mouse reporting at a time](../../library/xterm-mouse/modes/mouse-protocols-are-mutually-exclusive/README.md) · button-then-motion <sub>verified</sub> | pass ×2 |  |  | [2026-11-18T190213Z-bfbc](../xterm-520/pairs/2026-11-18T190213Z-bfbc/run.lisp) |
| motion-then-any <sub>verified</sub> | pass ×2 |  |  | [2026-11-18T190237Z-b09a](../xterm-520/pairs/2026-11-18T190237Z-b09a/run.lisp) |
| demo <sub>verified</sub> | pass · visual-unconfirmed ×2 |  | <a href="../xterm-520/pairs/2026-11-18T190302Z-e27e/run.lisp.evidence/2026-11-18T190302Z-e27e/1/1/captures/xterm-mouse-modes-mouse-protocols-are-mutually-exclusive--demo.png"><img src="../xterm-520/pairs/2026-11-18T190302Z-e27e/run.lisp.evidence/2026-11-18T190302Z-e27e/1/1/captures/xterm-mouse-modes-mouse-protocols-are-mutually-exclusive--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T190302Z-e27e](../xterm-520/pairs/2026-11-18T190302Z-e27e/run.lisp) |
| [Turning mouse reporting on and off](../../library/xterm-mouse/modes/mouse-tracking-modes-are-stored/README.md) · button-tracking <sub>verified</sub> | pass ×2 |  |  | [2026-11-18T190035Z-e593](../xterm-520/pairs/2026-11-18T190035Z-e593/run.lisp) |
| button-motion <sub>verified</sub> | pass ×2 |  |  | [2026-11-18T190059Z-94cf](../xterm-520/pairs/2026-11-18T190059Z-94cf/run.lisp) |
| any-motion <sub>verified</sub> | pass ×2 |  |  | [2026-11-18T190123Z-1757](../xterm-520/pairs/2026-11-18T190123Z-1757/run.lisp) |
| demo <sub>verified</sub> | pass · visual-unconfirmed ×2 |  | <a href="../xterm-520/pairs/2026-11-18T190147Z-b3fd/run.lisp.evidence/2026-11-18T190147Z-b3fd/1/1/captures/xterm-mouse-modes-mouse-tracking-modes-are-stored--demo.png"><img src="../xterm-520/pairs/2026-11-18T190147Z-b3fd/run.lisp.evidence/2026-11-18T190147Z-b3fd/1/1/captures/xterm-mouse-modes-mouse-tracking-modes-are-stored--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T190147Z-b3fd](../xterm-520/pairs/2026-11-18T190147Z-b3fd/run.lisp) |
