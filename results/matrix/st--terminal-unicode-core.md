# st--terminal-unicode-core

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
| [Adding accents does not advance the cursor](../../library/terminal-unicode-core/width/clusters/README.md) · scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-16T214656Z-b991](../st/pairs/2026-11-16T214656Z-b991.tar.zst) |
| demo <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm | <img src="../media/39/39b99455fc464da9ce3644a6b81aac62f7089074c10b69b83eb43c5b0a6824b4.png" alt="Captured terminal output" width="240"> | [2026-11-16T200738Z-c719](../st/pairs/2026-11-16T200738Z-c719.tar.zst) |
| [The cluster switch reports off after disabling](../../library/terminal-unicode-core/width/disable/README.md) · demo <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm | <img src="../media/50/503b9ee141641c2a5ca6198bccc363b7b654f33efcf71e4eda5325695bbce3fe.png" alt="Captured terminal output" width="240"> | [2026-11-16T214629Z-8ea1](../st/pairs/2026-11-16T214629Z-8ea1.tar.zst) |
| scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-16T214522Z-7d98](../st/pairs/2026-11-16T214522Z-7d98.tar.zst) |
| [The cluster switch reports on after enabling](../../library/terminal-unicode-core/width/enable/README.md) · scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-16T214754Z-90b6](../st/pairs/2026-11-16T214754Z-90b6.tar.zst) |
| demo <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm | <img src="../media/34/3484c1c40a61ca5ef87b315e47e7325e058ee87ca69ad270105928fa645ec76e.png" alt="Captured terminal output" width="240"> | [2026-11-16T214724Z-6775](../st/pairs/2026-11-16T214724Z-6775.tar.zst) |
| [Moving back replaces a cluster instead of extending it](../../library/terminal-unicode-core/width/overwrite/README.md) · demo <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm | <img src="../media/b1/b1413499f207634734d465455c67dad08e60a7025f3dac278a8d28e9466e7c33.png" alt="Captured terminal output" width="240"> | [2026-11-16T214658Z-d80e](../st/pairs/2026-11-16T214658Z-d80e.tar.zst) |
| scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-16T214548Z-3dfd](../st/pairs/2026-11-16T214548Z-3dfd.tar.zst) |
| [Text presentation does not narrow a wide watch](../../library/terminal-unicode-core/width/vs15/README.md) · scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-16T214820Z-d382](../st/pairs/2026-11-16T214820Z-d382.tar.zst) |
| demo <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm | <img src="../media/b6/b6cb90bca6f252d196aa77d5acbe312f0057ce088b604d425a15ee27046edd7e.png" alt="Captured terminal output" width="240"> | [2026-11-16T214753Z-715e](../st/pairs/2026-11-16T214753Z-715e.tar.zst) |
| [Emoji presentation expands a heart to two cells](../../library/terminal-unicode-core/width/vs16/README.md) · demo <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm | <img src="../media/1b/1bcae93293fd4b7a80e1d4990a90699a2b4fbb944bb061257ee9f984b7175e91.png" alt="Captured terminal output" width="240"> | [2026-11-16T214727Z-97c6](../st/pairs/2026-11-16T214727Z-97c6.tar.zst) |
| scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-16T214613Z-c594](../st/pairs/2026-11-16T214613Z-c594.tar.zst) |
| [A joined emoji stays two cells wide](../../library/terminal-unicode-core/width/zwj/README.md) · scored <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-16T214845Z-a1d2](../st/pairs/2026-11-16T214845Z-a1d2.tar.zst) |
| demo <sub>draft</sub> | unobservable ×2 | no route: needs one of :decrqm | <img src="../media/87/8783607d18220b79f8f52f264a2da9a7659c928c1784359675e28947d7433924.png" alt="Captured terminal output" width="240"> | [2026-11-16T214821Z-0d40](../st/pairs/2026-11-16T214821Z-0d40.tar.zst) |
