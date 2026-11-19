# xterm-220-udk--wcwidth-spec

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
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · u0000ad <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T191546Z-5ae2](../xterm-220-udk/pairs/2026-11-17T191546Z-5ae2/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-220-udk/pairs/2026-11-17T191609Z-d092/run.lisp.evidence/2026-11-17T191609Z-d092/1/1/captures/wcwidth-spec-width-exceptions--demo.png"><img src="../xterm-220-udk/pairs/2026-11-17T191609Z-d092/run.lisp.evidence/2026-11-17T191609Z-d092/1/1/captures/wcwidth-spec-width-exceptions--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T191609Z-d092](../xterm-220-udk/pairs/2026-11-17T191609Z-d092/run.lisp) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · u001100-001161-0011a8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T191635Z-3da3](../xterm-220-udk/pairs/2026-11-17T191635Z-3da3/run.lisp) |
| u00115f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T191658Z-60fa](../xterm-220-udk/pairs/2026-11-17T191658Z-60fa/run.lisp) |
| u001160 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T191722Z-99b5](../xterm-220-udk/pairs/2026-11-17T191722Z-99b5/run.lisp) |
| u0011ff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T191745Z-cb82](../xterm-220-udk/pairs/2026-11-17T191745Z-cb82/run.lisp) |
| u00d7b0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T191808Z-915c](../xterm-220-udk/pairs/2026-11-17T191808Z-915c/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-220-udk/pairs/2026-11-17T191833Z-d184/run.lisp.evidence/2026-11-17T191833Z-d184/1/1/captures/wcwidth-spec-width-hangul--demo.png"><img src="../xterm-220-udk/pairs/2026-11-17T191833Z-d184/run.lisp.evidence/2026-11-17T191833Z-d184/1/1/captures/wcwidth-spec-width-hangul--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T191833Z-d184](../xterm-220-udk/pairs/2026-11-17T191833Z-d184/run.lisp) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · u000915-00093c-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T191858Z-6fc0](../xterm-220-udk/pairs/2026-11-17T191858Z-6fc0/run.lisp) |
| u000915-00093c-00094d-00200d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T191921Z-f808](../xterm-220-udk/pairs/2026-11-17T191921Z-f808/run.lisp) |
| u000915-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T191945Z-ab41](../xterm-220-udk/pairs/2026-11-17T191945Z-ab41/run.lisp) |
| u000915-00094d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T192009Z-4050](../xterm-220-udk/pairs/2026-11-17T192009Z-4050/run.lisp) |
| u000915-00094d-00200c-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T192032Z-7ded](../xterm-220-udk/pairs/2026-11-17T192032Z-7ded/run.lisp) |
| u000b95-000bcd-000b95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T192056Z-3565](../xterm-220-udk/pairs/2026-11-17T192056Z-3565/run.lisp) |
| u000c95-000ccd-000c95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T192119Z-5e68](../xterm-220-udk/pairs/2026-11-17T192119Z-5e68/run.lisp) |
| u000d9a-000dca-000d9a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T192143Z-fdfd](../xterm-220-udk/pairs/2026-11-17T192143Z-fdfd/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-220-udk/pairs/2026-11-17T192207Z-ac18/run.lisp.evidence/2026-11-17T192207Z-ac18/1/1/captures/wcwidth-spec-width-indic--demo.png"><img src="../xterm-220-udk/pairs/2026-11-17T192207Z-ac18/run.lisp.evidence/2026-11-17T192207Z-ac18/1/1/captures/wcwidth-spec-width-indic--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T192207Z-ac18](../xterm-220-udk/pairs/2026-11-17T192207Z-ac18/run.lisp) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · latin-combining-acute <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T192232Z-e449](../xterm-220-udk/pairs/2026-11-17T192232Z-e449/run.lisp) |
| u000061-000301-000308 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T192256Z-d9a3](../xterm-220-udk/pairs/2026-11-17T192256Z-d9a3/run.lisp) |
| u000301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192320Z-94e0](../xterm-220-udk/pairs/2026-11-17T192320Z-94e0/run.lisp) |
| u000488 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192343Z-bb05](../xterm-220-udk/pairs/2026-11-17T192343Z-bb05/run.lisp) |
| u000489 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192407Z-cb51](../xterm-220-udk/pairs/2026-11-17T192407Z-cb51/run.lisp) |
| u000670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192431Z-8865](../xterm-220-udk/pairs/2026-11-17T192431Z-8865/run.lisp) |
| u0009cd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192455Z-eba8](../xterm-220-udk/pairs/2026-11-17T192455Z-eba8/run.lisp) |
| u000acd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192519Z-f6ac](../xterm-220-udk/pairs/2026-11-17T192519Z-f6ac/run.lisp) |
| u000b63 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192542Z-d181](../xterm-220-udk/pairs/2026-11-17T192542Z-d181/run.lisp) |
| u000bcd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192607Z-c87f](../xterm-220-udk/pairs/2026-11-17T192607Z-c87f/run.lisp) |
| u000c4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192630Z-f79b](../xterm-220-udk/pairs/2026-11-17T192630Z-f79b/run.lisp) |
| u000d41 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192654Z-4b91](../xterm-220-udk/pairs/2026-11-17T192654Z-4b91/run.lisp) |
| u000d4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192718Z-219e](../xterm-220-udk/pairs/2026-11-17T192718Z-219e/run.lisp) |
| u001074 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192743Z-cfee](../xterm-220-udk/pairs/2026-11-17T192743Z-cfee/run.lisp) |
| u001086 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192808Z-a774](../xterm-220-udk/pairs/2026-11-17T192808Z-a774/run.lisp) |
| u001752 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192833Z-d109](../xterm-220-udk/pairs/2026-11-17T192833Z-d109/run.lisp) |
| u001abe <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192858Z-7b70](../xterm-220-udk/pairs/2026-11-17T192858Z-7b70/run.lisp) |
| u001ade <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T192923Z-4dd2](../xterm-220-udk/pairs/2026-11-17T192923Z-4dd2/run.lisp) |
| u001aec <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T192948Z-9749](../xterm-220-udk/pairs/2026-11-17T192948Z-9749/run.lisp) |
| u001b73 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193013Z-b9d2](../xterm-220-udk/pairs/2026-11-17T193013Z-b9d2/run.lisp) |
| u001dff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193038Z-1c02](../xterm-220-udk/pairs/2026-11-17T193038Z-1c02/run.lisp) |
| u0020dd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193103Z-1caf](../xterm-220-udk/pairs/2026-11-17T193103Z-1caf/run.lisp) |
| u0020e0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193128Z-6914](../xterm-220-udk/pairs/2026-11-17T193128Z-6914/run.lisp) |
| u0020e2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193152Z-a11d](../xterm-220-udk/pairs/2026-11-17T193152Z-a11d/run.lisp) |
| u0020e4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193215Z-0c8c](../xterm-220-udk/pairs/2026-11-17T193215Z-0c8c/run.lisp) |
| u00a670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193239Z-fc09](../xterm-220-udk/pairs/2026-11-17T193239Z-fc09/run.lisp) |
| u00a672 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193302Z-2858](../xterm-220-udk/pairs/2026-11-17T193302Z-2858/run.lisp) |
| u00a8c4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193327Z-5e4e](../xterm-220-udk/pairs/2026-11-17T193327Z-5e4e/run.lisp) |
| u010a06 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193350Z-4eec](../xterm-220-udk/pairs/2026-11-17T193350Z-4eec/run.lisp) |
| u011046 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193414Z-1f5b](../xterm-220-udk/pairs/2026-11-17T193414Z-1f5b/run.lisp) |
| u0110b9 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193438Z-8a34](../xterm-220-udk/pairs/2026-11-17T193438Z-8a34/run.lisp) |
| u011301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193502Z-16ea](../xterm-220-udk/pairs/2026-11-17T193502Z-16ea/run.lisp) |
| u011442 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193526Z-3133](../xterm-220-udk/pairs/2026-11-17T193526Z-3133/run.lisp) |
| u0114c2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193551Z-3565](../xterm-220-udk/pairs/2026-11-17T193551Z-3565/run.lisp) |
| u011839 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193616Z-45bb](../xterm-220-udk/pairs/2026-11-17T193616Z-45bb/run.lisp) |
| u011cb2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193640Z-15db](../xterm-220-udk/pairs/2026-11-17T193640Z-15db/run.lisp) |
| u011df0 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T193705Z-4e1e](../xterm-220-udk/pairs/2026-11-17T193705Z-4e1e/run.lisp) |
| u01da3b <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193730Z-64bf](../xterm-220-udk/pairs/2026-11-17T193730Z-64bf/run.lisp) |
| u01e08f <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193755Z-3ffd](../xterm-220-udk/pairs/2026-11-17T193755Z-3ffd/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-220-udk/pairs/2026-11-17T193820Z-9f85/run.lisp.evidence/2026-11-17T193820Z-9f85/1/1/captures/wcwidth-spec-width-marks--demo.png"><img src="../xterm-220-udk/pairs/2026-11-17T193820Z-9f85/run.lisp.evidence/2026-11-17T193820Z-9f85/1/1/captures/wcwidth-spec-width-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T193820Z-9f85](../xterm-220-udk/pairs/2026-11-17T193820Z-9f85/run.lisp) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · u000041-01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-17T193846Z-32cf](../xterm-220-udk/pairs/2026-11-17T193846Z-32cf/run.lisp) |
| u01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T193912Z-9113](../xterm-220-udk/pairs/2026-11-17T193912Z-9113/run.lisp) |
| u01f3ff <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T193936Z-3ea6](../xterm-220-udk/pairs/2026-11-17T193936Z-3ea6/run.lisp) |
| u01f44d-01f3fb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T194000Z-bf87](../xterm-220-udk/pairs/2026-11-17T194000Z-bf87/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../xterm-220-udk/pairs/2026-11-17T194024Z-42c1/run.lisp.evidence/2026-11-17T194024Z-42c1/1/1/captures/wcwidth-spec-width-modifiers--demo.png"><img src="../xterm-220-udk/pairs/2026-11-17T194024Z-42c1/run.lisp.evidence/2026-11-17T194024Z-42c1/1/1/captures/wcwidth-spec-width-modifiers--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T194024Z-42c1](../xterm-220-udk/pairs/2026-11-17T194024Z-42c1/run.lisp) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · u000020 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194049Z-39b0](../xterm-220-udk/pairs/2026-11-17T194049Z-39b0/run.lisp) |
| u000021 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194113Z-73ef](../xterm-220-udk/pairs/2026-11-17T194113Z-73ef/run.lisp) |
| u000022 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194138Z-2727](../xterm-220-udk/pairs/2026-11-17T194138Z-2727/run.lisp) |
| u000023 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194233Z-baff](../xterm-220-udk/pairs/2026-11-17T194233Z-baff/run.lisp) |
| u000024 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194427Z-917a](../xterm-220-udk/pairs/2026-11-17T194427Z-917a/run.lisp) |
| u000025 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194621Z-8fd9](../xterm-220-udk/pairs/2026-11-17T194621Z-8fd9/run.lisp) |
| u000026 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194645Z-bb4c](../xterm-220-udk/pairs/2026-11-17T194645Z-bb4c/run.lisp) |
| u000027 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194808Z-c9d1](../xterm-220-udk/pairs/2026-11-17T194808Z-c9d1/run.lisp) |
| u000028 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194831Z-42e8](../xterm-220-udk/pairs/2026-11-17T194831Z-42e8/run.lisp) |
| u000029 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194854Z-2eb8](../xterm-220-udk/pairs/2026-11-17T194854Z-2eb8/run.lisp) |
| u00002a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194919Z-58d2](../xterm-220-udk/pairs/2026-11-17T194919Z-58d2/run.lisp) |
| u00002b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195015Z-5b4f](../xterm-220-udk/pairs/2026-11-17T195015Z-5b4f/run.lisp) |
| u00002c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195107Z-676b](../xterm-220-udk/pairs/2026-11-17T195107Z-676b/run.lisp) |
| u00002d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195131Z-287c](../xterm-220-udk/pairs/2026-11-17T195131Z-287c/run.lisp) |
| u00002e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195154Z-d06d](../xterm-220-udk/pairs/2026-11-17T195154Z-d06d/run.lisp) |
| u00002f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195218Z-a174](../xterm-220-udk/pairs/2026-11-17T195218Z-a174/run.lisp) |
| u000030 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195242Z-592d](../xterm-220-udk/pairs/2026-11-17T195242Z-592d/run.lisp) |
| u000031 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195336Z-6144](../xterm-220-udk/pairs/2026-11-17T195336Z-6144/run.lisp) |
| u000032 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195400Z-732b](../xterm-220-udk/pairs/2026-11-17T195400Z-732b/run.lisp) |
| u000033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195452Z-1609](../xterm-220-udk/pairs/2026-11-17T195452Z-1609/run.lisp) |
| u000034 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195516Z-7dde](../xterm-220-udk/pairs/2026-11-17T195516Z-7dde/run.lisp) |
| u000035 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195540Z-7312](../xterm-220-udk/pairs/2026-11-17T195540Z-7312/run.lisp) |
| u000036 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195603Z-c903](../xterm-220-udk/pairs/2026-11-17T195603Z-c903/run.lisp) |
| u000037 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195627Z-58fe](../xterm-220-udk/pairs/2026-11-17T195627Z-58fe/run.lisp) |
| u000038 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195651Z-3258](../xterm-220-udk/pairs/2026-11-17T195651Z-3258/run.lisp) |
| u000039 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195714Z-a4ea](../xterm-220-udk/pairs/2026-11-17T195714Z-a4ea/run.lisp) |
| u00003a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195738Z-482b](../xterm-220-udk/pairs/2026-11-17T195738Z-482b/run.lisp) |
| u00003b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195802Z-760d](../xterm-220-udk/pairs/2026-11-17T195802Z-760d/run.lisp) |
| u00003c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195825Z-9d45](../xterm-220-udk/pairs/2026-11-17T195825Z-9d45/run.lisp) |
| u00003d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195849Z-7ac4](../xterm-220-udk/pairs/2026-11-17T195849Z-7ac4/run.lisp) |
| u00003e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195913Z-a183](../xterm-220-udk/pairs/2026-11-17T195913Z-a183/run.lisp) |
| u00003f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195937Z-6d3e](../xterm-220-udk/pairs/2026-11-17T195937Z-6d3e/run.lisp) |
| u000040 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200000Z-931f](../xterm-220-udk/pairs/2026-11-17T200000Z-931f/run.lisp) |
| u000041 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200024Z-a4b5](../xterm-220-udk/pairs/2026-11-17T200024Z-a4b5/run.lisp) |
| u000042 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200048Z-eaba](../xterm-220-udk/pairs/2026-11-17T200048Z-eaba/run.lisp) |
| u000043 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200112Z-8cd3](../xterm-220-udk/pairs/2026-11-17T200112Z-8cd3/run.lisp) |
| u000044 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200135Z-13cd](../xterm-220-udk/pairs/2026-11-17T200135Z-13cd/run.lisp) |
| u000045 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200159Z-17a5](../xterm-220-udk/pairs/2026-11-17T200159Z-17a5/run.lisp) |
| u000046 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200223Z-2241](../xterm-220-udk/pairs/2026-11-17T200223Z-2241/run.lisp) |
| u000047 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200246Z-1816](../xterm-220-udk/pairs/2026-11-17T200246Z-1816/run.lisp) |
| u000048 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200310Z-261b](../xterm-220-udk/pairs/2026-11-17T200310Z-261b/run.lisp) |
| u000049 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200334Z-6168](../xterm-220-udk/pairs/2026-11-17T200334Z-6168/run.lisp) |
| u00004a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200358Z-c2bd](../xterm-220-udk/pairs/2026-11-17T200358Z-c2bd/run.lisp) |
| u00004b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200422Z-2721](../xterm-220-udk/pairs/2026-11-17T200422Z-2721/run.lisp) |
| u00004c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200445Z-8711](../xterm-220-udk/pairs/2026-11-17T200445Z-8711/run.lisp) |
| u00004d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200509Z-1384](../xterm-220-udk/pairs/2026-11-17T200509Z-1384/run.lisp) |
| u00004e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200533Z-8331](../xterm-220-udk/pairs/2026-11-17T200533Z-8331/run.lisp) |
| u00004f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200557Z-07d8](../xterm-220-udk/pairs/2026-11-17T200557Z-07d8/run.lisp) |
| u000050 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200621Z-eb9c](../xterm-220-udk/pairs/2026-11-17T200621Z-eb9c/run.lisp) |
| u000051 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200644Z-460a](../xterm-220-udk/pairs/2026-11-17T200644Z-460a/run.lisp) |
| u000052 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200708Z-f9bd](../xterm-220-udk/pairs/2026-11-17T200708Z-f9bd/run.lisp) |
| u000053 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200732Z-7753](../xterm-220-udk/pairs/2026-11-17T200732Z-7753/run.lisp) |
| u000054 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200756Z-9220](../xterm-220-udk/pairs/2026-11-17T200756Z-9220/run.lisp) |
| u000055 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200819Z-9d8f](../xterm-220-udk/pairs/2026-11-17T200819Z-9d8f/run.lisp) |
| u000056 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200843Z-5678](../xterm-220-udk/pairs/2026-11-17T200843Z-5678/run.lisp) |
| u000057 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200907Z-cea0](../xterm-220-udk/pairs/2026-11-17T200907Z-cea0/run.lisp) |
| u000058 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200931Z-7472](../xterm-220-udk/pairs/2026-11-17T200931Z-7472/run.lisp) |
| u000059 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200955Z-b7e1](../xterm-220-udk/pairs/2026-11-17T200955Z-b7e1/run.lisp) |
| u00005a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201018Z-e4ed](../xterm-220-udk/pairs/2026-11-17T201018Z-e4ed/run.lisp) |
| u00005b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201042Z-fc20](../xterm-220-udk/pairs/2026-11-17T201042Z-fc20/run.lisp) |
| u00005c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201106Z-537f](../xterm-220-udk/pairs/2026-11-17T201106Z-537f/run.lisp) |
| u00005d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201130Z-ce7a](../xterm-220-udk/pairs/2026-11-17T201130Z-ce7a/run.lisp) |
| u00005e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201154Z-a512](../xterm-220-udk/pairs/2026-11-17T201154Z-a512/run.lisp) |
| u00005f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201217Z-5fe8](../xterm-220-udk/pairs/2026-11-17T201217Z-5fe8/run.lisp) |
| u000060 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201241Z-0fd9](../xterm-220-udk/pairs/2026-11-17T201241Z-0fd9/run.lisp) |
| u000061 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201305Z-5054](../xterm-220-udk/pairs/2026-11-17T201305Z-5054/run.lisp) |
| u000062 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201329Z-e1c8](../xterm-220-udk/pairs/2026-11-17T201329Z-e1c8/run.lisp) |
| u000063 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201353Z-1099](../xterm-220-udk/pairs/2026-11-17T201353Z-1099/run.lisp) |
| u000064 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201447Z-0ddd](../xterm-220-udk/pairs/2026-11-17T201447Z-0ddd/run.lisp) |
| u000065 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201610Z-4bb0](../xterm-220-udk/pairs/2026-11-17T201610Z-4bb0/run.lisp) |
| u000066 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201634Z-0f49](../xterm-220-udk/pairs/2026-11-17T201634Z-0f49/run.lisp) |
| u000067 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201658Z-9f13](../xterm-220-udk/pairs/2026-11-17T201658Z-9f13/run.lisp) |
| u000068 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201722Z-5ec0](../xterm-220-udk/pairs/2026-11-17T201722Z-5ec0/run.lisp) |
| u000069 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201746Z-3f0b](../xterm-220-udk/pairs/2026-11-17T201746Z-3f0b/run.lisp) |
| u00006a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201810Z-806d](../xterm-220-udk/pairs/2026-11-17T201810Z-806d/run.lisp) |
| u00006b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201834Z-2ccb](../xterm-220-udk/pairs/2026-11-17T201834Z-2ccb/run.lisp) |
| u00006c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201857Z-0603](../xterm-220-udk/pairs/2026-11-17T201857Z-0603/run.lisp) |
| u00006d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201921Z-65b2](../xterm-220-udk/pairs/2026-11-17T201921Z-65b2/run.lisp) |
| u00006e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201945Z-d249](../xterm-220-udk/pairs/2026-11-17T201945Z-d249/run.lisp) |
| u00006f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202009Z-5b10](../xterm-220-udk/pairs/2026-11-17T202009Z-5b10/run.lisp) |
| u000070 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202032Z-bde3](../xterm-220-udk/pairs/2026-11-17T202032Z-bde3/run.lisp) |
| u000071 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202056Z-e2ee](../xterm-220-udk/pairs/2026-11-17T202056Z-e2ee/run.lisp) |
| u000072 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202121Z-0db4](../xterm-220-udk/pairs/2026-11-17T202121Z-0db4/run.lisp) |
| u000073 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202145Z-1688](../xterm-220-udk/pairs/2026-11-17T202145Z-1688/run.lisp) |
| u000074 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202210Z-1398](../xterm-220-udk/pairs/2026-11-17T202210Z-1398/run.lisp) |
| u000075 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202234Z-4d21](../xterm-220-udk/pairs/2026-11-17T202234Z-4d21/run.lisp) |
| u000076 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202258Z-0e55](../xterm-220-udk/pairs/2026-11-17T202258Z-0e55/run.lisp) |
| u000077 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202321Z-b585](../xterm-220-udk/pairs/2026-11-17T202321Z-b585/run.lisp) |
| u000078 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202345Z-96ce](../xterm-220-udk/pairs/2026-11-17T202345Z-96ce/run.lisp) |
| u000079 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202409Z-3b7e](../xterm-220-udk/pairs/2026-11-17T202409Z-3b7e/run.lisp) |
| u00007a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202433Z-9c33](../xterm-220-udk/pairs/2026-11-17T202433Z-9c33/run.lisp) |
| u00007b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202458Z-120f](../xterm-220-udk/pairs/2026-11-17T202458Z-120f/run.lisp) |
| u00007c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202522Z-121c](../xterm-220-udk/pairs/2026-11-17T202522Z-121c/run.lisp) |
| u00007d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202547Z-3d6d](../xterm-220-udk/pairs/2026-11-17T202547Z-3d6d/run.lisp) |
| u00007e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202610Z-a349](../xterm-220-udk/pairs/2026-11-17T202610Z-a349/run.lisp) |
| u0000a0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202634Z-a81d](../xterm-220-udk/pairs/2026-11-17T202634Z-a81d/run.lisp) |
| u0000aa <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202658Z-efdd](../xterm-220-udk/pairs/2026-11-17T202658Z-efdd/run.lisp) |
| u0000b0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202722Z-87ab](../xterm-220-udk/pairs/2026-11-17T202722Z-87ab/run.lisp) |
| u0000b8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202747Z-bad7](../xterm-220-udk/pairs/2026-11-17T202747Z-bad7/run.lisp) |
| u000142 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202812Z-467a](../xterm-220-udk/pairs/2026-11-17T202812Z-467a/run.lisp) |
| u0001cd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202838Z-c1ce](../xterm-220-udk/pairs/2026-11-17T202838Z-c1ce/run.lisp) |
| u0003b1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202903Z-4f64](../xterm-220-udk/pairs/2026-11-17T202903Z-4f64/run.lisp) |
| u00058c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202928Z-4608](../xterm-220-udk/pairs/2026-11-17T202928Z-4608/run.lisp) |
| u0009dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202953Z-639f](../xterm-220-udk/pairs/2026-11-17T202953Z-639f/run.lisp) |
| u000a2a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203018Z-a46c](../xterm-220-udk/pairs/2026-11-17T203018Z-a46c/run.lisp) |
| u000a33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203043Z-d8bc](../xterm-220-udk/pairs/2026-11-17T203043Z-d8bc/run.lisp) |
| u000a36 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203109Z-7a49](../xterm-220-udk/pairs/2026-11-17T203109Z-7a49/run.lisp) |
| u000db3 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203133Z-0c59](../xterm-220-udk/pairs/2026-11-17T203133Z-0c59/run.lisp) |
| u000e45 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203157Z-7bac](../xterm-220-udk/pairs/2026-11-17T203157Z-7bac/run.lisp) |
| u00108e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203221Z-8962](../xterm-220-udk/pairs/2026-11-17T203221Z-8962/run.lisp) |
| u001a4c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203245Z-52c2](../xterm-220-udk/pairs/2026-11-17T203245Z-52c2/run.lisp) |
| u001b33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203309Z-8cc2](../xterm-220-udk/pairs/2026-11-17T203309Z-8cc2/run.lisp) |
| u00201d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203332Z-2f21](../xterm-220-udk/pairs/2026-11-17T203332Z-2f21/run.lisp) |
| u002033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203356Z-f8a1](../xterm-220-udk/pairs/2026-11-17T203356Z-f8a1/run.lisp) |
| u0020c4 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203421Z-40e2](../xterm-220-udk/pairs/2026-11-17T203421Z-40e2/run.lisp) |
| u002135 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203446Z-35b3](../xterm-220-udk/pairs/2026-11-17T203446Z-35b3/run.lisp) |
| u002206 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203511Z-8b61](../xterm-220-udk/pairs/2026-11-17T203511Z-8b61/run.lisp) |
| u00249c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203607Z-1ade](../xterm-220-udk/pairs/2026-11-17T203607Z-1ade/run.lisp) |
| u002596 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203633Z-7050](../xterm-220-udk/pairs/2026-11-17T203633Z-7050/run.lisp) |
| u0025c1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203728Z-8289](../xterm-220-udk/pairs/2026-11-17T203728Z-8289/run.lisp) |
| u0025cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203752Z-4407](../xterm-220-udk/pairs/2026-11-17T203752Z-4407/run.lisp) |
| u002642 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203818Z-f9c0](../xterm-220-udk/pairs/2026-11-17T203818Z-f9c0/run.lisp) |
| u00270d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203843Z-130f](../xterm-220-udk/pairs/2026-11-17T203843Z-130f/run.lisp) |
| u0027e8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203909Z-7608](../xterm-220-udk/pairs/2026-11-17T203909Z-7608/run.lisp) |
| u0027ed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203934Z-1d60](../xterm-220-udk/pairs/2026-11-17T203934Z-1d60/run.lisp) |
| u002986 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203959Z-5522](../xterm-220-udk/pairs/2026-11-17T203959Z-5522/run.lisp) |
| u00a7dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204025Z-98c2](../xterm-220-udk/pairs/2026-11-17T204025Z-98c2/run.lisp) |
| u00ab6c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204052Z-24af](../xterm-220-udk/pairs/2026-11-17T204052Z-24af/run.lisp) |
| u00abd0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204120Z-cd93](../xterm-220-udk/pairs/2026-11-17T204120Z-cd93/run.lisp) |
| u00ff64 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204148Z-ed65](../xterm-220-udk/pairs/2026-11-17T204148Z-ed65/run.lisp) |
| u00ff66 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204243Z-ea8e](../xterm-220-udk/pairs/2026-11-17T204243Z-ea8e/run.lisp) |
| u00ff6f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204306Z-0018](../xterm-220-udk/pairs/2026-11-17T204306Z-0018/run.lisp) |
| u00ff71 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204330Z-dba2](../xterm-220-udk/pairs/2026-11-17T204330Z-dba2/run.lisp) |
| u00ff9f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204354Z-0fbd](../xterm-220-udk/pairs/2026-11-17T204354Z-0fbd/run.lisp) |
| u00ffd2 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204419Z-1c68](../xterm-220-udk/pairs/2026-11-17T204419Z-1c68/run.lisp) |
| u00ffd7 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204443Z-e460](../xterm-220-udk/pairs/2026-11-17T204443Z-e460/run.lisp) |
| u00ffda <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204506Z-c177](../xterm-220-udk/pairs/2026-11-17T204506Z-c177/run.lisp) |
| u00ffe8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204530Z-a3a4](../xterm-220-udk/pairs/2026-11-17T204530Z-a3a4/run.lisp) |
| u00ffed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204554Z-efed](../xterm-220-udk/pairs/2026-11-17T204554Z-efed/run.lisp) |
| u00ffee <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204619Z-38cd](../xterm-220-udk/pairs/2026-11-17T204619Z-38cd/run.lisp) |
| u010ec9 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204643Z-3413](../xterm-220-udk/pairs/2026-11-17T204643Z-3413/run.lisp) |
| u011172 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204707Z-ee7b](../xterm-220-udk/pairs/2026-11-17T204707Z-ee7b/run.lisp) |
| u011a83 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204731Z-0797](../xterm-220-udk/pairs/2026-11-17T204731Z-0797/run.lisp) |
| u01247f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204756Z-3e67](../xterm-220-udk/pairs/2026-11-17T204756Z-3e67/run.lisp) |
| u012550 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204821Z-833c](../xterm-220-udk/pairs/2026-11-17T204821Z-833c/run.lisp) |
| u016100 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204846Z-dcd2](../xterm-220-udk/pairs/2026-11-17T204846Z-dcd2/run.lisp) |
| u016800 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204911Z-28a6](../xterm-220-udk/pairs/2026-11-17T204911Z-28a6/run.lisp) |
| u01cec0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204936Z-1d63](../xterm-220-udk/pairs/2026-11-17T204936Z-1d63/run.lisp) |
| u01d74e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205001Z-e471](../xterm-220-udk/pairs/2026-11-17T205001Z-e471/run.lisp) |
| u01e12c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205025Z-f28a](../xterm-220-udk/pairs/2026-11-17T205025Z-f28a/run.lisp) |
| u01f093 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205050Z-bd57](../xterm-220-udk/pairs/2026-11-17T205050Z-bd57/run.lisp) |
| u01f18d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205115Z-80cc](../xterm-220-udk/pairs/2026-11-17T205115Z-80cc/run.lisp) |
| u01f3cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205140Z-791c](../xterm-220-udk/pairs/2026-11-17T205140Z-791c/run.lisp) |
| u01f67f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205204Z-494f](../xterm-220-udk/pairs/2026-11-17T205204Z-494f/run.lisp) |
| u01f7f1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205229Z-37ee](../xterm-220-udk/pairs/2026-11-17T205229Z-37ee/run.lisp) |
| u01f7ff <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205253Z-95a5](../xterm-220-udk/pairs/2026-11-17T205253Z-95a5/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-220-udk/pairs/2026-11-17T205318Z-b01b/run.lisp.evidence/2026-11-17T205318Z-b01b/1/1/captures/wcwidth-spec-width-narrow--demo.png"><img src="../xterm-220-udk/pairs/2026-11-17T205318Z-b01b/run.lisp.evidence/2026-11-17T205318Z-b01b/1/1/captures/wcwidth-spec-width-narrow--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T205318Z-b01b](../xterm-220-udk/pairs/2026-11-17T205318Z-b01b/run.lisp) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · u01f1e6 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205344Z-93d8](../xterm-220-udk/pairs/2026-11-17T205344Z-93d8/run.lisp) |
| u01f1e6-01f1e7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T205408Z-aea5](../xterm-220-udk/pairs/2026-11-17T205408Z-aea5/run.lisp) |
| u01f1e6-01f1e7-01f1e8 <sub>draft</sub> | fail ×2 | expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-17T205433Z-e7cc](../xterm-220-udk/pairs/2026-11-17T205433Z-e7cc/run.lisp) |
| u01f1e6-01f1e7-01f1e8-01f1e9 <sub>draft</sub> | pass ×2 | Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T205457Z-2fe3](../xterm-220-udk/pairs/2026-11-17T205457Z-2fe3/run.lisp) |
| u01f1ff <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205520Z-54c5](../xterm-220-udk/pairs/2026-11-17T205520Z-54c5/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-220-udk/pairs/2026-11-17T205544Z-d246/run.lisp.evidence/2026-11-17T205544Z-d246/1/1/captures/wcwidth-spec-width-regional--demo.png"><img src="../xterm-220-udk/pairs/2026-11-17T205544Z-d246/run.lisp.evidence/2026-11-17T205544Z-d246/1/1/captures/wcwidth-spec-width-regional--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T205544Z-d246](../xterm-220-udk/pairs/2026-11-17T205544Z-d246/run.lisp) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · u00093b <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205610Z-44b5](../xterm-220-udk/pairs/2026-11-17T205610Z-44b5/run.lisp) |
| u000c44 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205634Z-606f](../xterm-220-udk/pairs/2026-11-17T205634Z-606f/run.lisp) |
| u000d02 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205658Z-6ee1](../xterm-220-udk/pairs/2026-11-17T205658Z-6ee1/run.lisp) |
| u00102c <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205722Z-c96d](../xterm-220-udk/pairs/2026-11-17T205722Z-c96d/run.lisp) |
| u001ba7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205746Z-378a](../xterm-220-udk/pairs/2026-11-17T205746Z-378a/run.lisp) |
| u00a952 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205810Z-1985](../xterm-220-udk/pairs/2026-11-17T205810Z-1985/run.lisp) |
| u00aaee <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205835Z-4a02](../xterm-220-udk/pairs/2026-11-17T205835Z-4a02/run.lisp) |
| u00abe9 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205859Z-8ab2](../xterm-220-udk/pairs/2026-11-17T205859Z-8ab2/run.lisp) |
| u011002 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205923Z-799b](../xterm-220-udk/pairs/2026-11-17T205923Z-799b/run.lisp) |
| u011082 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205947Z-8251](../xterm-220-udk/pairs/2026-11-17T205947Z-8251/run.lisp) |
| u0110b7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T210012Z-ba29](../xterm-220-udk/pairs/2026-11-17T210012Z-ba29/run.lisp) |
| u0116b6 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T210037Z-4fef](../xterm-220-udk/pairs/2026-11-17T210037Z-4fef/run.lisp) |
| u0119d1 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T210101Z-7289](../xterm-220-udk/pairs/2026-11-17T210101Z-7289/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-220-udk/pairs/2026-11-17T210125Z-815b/run.lisp.evidence/2026-11-17T210125Z-815b/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png"><img src="../xterm-220-udk/pairs/2026-11-17T210125Z-815b/run.lisp.evidence/2026-11-17T210125Z-815b/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T210125Z-815b](../xterm-220-udk/pairs/2026-11-17T210125Z-815b/run.lisp) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-220-udk/pairs/2026-11-16T201513Z-c622/run.lisp.evidence/2026-11-16T201513Z-c622/1/1/captures/wcwidth-spec-width-vs15--demo.png"><img src="../xterm-220-udk/pairs/2026-11-16T201513Z-c622/run.lisp.evidence/2026-11-16T201513Z-c622/1/1/captures/wcwidth-spec-width-vs15--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T201513Z-c622](../xterm-220-udk/pairs/2026-11-16T201513Z-c622/run.lisp) |
| u000041-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T210151Z-e769](../xterm-220-udk/pairs/2026-11-17T210151Z-e769/run.lisp) |
| u00231a-00fe0e <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210215Z-8b31](../xterm-220-udk/pairs/2026-11-17T210215Z-8b31/run.lisp) |
| u00263a-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T210239Z-6db0](../xterm-220-udk/pairs/2026-11-17T210239Z-6db0/run.lisp) |
| u002764-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T210303Z-1edd](../xterm-220-udk/pairs/2026-11-17T210303Z-1edd/run.lisp) |
| u01f600-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210327Z-40e9](../xterm-220-udk/pairs/2026-11-17T210327Z-40e9/run.lisp) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · u000041-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T210351Z-2026](../xterm-220-udk/pairs/2026-11-17T210351Z-2026/run.lisp) |
| u00231a-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210415Z-0fa4](../xterm-220-udk/pairs/2026-11-17T210415Z-0fa4/run.lisp) |
| u00263a-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T210438Z-4159](../xterm-220-udk/pairs/2026-11-17T210438Z-4159/run.lisp) |
| u002764-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T210502Z-96a3](../xterm-220-udk/pairs/2026-11-17T210502Z-96a3/run.lisp) |
| u01f600-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210526Z-facc](../xterm-220-udk/pairs/2026-11-17T210526Z-facc/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-220-udk/pairs/2026-11-17T210550Z-78f4/run.lisp.evidence/2026-11-17T210550Z-78f4/1/1/captures/wcwidth-spec-width-vs16--demo.png"><img src="../xterm-220-udk/pairs/2026-11-17T210550Z-78f4/run.lisp.evidence/2026-11-17T210550Z-78f4/1/1/captures/wcwidth-spec-width-vs16--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T210550Z-78f4](../xterm-220-udk/pairs/2026-11-17T210550Z-78f4/run.lisp) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · u00274e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210615Z-3575](../xterm-220-udk/pairs/2026-11-17T210615Z-3575/run.lisp) |
| u003015 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210639Z-6cc1](../xterm-220-udk/pairs/2026-11-17T210639Z-6cc1/run.lisp) |
| u0031ef <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210703Z-4feb](../xterm-220-udk/pairs/2026-11-17T210703Z-4feb/run.lisp) |
| u00a016 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210727Z-6cf7](../xterm-220-udk/pairs/2026-11-17T210727Z-6cf7/run.lisp) |
| u00ff05 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210751Z-3286](../xterm-220-udk/pairs/2026-11-17T210751Z-3286/run.lisp) |
| u00ff0d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210815Z-f5c0](../xterm-220-udk/pairs/2026-11-17T210815Z-f5c0/run.lisp) |
| u00ff1f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210839Z-165a](../xterm-220-udk/pairs/2026-11-17T210839Z-165a/run.lisp) |
| u00ff21 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210903Z-b8f4](../xterm-220-udk/pairs/2026-11-17T210903Z-b8f4/run.lisp) |
| u00ff3d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210927Z-c601](../xterm-220-udk/pairs/2026-11-17T210927Z-c601/run.lisp) |
| u00ff41 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210950Z-a975](../xterm-220-udk/pairs/2026-11-17T210950Z-a975/run.lisp) |
| u00ff5a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211014Z-41f8](../xterm-220-udk/pairs/2026-11-17T211014Z-41f8/run.lisp) |
| u00ff5c <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211038Z-b1d6](../xterm-220-udk/pairs/2026-11-17T211038Z-b1d6/run.lisp) |
| u00ff5d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211101Z-de4e](../xterm-220-udk/pairs/2026-11-17T211101Z-de4e/run.lisp) |
| u00ffe2 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211125Z-e2d7](../xterm-220-udk/pairs/2026-11-17T211125Z-e2d7/run.lisp) |
| u00ffe3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211149Z-8e59](../xterm-220-udk/pairs/2026-11-17T211149Z-8e59/run.lisp) |
| u00ffe6 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211212Z-3dda](../xterm-220-udk/pairs/2026-11-17T211212Z-3dda/run.lisp) |
| u018d80 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211237Z-05c7](../xterm-220-udk/pairs/2026-11-17T211237Z-05c7/run.lisp) |
| u01aff0 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211301Z-cc21](../xterm-220-udk/pairs/2026-11-17T211301Z-cc21/run.lisp) |
| u01aff5 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211325Z-8c7b](../xterm-220-udk/pairs/2026-11-17T211325Z-8c7b/run.lisp) |
| u01d300 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211351Z-0d7f](../xterm-220-udk/pairs/2026-11-17T211351Z-0d7f/run.lisp) |
| u01f248 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211447Z-57ff](../xterm-220-udk/pairs/2026-11-17T211447Z-57ff/run.lisp) |
| u01f3c4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211643Z-1d25](../xterm-220-udk/pairs/2026-11-17T211643Z-1d25/run.lisp) |
| u01f3c7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211707Z-64d4](../xterm-220-udk/pairs/2026-11-17T211707Z-64d4/run.lisp) |
| u01f48f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211831Z-12f2](../xterm-220-udk/pairs/2026-11-17T211831Z-12f2/run.lisp) |
| u01f54b <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211855Z-94e6](../xterm-220-udk/pairs/2026-11-17T211855Z-94e6/run.lisp) |
| u01f595 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211919Z-b329](../xterm-220-udk/pairs/2026-11-17T211919Z-b329/run.lisp) |
| u01f645 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211943Z-0cfd](../xterm-220-udk/pairs/2026-11-17T211943Z-0cfd/run.lisp) |
| u01f6a3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T212007Z-2b6f](../xterm-220-udk/pairs/2026-11-17T212007Z-2b6f/run.lisp) |
| u01f6b4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T212031Z-31c1](../xterm-220-udk/pairs/2026-11-17T212031Z-31c1/run.lisp) |
| u01f6d8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T212055Z-d6e4](../xterm-220-udk/pairs/2026-11-17T212055Z-d6e4/run.lisp) |
| u01f6d9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T212119Z-219d](../xterm-220-udk/pairs/2026-11-17T212119Z-219d/run.lisp) |
| u01f919 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T212143Z-b059](../xterm-220-udk/pairs/2026-11-17T212143Z-b059/run.lisp) |
| u01f939 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T212207Z-e27a](../xterm-220-udk/pairs/2026-11-17T212207Z-e27a/run.lisp) |
| u01f945 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T212231Z-336a](../xterm-220-udk/pairs/2026-11-17T212231Z-336a/run.lisp) |
| u01f9b9 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T212256Z-59d6](../xterm-220-udk/pairs/2026-11-17T212256Z-59d6/run.lisp) |
| u01fa8b <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T212320Z-49b5](../xterm-220-udk/pairs/2026-11-17T212320Z-49b5/run.lisp) |
| u01fa8c <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T212344Z-4fca](../xterm-220-udk/pairs/2026-11-17T212344Z-4fca/run.lisp) |
| u01fa8d <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T212407Z-fdd1](../xterm-220-udk/pairs/2026-11-17T212407Z-fdd1/run.lisp) |
| u01facc <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T212431Z-c984](../xterm-220-udk/pairs/2026-11-17T212431Z-c984/run.lisp) |
| u01fadd <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T212455Z-2da9](../xterm-220-udk/pairs/2026-11-17T212455Z-2da9/run.lisp) |
| u01fae8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T212519Z-9a93](../xterm-220-udk/pairs/2026-11-17T212519Z-9a93/run.lisp) |
| u01faeb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T212543Z-8ff4](../xterm-220-udk/pairs/2026-11-17T212543Z-8ff4/run.lisp) |
| u01faf9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T212607Z-0003](../xterm-220-udk/pairs/2026-11-17T212607Z-0003/run.lisp) |
| u01fafa <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T212630Z-824e](../xterm-220-udk/pairs/2026-11-17T212630Z-824e/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-220-udk/pairs/2026-11-17T212654Z-5a12/run.lisp.evidence/2026-11-17T212654Z-5a12/1/1/captures/wcwidth-spec-width-wide--demo.png"><img src="../xterm-220-udk/pairs/2026-11-17T212654Z-5a12/run.lisp.evidence/2026-11-17T212654Z-5a12/1/1/captures/wcwidth-spec-width-wide--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T212654Z-5a12](../xterm-220-udk/pairs/2026-11-17T212654Z-5a12/run.lisp) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · u01f469-00200d-01f4bb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T212720Z-a32f](../xterm-220-udk/pairs/2026-11-17T212720Z-a32f/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../xterm-220-udk/pairs/2026-11-17T212746Z-2ff2/run.lisp.evidence/2026-11-17T212746Z-2ff2/1/1/captures/wcwidth-spec-width-zwj--demo.png"><img src="../xterm-220-udk/pairs/2026-11-17T212746Z-2ff2/run.lisp.evidence/2026-11-17T212746Z-2ff2/1/1/captures/wcwidth-spec-width-zwj--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T212746Z-2ff2](../xterm-220-udk/pairs/2026-11-17T212746Z-2ff2/run.lisp) |
