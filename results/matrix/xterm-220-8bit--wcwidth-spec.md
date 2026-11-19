# xterm-220-8bit--wcwidth-spec

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links on the site show the primary run scored with current rule statuses. In the repository they open the raw results of that run.

## Cell width: bounded sample agreement

Unicode 18.0.0; terminal Unicode version unknown. Of 330 candidates (budget 512), 286 are eligible for cell measurement and 44 are oracle-only. This selection contains 1 distinct samples. Categories overlap; these are numerical cursor advances, not a score for all Unicode.

| Standard | Category | Agree / observed | Observed / selected |
|---|---|---|---|
| wcwidth-spec | variation | 0 / 0 | 0 / 1 |

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · demo <sub>draft</sub> | unobservable · visual-unconfirmed ×2 | Observed advance: unobservable cells; mode 2027: 0 | <a href="../xterm-220-8bit/pairs/2026-11-17T144349Z-2327/run.lisp.evidence/2026-11-17T144349Z-2327/1/1/captures/wcwidth-spec-width-vs15--demo.png"><img src="../xterm-220-8bit/pairs/2026-11-17T144349Z-2327/run.lisp.evidence/2026-11-17T144349Z-2327/1/1/captures/wcwidth-spec-width-vs15--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T144349Z-2327](../xterm-220-8bit/pairs/2026-11-17T144349Z-2327/run.lisp) |
