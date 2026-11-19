# xterm-420--wcwidth-spec

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Each generation link opens the original text scorecard for that selection.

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
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · u0000ad | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T001416Z-e536](../xterm-420/pairs/2026-11-18T001416Z-e536/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-420/pairs/2026-11-18T001444Z-8cd0/run.lisp.evidence/2026-11-18T001444Z-8cd0/1/1/captures/wcwidth-spec-width-exceptions--demo.png"><img src="../xterm-420/pairs/2026-11-18T001444Z-8cd0/run.lisp.evidence/2026-11-18T001444Z-8cd0/1/1/captures/wcwidth-spec-width-exceptions--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T001444Z-8cd0](../xterm-420/pairs/2026-11-18T001444Z-8cd0/run.lisp.card.txt) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · u001100-001161-0011a8 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T001540Z-08b9](../xterm-420/pairs/2026-11-18T001540Z-08b9/run.lisp.card.txt) |
| u00115f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T001606Z-ce5b](../xterm-420/pairs/2026-11-18T001606Z-ce5b/run.lisp.card.txt) |
| u001160 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T001632Z-bfa9](../xterm-420/pairs/2026-11-18T001632Z-bfa9/run.lisp.card.txt) |
| u0011ff | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T001658Z-d18c](../xterm-420/pairs/2026-11-18T001658Z-d18c/run.lisp.card.txt) |
| u00d7b0 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T001724Z-7330](../xterm-420/pairs/2026-11-18T001724Z-7330/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-420/pairs/2026-11-18T001751Z-a03b/run.lisp.evidence/2026-11-18T001751Z-a03b/1/1/captures/wcwidth-spec-width-hangul--demo.png"><img src="../xterm-420/pairs/2026-11-18T001751Z-a03b/run.lisp.evidence/2026-11-18T001751Z-a03b/1/1/captures/wcwidth-spec-width-hangul--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T001751Z-a03b](../xterm-420/pairs/2026-11-18T001751Z-a03b/run.lisp.card.txt) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · u000915-00093c-00093e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T001820Z-ccdc](../xterm-420/pairs/2026-11-18T001820Z-ccdc/run.lisp.card.txt) |
| u000915-00093c-00094d-00200d-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T001846Z-f450](../xterm-420/pairs/2026-11-18T001846Z-f450/run.lisp.card.txt) |
| u000915-00093e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T001913Z-a946](../xterm-420/pairs/2026-11-18T001913Z-a946/run.lisp.card.txt) |
| u000915-00094d-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T001938Z-438b](../xterm-420/pairs/2026-11-18T001938Z-438b/run.lisp.card.txt) |
| u000915-00094d-00200c-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T002102Z-f271](../xterm-420/pairs/2026-11-18T002102Z-f271/run.lisp.card.txt) |
| u000b95-000bcd-000b95 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T002128Z-c57c](../xterm-420/pairs/2026-11-18T002128Z-c57c/run.lisp.card.txt) |
| u000c95-000ccd-000c95 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T002152Z-edc0](../xterm-420/pairs/2026-11-18T002152Z-edc0/run.lisp.card.txt) |
| u000d9a-000dca-000d9a | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T002218Z-7bde](../xterm-420/pairs/2026-11-18T002218Z-7bde/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-420/pairs/2026-11-18T002243Z-2a63/run.lisp.evidence/2026-11-18T002243Z-2a63/1/1/captures/wcwidth-spec-width-indic--demo.png"><img src="../xterm-420/pairs/2026-11-18T002243Z-2a63/run.lisp.evidence/2026-11-18T002243Z-2a63/1/1/captures/wcwidth-spec-width-indic--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T002243Z-2a63](../xterm-420/pairs/2026-11-18T002243Z-2a63/run.lisp.card.txt) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · latin-combining-acute | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T002311Z-1bc2](../xterm-420/pairs/2026-11-18T002311Z-1bc2/run.lisp.card.txt) |
| u000061-000301-000308 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T002407Z-056f](../xterm-420/pairs/2026-11-18T002407Z-056f/run.lisp.card.txt) |
| u000301 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T002501Z-be0a](../xterm-420/pairs/2026-11-18T002501Z-be0a/run.lisp.card.txt) |
| u000488 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T002527Z-927c](../xterm-420/pairs/2026-11-18T002527Z-927c/run.lisp.card.txt) |
| u000489 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T002552Z-28fb](../xterm-420/pairs/2026-11-18T002552Z-28fb/run.lisp.card.txt) |
| u000670 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T002617Z-d6c1](../xterm-420/pairs/2026-11-18T002617Z-d6c1/run.lisp.card.txt) |
| u0009cd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T002644Z-c907](../xterm-420/pairs/2026-11-18T002644Z-c907/run.lisp.card.txt) |
| u000acd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T002809Z-df66](../xterm-420/pairs/2026-11-18T002809Z-df66/run.lisp.card.txt) |
| u000b63 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T002836Z-e21e](../xterm-420/pairs/2026-11-18T002836Z-e21e/run.lisp.card.txt) |
| u000bcd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T002931Z-393e](../xterm-420/pairs/2026-11-18T002931Z-393e/run.lisp.card.txt) |
| u000c4d | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T002957Z-effc](../xterm-420/pairs/2026-11-18T002957Z-effc/run.lisp.card.txt) |
| u000d41 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003024Z-dda2](../xterm-420/pairs/2026-11-18T003024Z-dda2/run.lisp.card.txt) |
| u000d4d | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003051Z-35b4](../xterm-420/pairs/2026-11-18T003051Z-35b4/run.lisp.card.txt) |
| u001074 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003120Z-b716](../xterm-420/pairs/2026-11-18T003120Z-b716/run.lisp.card.txt) |
| u001086 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003150Z-3fc3](../xterm-420/pairs/2026-11-18T003150Z-3fc3/run.lisp.card.txt) |
| u001752 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003216Z-c058](../xterm-420/pairs/2026-11-18T003216Z-c058/run.lisp.card.txt) |
| u001abe | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003310Z-bc2f](../xterm-420/pairs/2026-11-18T003310Z-bc2f/run.lisp.card.txt) |
| u001ade | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T003336Z-d5b8](../xterm-420/pairs/2026-11-18T003336Z-d5b8/run.lisp.card.txt) |
| u001aec | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T003402Z-a647](../xterm-420/pairs/2026-11-18T003402Z-a647/run.lisp.card.txt) |
| u001b73 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003526Z-36de](../xterm-420/pairs/2026-11-18T003526Z-36de/run.lisp.card.txt) |
| u001dff | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003552Z-8784](../xterm-420/pairs/2026-11-18T003552Z-8784/run.lisp.card.txt) |
| u0020dd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003748Z-7f8e](../xterm-420/pairs/2026-11-18T003748Z-7f8e/run.lisp.card.txt) |
| u0020e0 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003844Z-4759](../xterm-420/pairs/2026-11-18T003844Z-4759/run.lisp.card.txt) |
| u0020e2 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003939Z-62eb](../xterm-420/pairs/2026-11-18T003939Z-62eb/run.lisp.card.txt) |
| u0020e4 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004034Z-11d9](../xterm-420/pairs/2026-11-18T004034Z-11d9/run.lisp.card.txt) |
| u00a670 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004100Z-0114](../xterm-420/pairs/2026-11-18T004100Z-0114/run.lisp.card.txt) |
| u00a672 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004158Z-83fc](../xterm-420/pairs/2026-11-18T004158Z-83fc/run.lisp.card.txt) |
| u00a8c4 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004253Z-d080](../xterm-420/pairs/2026-11-18T004253Z-d080/run.lisp.card.txt) |
| u010a06 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004320Z-7eb4](../xterm-420/pairs/2026-11-18T004320Z-7eb4/run.lisp.card.txt) |
| u011046 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004345Z-1332](../xterm-420/pairs/2026-11-18T004345Z-1332/run.lisp.card.txt) |
| u0110b9 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004442Z-99b2](../xterm-420/pairs/2026-11-18T004442Z-99b2/run.lisp.card.txt) |
| u011301 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004609Z-9c50](../xterm-420/pairs/2026-11-18T004609Z-9c50/run.lisp.card.txt) |
| u011442 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004635Z-5c0e](../xterm-420/pairs/2026-11-18T004635Z-5c0e/run.lisp.card.txt) |
| u0114c2 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004701Z-9e2b](../xterm-420/pairs/2026-11-18T004701Z-9e2b/run.lisp.card.txt) |
| u011839 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004727Z-8feb](../xterm-420/pairs/2026-11-18T004727Z-8feb/run.lisp.card.txt) |
| u011cb2 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004753Z-b6cd](../xterm-420/pairs/2026-11-18T004753Z-b6cd/run.lisp.card.txt) |
| u011df0 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T004818Z-3792](../xterm-420/pairs/2026-11-18T004818Z-3792/run.lisp.card.txt) |
| u01da3b | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004846Z-ef4b](../xterm-420/pairs/2026-11-18T004846Z-ef4b/run.lisp.card.txt) |
| u01e08f | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004913Z-d3b6](../xterm-420/pairs/2026-11-18T004913Z-d3b6/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-420/pairs/2026-11-18T004940Z-1169/run.lisp.evidence/2026-11-18T004940Z-1169/1/1/captures/wcwidth-spec-width-marks--demo.png"><img src="../xterm-420/pairs/2026-11-18T004940Z-1169/run.lisp.evidence/2026-11-18T004940Z-1169/1/1/captures/wcwidth-spec-width-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T004940Z-1169](../xterm-420/pairs/2026-11-18T004940Z-1169/run.lisp.card.txt) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · u000041-01f3fb | pass ×2 | Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-18T005039Z-c1ff](../xterm-420/pairs/2026-11-18T005039Z-c1ff/run.lisp.card.txt) |
| u01f3fb | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T005104Z-b4d5](../xterm-420/pairs/2026-11-18T005104Z-b4d5/run.lisp.card.txt) |
| u01f3ff | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T005130Z-99e3](../xterm-420/pairs/2026-11-18T005130Z-99e3/run.lisp.card.txt) |
| u01f44d-01f3fb | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-18T005155Z-8436](../xterm-420/pairs/2026-11-18T005155Z-8436/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../xterm-420/pairs/2026-11-18T005220Z-bc50/run.lisp.evidence/2026-11-18T005220Z-bc50/1/1/captures/wcwidth-spec-width-modifiers--demo.png"><img src="../xterm-420/pairs/2026-11-18T005220Z-bc50/run.lisp.evidence/2026-11-18T005220Z-bc50/1/1/captures/wcwidth-spec-width-modifiers--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T005220Z-bc50](../xterm-420/pairs/2026-11-18T005220Z-bc50/run.lisp.card.txt) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · u000020 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005247Z-6a2a](../xterm-420/pairs/2026-11-18T005247Z-6a2a/run.lisp.card.txt) |
| u000021 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005313Z-becc](../xterm-420/pairs/2026-11-18T005313Z-becc/run.lisp.card.txt) |
| u000022 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005338Z-bdc2](../xterm-420/pairs/2026-11-18T005338Z-bdc2/run.lisp.card.txt) |
| u000023 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005404Z-2fb3](../xterm-420/pairs/2026-11-18T005404Z-2fb3/run.lisp.card.txt) |
| u000024 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005430Z-5e4d](../xterm-420/pairs/2026-11-18T005430Z-5e4d/run.lisp.card.txt) |
| u000025 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005455Z-eebf](../xterm-420/pairs/2026-11-18T005455Z-eebf/run.lisp.card.txt) |
| u000026 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005521Z-0a48](../xterm-420/pairs/2026-11-18T005521Z-0a48/run.lisp.card.txt) |
| u000027 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005547Z-c3be](../xterm-420/pairs/2026-11-18T005547Z-c3be/run.lisp.card.txt) |
| u000028 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005612Z-0107](../xterm-420/pairs/2026-11-18T005612Z-0107/run.lisp.card.txt) |
| u000029 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005640Z-fed8](../xterm-420/pairs/2026-11-18T005640Z-fed8/run.lisp.card.txt) |
| u00002a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005706Z-f034](../xterm-420/pairs/2026-11-18T005706Z-f034/run.lisp.card.txt) |
| u00002b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005732Z-0a26](../xterm-420/pairs/2026-11-18T005732Z-0a26/run.lisp.card.txt) |
| u00002c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005758Z-7d3e](../xterm-420/pairs/2026-11-18T005758Z-7d3e/run.lisp.card.txt) |
| u00002d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005825Z-8f89](../xterm-420/pairs/2026-11-18T005825Z-8f89/run.lisp.card.txt) |
| u00002e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005852Z-b9b1](../xterm-420/pairs/2026-11-18T005852Z-b9b1/run.lisp.card.txt) |
| u00002f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005948Z-7db1](../xterm-420/pairs/2026-11-18T005948Z-7db1/run.lisp.card.txt) |
| u000030 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010044Z-47bd](../xterm-420/pairs/2026-11-18T010044Z-47bd/run.lisp.card.txt) |
| u000031 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010210Z-b991](../xterm-420/pairs/2026-11-18T010210Z-b991/run.lisp.card.txt) |
| u000032 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010236Z-75a1](../xterm-420/pairs/2026-11-18T010236Z-75a1/run.lisp.card.txt) |
| u000033 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010303Z-1956](../xterm-420/pairs/2026-11-18T010303Z-1956/run.lisp.card.txt) |
| u000034 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010329Z-7c43](../xterm-420/pairs/2026-11-18T010329Z-7c43/run.lisp.card.txt) |
| u000035 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010354Z-10e7](../xterm-420/pairs/2026-11-18T010354Z-10e7/run.lisp.card.txt) |
| u000036 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010418Z-90f6](../xterm-420/pairs/2026-11-18T010418Z-90f6/run.lisp.card.txt) |
| u000037 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010443Z-eb2b](../xterm-420/pairs/2026-11-18T010443Z-eb2b/run.lisp.card.txt) |
| u000038 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010508Z-a643](../xterm-420/pairs/2026-11-18T010508Z-a643/run.lisp.card.txt) |
| u000039 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010533Z-37ab](../xterm-420/pairs/2026-11-18T010533Z-37ab/run.lisp.card.txt) |
| u00003a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010559Z-0b3a](../xterm-420/pairs/2026-11-18T010559Z-0b3a/run.lisp.card.txt) |
| u00003b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010623Z-3022](../xterm-420/pairs/2026-11-18T010623Z-3022/run.lisp.card.txt) |
| u00003c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010648Z-24e2](../xterm-420/pairs/2026-11-18T010648Z-24e2/run.lisp.card.txt) |
| u00003d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010714Z-1c47](../xterm-420/pairs/2026-11-18T010714Z-1c47/run.lisp.card.txt) |
| u00003e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010838Z-5954](../xterm-420/pairs/2026-11-18T010838Z-5954/run.lisp.card.txt) |
| u00003f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010903Z-98c6](../xterm-420/pairs/2026-11-18T010903Z-98c6/run.lisp.card.txt) |
| u000040 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010929Z-6f32](../xterm-420/pairs/2026-11-18T010929Z-6f32/run.lisp.card.txt) |
| u000041 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010955Z-ebeb](../xterm-420/pairs/2026-11-18T010955Z-ebeb/run.lisp.card.txt) |
| u000042 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011020Z-98d2](../xterm-420/pairs/2026-11-18T011020Z-98d2/run.lisp.card.txt) |
| u000043 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011046Z-e516](../xterm-420/pairs/2026-11-18T011046Z-e516/run.lisp.card.txt) |
| u000044 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011111Z-b072](../xterm-420/pairs/2026-11-18T011111Z-b072/run.lisp.card.txt) |
| u000045 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011308Z-a804](../xterm-420/pairs/2026-11-18T011308Z-a804/run.lisp.card.txt) |
| u000046 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011336Z-5588](../xterm-420/pairs/2026-11-18T011336Z-5588/run.lisp.card.txt) |
| u000047 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011403Z-81ed](../xterm-420/pairs/2026-11-18T011403Z-81ed/run.lisp.card.txt) |
| u000048 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011431Z-7151](../xterm-420/pairs/2026-11-18T011431Z-7151/run.lisp.card.txt) |
| u000049 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011526Z-05b4](../xterm-420/pairs/2026-11-18T011526Z-05b4/run.lisp.card.txt) |
| u00004a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011552Z-b335](../xterm-420/pairs/2026-11-18T011552Z-b335/run.lisp.card.txt) |
| u00004b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011618Z-2a94](../xterm-420/pairs/2026-11-18T011618Z-2a94/run.lisp.card.txt) |
| u00004c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011643Z-0ca2](../xterm-420/pairs/2026-11-18T011643Z-0ca2/run.lisp.card.txt) |
| u00004d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011709Z-a0a3](../xterm-420/pairs/2026-11-18T011709Z-a0a3/run.lisp.card.txt) |
| u00004e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011734Z-457e](../xterm-420/pairs/2026-11-18T011734Z-457e/run.lisp.card.txt) |
| u00004f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011800Z-6848](../xterm-420/pairs/2026-11-18T011800Z-6848/run.lisp.card.txt) |
| u000050 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011825Z-e4d0](../xterm-420/pairs/2026-11-18T011825Z-e4d0/run.lisp.card.txt) |
| u000051 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011851Z-83cf](../xterm-420/pairs/2026-11-18T011851Z-83cf/run.lisp.card.txt) |
| u000052 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011917Z-adb1](../xterm-420/pairs/2026-11-18T011917Z-adb1/run.lisp.card.txt) |
| u000053 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011944Z-4f97](../xterm-420/pairs/2026-11-18T011944Z-4f97/run.lisp.card.txt) |
| u000054 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012011Z-2b09](../xterm-420/pairs/2026-11-18T012011Z-2b09/run.lisp.card.txt) |
| u000055 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012106Z-6227](../xterm-420/pairs/2026-11-18T012106Z-6227/run.lisp.card.txt) |
| u000056 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012132Z-3561](../xterm-420/pairs/2026-11-18T012132Z-3561/run.lisp.card.txt) |
| u000057 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012157Z-d37f](../xterm-420/pairs/2026-11-18T012157Z-d37f/run.lisp.card.txt) |
| u000058 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012222Z-12b7](../xterm-420/pairs/2026-11-18T012222Z-12b7/run.lisp.card.txt) |
| u000059 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012247Z-bfa8](../xterm-420/pairs/2026-11-18T012247Z-bfa8/run.lisp.card.txt) |
| u00005a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012312Z-ef46](../xterm-420/pairs/2026-11-18T012312Z-ef46/run.lisp.card.txt) |
| u00005b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012337Z-5120](../xterm-420/pairs/2026-11-18T012337Z-5120/run.lisp.card.txt) |
| u00005c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012404Z-b82d](../xterm-420/pairs/2026-11-18T012404Z-b82d/run.lisp.card.txt) |
| u00005d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012501Z-2091](../xterm-420/pairs/2026-11-18T012501Z-2091/run.lisp.card.txt) |
| u00005e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012556Z-f14f](../xterm-420/pairs/2026-11-18T012556Z-f14f/run.lisp.card.txt) |
| u00005f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012621Z-7ab6](../xterm-420/pairs/2026-11-18T012621Z-7ab6/run.lisp.card.txt) |
| u000060 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012645Z-f929](../xterm-420/pairs/2026-11-18T012645Z-f929/run.lisp.card.txt) |
| u000061 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012710Z-bb4f](../xterm-420/pairs/2026-11-18T012710Z-bb4f/run.lisp.card.txt) |
| u000062 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012736Z-d119](../xterm-420/pairs/2026-11-18T012736Z-d119/run.lisp.card.txt) |
| u000063 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012803Z-2938](../xterm-420/pairs/2026-11-18T012803Z-2938/run.lisp.card.txt) |
| u000064 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012829Z-90c3](../xterm-420/pairs/2026-11-18T012829Z-90c3/run.lisp.card.txt) |
| u000065 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012856Z-4789](../xterm-420/pairs/2026-11-18T012856Z-4789/run.lisp.card.txt) |
| u000066 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012922Z-83b5](../xterm-420/pairs/2026-11-18T012922Z-83b5/run.lisp.card.txt) |
| u000067 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012949Z-335e](../xterm-420/pairs/2026-11-18T012949Z-335e/run.lisp.card.txt) |
| u000068 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013014Z-83d4](../xterm-420/pairs/2026-11-18T013014Z-83d4/run.lisp.card.txt) |
| u000069 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013040Z-44e5](../xterm-420/pairs/2026-11-18T013040Z-44e5/run.lisp.card.txt) |
| u00006a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013106Z-94f5](../xterm-420/pairs/2026-11-18T013106Z-94f5/run.lisp.card.txt) |
| u00006b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013133Z-ac71](../xterm-420/pairs/2026-11-18T013133Z-ac71/run.lisp.card.txt) |
| u00006c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013159Z-7217](../xterm-420/pairs/2026-11-18T013159Z-7217/run.lisp.card.txt) |
| u00006d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013224Z-50a1](../xterm-420/pairs/2026-11-18T013224Z-50a1/run.lisp.card.txt) |
| u00006e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013249Z-9efd](../xterm-420/pairs/2026-11-18T013249Z-9efd/run.lisp.card.txt) |
| u00006f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013314Z-eaf8](../xterm-420/pairs/2026-11-18T013314Z-eaf8/run.lisp.card.txt) |
| u000070 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013339Z-c76f](../xterm-420/pairs/2026-11-18T013339Z-c76f/run.lisp.card.txt) |
| u000071 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013405Z-81ab](../xterm-420/pairs/2026-11-18T013405Z-81ab/run.lisp.card.txt) |
| u000072 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013431Z-a139](../xterm-420/pairs/2026-11-18T013431Z-a139/run.lisp.card.txt) |
| u000073 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013457Z-127c](../xterm-420/pairs/2026-11-18T013457Z-127c/run.lisp.card.txt) |
| u000074 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013523Z-2293](../xterm-420/pairs/2026-11-18T013523Z-2293/run.lisp.card.txt) |
| u000075 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013549Z-0ff6](../xterm-420/pairs/2026-11-18T013549Z-0ff6/run.lisp.card.txt) |
| u000076 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013615Z-8fda](../xterm-420/pairs/2026-11-18T013615Z-8fda/run.lisp.card.txt) |
| u000077 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013640Z-1f4d](../xterm-420/pairs/2026-11-18T013640Z-1f4d/run.lisp.card.txt) |
| u000078 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013707Z-b76c](../xterm-420/pairs/2026-11-18T013707Z-b76c/run.lisp.card.txt) |
| u000079 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013733Z-cb5b](../xterm-420/pairs/2026-11-18T013733Z-cb5b/run.lisp.card.txt) |
| u00007a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013759Z-b435](../xterm-420/pairs/2026-11-18T013759Z-b435/run.lisp.card.txt) |
| u00007b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013826Z-de15](../xterm-420/pairs/2026-11-18T013826Z-de15/run.lisp.card.txt) |
| u00007c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013923Z-b0d9](../xterm-420/pairs/2026-11-18T013923Z-b0d9/run.lisp.card.txt) |
| u00007d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013948Z-d733](../xterm-420/pairs/2026-11-18T013948Z-d733/run.lisp.card.txt) |
| u00007e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014043Z-3958](../xterm-420/pairs/2026-11-18T014043Z-3958/run.lisp.card.txt) |
| u0000a0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014108Z-b114](../xterm-420/pairs/2026-11-18T014108Z-b114/run.lisp.card.txt) |
| u0000aa | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014132Z-996e](../xterm-420/pairs/2026-11-18T014132Z-996e/run.lisp.card.txt) |
| u0000b0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014157Z-1e7a](../xterm-420/pairs/2026-11-18T014157Z-1e7a/run.lisp.card.txt) |
| u0000b8 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014222Z-0ead](../xterm-420/pairs/2026-11-18T014222Z-0ead/run.lisp.card.txt) |
| u000142 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014246Z-777b](../xterm-420/pairs/2026-11-18T014246Z-777b/run.lisp.card.txt) |
| u0001cd | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014311Z-6f04](../xterm-420/pairs/2026-11-18T014311Z-6f04/run.lisp.card.txt) |
| u0003b1 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014336Z-56fe](../xterm-420/pairs/2026-11-18T014336Z-56fe/run.lisp.card.txt) |
| u00058c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014401Z-e18d](../xterm-420/pairs/2026-11-18T014401Z-e18d/run.lisp.card.txt) |
| u0009dd | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014427Z-f8c6](../xterm-420/pairs/2026-11-18T014427Z-f8c6/run.lisp.card.txt) |
| u000a2a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014452Z-eb99](../xterm-420/pairs/2026-11-18T014452Z-eb99/run.lisp.card.txt) |
| u000a33 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014517Z-d95a](../xterm-420/pairs/2026-11-18T014517Z-d95a/run.lisp.card.txt) |
| u000a36 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014543Z-2028](../xterm-420/pairs/2026-11-18T014543Z-2028/run.lisp.card.txt) |
| u000db3 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014608Z-b88d](../xterm-420/pairs/2026-11-18T014608Z-b88d/run.lisp.card.txt) |
| u000e45 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014632Z-2b72](../xterm-420/pairs/2026-11-18T014632Z-2b72/run.lisp.card.txt) |
| u00108e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014657Z-6462](../xterm-420/pairs/2026-11-18T014657Z-6462/run.lisp.card.txt) |
| u001a4c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014722Z-caa7](../xterm-420/pairs/2026-11-18T014722Z-caa7/run.lisp.card.txt) |
| u001b33 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014747Z-8e5a](../xterm-420/pairs/2026-11-18T014747Z-8e5a/run.lisp.card.txt) |
| u00201d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014811Z-81bc](../xterm-420/pairs/2026-11-18T014811Z-81bc/run.lisp.card.txt) |
| u002033 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014835Z-288f](../xterm-420/pairs/2026-11-18T014835Z-288f/run.lisp.card.txt) |
| u0020c4 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014900Z-36e9](../xterm-420/pairs/2026-11-18T014900Z-36e9/run.lisp.card.txt) |
| u002135 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014925Z-674e](../xterm-420/pairs/2026-11-18T014925Z-674e/run.lisp.card.txt) |
| u002206 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014949Z-6d8b](../xterm-420/pairs/2026-11-18T014949Z-6d8b/run.lisp.card.txt) |
| u00249c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015014Z-1115](../xterm-420/pairs/2026-11-18T015014Z-1115/run.lisp.card.txt) |
| u002596 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015038Z-d0da](../xterm-420/pairs/2026-11-18T015038Z-d0da/run.lisp.card.txt) |
| u0025c1 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015102Z-da25](../xterm-420/pairs/2026-11-18T015102Z-da25/run.lisp.card.txt) |
| u0025cb | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015128Z-e5e6](../xterm-420/pairs/2026-11-18T015128Z-e5e6/run.lisp.card.txt) |
| u002642 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015153Z-1528](../xterm-420/pairs/2026-11-18T015153Z-1528/run.lisp.card.txt) |
| u00270d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015318Z-3cc7](../xterm-420/pairs/2026-11-18T015318Z-3cc7/run.lisp.card.txt) |
| u0027e8 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015343Z-d5fc](../xterm-420/pairs/2026-11-18T015343Z-d5fc/run.lisp.card.txt) |
| u0027ed | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015439Z-e011](../xterm-420/pairs/2026-11-18T015439Z-e011/run.lisp.card.txt) |
| u002986 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015604Z-642d](../xterm-420/pairs/2026-11-18T015604Z-642d/run.lisp.card.txt) |
| u00a7dd | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015629Z-b6ba](../xterm-420/pairs/2026-11-18T015629Z-b6ba/run.lisp.card.txt) |
| u00ab6c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015654Z-23c4](../xterm-420/pairs/2026-11-18T015654Z-23c4/run.lisp.card.txt) |
| u00abd0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015721Z-06f4](../xterm-420/pairs/2026-11-18T015721Z-06f4/run.lisp.card.txt) |
| u00ff64 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015816Z-6375](../xterm-420/pairs/2026-11-18T015816Z-6375/run.lisp.card.txt) |
| u00ff66 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020009Z-6e08](../xterm-420/pairs/2026-11-18T020009Z-6e08/run.lisp.card.txt) |
| u00ff6f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020133Z-9ea9](../xterm-420/pairs/2026-11-18T020133Z-9ea9/run.lisp.card.txt) |
| u00ff71 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020158Z-88fe](../xterm-420/pairs/2026-11-18T020158Z-88fe/run.lisp.card.txt) |
| u00ff9f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020224Z-d665](../xterm-420/pairs/2026-11-18T020224Z-d665/run.lisp.card.txt) |
| u00ffd2 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020250Z-e689](../xterm-420/pairs/2026-11-18T020250Z-e689/run.lisp.card.txt) |
| u00ffd7 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020344Z-0cf2](../xterm-420/pairs/2026-11-18T020344Z-0cf2/run.lisp.card.txt) |
| u00ffda | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020409Z-6841](../xterm-420/pairs/2026-11-18T020409Z-6841/run.lisp.card.txt) |
| u00ffe8 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020434Z-9f59](../xterm-420/pairs/2026-11-18T020434Z-9f59/run.lisp.card.txt) |
| u00ffed | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020500Z-0c0b](../xterm-420/pairs/2026-11-18T020500Z-0c0b/run.lisp.card.txt) |
| u00ffee | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020526Z-318d](../xterm-420/pairs/2026-11-18T020526Z-318d/run.lisp.card.txt) |
| u010ec9 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020621Z-f0dc](../xterm-420/pairs/2026-11-18T020621Z-f0dc/run.lisp.card.txt) |
| u011172 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020646Z-5ca6](../xterm-420/pairs/2026-11-18T020646Z-5ca6/run.lisp.card.txt) |
| u011a83 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020712Z-72e0](../xterm-420/pairs/2026-11-18T020712Z-72e0/run.lisp.card.txt) |
| u01247f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020738Z-d2a0](../xterm-420/pairs/2026-11-18T020738Z-d2a0/run.lisp.card.txt) |
| u012550 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020804Z-ac30](../xterm-420/pairs/2026-11-18T020804Z-ac30/run.lisp.card.txt) |
| u016100 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020930Z-85b8](../xterm-420/pairs/2026-11-18T020930Z-85b8/run.lisp.card.txt) |
| u016800 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020954Z-20e1](../xterm-420/pairs/2026-11-18T020954Z-20e1/run.lisp.card.txt) |
| u01cec0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021020Z-775a](../xterm-420/pairs/2026-11-18T021020Z-775a/run.lisp.card.txt) |
| u01d74e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021044Z-78c4](../xterm-420/pairs/2026-11-18T021044Z-78c4/run.lisp.card.txt) |
| u01e12c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021109Z-fcff](../xterm-420/pairs/2026-11-18T021109Z-fcff/run.lisp.card.txt) |
| u01f093 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021135Z-9f3a](../xterm-420/pairs/2026-11-18T021135Z-9f3a/run.lisp.card.txt) |
| u01f18d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021200Z-6e0e](../xterm-420/pairs/2026-11-18T021200Z-6e0e/run.lisp.card.txt) |
| u01f3cb | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021224Z-88cc](../xterm-420/pairs/2026-11-18T021224Z-88cc/run.lisp.card.txt) |
| u01f67f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021249Z-1465](../xterm-420/pairs/2026-11-18T021249Z-1465/run.lisp.card.txt) |
| u01f7f1 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021315Z-5825](../xterm-420/pairs/2026-11-18T021315Z-5825/run.lisp.card.txt) |
| u01f7ff | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021340Z-69f5](../xterm-420/pairs/2026-11-18T021340Z-69f5/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-420/pairs/2026-11-18T021404Z-e3a8/run.lisp.evidence/2026-11-18T021404Z-e3a8/1/1/captures/wcwidth-spec-width-narrow--demo.png"><img src="../xterm-420/pairs/2026-11-18T021404Z-e3a8/run.lisp.evidence/2026-11-18T021404Z-e3a8/1/1/captures/wcwidth-spec-width-narrow--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T021404Z-e3a8](../xterm-420/pairs/2026-11-18T021404Z-e3a8/run.lisp.card.txt) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · u01f1e6 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021431Z-dcbe](../xterm-420/pairs/2026-11-18T021431Z-dcbe/run.lisp.card.txt) |
| u01f1e6-01f1e7 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T021455Z-4ee1](../xterm-420/pairs/2026-11-18T021455Z-4ee1/run.lisp.card.txt) |
| u01f1e6-01f1e7-01f1e8 | fail ×2 | expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-18T021520Z-f611](../xterm-420/pairs/2026-11-18T021520Z-f611/run.lisp.card.txt) |
| u01f1e6-01f1e7-01f1e8-01f1e9 | pass ×2 | Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-18T021544Z-56ca](../xterm-420/pairs/2026-11-18T021544Z-56ca/run.lisp.card.txt) |
| u01f1ff | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021611Z-90b8](../xterm-420/pairs/2026-11-18T021611Z-90b8/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-420/pairs/2026-11-18T021708Z-14ae/run.lisp.evidence/2026-11-18T021708Z-14ae/1/1/captures/wcwidth-spec-width-regional--demo.png"><img src="../xterm-420/pairs/2026-11-18T021708Z-14ae/run.lisp.evidence/2026-11-18T021708Z-14ae/1/1/captures/wcwidth-spec-width-regional--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T021708Z-14ae](../xterm-420/pairs/2026-11-18T021708Z-14ae/run.lisp.card.txt) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · u00093b | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021832Z-60ee](../xterm-420/pairs/2026-11-18T021832Z-60ee/run.lisp.card.txt) |
| u000c44 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021858Z-b216](../xterm-420/pairs/2026-11-18T021858Z-b216/run.lisp.card.txt) |
| u000d02 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021924Z-f45a](../xterm-420/pairs/2026-11-18T021924Z-f45a/run.lisp.card.txt) |
| u00102c | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021950Z-c37c](../xterm-420/pairs/2026-11-18T021950Z-c37c/run.lisp.card.txt) |
| u001ba7 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T022016Z-b824](../xterm-420/pairs/2026-11-18T022016Z-b824/run.lisp.card.txt) |
| u00a952 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T022042Z-d3d2](../xterm-420/pairs/2026-11-18T022042Z-d3d2/run.lisp.card.txt) |
| u00aaee | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T022407Z-f959](../xterm-420/pairs/2026-11-18T022407Z-f959/run.lisp.card.txt) |
| u00abe9 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T022504Z-329f](../xterm-420/pairs/2026-11-18T022504Z-329f/run.lisp.card.txt) |
| u011002 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T022527Z-1339](../xterm-420/pairs/2026-11-18T022527Z-1339/run.lisp.card.txt) |
| u011082 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T022623Z-be2b](../xterm-420/pairs/2026-11-18T022623Z-be2b/run.lisp.card.txt) |
| u0110b7 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T022648Z-3240](../xterm-420/pairs/2026-11-18T022648Z-3240/run.lisp.card.txt) |
| u0116b6 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T022815Z-8bca](../xterm-420/pairs/2026-11-18T022815Z-8bca/run.lisp.card.txt) |
| u0119d1 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T022912Z-686e](../xterm-420/pairs/2026-11-18T022912Z-686e/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-420/pairs/2026-11-18T022940Z-184a/run.lisp.evidence/2026-11-18T022940Z-184a/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png"><img src="../xterm-420/pairs/2026-11-18T022940Z-184a/run.lisp.evidence/2026-11-18T022940Z-184a/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T022940Z-184a](../xterm-420/pairs/2026-11-18T022940Z-184a/run.lisp.card.txt) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · demo | fail · visual-unconfirmed ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-420/pairs/2026-11-16T201829Z-a17d/run.lisp.evidence/2026-11-16T201829Z-a17d/1/1/captures/wcwidth-spec-width-vs15--demo.png"><img src="../xterm-420/pairs/2026-11-16T201829Z-a17d/run.lisp.evidence/2026-11-16T201829Z-a17d/1/1/captures/wcwidth-spec-width-vs15--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T201829Z-a17d](../xterm-420/pairs/2026-11-16T201829Z-a17d/run.lisp.card.txt) |
| u000041-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T023038Z-148b](../xterm-420/pairs/2026-11-18T023038Z-148b/run.lisp.card.txt) |
| u00231a-00fe0e | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T023104Z-507a](../xterm-420/pairs/2026-11-18T023104Z-507a/run.lisp.card.txt) |
| u00263a-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T023130Z-5bdf](../xterm-420/pairs/2026-11-18T023130Z-5bdf/run.lisp.card.txt) |
| u002764-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T023156Z-a7a2](../xterm-420/pairs/2026-11-18T023156Z-a7a2/run.lisp.card.txt) |
| u01f600-00fe0e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T023221Z-b9b6](../xterm-420/pairs/2026-11-18T023221Z-b9b6/run.lisp.card.txt) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · u000041-00fe0f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T023246Z-58da](../xterm-420/pairs/2026-11-18T023246Z-58da/run.lisp.card.txt) |
| u00231a-00fe0f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T023312Z-6856](../xterm-420/pairs/2026-11-18T023312Z-6856/run.lisp.card.txt) |
| u00263a-00fe0f | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T023338Z-09c1](../xterm-420/pairs/2026-11-18T023338Z-09c1/run.lisp.card.txt) |
| u002764-00fe0f | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T023504Z-cbd8](../xterm-420/pairs/2026-11-18T023504Z-cbd8/run.lisp.card.txt) |
| u01f600-00fe0f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T023530Z-85db](../xterm-420/pairs/2026-11-18T023530Z-85db/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-420/pairs/2026-11-18T023557Z-0d9c/run.lisp.evidence/2026-11-18T023557Z-0d9c/1/1/captures/wcwidth-spec-width-vs16--demo.png"><img src="../xterm-420/pairs/2026-11-18T023557Z-0d9c/run.lisp.evidence/2026-11-18T023557Z-0d9c/1/1/captures/wcwidth-spec-width-vs16--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T023557Z-0d9c](../xterm-420/pairs/2026-11-18T023557Z-0d9c/run.lisp.card.txt) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · u00274e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T023624Z-8f42](../xterm-420/pairs/2026-11-18T023624Z-8f42/run.lisp.card.txt) |
| u003015 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T023651Z-cc42](../xterm-420/pairs/2026-11-18T023651Z-cc42/run.lisp.card.txt) |
| u0031ef | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T023718Z-442f](../xterm-420/pairs/2026-11-18T023718Z-442f/run.lisp.card.txt) |
| u00a016 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T023816Z-3e14](../xterm-420/pairs/2026-11-18T023816Z-3e14/run.lisp.card.txt) |
| u00ff05 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T023942Z-5f7b](../xterm-420/pairs/2026-11-18T023942Z-5f7b/run.lisp.card.txt) |
| u00ff0d | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024008Z-63cc](../xterm-420/pairs/2026-11-18T024008Z-63cc/run.lisp.card.txt) |
| u00ff1f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024034Z-18cd](../xterm-420/pairs/2026-11-18T024034Z-18cd/run.lisp.card.txt) |
| u00ff21 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024131Z-6451](../xterm-420/pairs/2026-11-18T024131Z-6451/run.lisp.card.txt) |
| u00ff3d | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024155Z-79b8](../xterm-420/pairs/2026-11-18T024155Z-79b8/run.lisp.card.txt) |
| u00ff41 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024220Z-dfde](../xterm-420/pairs/2026-11-18T024220Z-dfde/run.lisp.card.txt) |
| u00ff5a | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024245Z-af93](../xterm-420/pairs/2026-11-18T024245Z-af93/run.lisp.card.txt) |
| u00ff5c | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024311Z-8d99](../xterm-420/pairs/2026-11-18T024311Z-8d99/run.lisp.card.txt) |
| u00ff5d | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024336Z-d57d](../xterm-420/pairs/2026-11-18T024336Z-d57d/run.lisp.card.txt) |
| u00ffe2 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024402Z-644b](../xterm-420/pairs/2026-11-18T024402Z-644b/run.lisp.card.txt) |
| u00ffe3 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024429Z-f7be](../xterm-420/pairs/2026-11-18T024429Z-f7be/run.lisp.card.txt) |
| u00ffe6 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024552Z-1578](../xterm-420/pairs/2026-11-18T024552Z-1578/run.lisp.card.txt) |
| u018d80 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024617Z-0955](../xterm-420/pairs/2026-11-18T024617Z-0955/run.lisp.card.txt) |
| u01aff0 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024641Z-28df](../xterm-420/pairs/2026-11-18T024641Z-28df/run.lisp.card.txt) |
| u01aff5 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024706Z-6b86](../xterm-420/pairs/2026-11-18T024706Z-6b86/run.lisp.card.txt) |
| u01d300 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024731Z-3ed5](../xterm-420/pairs/2026-11-18T024731Z-3ed5/run.lisp.card.txt) |
| u01f248 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024755Z-d5a0](../xterm-420/pairs/2026-11-18T024755Z-d5a0/run.lisp.card.txt) |
| u01f3c4 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024820Z-b493](../xterm-420/pairs/2026-11-18T024820Z-b493/run.lisp.card.txt) |
| u01f3c7 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024844Z-3133](../xterm-420/pairs/2026-11-18T024844Z-3133/run.lisp.card.txt) |
| u01f48f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024909Z-c7c6](../xterm-420/pairs/2026-11-18T024909Z-c7c6/run.lisp.card.txt) |
| u01f54b | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024933Z-2941](../xterm-420/pairs/2026-11-18T024933Z-2941/run.lisp.card.txt) |
| u01f595 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024958Z-484d](../xterm-420/pairs/2026-11-18T024958Z-484d/run.lisp.card.txt) |
| u01f645 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T025022Z-3515](../xterm-420/pairs/2026-11-18T025022Z-3515/run.lisp.card.txt) |
| u01f6a3 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T025047Z-aa8c](../xterm-420/pairs/2026-11-18T025047Z-aa8c/run.lisp.card.txt) |
| u01f6b4 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T025113Z-6e01](../xterm-420/pairs/2026-11-18T025113Z-6e01/run.lisp.card.txt) |
| u01f6d8 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T025138Z-fc60](../xterm-420/pairs/2026-11-18T025138Z-fc60/run.lisp.card.txt) |
| u01f6d9 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T025204Z-8c87](../xterm-420/pairs/2026-11-18T025204Z-8c87/run.lisp.card.txt) |
| u01f919 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T025230Z-95ed](../xterm-420/pairs/2026-11-18T025230Z-95ed/run.lisp.card.txt) |
| u01f939 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T025326Z-3798](../xterm-420/pairs/2026-11-18T025326Z-3798/run.lisp.card.txt) |
| u01f945 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T025421Z-0bc3](../xterm-420/pairs/2026-11-18T025421Z-0bc3/run.lisp.card.txt) |
| u01f9b9 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T025546Z-2d70](../xterm-420/pairs/2026-11-18T025546Z-2d70/run.lisp.card.txt) |
| u01fa8b | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T025644Z-27b7](../xterm-420/pairs/2026-11-18T025644Z-27b7/run.lisp.card.txt) |
| u01fa8c | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T025809Z-2cc1](../xterm-420/pairs/2026-11-18T025809Z-2cc1/run.lisp.card.txt) |
| u01fa8d | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T025833Z-0473](../xterm-420/pairs/2026-11-18T025833Z-0473/run.lisp.card.txt) |
| u01facc | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T025857Z-259f](../xterm-420/pairs/2026-11-18T025857Z-259f/run.lisp.card.txt) |
| u01fadd | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T025921Z-44d8](../xterm-420/pairs/2026-11-18T025921Z-44d8/run.lisp.card.txt) |
| u01fae8 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T025946Z-d790](../xterm-420/pairs/2026-11-18T025946Z-d790/run.lisp.card.txt) |
| u01faeb | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T030011Z-2625](../xterm-420/pairs/2026-11-18T030011Z-2625/run.lisp.card.txt) |
| u01faf9 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T030037Z-f78d](../xterm-420/pairs/2026-11-18T030037Z-f78d/run.lisp.card.txt) |
| u01fafa | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T030102Z-355a](../xterm-420/pairs/2026-11-18T030102Z-355a/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-420/pairs/2026-11-18T030128Z-ef2b/run.lisp.evidence/2026-11-18T030128Z-ef2b/1/1/captures/wcwidth-spec-width-wide--demo.png"><img src="../xterm-420/pairs/2026-11-18T030128Z-ef2b/run.lisp.evidence/2026-11-18T030128Z-ef2b/1/1/captures/wcwidth-spec-width-wide--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T030128Z-ef2b](../xterm-420/pairs/2026-11-18T030128Z-ef2b/run.lisp.card.txt) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · u01f469-00200d-01f4bb | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-18T030255Z-cdc2](../xterm-420/pairs/2026-11-18T030255Z-cdc2/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../xterm-420/pairs/2026-11-18T030320Z-401a/run.lisp.evidence/2026-11-18T030320Z-401a/1/1/captures/wcwidth-spec-width-zwj--demo.png"><img src="../xterm-420/pairs/2026-11-18T030320Z-401a/run.lisp.evidence/2026-11-18T030320Z-401a/1/1/captures/wcwidth-spec-width-zwj--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T030320Z-401a](../xterm-420/pairs/2026-11-18T030320Z-401a/run.lisp.card.txt) |
