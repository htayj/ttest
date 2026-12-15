# xterm-102--terminal-unicode-core

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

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
| [Adding accents does not advance the cursor](../../library/terminal-unicode-core/width/clusters/README.md) · demo <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm | <img src="../media/d8/d807f0a78bae03e30d69f635ba8d9713ea2b996bdb8546ae02bc4da571394dd8.png" alt="Captured terminal output" width="240"> | [2026-11-17T144641Z-f413](../xterm-102/pairs/2026-11-17T144641Z-f413.tar.zst) |
| scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-17T144617Z-e8ae](../xterm-102/pairs/2026-11-17T144617Z-e8ae.tar.zst) |
| [The cluster switch reports off after disabling](../../library/terminal-unicode-core/width/disable/README.md) · demo <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm | <img src="../media/7e/7e75db85ff2ecbee22e38ffd7d8b4a76e2d103dcba59756b648b47d8aaba5ac0.png" alt="Captured terminal output" width="240"> | [2026-11-17T144730Z-497b](../xterm-102/pairs/2026-11-17T144730Z-497b.tar.zst) |
| scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-17T144707Z-a73b](../xterm-102/pairs/2026-11-17T144707Z-a73b.tar.zst) |
| [The cluster switch reports on after enabling](../../library/terminal-unicode-core/width/enable/README.md) · demo <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm | <img src="../media/33/33cfb92a04830f840d01bdfef3226a6c3e4d9ce894f6ff913e5bc4f6cb69a54d.png" alt="Captured terminal output" width="240"> | [2026-11-17T144820Z-aa03](../xterm-102/pairs/2026-11-17T144820Z-aa03.tar.zst) |
| scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-17T144756Z-4861](../xterm-102/pairs/2026-11-17T144756Z-4861.tar.zst) |
| [Moving back replaces a cluster instead of extending it](../../library/terminal-unicode-core/width/overwrite/README.md) · demo <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm | <img src="../media/1c/1cf258171ae687e8896f19ad81dc5e6bd7bbee00c5820673ed686cc488b4e6cf.png" alt="Captured terminal output" width="240"> | [2026-11-17T144908Z-f063](../xterm-102/pairs/2026-11-17T144908Z-f063.tar.zst) |
| scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-17T144845Z-9829](../xterm-102/pairs/2026-11-17T144845Z-9829.tar.zst) |
| [Text presentation does not narrow a wide watch](../../library/terminal-unicode-core/width/vs15/README.md) · demo <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm | <img src="../media/78/78733faace63d9cfae0bed366d2bd4293f5efe3485c5a83ee3008d211a589f45.png" alt="Captured terminal output" width="240"> | [2026-11-17T144958Z-cce9](../xterm-102/pairs/2026-11-17T144958Z-cce9.tar.zst) |
| scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-17T144934Z-1dcc](../xterm-102/pairs/2026-11-17T144934Z-1dcc.tar.zst) |
| [Emoji presentation expands a heart to two cells](../../library/terminal-unicode-core/width/vs16/README.md) · demo <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm | <img src="../media/d0/d0466350850bfcf48e1b042b8a02a61c1a02832bd3ff3050a4e5137c09a635ff.png" alt="Captured terminal output" width="240"> | [2026-11-17T145047Z-3571](../xterm-102/pairs/2026-11-17T145047Z-3571.tar.zst) |
| scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-17T145024Z-7d56](../xterm-102/pairs/2026-11-17T145024Z-7d56.tar.zst) |
| [A joined emoji stays two cells wide](../../library/terminal-unicode-core/width/zwj/README.md) · demo <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm | <img src="../media/c1/c1cc81adb6c9b8f043f85fe2dfcc5a73bbcae0902a3b2a930af68787f15c014c.png" alt="Captured terminal output" width="240"> | [2026-11-17T145137Z-64c6](../xterm-102/pairs/2026-11-17T145137Z-64c6.tar.zst) |
| scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-17T145112Z-541f](../xterm-102/pairs/2026-11-17T145112Z-541f.tar.zst) |
