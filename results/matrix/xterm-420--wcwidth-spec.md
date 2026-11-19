# xterm-420--wcwidth-spec

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links on the site show the primary run scored with current rule statuses. In the repository they open the raw results of that run.

## Cell width: bounded sample agreement

Unicode 18.0.0; terminal Unicode version unknown. Of 330 candidates (budget 512), 286 are eligible for cell measurement and 44 are oracle-only. This selection contains 286 distinct samples. Categories overlap; these are numerical cursor advances, not a score for all Unicode.

| Standard | Category | Agree / observed | Observed / selected |
|---|---|---|---|
| wcwidth-spec | ASCII | 95 / 95 | 95 / 95 |
| wcwidth-spec | Age:18.0 | 9 / 12 | 12 / 12 |
| wcwidth-spec | Default\_Ignorable\_Code\_Point | 1 / 1 | 1 / 1 |
| wcwidth-spec | EAW:A | 12 / 12 | 12 / 12 |
| wcwidth-spec | EAW:F | 12 / 12 | 12 / 12 |
| wcwidth-spec | EAW:H | 11 / 11 | 11 / 11 |
| wcwidth-spec | EAW:N | 12 / 12 | 12 / 12 |
| wcwidth-spec | EAW:Na | 12 / 12 | 12 / 12 |
| wcwidth-spec | EAW:W | 11 / 11 | 11 / 11 |
| wcwidth-spec | Emoji-18.0 | 0 / 9 | 9 / 9 |
| wcwidth-spec | Emoji\_Modifier | 2 / 2 | 2 / 2 |
| wcwidth-spec | Emoji\_Modifier\_Base | 12 / 12 | 12 / 12 |
| wcwidth-spec | GC:Cf | 1 / 1 | 1 / 1 |
| wcwidth-spec | GC:Mc | 0 / 12 | 12 / 12 |
| wcwidth-spec | GC:Me | 9 / 9 | 9 / 9 |
| wcwidth-spec | GC:Mn | 12 / 12 | 12 / 12 |
| wcwidth-spec | ISC:Consonant | 12 / 12 | 12 / 12 |
| wcwidth-spec | ISC:Virama | 11 / 12 | 12 / 12 |
| wcwidth-spec | base-mark | 1 / 1 | 1 / 1 |
| wcwidth-spec | boundary | 10 / 11 | 11 / 11 |
| wcwidth-spec | emoji-zwj | 0 / 1 | 1 / 1 |
| wcwidth-spec | hangul | 1 / 1 | 1 / 1 |
| wcwidth-spec | indic | 8 / 8 | 8 / 8 |
| wcwidth-spec | isolated-mark | 1 / 1 | 1 / 1 |
| wcwidth-spec | modifier | 0 / 1 | 1 / 1 |
| wcwidth-spec | modifier-without-base | 1 / 1 | 1 / 1 |
| wcwidth-spec | multiple-marks | 1 / 1 | 1 / 1 |
| wcwidth-spec | regional-indicator | 2 / 4 | 4 / 4 |
| wcwidth-spec | variation | 7 / 10 | 10 / 10 |

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · u0000ad <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T001416Z-e536](../xterm-420/pairs/2026-11-18T001416Z-e536/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-420/pairs/2026-11-18T001444Z-8cd0/run.lisp.evidence/2026-11-18T001444Z-8cd0/1/1/captures/wcwidth-spec-width-exceptions--demo.png"><img src="../xterm-420/pairs/2026-11-18T001444Z-8cd0/run.lisp.evidence/2026-11-18T001444Z-8cd0/1/1/captures/wcwidth-spec-width-exceptions--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T001444Z-8cd0](../xterm-420/pairs/2026-11-18T001444Z-8cd0/run.lisp) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · u001100-001161-0011a8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T001540Z-08b9](../xterm-420/pairs/2026-11-18T001540Z-08b9/run.lisp) |
| u00115f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T001606Z-ce5b](../xterm-420/pairs/2026-11-18T001606Z-ce5b/run.lisp) |
| u001160 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T001632Z-bfa9](../xterm-420/pairs/2026-11-18T001632Z-bfa9/run.lisp) |
| u0011ff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T001658Z-d18c](../xterm-420/pairs/2026-11-18T001658Z-d18c/run.lisp) |
| u00d7b0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T001724Z-7330](../xterm-420/pairs/2026-11-18T001724Z-7330/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-420/pairs/2026-11-18T001751Z-a03b/run.lisp.evidence/2026-11-18T001751Z-a03b/1/1/captures/wcwidth-spec-width-hangul--demo.png"><img src="../xterm-420/pairs/2026-11-18T001751Z-a03b/run.lisp.evidence/2026-11-18T001751Z-a03b/1/1/captures/wcwidth-spec-width-hangul--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T001751Z-a03b](../xterm-420/pairs/2026-11-18T001751Z-a03b/run.lisp) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · u000915-00093c-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T001820Z-ccdc](../xterm-420/pairs/2026-11-18T001820Z-ccdc/run.lisp) |
| u000915-00093c-00094d-00200d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T001846Z-f450](../xterm-420/pairs/2026-11-18T001846Z-f450/run.lisp) |
| u000915-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T001913Z-a946](../xterm-420/pairs/2026-11-18T001913Z-a946/run.lisp) |
| u000915-00094d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T001938Z-438b](../xterm-420/pairs/2026-11-18T001938Z-438b/run.lisp) |
| u000915-00094d-00200c-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T002102Z-f271](../xterm-420/pairs/2026-11-18T002102Z-f271/run.lisp) |
| u000b95-000bcd-000b95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T002128Z-c57c](../xterm-420/pairs/2026-11-18T002128Z-c57c/run.lisp) |
| u000c95-000ccd-000c95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T002152Z-edc0](../xterm-420/pairs/2026-11-18T002152Z-edc0/run.lisp) |
| u000d9a-000dca-000d9a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T002218Z-7bde](../xterm-420/pairs/2026-11-18T002218Z-7bde/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-420/pairs/2026-11-18T002243Z-2a63/run.lisp.evidence/2026-11-18T002243Z-2a63/1/1/captures/wcwidth-spec-width-indic--demo.png"><img src="../xterm-420/pairs/2026-11-18T002243Z-2a63/run.lisp.evidence/2026-11-18T002243Z-2a63/1/1/captures/wcwidth-spec-width-indic--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T002243Z-2a63](../xterm-420/pairs/2026-11-18T002243Z-2a63/run.lisp) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · latin-combining-acute <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T002311Z-1bc2](../xterm-420/pairs/2026-11-18T002311Z-1bc2/run.lisp) |
| u000061-000301-000308 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T002407Z-056f](../xterm-420/pairs/2026-11-18T002407Z-056f/run.lisp) |
| u000301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T002501Z-be0a](../xterm-420/pairs/2026-11-18T002501Z-be0a/run.lisp) |
| u000488 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T002527Z-927c](../xterm-420/pairs/2026-11-18T002527Z-927c/run.lisp) |
| u000489 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T002552Z-28fb](../xterm-420/pairs/2026-11-18T002552Z-28fb/run.lisp) |
| u000670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T002617Z-d6c1](../xterm-420/pairs/2026-11-18T002617Z-d6c1/run.lisp) |
| u0009cd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T002644Z-c907](../xterm-420/pairs/2026-11-18T002644Z-c907/run.lisp) |
| u000acd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T002809Z-df66](../xterm-420/pairs/2026-11-18T002809Z-df66/run.lisp) |
| u000b63 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T002836Z-e21e](../xterm-420/pairs/2026-11-18T002836Z-e21e/run.lisp) |
| u000bcd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T002931Z-393e](../xterm-420/pairs/2026-11-18T002931Z-393e/run.lisp) |
| u000c4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T002957Z-effc](../xterm-420/pairs/2026-11-18T002957Z-effc/run.lisp) |
| u000d41 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003024Z-dda2](../xterm-420/pairs/2026-11-18T003024Z-dda2/run.lisp) |
| u000d4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003051Z-35b4](../xterm-420/pairs/2026-11-18T003051Z-35b4/run.lisp) |
| u001074 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003120Z-b716](../xterm-420/pairs/2026-11-18T003120Z-b716/run.lisp) |
| u001086 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003150Z-3fc3](../xterm-420/pairs/2026-11-18T003150Z-3fc3/run.lisp) |
| u001752 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003216Z-c058](../xterm-420/pairs/2026-11-18T003216Z-c058/run.lisp) |
| u001abe <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003310Z-bc2f](../xterm-420/pairs/2026-11-18T003310Z-bc2f/run.lisp) |
| u001ade <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T003336Z-d5b8](../xterm-420/pairs/2026-11-18T003336Z-d5b8/run.lisp) |
| u001aec <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T003402Z-a647](../xterm-420/pairs/2026-11-18T003402Z-a647/run.lisp) |
| u001b73 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003526Z-36de](../xterm-420/pairs/2026-11-18T003526Z-36de/run.lisp) |
| u001dff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003552Z-8784](../xterm-420/pairs/2026-11-18T003552Z-8784/run.lisp) |
| u0020dd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003748Z-7f8e](../xterm-420/pairs/2026-11-18T003748Z-7f8e/run.lisp) |
| u0020e0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003844Z-4759](../xterm-420/pairs/2026-11-18T003844Z-4759/run.lisp) |
| u0020e2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003939Z-62eb](../xterm-420/pairs/2026-11-18T003939Z-62eb/run.lisp) |
| u0020e4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004034Z-11d9](../xterm-420/pairs/2026-11-18T004034Z-11d9/run.lisp) |
| u00a670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004100Z-0114](../xterm-420/pairs/2026-11-18T004100Z-0114/run.lisp) |
| u00a672 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004158Z-83fc](../xterm-420/pairs/2026-11-18T004158Z-83fc/run.lisp) |
| u00a8c4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004253Z-d080](../xterm-420/pairs/2026-11-18T004253Z-d080/run.lisp) |
| u010a06 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004320Z-7eb4](../xterm-420/pairs/2026-11-18T004320Z-7eb4/run.lisp) |
| u011046 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004345Z-1332](../xterm-420/pairs/2026-11-18T004345Z-1332/run.lisp) |
| u0110b9 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004442Z-99b2](../xterm-420/pairs/2026-11-18T004442Z-99b2/run.lisp) |
| u011301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004609Z-9c50](../xterm-420/pairs/2026-11-18T004609Z-9c50/run.lisp) |
| u011442 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004635Z-5c0e](../xterm-420/pairs/2026-11-18T004635Z-5c0e/run.lisp) |
| u0114c2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004701Z-9e2b](../xterm-420/pairs/2026-11-18T004701Z-9e2b/run.lisp) |
| u011839 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004727Z-8feb](../xterm-420/pairs/2026-11-18T004727Z-8feb/run.lisp) |
| u011cb2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004753Z-b6cd](../xterm-420/pairs/2026-11-18T004753Z-b6cd/run.lisp) |
| u011df0 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T004818Z-3792](../xterm-420/pairs/2026-11-18T004818Z-3792/run.lisp) |
| u01da3b <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004846Z-ef4b](../xterm-420/pairs/2026-11-18T004846Z-ef4b/run.lisp) |
| u01e08f <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004913Z-d3b6](../xterm-420/pairs/2026-11-18T004913Z-d3b6/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-420/pairs/2026-11-18T004940Z-1169/run.lisp.evidence/2026-11-18T004940Z-1169/1/1/captures/wcwidth-spec-width-marks--demo.png"><img src="../xterm-420/pairs/2026-11-18T004940Z-1169/run.lisp.evidence/2026-11-18T004940Z-1169/1/1/captures/wcwidth-spec-width-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T004940Z-1169](../xterm-420/pairs/2026-11-18T004940Z-1169/run.lisp) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · u000041-01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-18T005039Z-c1ff](../xterm-420/pairs/2026-11-18T005039Z-c1ff/run.lisp) |
| u01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T005104Z-b4d5](../xterm-420/pairs/2026-11-18T005104Z-b4d5/run.lisp) |
| u01f3ff <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T005130Z-99e3](../xterm-420/pairs/2026-11-18T005130Z-99e3/run.lisp) |
| u01f44d-01f3fb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-18T005155Z-8436](../xterm-420/pairs/2026-11-18T005155Z-8436/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../xterm-420/pairs/2026-11-18T005220Z-bc50/run.lisp.evidence/2026-11-18T005220Z-bc50/1/1/captures/wcwidth-spec-width-modifiers--demo.png"><img src="../xterm-420/pairs/2026-11-18T005220Z-bc50/run.lisp.evidence/2026-11-18T005220Z-bc50/1/1/captures/wcwidth-spec-width-modifiers--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T005220Z-bc50](../xterm-420/pairs/2026-11-18T005220Z-bc50/run.lisp) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · u000020 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005247Z-6a2a](../xterm-420/pairs/2026-11-18T005247Z-6a2a/run.lisp) |
| u000021 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005313Z-becc](../xterm-420/pairs/2026-11-18T005313Z-becc/run.lisp) |
| u000022 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005338Z-bdc2](../xterm-420/pairs/2026-11-18T005338Z-bdc2/run.lisp) |
| u000023 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005404Z-2fb3](../xterm-420/pairs/2026-11-18T005404Z-2fb3/run.lisp) |
| u000024 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005430Z-5e4d](../xterm-420/pairs/2026-11-18T005430Z-5e4d/run.lisp) |
| u000025 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005455Z-eebf](../xterm-420/pairs/2026-11-18T005455Z-eebf/run.lisp) |
| u000026 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005521Z-0a48](../xterm-420/pairs/2026-11-18T005521Z-0a48/run.lisp) |
| u000027 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005547Z-c3be](../xterm-420/pairs/2026-11-18T005547Z-c3be/run.lisp) |
| u000028 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005612Z-0107](../xterm-420/pairs/2026-11-18T005612Z-0107/run.lisp) |
| u000029 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005640Z-fed8](../xterm-420/pairs/2026-11-18T005640Z-fed8/run.lisp) |
| u00002a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005706Z-f034](../xterm-420/pairs/2026-11-18T005706Z-f034/run.lisp) |
| u00002b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005732Z-0a26](../xterm-420/pairs/2026-11-18T005732Z-0a26/run.lisp) |
| u00002c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005758Z-7d3e](../xterm-420/pairs/2026-11-18T005758Z-7d3e/run.lisp) |
| u00002d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005825Z-8f89](../xterm-420/pairs/2026-11-18T005825Z-8f89/run.lisp) |
| u00002e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005852Z-b9b1](../xterm-420/pairs/2026-11-18T005852Z-b9b1/run.lisp) |
| u00002f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005948Z-7db1](../xterm-420/pairs/2026-11-18T005948Z-7db1/run.lisp) |
| u000030 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010044Z-47bd](../xterm-420/pairs/2026-11-18T010044Z-47bd/run.lisp) |
| u000031 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010210Z-b991](../xterm-420/pairs/2026-11-18T010210Z-b991/run.lisp) |
| u000032 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010236Z-75a1](../xterm-420/pairs/2026-11-18T010236Z-75a1/run.lisp) |
| u000033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010303Z-1956](../xterm-420/pairs/2026-11-18T010303Z-1956/run.lisp) |
| u000034 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010329Z-7c43](../xterm-420/pairs/2026-11-18T010329Z-7c43/run.lisp) |
| u000035 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010354Z-10e7](../xterm-420/pairs/2026-11-18T010354Z-10e7/run.lisp) |
| u000036 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010418Z-90f6](../xterm-420/pairs/2026-11-18T010418Z-90f6/run.lisp) |
| u000037 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010443Z-eb2b](../xterm-420/pairs/2026-11-18T010443Z-eb2b/run.lisp) |
| u000038 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010508Z-a643](../xterm-420/pairs/2026-11-18T010508Z-a643/run.lisp) |
| u000039 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010533Z-37ab](../xterm-420/pairs/2026-11-18T010533Z-37ab/run.lisp) |
| u00003a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010559Z-0b3a](../xterm-420/pairs/2026-11-18T010559Z-0b3a/run.lisp) |
| u00003b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010623Z-3022](../xterm-420/pairs/2026-11-18T010623Z-3022/run.lisp) |
| u00003c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010648Z-24e2](../xterm-420/pairs/2026-11-18T010648Z-24e2/run.lisp) |
| u00003d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010714Z-1c47](../xterm-420/pairs/2026-11-18T010714Z-1c47/run.lisp) |
| u00003e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010838Z-5954](../xterm-420/pairs/2026-11-18T010838Z-5954/run.lisp) |
| u00003f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010903Z-98c6](../xterm-420/pairs/2026-11-18T010903Z-98c6/run.lisp) |
| u000040 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010929Z-6f32](../xterm-420/pairs/2026-11-18T010929Z-6f32/run.lisp) |
| u000041 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010955Z-ebeb](../xterm-420/pairs/2026-11-18T010955Z-ebeb/run.lisp) |
| u000042 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011020Z-98d2](../xterm-420/pairs/2026-11-18T011020Z-98d2/run.lisp) |
| u000043 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011046Z-e516](../xterm-420/pairs/2026-11-18T011046Z-e516/run.lisp) |
| u000044 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011111Z-b072](../xterm-420/pairs/2026-11-18T011111Z-b072/run.lisp) |
| u000045 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011308Z-a804](../xterm-420/pairs/2026-11-18T011308Z-a804/run.lisp) |
| u000046 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011336Z-5588](../xterm-420/pairs/2026-11-18T011336Z-5588/run.lisp) |
| u000047 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011403Z-81ed](../xterm-420/pairs/2026-11-18T011403Z-81ed/run.lisp) |
| u000048 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011431Z-7151](../xterm-420/pairs/2026-11-18T011431Z-7151/run.lisp) |
| u000049 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011526Z-05b4](../xterm-420/pairs/2026-11-18T011526Z-05b4/run.lisp) |
| u00004a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011552Z-b335](../xterm-420/pairs/2026-11-18T011552Z-b335/run.lisp) |
| u00004b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011618Z-2a94](../xterm-420/pairs/2026-11-18T011618Z-2a94/run.lisp) |
| u00004c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011643Z-0ca2](../xterm-420/pairs/2026-11-18T011643Z-0ca2/run.lisp) |
| u00004d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011709Z-a0a3](../xterm-420/pairs/2026-11-18T011709Z-a0a3/run.lisp) |
| u00004e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011734Z-457e](../xterm-420/pairs/2026-11-18T011734Z-457e/run.lisp) |
| u00004f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011800Z-6848](../xterm-420/pairs/2026-11-18T011800Z-6848/run.lisp) |
| u000050 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011825Z-e4d0](../xterm-420/pairs/2026-11-18T011825Z-e4d0/run.lisp) |
| u000051 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011851Z-83cf](../xterm-420/pairs/2026-11-18T011851Z-83cf/run.lisp) |
| u000052 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011917Z-adb1](../xterm-420/pairs/2026-11-18T011917Z-adb1/run.lisp) |
| u000053 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011944Z-4f97](../xterm-420/pairs/2026-11-18T011944Z-4f97/run.lisp) |
| u000054 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012011Z-2b09](../xterm-420/pairs/2026-11-18T012011Z-2b09/run.lisp) |
| u000055 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012106Z-6227](../xterm-420/pairs/2026-11-18T012106Z-6227/run.lisp) |
| u000056 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012132Z-3561](../xterm-420/pairs/2026-11-18T012132Z-3561/run.lisp) |
| u000057 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012157Z-d37f](../xterm-420/pairs/2026-11-18T012157Z-d37f/run.lisp) |
| u000058 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012222Z-12b7](../xterm-420/pairs/2026-11-18T012222Z-12b7/run.lisp) |
| u000059 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012247Z-bfa8](../xterm-420/pairs/2026-11-18T012247Z-bfa8/run.lisp) |
| u00005a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012312Z-ef46](../xterm-420/pairs/2026-11-18T012312Z-ef46/run.lisp) |
| u00005b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012337Z-5120](../xterm-420/pairs/2026-11-18T012337Z-5120/run.lisp) |
| u00005c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012404Z-b82d](../xterm-420/pairs/2026-11-18T012404Z-b82d/run.lisp) |
| u00005d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012501Z-2091](../xterm-420/pairs/2026-11-18T012501Z-2091/run.lisp) |
| u00005e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012556Z-f14f](../xterm-420/pairs/2026-11-18T012556Z-f14f/run.lisp) |
| u00005f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012621Z-7ab6](../xterm-420/pairs/2026-11-18T012621Z-7ab6/run.lisp) |
| u000060 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012645Z-f929](../xterm-420/pairs/2026-11-18T012645Z-f929/run.lisp) |
| u000061 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012710Z-bb4f](../xterm-420/pairs/2026-11-18T012710Z-bb4f/run.lisp) |
| u000062 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012736Z-d119](../xterm-420/pairs/2026-11-18T012736Z-d119/run.lisp) |
| u000063 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012803Z-2938](../xterm-420/pairs/2026-11-18T012803Z-2938/run.lisp) |
| u000064 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012829Z-90c3](../xterm-420/pairs/2026-11-18T012829Z-90c3/run.lisp) |
| u000065 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012856Z-4789](../xterm-420/pairs/2026-11-18T012856Z-4789/run.lisp) |
| u000066 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012922Z-83b5](../xterm-420/pairs/2026-11-18T012922Z-83b5/run.lisp) |
| u000067 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012949Z-335e](../xterm-420/pairs/2026-11-18T012949Z-335e/run.lisp) |
| u000068 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013014Z-83d4](../xterm-420/pairs/2026-11-18T013014Z-83d4/run.lisp) |
| u000069 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013040Z-44e5](../xterm-420/pairs/2026-11-18T013040Z-44e5/run.lisp) |
| u00006a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013106Z-94f5](../xterm-420/pairs/2026-11-18T013106Z-94f5/run.lisp) |
| u00006b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013133Z-ac71](../xterm-420/pairs/2026-11-18T013133Z-ac71/run.lisp) |
| u00006c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013159Z-7217](../xterm-420/pairs/2026-11-18T013159Z-7217/run.lisp) |
| u00006d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013224Z-50a1](../xterm-420/pairs/2026-11-18T013224Z-50a1/run.lisp) |
| u00006e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013249Z-9efd](../xterm-420/pairs/2026-11-18T013249Z-9efd/run.lisp) |
| u00006f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013314Z-eaf8](../xterm-420/pairs/2026-11-18T013314Z-eaf8/run.lisp) |
| u000070 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013339Z-c76f](../xterm-420/pairs/2026-11-18T013339Z-c76f/run.lisp) |
| u000071 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013405Z-81ab](../xterm-420/pairs/2026-11-18T013405Z-81ab/run.lisp) |
| u000072 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013431Z-a139](../xterm-420/pairs/2026-11-18T013431Z-a139/run.lisp) |
| u000073 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013457Z-127c](../xterm-420/pairs/2026-11-18T013457Z-127c/run.lisp) |
| u000074 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013523Z-2293](../xterm-420/pairs/2026-11-18T013523Z-2293/run.lisp) |
| u000075 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013549Z-0ff6](../xterm-420/pairs/2026-11-18T013549Z-0ff6/run.lisp) |
| u000076 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013615Z-8fda](../xterm-420/pairs/2026-11-18T013615Z-8fda/run.lisp) |
| u000077 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013640Z-1f4d](../xterm-420/pairs/2026-11-18T013640Z-1f4d/run.lisp) |
| u000078 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013707Z-b76c](../xterm-420/pairs/2026-11-18T013707Z-b76c/run.lisp) |
| u000079 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013733Z-cb5b](../xterm-420/pairs/2026-11-18T013733Z-cb5b/run.lisp) |
| u00007a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013759Z-b435](../xterm-420/pairs/2026-11-18T013759Z-b435/run.lisp) |
| u00007b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013826Z-de15](../xterm-420/pairs/2026-11-18T013826Z-de15/run.lisp) |
| u00007c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013923Z-b0d9](../xterm-420/pairs/2026-11-18T013923Z-b0d9/run.lisp) |
| u00007d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013948Z-d733](../xterm-420/pairs/2026-11-18T013948Z-d733/run.lisp) |
| u00007e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014043Z-3958](../xterm-420/pairs/2026-11-18T014043Z-3958/run.lisp) |
| u0000a0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014108Z-b114](../xterm-420/pairs/2026-11-18T014108Z-b114/run.lisp) |
| u0000aa <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014132Z-996e](../xterm-420/pairs/2026-11-18T014132Z-996e/run.lisp) |
| u0000b0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014157Z-1e7a](../xterm-420/pairs/2026-11-18T014157Z-1e7a/run.lisp) |
| u0000b8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014222Z-0ead](../xterm-420/pairs/2026-11-18T014222Z-0ead/run.lisp) |
| u000142 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014246Z-777b](../xterm-420/pairs/2026-11-18T014246Z-777b/run.lisp) |
| u0001cd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014311Z-6f04](../xterm-420/pairs/2026-11-18T014311Z-6f04/run.lisp) |
| u0003b1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014336Z-56fe](../xterm-420/pairs/2026-11-18T014336Z-56fe/run.lisp) |
| u00058c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014401Z-e18d](../xterm-420/pairs/2026-11-18T014401Z-e18d/run.lisp) |
| u0009dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014427Z-f8c6](../xterm-420/pairs/2026-11-18T014427Z-f8c6/run.lisp) |
| u000a2a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014452Z-eb99](../xterm-420/pairs/2026-11-18T014452Z-eb99/run.lisp) |
| u000a33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014517Z-d95a](../xterm-420/pairs/2026-11-18T014517Z-d95a/run.lisp) |
| u000a36 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014543Z-2028](../xterm-420/pairs/2026-11-18T014543Z-2028/run.lisp) |
| u000db3 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014608Z-b88d](../xterm-420/pairs/2026-11-18T014608Z-b88d/run.lisp) |
| u000e45 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014632Z-2b72](../xterm-420/pairs/2026-11-18T014632Z-2b72/run.lisp) |
| u00108e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014657Z-6462](../xterm-420/pairs/2026-11-18T014657Z-6462/run.lisp) |
| u001a4c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014722Z-caa7](../xterm-420/pairs/2026-11-18T014722Z-caa7/run.lisp) |
| u001b33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014747Z-8e5a](../xterm-420/pairs/2026-11-18T014747Z-8e5a/run.lisp) |
| u00201d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014811Z-81bc](../xterm-420/pairs/2026-11-18T014811Z-81bc/run.lisp) |
| u002033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014835Z-288f](../xterm-420/pairs/2026-11-18T014835Z-288f/run.lisp) |
| u0020c4 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014900Z-36e9](../xterm-420/pairs/2026-11-18T014900Z-36e9/run.lisp) |
| u002135 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014925Z-674e](../xterm-420/pairs/2026-11-18T014925Z-674e/run.lisp) |
| u002206 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014949Z-6d8b](../xterm-420/pairs/2026-11-18T014949Z-6d8b/run.lisp) |
| u00249c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015014Z-1115](../xterm-420/pairs/2026-11-18T015014Z-1115/run.lisp) |
| u002596 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015038Z-d0da](../xterm-420/pairs/2026-11-18T015038Z-d0da/run.lisp) |
| u0025c1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015102Z-da25](../xterm-420/pairs/2026-11-18T015102Z-da25/run.lisp) |
| u0025cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015128Z-e5e6](../xterm-420/pairs/2026-11-18T015128Z-e5e6/run.lisp) |
| u002642 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015153Z-1528](../xterm-420/pairs/2026-11-18T015153Z-1528/run.lisp) |
| u00270d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015318Z-3cc7](../xterm-420/pairs/2026-11-18T015318Z-3cc7/run.lisp) |
| u0027e8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015343Z-d5fc](../xterm-420/pairs/2026-11-18T015343Z-d5fc/run.lisp) |
| u0027ed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015439Z-e011](../xterm-420/pairs/2026-11-18T015439Z-e011/run.lisp) |
| u002986 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015604Z-642d](../xterm-420/pairs/2026-11-18T015604Z-642d/run.lisp) |
| u00a7dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015629Z-b6ba](../xterm-420/pairs/2026-11-18T015629Z-b6ba/run.lisp) |
| u00ab6c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015654Z-23c4](../xterm-420/pairs/2026-11-18T015654Z-23c4/run.lisp) |
| u00abd0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015721Z-06f4](../xterm-420/pairs/2026-11-18T015721Z-06f4/run.lisp) |
| u00ff64 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015816Z-6375](../xterm-420/pairs/2026-11-18T015816Z-6375/run.lisp) |
| u00ff66 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020009Z-6e08](../xterm-420/pairs/2026-11-18T020009Z-6e08/run.lisp) |
| u00ff6f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020133Z-9ea9](../xterm-420/pairs/2026-11-18T020133Z-9ea9/run.lisp) |
| u00ff71 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020158Z-88fe](../xterm-420/pairs/2026-11-18T020158Z-88fe/run.lisp) |
| u00ff9f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020224Z-d665](../xterm-420/pairs/2026-11-18T020224Z-d665/run.lisp) |
| u00ffd2 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020250Z-e689](../xterm-420/pairs/2026-11-18T020250Z-e689/run.lisp) |
| u00ffd7 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020344Z-0cf2](../xterm-420/pairs/2026-11-18T020344Z-0cf2/run.lisp) |
| u00ffda <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020409Z-6841](../xterm-420/pairs/2026-11-18T020409Z-6841/run.lisp) |
| u00ffe8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020434Z-9f59](../xterm-420/pairs/2026-11-18T020434Z-9f59/run.lisp) |
| u00ffed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020500Z-0c0b](../xterm-420/pairs/2026-11-18T020500Z-0c0b/run.lisp) |
| u00ffee <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020526Z-318d](../xterm-420/pairs/2026-11-18T020526Z-318d/run.lisp) |
| u010ec9 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020621Z-f0dc](../xterm-420/pairs/2026-11-18T020621Z-f0dc/run.lisp) |
| u011172 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020646Z-5ca6](../xterm-420/pairs/2026-11-18T020646Z-5ca6/run.lisp) |
| u011a83 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020712Z-72e0](../xterm-420/pairs/2026-11-18T020712Z-72e0/run.lisp) |
| u01247f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020738Z-d2a0](../xterm-420/pairs/2026-11-18T020738Z-d2a0/run.lisp) |
| u012550 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020804Z-ac30](../xterm-420/pairs/2026-11-18T020804Z-ac30/run.lisp) |
| u016100 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020930Z-85b8](../xterm-420/pairs/2026-11-18T020930Z-85b8/run.lisp) |
| u016800 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020954Z-20e1](../xterm-420/pairs/2026-11-18T020954Z-20e1/run.lisp) |
| u01cec0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021020Z-775a](../xterm-420/pairs/2026-11-18T021020Z-775a/run.lisp) |
| u01d74e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021044Z-78c4](../xterm-420/pairs/2026-11-18T021044Z-78c4/run.lisp) |
| u01e12c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021109Z-fcff](../xterm-420/pairs/2026-11-18T021109Z-fcff/run.lisp) |
| u01f093 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021135Z-9f3a](../xterm-420/pairs/2026-11-18T021135Z-9f3a/run.lisp) |
| u01f18d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021200Z-6e0e](../xterm-420/pairs/2026-11-18T021200Z-6e0e/run.lisp) |
| u01f3cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021224Z-88cc](../xterm-420/pairs/2026-11-18T021224Z-88cc/run.lisp) |
| u01f67f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021249Z-1465](../xterm-420/pairs/2026-11-18T021249Z-1465/run.lisp) |
| u01f7f1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021315Z-5825](../xterm-420/pairs/2026-11-18T021315Z-5825/run.lisp) |
| u01f7ff <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021340Z-69f5](../xterm-420/pairs/2026-11-18T021340Z-69f5/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-420/pairs/2026-11-18T021404Z-e3a8/run.lisp.evidence/2026-11-18T021404Z-e3a8/1/1/captures/wcwidth-spec-width-narrow--demo.png"><img src="../xterm-420/pairs/2026-11-18T021404Z-e3a8/run.lisp.evidence/2026-11-18T021404Z-e3a8/1/1/captures/wcwidth-spec-width-narrow--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T021404Z-e3a8](../xterm-420/pairs/2026-11-18T021404Z-e3a8/run.lisp) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · u01f1e6 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021431Z-dcbe](../xterm-420/pairs/2026-11-18T021431Z-dcbe/run.lisp) |
| u01f1e6-01f1e7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T021455Z-4ee1](../xterm-420/pairs/2026-11-18T021455Z-4ee1/run.lisp) |
| u01f1e6-01f1e7-01f1e8 <sub>draft</sub> | fail ×2 | expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-18T021520Z-f611](../xterm-420/pairs/2026-11-18T021520Z-f611/run.lisp) |
| u01f1e6-01f1e7-01f1e8-01f1e9 <sub>draft</sub> | pass ×2 | Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-18T021544Z-56ca](../xterm-420/pairs/2026-11-18T021544Z-56ca/run.lisp) |
| u01f1ff <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021611Z-90b8](../xterm-420/pairs/2026-11-18T021611Z-90b8/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-420/pairs/2026-11-18T021708Z-14ae/run.lisp.evidence/2026-11-18T021708Z-14ae/1/1/captures/wcwidth-spec-width-regional--demo.png"><img src="../xterm-420/pairs/2026-11-18T021708Z-14ae/run.lisp.evidence/2026-11-18T021708Z-14ae/1/1/captures/wcwidth-spec-width-regional--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T021708Z-14ae](../xterm-420/pairs/2026-11-18T021708Z-14ae/run.lisp) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · u00093b <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021832Z-60ee](../xterm-420/pairs/2026-11-18T021832Z-60ee/run.lisp) |
| u000c44 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021858Z-b216](../xterm-420/pairs/2026-11-18T021858Z-b216/run.lisp) |
| u000d02 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021924Z-f45a](../xterm-420/pairs/2026-11-18T021924Z-f45a/run.lisp) |
| u00102c <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021950Z-c37c](../xterm-420/pairs/2026-11-18T021950Z-c37c/run.lisp) |
| u001ba7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T022016Z-b824](../xterm-420/pairs/2026-11-18T022016Z-b824/run.lisp) |
| u00a952 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T022042Z-d3d2](../xterm-420/pairs/2026-11-18T022042Z-d3d2/run.lisp) |
| u00aaee <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T022407Z-f959](../xterm-420/pairs/2026-11-18T022407Z-f959/run.lisp) |
| u00abe9 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T022504Z-329f](../xterm-420/pairs/2026-11-18T022504Z-329f/run.lisp) |
| u011002 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T022527Z-1339](../xterm-420/pairs/2026-11-18T022527Z-1339/run.lisp) |
| u011082 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T022623Z-be2b](../xterm-420/pairs/2026-11-18T022623Z-be2b/run.lisp) |
| u0110b7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T022648Z-3240](../xterm-420/pairs/2026-11-18T022648Z-3240/run.lisp) |
| u0116b6 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T022815Z-8bca](../xterm-420/pairs/2026-11-18T022815Z-8bca/run.lisp) |
| u0119d1 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T022912Z-686e](../xterm-420/pairs/2026-11-18T022912Z-686e/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-420/pairs/2026-11-18T022940Z-184a/run.lisp.evidence/2026-11-18T022940Z-184a/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png"><img src="../xterm-420/pairs/2026-11-18T022940Z-184a/run.lisp.evidence/2026-11-18T022940Z-184a/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T022940Z-184a](../xterm-420/pairs/2026-11-18T022940Z-184a/run.lisp) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-420/pairs/2026-11-16T201829Z-a17d/run.lisp.evidence/2026-11-16T201829Z-a17d/1/1/captures/wcwidth-spec-width-vs15--demo.png"><img src="../xterm-420/pairs/2026-11-16T201829Z-a17d/run.lisp.evidence/2026-11-16T201829Z-a17d/1/1/captures/wcwidth-spec-width-vs15--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T201829Z-a17d](../xterm-420/pairs/2026-11-16T201829Z-a17d/run.lisp) |
| u000041-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T023038Z-148b](../xterm-420/pairs/2026-11-18T023038Z-148b/run.lisp) |
| u00231a-00fe0e <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T023104Z-507a](../xterm-420/pairs/2026-11-18T023104Z-507a/run.lisp) |
| u00263a-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T023130Z-5bdf](../xterm-420/pairs/2026-11-18T023130Z-5bdf/run.lisp) |
| u002764-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T023156Z-a7a2](../xterm-420/pairs/2026-11-18T023156Z-a7a2/run.lisp) |
| u01f600-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T023221Z-b9b6](../xterm-420/pairs/2026-11-18T023221Z-b9b6/run.lisp) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · u000041-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T023246Z-58da](../xterm-420/pairs/2026-11-18T023246Z-58da/run.lisp) |
| u00231a-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T023312Z-6856](../xterm-420/pairs/2026-11-18T023312Z-6856/run.lisp) |
| u00263a-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T023338Z-09c1](../xterm-420/pairs/2026-11-18T023338Z-09c1/run.lisp) |
| u002764-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T023504Z-cbd8](../xterm-420/pairs/2026-11-18T023504Z-cbd8/run.lisp) |
| u01f600-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T023530Z-85db](../xterm-420/pairs/2026-11-18T023530Z-85db/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-420/pairs/2026-11-18T023557Z-0d9c/run.lisp.evidence/2026-11-18T023557Z-0d9c/1/1/captures/wcwidth-spec-width-vs16--demo.png"><img src="../xterm-420/pairs/2026-11-18T023557Z-0d9c/run.lisp.evidence/2026-11-18T023557Z-0d9c/1/1/captures/wcwidth-spec-width-vs16--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T023557Z-0d9c](../xterm-420/pairs/2026-11-18T023557Z-0d9c/run.lisp) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · u00274e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T023624Z-8f42](../xterm-420/pairs/2026-11-18T023624Z-8f42/run.lisp) |
| u003015 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T023651Z-cc42](../xterm-420/pairs/2026-11-18T023651Z-cc42/run.lisp) |
| u0031ef <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T023718Z-442f](../xterm-420/pairs/2026-11-18T023718Z-442f/run.lisp) |
| u00a016 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T023816Z-3e14](../xterm-420/pairs/2026-11-18T023816Z-3e14/run.lisp) |
| u00ff05 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T023942Z-5f7b](../xterm-420/pairs/2026-11-18T023942Z-5f7b/run.lisp) |
| u00ff0d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024008Z-63cc](../xterm-420/pairs/2026-11-18T024008Z-63cc/run.lisp) |
| u00ff1f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024034Z-18cd](../xterm-420/pairs/2026-11-18T024034Z-18cd/run.lisp) |
| u00ff21 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024131Z-6451](../xterm-420/pairs/2026-11-18T024131Z-6451/run.lisp) |
| u00ff3d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024155Z-79b8](../xterm-420/pairs/2026-11-18T024155Z-79b8/run.lisp) |
| u00ff41 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024220Z-dfde](../xterm-420/pairs/2026-11-18T024220Z-dfde/run.lisp) |
| u00ff5a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024245Z-af93](../xterm-420/pairs/2026-11-18T024245Z-af93/run.lisp) |
| u00ff5c <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024311Z-8d99](../xterm-420/pairs/2026-11-18T024311Z-8d99/run.lisp) |
| u00ff5d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024336Z-d57d](../xterm-420/pairs/2026-11-18T024336Z-d57d/run.lisp) |
| u00ffe2 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024402Z-644b](../xterm-420/pairs/2026-11-18T024402Z-644b/run.lisp) |
| u00ffe3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024429Z-f7be](../xterm-420/pairs/2026-11-18T024429Z-f7be/run.lisp) |
| u00ffe6 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024552Z-1578](../xterm-420/pairs/2026-11-18T024552Z-1578/run.lisp) |
| u018d80 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024617Z-0955](../xterm-420/pairs/2026-11-18T024617Z-0955/run.lisp) |
| u01aff0 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024641Z-28df](../xterm-420/pairs/2026-11-18T024641Z-28df/run.lisp) |
| u01aff5 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024706Z-6b86](../xterm-420/pairs/2026-11-18T024706Z-6b86/run.lisp) |
| u01d300 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024731Z-3ed5](../xterm-420/pairs/2026-11-18T024731Z-3ed5/run.lisp) |
| u01f248 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024755Z-d5a0](../xterm-420/pairs/2026-11-18T024755Z-d5a0/run.lisp) |
| u01f3c4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024820Z-b493](../xterm-420/pairs/2026-11-18T024820Z-b493/run.lisp) |
| u01f3c7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024844Z-3133](../xterm-420/pairs/2026-11-18T024844Z-3133/run.lisp) |
| u01f48f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024909Z-c7c6](../xterm-420/pairs/2026-11-18T024909Z-c7c6/run.lisp) |
| u01f54b <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024933Z-2941](../xterm-420/pairs/2026-11-18T024933Z-2941/run.lisp) |
| u01f595 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024958Z-484d](../xterm-420/pairs/2026-11-18T024958Z-484d/run.lisp) |
| u01f645 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T025022Z-3515](../xterm-420/pairs/2026-11-18T025022Z-3515/run.lisp) |
| u01f6a3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T025047Z-aa8c](../xterm-420/pairs/2026-11-18T025047Z-aa8c/run.lisp) |
| u01f6b4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T025113Z-6e01](../xterm-420/pairs/2026-11-18T025113Z-6e01/run.lisp) |
| u01f6d8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T025138Z-fc60](../xterm-420/pairs/2026-11-18T025138Z-fc60/run.lisp) |
| u01f6d9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T025204Z-8c87](../xterm-420/pairs/2026-11-18T025204Z-8c87/run.lisp) |
| u01f919 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T025230Z-95ed](../xterm-420/pairs/2026-11-18T025230Z-95ed/run.lisp) |
| u01f939 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T025326Z-3798](../xterm-420/pairs/2026-11-18T025326Z-3798/run.lisp) |
| u01f945 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T025421Z-0bc3](../xterm-420/pairs/2026-11-18T025421Z-0bc3/run.lisp) |
| u01f9b9 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T025546Z-2d70](../xterm-420/pairs/2026-11-18T025546Z-2d70/run.lisp) |
| u01fa8b <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T025644Z-27b7](../xterm-420/pairs/2026-11-18T025644Z-27b7/run.lisp) |
| u01fa8c <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T025809Z-2cc1](../xterm-420/pairs/2026-11-18T025809Z-2cc1/run.lisp) |
| u01fa8d <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T025833Z-0473](../xterm-420/pairs/2026-11-18T025833Z-0473/run.lisp) |
| u01facc <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T025857Z-259f](../xterm-420/pairs/2026-11-18T025857Z-259f/run.lisp) |
| u01fadd <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T025921Z-44d8](../xterm-420/pairs/2026-11-18T025921Z-44d8/run.lisp) |
| u01fae8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T025946Z-d790](../xterm-420/pairs/2026-11-18T025946Z-d790/run.lisp) |
| u01faeb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T030011Z-2625](../xterm-420/pairs/2026-11-18T030011Z-2625/run.lisp) |
| u01faf9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T030037Z-f78d](../xterm-420/pairs/2026-11-18T030037Z-f78d/run.lisp) |
| u01fafa <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T030102Z-355a](../xterm-420/pairs/2026-11-18T030102Z-355a/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-420/pairs/2026-11-18T030128Z-ef2b/run.lisp.evidence/2026-11-18T030128Z-ef2b/1/1/captures/wcwidth-spec-width-wide--demo.png"><img src="../xterm-420/pairs/2026-11-18T030128Z-ef2b/run.lisp.evidence/2026-11-18T030128Z-ef2b/1/1/captures/wcwidth-spec-width-wide--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T030128Z-ef2b](../xterm-420/pairs/2026-11-18T030128Z-ef2b/run.lisp) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · u01f469-00200d-01f4bb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-18T030255Z-cdc2](../xterm-420/pairs/2026-11-18T030255Z-cdc2/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../xterm-420/pairs/2026-11-18T030320Z-401a/run.lisp.evidence/2026-11-18T030320Z-401a/1/1/captures/wcwidth-spec-width-zwj--demo.png"><img src="../xterm-420/pairs/2026-11-18T030320Z-401a/run.lisp.evidence/2026-11-18T030320Z-401a/1/1/captures/wcwidth-spec-width-zwj--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T030320Z-401a](../xterm-420/pairs/2026-11-18T030320Z-401a/run.lisp) |
