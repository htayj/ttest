# xterm-220-8bit--wcwidth-spec

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cell width: bounded sample agreement

Unicode 18.0.0; terminal Unicode version unknown. Of 330 candidates (budget 512), 286 are eligible for cell measurement and 44 are oracle-only. This selection contains 5 distinct samples. Categories overlap; these are numerical cursor advances, not a score for all Unicode.

| Standard | Category | Agree / observed | Observed / selected |
|---|---|---|---|
| wcwidth-spec | variation | 0 / 0 | 0 / 5 |

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · u000041-00fe0e <sub>draft</sub> | not-applicable ×2 | requires UTF-8 input; subject is configured for eight-bit input |  | [2026-11-28T075939Z-f714](../xterm-220-8bit/pairs/2026-11-28T075939Z-f714/run.lisp) |
| u00231a-00fe0e <sub>draft</sub> | not-applicable ×2 | requires UTF-8 input; subject is configured for eight-bit input |  | [2026-11-28T075939Z-f714](../xterm-220-8bit/pairs/2026-11-28T075939Z-f714/run.lisp) |
| u00263a-00fe0e <sub>draft</sub> | not-applicable ×2 | requires UTF-8 input; subject is configured for eight-bit input |  | [2026-11-28T075939Z-f714](../xterm-220-8bit/pairs/2026-11-28T075939Z-f714/run.lisp) |
| u002764-00fe0e <sub>draft</sub> | not-applicable ×2 | requires UTF-8 input; subject is configured for eight-bit input |  | [2026-11-28T075939Z-f714](../xterm-220-8bit/pairs/2026-11-28T075939Z-f714/run.lisp) |
| u01f600-00fe0e <sub>draft</sub> | not-applicable ×2 | requires UTF-8 input; subject is configured for eight-bit input |  | [2026-11-28T075939Z-f714](../xterm-220-8bit/pairs/2026-11-28T075939Z-f714/run.lisp) |
| demo <sub>draft</sub> | not-applicable ×2 | requires UTF-8 input; subject is configured for eight-bit input |  | [2026-11-28T075939Z-f714](../xterm-220-8bit/pairs/2026-11-28T075939Z-f714/run.lisp) |
