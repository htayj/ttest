# xterm-525--terminal-unicode-core

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Each generation link opens the original text scorecard for that selection.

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
| [Adding accents does not advance the cursor](../../library/terminal-unicode-core/width/clusters/README.md) · scored | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T053719Z-1db4](../xterm-525/pairs/2026-11-18T053719Z-1db4/run.lisp.card.txt) |
| demo | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T053745Z-5b7e](../xterm-525/pairs/2026-11-18T053745Z-5b7e/run.lisp.card.txt) |
| [The cluster switch reports off after disabling](../../library/terminal-unicode-core/width/disable/README.md) · scored | fail ×2 | expected `(:MODE (:DEC 2027) :SET)`; `(:MODE (:DEC 2027) :NOT-RECOGNISED 0)` |  | [2026-11-18T053810Z-cd7a](../xterm-525/pairs/2026-11-18T053810Z-cd7a/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected `(:MODE (:DEC 2027) :SET)`; `(:MODE (:DEC 2027) :NOT-RECOGNISED 0)` | <a href="../xterm-525/pairs/2026-11-18T053837Z-eef0/run.lisp.evidence/2026-11-18T053837Z-eef0/1/1/captures/terminal-unicode-core-width-disable--demo.png"><img src="../xterm-525/pairs/2026-11-18T053837Z-eef0/run.lisp.evidence/2026-11-18T053837Z-eef0/1/1/captures/terminal-unicode-core-width-disable--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T053837Z-eef0](../xterm-525/pairs/2026-11-18T053837Z-eef0/run.lisp.card.txt) |
| [The cluster switch reports on after enabling](../../library/terminal-unicode-core/width/enable/README.md) · scored | fail ×2 | expected `(:MODE (:DEC 2027) :SET)`; `(:MODE (:DEC 2027) :NOT-RECOGNISED 0)` |  | [2026-11-18T053902Z-6230](../xterm-525/pairs/2026-11-18T053902Z-6230/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected `(:MODE (:DEC 2027) :SET)`; `(:MODE (:DEC 2027) :NOT-RECOGNISED 0)` | <a href="../xterm-525/pairs/2026-11-18T053927Z-bd06/run.lisp.evidence/2026-11-18T053927Z-bd06/1/1/captures/terminal-unicode-core-width-enable--demo.png"><img src="../xterm-525/pairs/2026-11-18T053927Z-bd06/run.lisp.evidence/2026-11-18T053927Z-bd06/1/1/captures/terminal-unicode-core-width-enable--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T053927Z-bd06](../xterm-525/pairs/2026-11-18T053927Z-bd06/run.lisp.card.txt) |
| [Moving back replaces a cluster instead of extending it](../../library/terminal-unicode-core/width/overwrite/README.md) · scored | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T053955Z-c4ef](../xterm-525/pairs/2026-11-18T053955Z-c4ef/run.lisp.card.txt) |
| demo | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T054022Z-f63b](../xterm-525/pairs/2026-11-18T054022Z-f63b/run.lisp.card.txt) |
| [Text presentation does not narrow a wide watch](../../library/terminal-unicode-core/width/vs15/README.md) · scored | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T054048Z-b0db](../xterm-525/pairs/2026-11-18T054048Z-b0db/run.lisp.card.txt) |
| demo | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T054113Z-506b](../xterm-525/pairs/2026-11-18T054113Z-506b/run.lisp.card.txt) |
| [Emoji presentation expands a heart to two cells](../../library/terminal-unicode-core/width/vs16/README.md) · scored | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T054207Z-7623](../xterm-525/pairs/2026-11-18T054207Z-7623/run.lisp.card.txt) |
| demo | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T054234Z-0667](../xterm-525/pairs/2026-11-18T054234Z-0667/run.lisp.card.txt) |
| [A joined emoji stays two cells wide](../../library/terminal-unicode-core/width/zwj/README.md) · scored | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T054259Z-ed9f](../xterm-525/pairs/2026-11-18T054259Z-ed9f/run.lisp.card.txt) |
| demo | unsupported ×2 | detection: DECRQM says ?2027 is not recognised (0) |  | [2026-11-18T054324Z-3ad0](../xterm-525/pairs/2026-11-18T054324Z-3ad0/run.lisp.card.txt) |
