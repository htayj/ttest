# xterm-220-udk--terminal-unicode-core

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cell width: bounded sample agreement

Unicode 18.0.0; terminal Unicode version unknown. Of 330 candidates (budget 512), 286 are eligible for cell measurement and 44 are oracle-only. This selection contains 4 distinct samples. Categories overlap; these are numerical cursor advances, not a score for all Unicode.

| Standard | Category | Agree / observed | Observed / selected |
|---|---|---|---|
| terminal-unicode-core | emoji-zwj | 0 / 0 | 0 / 1 |
| terminal-unicode-core | multiple-marks | 0 / 0 | 0 / 1 |
| terminal-unicode-core | variation | 0 / 0 | 0 / 2 |

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Adding accents does not advance the cursor](../../library/terminal-unicode-core/width/clusters/README.md) · scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-17T190937Z-2a0b](../xterm-220-udk/pairs/2026-11-17T190937Z-2a0b/run.lisp) |
| demo <sub>draft</sub> | unobservable · visual-unconfirmed ×2 | no route: needs one of :decrqm | <img src="../xterm-220-udk/pairs/2026-11-17T191001Z-23ad/run.lisp.evidence/2026-11-17T191001Z-23ad/1/1/captures/terminal-unicode-core-width-clusters--demo.png" alt="Captured terminal output" width="240"> | [2026-11-17T191001Z-23ad](../xterm-220-udk/pairs/2026-11-17T191001Z-23ad/run.lisp) |
| [The cluster switch reports off after disabling](../../library/terminal-unicode-core/width/disable/README.md) · scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-17T191055Z-0787](../xterm-220-udk/pairs/2026-11-17T191055Z-0787/run.lisp) |
| demo <sub>draft</sub> | unobservable · visual-unconfirmed ×2 | no route: needs one of :decrqm | <img src="../xterm-220-udk/pairs/2026-11-17T191119Z-8e9b/run.lisp.evidence/2026-11-17T191119Z-8e9b/1/1/captures/terminal-unicode-core-width-disable--demo.png" alt="Captured terminal output" width="240"> | [2026-11-17T191119Z-8e9b](../xterm-220-udk/pairs/2026-11-17T191119Z-8e9b/run.lisp) |
| [The cluster switch reports on after enabling](../../library/terminal-unicode-core/width/enable/README.md) · scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-17T191144Z-f16f](../xterm-220-udk/pairs/2026-11-17T191144Z-f16f/run.lisp) |
| demo <sub>draft</sub> | unobservable · visual-unconfirmed ×2 | no route: needs one of :decrqm | <img src="../xterm-220-udk/pairs/2026-11-17T191207Z-d983/run.lisp.evidence/2026-11-17T191207Z-d983/1/1/captures/terminal-unicode-core-width-enable--demo.png" alt="Captured terminal output" width="240"> | [2026-11-17T191207Z-d983](../xterm-220-udk/pairs/2026-11-17T191207Z-d983/run.lisp) |
| [Moving back replaces a cluster instead of extending it](../../library/terminal-unicode-core/width/overwrite/README.md) · scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-17T191232Z-e987](../xterm-220-udk/pairs/2026-11-17T191232Z-e987/run.lisp) |
| demo <sub>draft</sub> | unobservable · visual-unconfirmed ×2 | no route: needs one of :decrqm | <img src="../xterm-220-udk/pairs/2026-11-17T191256Z-e2e0/run.lisp.evidence/2026-11-17T191256Z-e2e0/1/1/captures/terminal-unicode-core-width-overwrite--demo.png" alt="Captured terminal output" width="240"> | [2026-11-17T191256Z-e2e0](../xterm-220-udk/pairs/2026-11-17T191256Z-e2e0/run.lisp) |
| [Text presentation does not narrow a wide watch](../../library/terminal-unicode-core/width/vs15/README.md) · scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-17T191321Z-4519](../xterm-220-udk/pairs/2026-11-17T191321Z-4519/run.lisp) |
| demo <sub>draft</sub> | unobservable · visual-unconfirmed ×2 | no route: needs one of :decrqm | <img src="../xterm-220-udk/pairs/2026-11-17T191344Z-edcd/run.lisp.evidence/2026-11-17T191344Z-edcd/1/1/captures/terminal-unicode-core-width-vs15--demo.png" alt="Captured terminal output" width="240"> | [2026-11-17T191344Z-edcd](../xterm-220-udk/pairs/2026-11-17T191344Z-edcd/run.lisp) |
| [Emoji presentation expands a heart to two cells](../../library/terminal-unicode-core/width/vs16/README.md) · scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-17T191409Z-a0fb](../xterm-220-udk/pairs/2026-11-17T191409Z-a0fb/run.lisp) |
| demo <sub>draft</sub> | unobservable · visual-unconfirmed ×2 | no route: needs one of :decrqm | <img src="../xterm-220-udk/pairs/2026-11-17T191432Z-bf2f/run.lisp.evidence/2026-11-17T191432Z-bf2f/1/1/captures/terminal-unicode-core-width-vs16--demo.png" alt="Captured terminal output" width="240"> | [2026-11-17T191432Z-bf2f](../xterm-220-udk/pairs/2026-11-17T191432Z-bf2f/run.lisp) |
| [A joined emoji stays two cells wide](../../library/terminal-unicode-core/width/zwj/README.md) · scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-17T191457Z-b6ca](../xterm-220-udk/pairs/2026-11-17T191457Z-b6ca/run.lisp) |
| demo <sub>draft</sub> | unobservable · visual-unconfirmed ×2 | no route: needs one of :decrqm | <img src="../xterm-220-udk/pairs/2026-11-17T191521Z-9d16/run.lisp.evidence/2026-11-17T191521Z-9d16/1/1/captures/terminal-unicode-core-width-zwj--demo.png" alt="Captured terminal output" width="240"> | [2026-11-17T191521Z-9d16](../xterm-220-udk/pairs/2026-11-17T191521Z-9d16/run.lisp) |
