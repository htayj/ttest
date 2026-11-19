# xterm-220-udk--wcwidth-spec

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
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · u0000ad | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T191546Z-5ae2](../xterm-220-udk/pairs/2026-11-17T191546Z-5ae2/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-220-udk/pairs/2026-11-17T191609Z-d092/run.lisp.evidence/2026-11-17T191609Z-d092/1/1/captures/wcwidth-spec-width-exceptions--demo.png"><img src="../xterm-220-udk/pairs/2026-11-17T191609Z-d092/run.lisp.evidence/2026-11-17T191609Z-d092/1/1/captures/wcwidth-spec-width-exceptions--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T191609Z-d092](../xterm-220-udk/pairs/2026-11-17T191609Z-d092/run.lisp.card.txt) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · u001100-001161-0011a8 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T191635Z-3da3](../xterm-220-udk/pairs/2026-11-17T191635Z-3da3/run.lisp.card.txt) |
| u00115f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T191658Z-60fa](../xterm-220-udk/pairs/2026-11-17T191658Z-60fa/run.lisp.card.txt) |
| u001160 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T191722Z-99b5](../xterm-220-udk/pairs/2026-11-17T191722Z-99b5/run.lisp.card.txt) |
| u0011ff | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T191745Z-cb82](../xterm-220-udk/pairs/2026-11-17T191745Z-cb82/run.lisp.card.txt) |
| u00d7b0 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T191808Z-915c](../xterm-220-udk/pairs/2026-11-17T191808Z-915c/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-220-udk/pairs/2026-11-17T191833Z-d184/run.lisp.evidence/2026-11-17T191833Z-d184/1/1/captures/wcwidth-spec-width-hangul--demo.png"><img src="../xterm-220-udk/pairs/2026-11-17T191833Z-d184/run.lisp.evidence/2026-11-17T191833Z-d184/1/1/captures/wcwidth-spec-width-hangul--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T191833Z-d184](../xterm-220-udk/pairs/2026-11-17T191833Z-d184/run.lisp.card.txt) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · u000915-00093c-00093e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T191858Z-6fc0](../xterm-220-udk/pairs/2026-11-17T191858Z-6fc0/run.lisp.card.txt) |
| u000915-00093c-00094d-00200d-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T191921Z-f808](../xterm-220-udk/pairs/2026-11-17T191921Z-f808/run.lisp.card.txt) |
| u000915-00093e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T191945Z-ab41](../xterm-220-udk/pairs/2026-11-17T191945Z-ab41/run.lisp.card.txt) |
| u000915-00094d-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T192009Z-4050](../xterm-220-udk/pairs/2026-11-17T192009Z-4050/run.lisp.card.txt) |
| u000915-00094d-00200c-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T192032Z-7ded](../xterm-220-udk/pairs/2026-11-17T192032Z-7ded/run.lisp.card.txt) |
| u000b95-000bcd-000b95 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T192056Z-3565](../xterm-220-udk/pairs/2026-11-17T192056Z-3565/run.lisp.card.txt) |
| u000c95-000ccd-000c95 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T192119Z-5e68](../xterm-220-udk/pairs/2026-11-17T192119Z-5e68/run.lisp.card.txt) |
| u000d9a-000dca-000d9a | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T192143Z-fdfd](../xterm-220-udk/pairs/2026-11-17T192143Z-fdfd/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-220-udk/pairs/2026-11-17T192207Z-ac18/run.lisp.evidence/2026-11-17T192207Z-ac18/1/1/captures/wcwidth-spec-width-indic--demo.png"><img src="../xterm-220-udk/pairs/2026-11-17T192207Z-ac18/run.lisp.evidence/2026-11-17T192207Z-ac18/1/1/captures/wcwidth-spec-width-indic--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T192207Z-ac18](../xterm-220-udk/pairs/2026-11-17T192207Z-ac18/run.lisp.card.txt) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · latin-combining-acute | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T192232Z-e449](../xterm-220-udk/pairs/2026-11-17T192232Z-e449/run.lisp.card.txt) |
| u000061-000301-000308 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T192256Z-d9a3](../xterm-220-udk/pairs/2026-11-17T192256Z-d9a3/run.lisp.card.txt) |
| u000301 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192320Z-94e0](../xterm-220-udk/pairs/2026-11-17T192320Z-94e0/run.lisp.card.txt) |
| u000488 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192343Z-bb05](../xterm-220-udk/pairs/2026-11-17T192343Z-bb05/run.lisp.card.txt) |
| u000489 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192407Z-cb51](../xterm-220-udk/pairs/2026-11-17T192407Z-cb51/run.lisp.card.txt) |
| u000670 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192431Z-8865](../xterm-220-udk/pairs/2026-11-17T192431Z-8865/run.lisp.card.txt) |
| u0009cd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192455Z-eba8](../xterm-220-udk/pairs/2026-11-17T192455Z-eba8/run.lisp.card.txt) |
| u000acd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192519Z-f6ac](../xterm-220-udk/pairs/2026-11-17T192519Z-f6ac/run.lisp.card.txt) |
| u000b63 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192542Z-d181](../xterm-220-udk/pairs/2026-11-17T192542Z-d181/run.lisp.card.txt) |
| u000bcd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192607Z-c87f](../xterm-220-udk/pairs/2026-11-17T192607Z-c87f/run.lisp.card.txt) |
| u000c4d | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192630Z-f79b](../xterm-220-udk/pairs/2026-11-17T192630Z-f79b/run.lisp.card.txt) |
| u000d41 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192654Z-4b91](../xterm-220-udk/pairs/2026-11-17T192654Z-4b91/run.lisp.card.txt) |
| u000d4d | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192718Z-219e](../xterm-220-udk/pairs/2026-11-17T192718Z-219e/run.lisp.card.txt) |
| u001074 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192743Z-cfee](../xterm-220-udk/pairs/2026-11-17T192743Z-cfee/run.lisp.card.txt) |
| u001086 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192808Z-a774](../xterm-220-udk/pairs/2026-11-17T192808Z-a774/run.lisp.card.txt) |
| u001752 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192833Z-d109](../xterm-220-udk/pairs/2026-11-17T192833Z-d109/run.lisp.card.txt) |
| u001abe | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192858Z-7b70](../xterm-220-udk/pairs/2026-11-17T192858Z-7b70/run.lisp.card.txt) |
| u001ade | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T192923Z-4dd2](../xterm-220-udk/pairs/2026-11-17T192923Z-4dd2/run.lisp.card.txt) |
| u001aec | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T192948Z-9749](../xterm-220-udk/pairs/2026-11-17T192948Z-9749/run.lisp.card.txt) |
| u001b73 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193013Z-b9d2](../xterm-220-udk/pairs/2026-11-17T193013Z-b9d2/run.lisp.card.txt) |
| u001dff | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193038Z-1c02](../xterm-220-udk/pairs/2026-11-17T193038Z-1c02/run.lisp.card.txt) |
| u0020dd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193103Z-1caf](../xterm-220-udk/pairs/2026-11-17T193103Z-1caf/run.lisp.card.txt) |
| u0020e0 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193128Z-6914](../xterm-220-udk/pairs/2026-11-17T193128Z-6914/run.lisp.card.txt) |
| u0020e2 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193152Z-a11d](../xterm-220-udk/pairs/2026-11-17T193152Z-a11d/run.lisp.card.txt) |
| u0020e4 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193215Z-0c8c](../xterm-220-udk/pairs/2026-11-17T193215Z-0c8c/run.lisp.card.txt) |
| u00a670 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193239Z-fc09](../xterm-220-udk/pairs/2026-11-17T193239Z-fc09/run.lisp.card.txt) |
| u00a672 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193302Z-2858](../xterm-220-udk/pairs/2026-11-17T193302Z-2858/run.lisp.card.txt) |
| u00a8c4 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193327Z-5e4e](../xterm-220-udk/pairs/2026-11-17T193327Z-5e4e/run.lisp.card.txt) |
| u010a06 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193350Z-4eec](../xterm-220-udk/pairs/2026-11-17T193350Z-4eec/run.lisp.card.txt) |
| u011046 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193414Z-1f5b](../xterm-220-udk/pairs/2026-11-17T193414Z-1f5b/run.lisp.card.txt) |
| u0110b9 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193438Z-8a34](../xterm-220-udk/pairs/2026-11-17T193438Z-8a34/run.lisp.card.txt) |
| u011301 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193502Z-16ea](../xterm-220-udk/pairs/2026-11-17T193502Z-16ea/run.lisp.card.txt) |
| u011442 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193526Z-3133](../xterm-220-udk/pairs/2026-11-17T193526Z-3133/run.lisp.card.txt) |
| u0114c2 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193551Z-3565](../xterm-220-udk/pairs/2026-11-17T193551Z-3565/run.lisp.card.txt) |
| u011839 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193616Z-45bb](../xterm-220-udk/pairs/2026-11-17T193616Z-45bb/run.lisp.card.txt) |
| u011cb2 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193640Z-15db](../xterm-220-udk/pairs/2026-11-17T193640Z-15db/run.lisp.card.txt) |
| u011df0 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T193705Z-4e1e](../xterm-220-udk/pairs/2026-11-17T193705Z-4e1e/run.lisp.card.txt) |
| u01da3b | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193730Z-64bf](../xterm-220-udk/pairs/2026-11-17T193730Z-64bf/run.lisp.card.txt) |
| u01e08f | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193755Z-3ffd](../xterm-220-udk/pairs/2026-11-17T193755Z-3ffd/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-220-udk/pairs/2026-11-17T193820Z-9f85/run.lisp.evidence/2026-11-17T193820Z-9f85/1/1/captures/wcwidth-spec-width-marks--demo.png"><img src="../xterm-220-udk/pairs/2026-11-17T193820Z-9f85/run.lisp.evidence/2026-11-17T193820Z-9f85/1/1/captures/wcwidth-spec-width-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T193820Z-9f85](../xterm-220-udk/pairs/2026-11-17T193820Z-9f85/run.lisp.card.txt) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · u000041-01f3fb | pass ×2 | Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-17T193846Z-32cf](../xterm-220-udk/pairs/2026-11-17T193846Z-32cf/run.lisp.card.txt) |
| u01f3fb | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T193912Z-9113](../xterm-220-udk/pairs/2026-11-17T193912Z-9113/run.lisp.card.txt) |
| u01f3ff | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T193936Z-3ea6](../xterm-220-udk/pairs/2026-11-17T193936Z-3ea6/run.lisp.card.txt) |
| u01f44d-01f3fb | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T194000Z-bf87](../xterm-220-udk/pairs/2026-11-17T194000Z-bf87/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../xterm-220-udk/pairs/2026-11-17T194024Z-42c1/run.lisp.evidence/2026-11-17T194024Z-42c1/1/1/captures/wcwidth-spec-width-modifiers--demo.png"><img src="../xterm-220-udk/pairs/2026-11-17T194024Z-42c1/run.lisp.evidence/2026-11-17T194024Z-42c1/1/1/captures/wcwidth-spec-width-modifiers--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T194024Z-42c1](../xterm-220-udk/pairs/2026-11-17T194024Z-42c1/run.lisp.card.txt) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · u000020 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194049Z-39b0](../xterm-220-udk/pairs/2026-11-17T194049Z-39b0/run.lisp.card.txt) |
| u000021 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194113Z-73ef](../xterm-220-udk/pairs/2026-11-17T194113Z-73ef/run.lisp.card.txt) |
| u000022 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194138Z-2727](../xterm-220-udk/pairs/2026-11-17T194138Z-2727/run.lisp.card.txt) |
| u000023 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194233Z-baff](../xterm-220-udk/pairs/2026-11-17T194233Z-baff/run.lisp.card.txt) |
| u000024 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194427Z-917a](../xterm-220-udk/pairs/2026-11-17T194427Z-917a/run.lisp.card.txt) |
| u000025 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194621Z-8fd9](../xterm-220-udk/pairs/2026-11-17T194621Z-8fd9/run.lisp.card.txt) |
| u000026 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194645Z-bb4c](../xterm-220-udk/pairs/2026-11-17T194645Z-bb4c/run.lisp.card.txt) |
| u000027 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194808Z-c9d1](../xterm-220-udk/pairs/2026-11-17T194808Z-c9d1/run.lisp.card.txt) |
| u000028 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194831Z-42e8](../xterm-220-udk/pairs/2026-11-17T194831Z-42e8/run.lisp.card.txt) |
| u000029 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194854Z-2eb8](../xterm-220-udk/pairs/2026-11-17T194854Z-2eb8/run.lisp.card.txt) |
| u00002a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194919Z-58d2](../xterm-220-udk/pairs/2026-11-17T194919Z-58d2/run.lisp.card.txt) |
| u00002b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195015Z-5b4f](../xterm-220-udk/pairs/2026-11-17T195015Z-5b4f/run.lisp.card.txt) |
| u00002c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195107Z-676b](../xterm-220-udk/pairs/2026-11-17T195107Z-676b/run.lisp.card.txt) |
| u00002d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195131Z-287c](../xterm-220-udk/pairs/2026-11-17T195131Z-287c/run.lisp.card.txt) |
| u00002e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195154Z-d06d](../xterm-220-udk/pairs/2026-11-17T195154Z-d06d/run.lisp.card.txt) |
| u00002f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195218Z-a174](../xterm-220-udk/pairs/2026-11-17T195218Z-a174/run.lisp.card.txt) |
| u000030 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195242Z-592d](../xterm-220-udk/pairs/2026-11-17T195242Z-592d/run.lisp.card.txt) |
| u000031 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195336Z-6144](../xterm-220-udk/pairs/2026-11-17T195336Z-6144/run.lisp.card.txt) |
| u000032 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195400Z-732b](../xterm-220-udk/pairs/2026-11-17T195400Z-732b/run.lisp.card.txt) |
| u000033 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195452Z-1609](../xterm-220-udk/pairs/2026-11-17T195452Z-1609/run.lisp.card.txt) |
| u000034 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195516Z-7dde](../xterm-220-udk/pairs/2026-11-17T195516Z-7dde/run.lisp.card.txt) |
| u000035 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195540Z-7312](../xterm-220-udk/pairs/2026-11-17T195540Z-7312/run.lisp.card.txt) |
| u000036 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195603Z-c903](../xterm-220-udk/pairs/2026-11-17T195603Z-c903/run.lisp.card.txt) |
| u000037 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195627Z-58fe](../xterm-220-udk/pairs/2026-11-17T195627Z-58fe/run.lisp.card.txt) |
| u000038 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195651Z-3258](../xterm-220-udk/pairs/2026-11-17T195651Z-3258/run.lisp.card.txt) |
| u000039 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195714Z-a4ea](../xterm-220-udk/pairs/2026-11-17T195714Z-a4ea/run.lisp.card.txt) |
| u00003a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195738Z-482b](../xterm-220-udk/pairs/2026-11-17T195738Z-482b/run.lisp.card.txt) |
| u00003b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195802Z-760d](../xterm-220-udk/pairs/2026-11-17T195802Z-760d/run.lisp.card.txt) |
| u00003c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195825Z-9d45](../xterm-220-udk/pairs/2026-11-17T195825Z-9d45/run.lisp.card.txt) |
| u00003d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195849Z-7ac4](../xterm-220-udk/pairs/2026-11-17T195849Z-7ac4/run.lisp.card.txt) |
| u00003e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195913Z-a183](../xterm-220-udk/pairs/2026-11-17T195913Z-a183/run.lisp.card.txt) |
| u00003f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195937Z-6d3e](../xterm-220-udk/pairs/2026-11-17T195937Z-6d3e/run.lisp.card.txt) |
| u000040 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200000Z-931f](../xterm-220-udk/pairs/2026-11-17T200000Z-931f/run.lisp.card.txt) |
| u000041 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200024Z-a4b5](../xterm-220-udk/pairs/2026-11-17T200024Z-a4b5/run.lisp.card.txt) |
| u000042 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200048Z-eaba](../xterm-220-udk/pairs/2026-11-17T200048Z-eaba/run.lisp.card.txt) |
| u000043 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200112Z-8cd3](../xterm-220-udk/pairs/2026-11-17T200112Z-8cd3/run.lisp.card.txt) |
| u000044 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200135Z-13cd](../xterm-220-udk/pairs/2026-11-17T200135Z-13cd/run.lisp.card.txt) |
| u000045 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200159Z-17a5](../xterm-220-udk/pairs/2026-11-17T200159Z-17a5/run.lisp.card.txt) |
| u000046 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200223Z-2241](../xterm-220-udk/pairs/2026-11-17T200223Z-2241/run.lisp.card.txt) |
| u000047 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200246Z-1816](../xterm-220-udk/pairs/2026-11-17T200246Z-1816/run.lisp.card.txt) |
| u000048 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200310Z-261b](../xterm-220-udk/pairs/2026-11-17T200310Z-261b/run.lisp.card.txt) |
| u000049 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200334Z-6168](../xterm-220-udk/pairs/2026-11-17T200334Z-6168/run.lisp.card.txt) |
| u00004a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200358Z-c2bd](../xterm-220-udk/pairs/2026-11-17T200358Z-c2bd/run.lisp.card.txt) |
| u00004b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200422Z-2721](../xterm-220-udk/pairs/2026-11-17T200422Z-2721/run.lisp.card.txt) |
| u00004c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200445Z-8711](../xterm-220-udk/pairs/2026-11-17T200445Z-8711/run.lisp.card.txt) |
| u00004d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200509Z-1384](../xterm-220-udk/pairs/2026-11-17T200509Z-1384/run.lisp.card.txt) |
| u00004e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200533Z-8331](../xterm-220-udk/pairs/2026-11-17T200533Z-8331/run.lisp.card.txt) |
| u00004f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200557Z-07d8](../xterm-220-udk/pairs/2026-11-17T200557Z-07d8/run.lisp.card.txt) |
| u000050 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200621Z-eb9c](../xterm-220-udk/pairs/2026-11-17T200621Z-eb9c/run.lisp.card.txt) |
| u000051 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200644Z-460a](../xterm-220-udk/pairs/2026-11-17T200644Z-460a/run.lisp.card.txt) |
| u000052 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200708Z-f9bd](../xterm-220-udk/pairs/2026-11-17T200708Z-f9bd/run.lisp.card.txt) |
| u000053 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200732Z-7753](../xterm-220-udk/pairs/2026-11-17T200732Z-7753/run.lisp.card.txt) |
| u000054 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200756Z-9220](../xterm-220-udk/pairs/2026-11-17T200756Z-9220/run.lisp.card.txt) |
| u000055 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200819Z-9d8f](../xterm-220-udk/pairs/2026-11-17T200819Z-9d8f/run.lisp.card.txt) |
| u000056 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200843Z-5678](../xterm-220-udk/pairs/2026-11-17T200843Z-5678/run.lisp.card.txt) |
| u000057 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200907Z-cea0](../xterm-220-udk/pairs/2026-11-17T200907Z-cea0/run.lisp.card.txt) |
| u000058 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200931Z-7472](../xterm-220-udk/pairs/2026-11-17T200931Z-7472/run.lisp.card.txt) |
| u000059 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200955Z-b7e1](../xterm-220-udk/pairs/2026-11-17T200955Z-b7e1/run.lisp.card.txt) |
| u00005a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201018Z-e4ed](../xterm-220-udk/pairs/2026-11-17T201018Z-e4ed/run.lisp.card.txt) |
| u00005b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201042Z-fc20](../xterm-220-udk/pairs/2026-11-17T201042Z-fc20/run.lisp.card.txt) |
| u00005c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201106Z-537f](../xterm-220-udk/pairs/2026-11-17T201106Z-537f/run.lisp.card.txt) |
| u00005d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201130Z-ce7a](../xterm-220-udk/pairs/2026-11-17T201130Z-ce7a/run.lisp.card.txt) |
| u00005e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201154Z-a512](../xterm-220-udk/pairs/2026-11-17T201154Z-a512/run.lisp.card.txt) |
| u00005f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201217Z-5fe8](../xterm-220-udk/pairs/2026-11-17T201217Z-5fe8/run.lisp.card.txt) |
| u000060 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201241Z-0fd9](../xterm-220-udk/pairs/2026-11-17T201241Z-0fd9/run.lisp.card.txt) |
| u000061 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201305Z-5054](../xterm-220-udk/pairs/2026-11-17T201305Z-5054/run.lisp.card.txt) |
| u000062 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201329Z-e1c8](../xterm-220-udk/pairs/2026-11-17T201329Z-e1c8/run.lisp.card.txt) |
| u000063 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201353Z-1099](../xterm-220-udk/pairs/2026-11-17T201353Z-1099/run.lisp.card.txt) |
| u000064 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201447Z-0ddd](../xterm-220-udk/pairs/2026-11-17T201447Z-0ddd/run.lisp.card.txt) |
| u000065 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201610Z-4bb0](../xterm-220-udk/pairs/2026-11-17T201610Z-4bb0/run.lisp.card.txt) |
| u000066 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201634Z-0f49](../xterm-220-udk/pairs/2026-11-17T201634Z-0f49/run.lisp.card.txt) |
| u000067 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201658Z-9f13](../xterm-220-udk/pairs/2026-11-17T201658Z-9f13/run.lisp.card.txt) |
| u000068 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201722Z-5ec0](../xterm-220-udk/pairs/2026-11-17T201722Z-5ec0/run.lisp.card.txt) |
| u000069 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201746Z-3f0b](../xterm-220-udk/pairs/2026-11-17T201746Z-3f0b/run.lisp.card.txt) |
| u00006a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201810Z-806d](../xterm-220-udk/pairs/2026-11-17T201810Z-806d/run.lisp.card.txt) |
| u00006b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201834Z-2ccb](../xterm-220-udk/pairs/2026-11-17T201834Z-2ccb/run.lisp.card.txt) |
| u00006c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201857Z-0603](../xterm-220-udk/pairs/2026-11-17T201857Z-0603/run.lisp.card.txt) |
| u00006d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201921Z-65b2](../xterm-220-udk/pairs/2026-11-17T201921Z-65b2/run.lisp.card.txt) |
| u00006e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201945Z-d249](../xterm-220-udk/pairs/2026-11-17T201945Z-d249/run.lisp.card.txt) |
| u00006f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202009Z-5b10](../xterm-220-udk/pairs/2026-11-17T202009Z-5b10/run.lisp.card.txt) |
| u000070 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202032Z-bde3](../xterm-220-udk/pairs/2026-11-17T202032Z-bde3/run.lisp.card.txt) |
| u000071 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202056Z-e2ee](../xterm-220-udk/pairs/2026-11-17T202056Z-e2ee/run.lisp.card.txt) |
| u000072 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202121Z-0db4](../xterm-220-udk/pairs/2026-11-17T202121Z-0db4/run.lisp.card.txt) |
| u000073 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202145Z-1688](../xterm-220-udk/pairs/2026-11-17T202145Z-1688/run.lisp.card.txt) |
| u000074 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202210Z-1398](../xterm-220-udk/pairs/2026-11-17T202210Z-1398/run.lisp.card.txt) |
| u000075 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202234Z-4d21](../xterm-220-udk/pairs/2026-11-17T202234Z-4d21/run.lisp.card.txt) |
| u000076 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202258Z-0e55](../xterm-220-udk/pairs/2026-11-17T202258Z-0e55/run.lisp.card.txt) |
| u000077 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202321Z-b585](../xterm-220-udk/pairs/2026-11-17T202321Z-b585/run.lisp.card.txt) |
| u000078 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202345Z-96ce](../xterm-220-udk/pairs/2026-11-17T202345Z-96ce/run.lisp.card.txt) |
| u000079 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202409Z-3b7e](../xterm-220-udk/pairs/2026-11-17T202409Z-3b7e/run.lisp.card.txt) |
| u00007a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202433Z-9c33](../xterm-220-udk/pairs/2026-11-17T202433Z-9c33/run.lisp.card.txt) |
| u00007b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202458Z-120f](../xterm-220-udk/pairs/2026-11-17T202458Z-120f/run.lisp.card.txt) |
| u00007c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202522Z-121c](../xterm-220-udk/pairs/2026-11-17T202522Z-121c/run.lisp.card.txt) |
| u00007d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202547Z-3d6d](../xterm-220-udk/pairs/2026-11-17T202547Z-3d6d/run.lisp.card.txt) |
| u00007e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202610Z-a349](../xterm-220-udk/pairs/2026-11-17T202610Z-a349/run.lisp.card.txt) |
| u0000a0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202634Z-a81d](../xterm-220-udk/pairs/2026-11-17T202634Z-a81d/run.lisp.card.txt) |
| u0000aa | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202658Z-efdd](../xterm-220-udk/pairs/2026-11-17T202658Z-efdd/run.lisp.card.txt) |
| u0000b0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202722Z-87ab](../xterm-220-udk/pairs/2026-11-17T202722Z-87ab/run.lisp.card.txt) |
| u0000b8 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202747Z-bad7](../xterm-220-udk/pairs/2026-11-17T202747Z-bad7/run.lisp.card.txt) |
| u000142 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202812Z-467a](../xterm-220-udk/pairs/2026-11-17T202812Z-467a/run.lisp.card.txt) |
| u0001cd | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202838Z-c1ce](../xterm-220-udk/pairs/2026-11-17T202838Z-c1ce/run.lisp.card.txt) |
| u0003b1 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202903Z-4f64](../xterm-220-udk/pairs/2026-11-17T202903Z-4f64/run.lisp.card.txt) |
| u00058c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202928Z-4608](../xterm-220-udk/pairs/2026-11-17T202928Z-4608/run.lisp.card.txt) |
| u0009dd | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202953Z-639f](../xterm-220-udk/pairs/2026-11-17T202953Z-639f/run.lisp.card.txt) |
| u000a2a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203018Z-a46c](../xterm-220-udk/pairs/2026-11-17T203018Z-a46c/run.lisp.card.txt) |
| u000a33 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203043Z-d8bc](../xterm-220-udk/pairs/2026-11-17T203043Z-d8bc/run.lisp.card.txt) |
| u000a36 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203109Z-7a49](../xterm-220-udk/pairs/2026-11-17T203109Z-7a49/run.lisp.card.txt) |
| u000db3 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203133Z-0c59](../xterm-220-udk/pairs/2026-11-17T203133Z-0c59/run.lisp.card.txt) |
| u000e45 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203157Z-7bac](../xterm-220-udk/pairs/2026-11-17T203157Z-7bac/run.lisp.card.txt) |
| u00108e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203221Z-8962](../xterm-220-udk/pairs/2026-11-17T203221Z-8962/run.lisp.card.txt) |
| u001a4c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203245Z-52c2](../xterm-220-udk/pairs/2026-11-17T203245Z-52c2/run.lisp.card.txt) |
| u001b33 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203309Z-8cc2](../xterm-220-udk/pairs/2026-11-17T203309Z-8cc2/run.lisp.card.txt) |
| u00201d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203332Z-2f21](../xterm-220-udk/pairs/2026-11-17T203332Z-2f21/run.lisp.card.txt) |
| u002033 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203356Z-f8a1](../xterm-220-udk/pairs/2026-11-17T203356Z-f8a1/run.lisp.card.txt) |
| u0020c4 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203421Z-40e2](../xterm-220-udk/pairs/2026-11-17T203421Z-40e2/run.lisp.card.txt) |
| u002135 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203446Z-35b3](../xterm-220-udk/pairs/2026-11-17T203446Z-35b3/run.lisp.card.txt) |
| u002206 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203511Z-8b61](../xterm-220-udk/pairs/2026-11-17T203511Z-8b61/run.lisp.card.txt) |
| u00249c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203607Z-1ade](../xterm-220-udk/pairs/2026-11-17T203607Z-1ade/run.lisp.card.txt) |
| u002596 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203633Z-7050](../xterm-220-udk/pairs/2026-11-17T203633Z-7050/run.lisp.card.txt) |
| u0025c1 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203728Z-8289](../xterm-220-udk/pairs/2026-11-17T203728Z-8289/run.lisp.card.txt) |
| u0025cb | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203752Z-4407](../xterm-220-udk/pairs/2026-11-17T203752Z-4407/run.lisp.card.txt) |
| u002642 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203818Z-f9c0](../xterm-220-udk/pairs/2026-11-17T203818Z-f9c0/run.lisp.card.txt) |
| u00270d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203843Z-130f](../xterm-220-udk/pairs/2026-11-17T203843Z-130f/run.lisp.card.txt) |
| u0027e8 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203909Z-7608](../xterm-220-udk/pairs/2026-11-17T203909Z-7608/run.lisp.card.txt) |
| u0027ed | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203934Z-1d60](../xterm-220-udk/pairs/2026-11-17T203934Z-1d60/run.lisp.card.txt) |
| u002986 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203959Z-5522](../xterm-220-udk/pairs/2026-11-17T203959Z-5522/run.lisp.card.txt) |
| u00a7dd | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204025Z-98c2](../xterm-220-udk/pairs/2026-11-17T204025Z-98c2/run.lisp.card.txt) |
| u00ab6c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204052Z-24af](../xterm-220-udk/pairs/2026-11-17T204052Z-24af/run.lisp.card.txt) |
| u00abd0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204120Z-cd93](../xterm-220-udk/pairs/2026-11-17T204120Z-cd93/run.lisp.card.txt) |
| u00ff64 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204148Z-ed65](../xterm-220-udk/pairs/2026-11-17T204148Z-ed65/run.lisp.card.txt) |
| u00ff66 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204243Z-ea8e](../xterm-220-udk/pairs/2026-11-17T204243Z-ea8e/run.lisp.card.txt) |
| u00ff6f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204306Z-0018](../xterm-220-udk/pairs/2026-11-17T204306Z-0018/run.lisp.card.txt) |
| u00ff71 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204330Z-dba2](../xterm-220-udk/pairs/2026-11-17T204330Z-dba2/run.lisp.card.txt) |
| u00ff9f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204354Z-0fbd](../xterm-220-udk/pairs/2026-11-17T204354Z-0fbd/run.lisp.card.txt) |
| u00ffd2 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204419Z-1c68](../xterm-220-udk/pairs/2026-11-17T204419Z-1c68/run.lisp.card.txt) |
| u00ffd7 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204443Z-e460](../xterm-220-udk/pairs/2026-11-17T204443Z-e460/run.lisp.card.txt) |
| u00ffda | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204506Z-c177](../xterm-220-udk/pairs/2026-11-17T204506Z-c177/run.lisp.card.txt) |
| u00ffe8 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204530Z-a3a4](../xterm-220-udk/pairs/2026-11-17T204530Z-a3a4/run.lisp.card.txt) |
| u00ffed | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204554Z-efed](../xterm-220-udk/pairs/2026-11-17T204554Z-efed/run.lisp.card.txt) |
| u00ffee | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204619Z-38cd](../xterm-220-udk/pairs/2026-11-17T204619Z-38cd/run.lisp.card.txt) |
| u010ec9 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204643Z-3413](../xterm-220-udk/pairs/2026-11-17T204643Z-3413/run.lisp.card.txt) |
| u011172 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204707Z-ee7b](../xterm-220-udk/pairs/2026-11-17T204707Z-ee7b/run.lisp.card.txt) |
| u011a83 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204731Z-0797](../xterm-220-udk/pairs/2026-11-17T204731Z-0797/run.lisp.card.txt) |
| u01247f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204756Z-3e67](../xterm-220-udk/pairs/2026-11-17T204756Z-3e67/run.lisp.card.txt) |
| u012550 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204821Z-833c](../xterm-220-udk/pairs/2026-11-17T204821Z-833c/run.lisp.card.txt) |
| u016100 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204846Z-dcd2](../xterm-220-udk/pairs/2026-11-17T204846Z-dcd2/run.lisp.card.txt) |
| u016800 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204911Z-28a6](../xterm-220-udk/pairs/2026-11-17T204911Z-28a6/run.lisp.card.txt) |
| u01cec0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204936Z-1d63](../xterm-220-udk/pairs/2026-11-17T204936Z-1d63/run.lisp.card.txt) |
| u01d74e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205001Z-e471](../xterm-220-udk/pairs/2026-11-17T205001Z-e471/run.lisp.card.txt) |
| u01e12c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205025Z-f28a](../xterm-220-udk/pairs/2026-11-17T205025Z-f28a/run.lisp.card.txt) |
| u01f093 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205050Z-bd57](../xterm-220-udk/pairs/2026-11-17T205050Z-bd57/run.lisp.card.txt) |
| u01f18d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205115Z-80cc](../xterm-220-udk/pairs/2026-11-17T205115Z-80cc/run.lisp.card.txt) |
| u01f3cb | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205140Z-791c](../xterm-220-udk/pairs/2026-11-17T205140Z-791c/run.lisp.card.txt) |
| u01f67f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205204Z-494f](../xterm-220-udk/pairs/2026-11-17T205204Z-494f/run.lisp.card.txt) |
| u01f7f1 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205229Z-37ee](../xterm-220-udk/pairs/2026-11-17T205229Z-37ee/run.lisp.card.txt) |
| u01f7ff | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205253Z-95a5](../xterm-220-udk/pairs/2026-11-17T205253Z-95a5/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-220-udk/pairs/2026-11-17T205318Z-b01b/run.lisp.evidence/2026-11-17T205318Z-b01b/1/1/captures/wcwidth-spec-width-narrow--demo.png"><img src="../xterm-220-udk/pairs/2026-11-17T205318Z-b01b/run.lisp.evidence/2026-11-17T205318Z-b01b/1/1/captures/wcwidth-spec-width-narrow--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T205318Z-b01b](../xterm-220-udk/pairs/2026-11-17T205318Z-b01b/run.lisp.card.txt) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · u01f1e6 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205344Z-93d8](../xterm-220-udk/pairs/2026-11-17T205344Z-93d8/run.lisp.card.txt) |
| u01f1e6-01f1e7 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T205408Z-aea5](../xterm-220-udk/pairs/2026-11-17T205408Z-aea5/run.lisp.card.txt) |
| u01f1e6-01f1e7-01f1e8 | fail ×2 | expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-17T205433Z-e7cc](../xterm-220-udk/pairs/2026-11-17T205433Z-e7cc/run.lisp.card.txt) |
| u01f1e6-01f1e7-01f1e8-01f1e9 | pass ×2 | Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T205457Z-2fe3](../xterm-220-udk/pairs/2026-11-17T205457Z-2fe3/run.lisp.card.txt) |
| u01f1ff | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205520Z-54c5](../xterm-220-udk/pairs/2026-11-17T205520Z-54c5/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-220-udk/pairs/2026-11-17T205544Z-d246/run.lisp.evidence/2026-11-17T205544Z-d246/1/1/captures/wcwidth-spec-width-regional--demo.png"><img src="../xterm-220-udk/pairs/2026-11-17T205544Z-d246/run.lisp.evidence/2026-11-17T205544Z-d246/1/1/captures/wcwidth-spec-width-regional--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T205544Z-d246](../xterm-220-udk/pairs/2026-11-17T205544Z-d246/run.lisp.card.txt) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · u00093b | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205610Z-44b5](../xterm-220-udk/pairs/2026-11-17T205610Z-44b5/run.lisp.card.txt) |
| u000c44 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205634Z-606f](../xterm-220-udk/pairs/2026-11-17T205634Z-606f/run.lisp.card.txt) |
| u000d02 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205658Z-6ee1](../xterm-220-udk/pairs/2026-11-17T205658Z-6ee1/run.lisp.card.txt) |
| u00102c | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205722Z-c96d](../xterm-220-udk/pairs/2026-11-17T205722Z-c96d/run.lisp.card.txt) |
| u001ba7 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205746Z-378a](../xterm-220-udk/pairs/2026-11-17T205746Z-378a/run.lisp.card.txt) |
| u00a952 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205810Z-1985](../xterm-220-udk/pairs/2026-11-17T205810Z-1985/run.lisp.card.txt) |
| u00aaee | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205835Z-4a02](../xterm-220-udk/pairs/2026-11-17T205835Z-4a02/run.lisp.card.txt) |
| u00abe9 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205859Z-8ab2](../xterm-220-udk/pairs/2026-11-17T205859Z-8ab2/run.lisp.card.txt) |
| u011002 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205923Z-799b](../xterm-220-udk/pairs/2026-11-17T205923Z-799b/run.lisp.card.txt) |
| u011082 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205947Z-8251](../xterm-220-udk/pairs/2026-11-17T205947Z-8251/run.lisp.card.txt) |
| u0110b7 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T210012Z-ba29](../xterm-220-udk/pairs/2026-11-17T210012Z-ba29/run.lisp.card.txt) |
| u0116b6 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T210037Z-4fef](../xterm-220-udk/pairs/2026-11-17T210037Z-4fef/run.lisp.card.txt) |
| u0119d1 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T210101Z-7289](../xterm-220-udk/pairs/2026-11-17T210101Z-7289/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-220-udk/pairs/2026-11-17T210125Z-815b/run.lisp.evidence/2026-11-17T210125Z-815b/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png"><img src="../xterm-220-udk/pairs/2026-11-17T210125Z-815b/run.lisp.evidence/2026-11-17T210125Z-815b/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T210125Z-815b](../xterm-220-udk/pairs/2026-11-17T210125Z-815b/run.lisp.card.txt) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · demo | fail · visual-unconfirmed ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-220-udk/pairs/2026-11-16T201513Z-c622/run.lisp.evidence/2026-11-16T201513Z-c622/1/1/captures/wcwidth-spec-width-vs15--demo.png"><img src="../xterm-220-udk/pairs/2026-11-16T201513Z-c622/run.lisp.evidence/2026-11-16T201513Z-c622/1/1/captures/wcwidth-spec-width-vs15--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T201513Z-c622](../xterm-220-udk/pairs/2026-11-16T201513Z-c622/run.lisp.card.txt) |
| u000041-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T210151Z-e769](../xterm-220-udk/pairs/2026-11-17T210151Z-e769/run.lisp.card.txt) |
| u00231a-00fe0e | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210215Z-8b31](../xterm-220-udk/pairs/2026-11-17T210215Z-8b31/run.lisp.card.txt) |
| u00263a-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T210239Z-6db0](../xterm-220-udk/pairs/2026-11-17T210239Z-6db0/run.lisp.card.txt) |
| u002764-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T210303Z-1edd](../xterm-220-udk/pairs/2026-11-17T210303Z-1edd/run.lisp.card.txt) |
| u01f600-00fe0e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210327Z-40e9](../xterm-220-udk/pairs/2026-11-17T210327Z-40e9/run.lisp.card.txt) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · u000041-00fe0f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T210351Z-2026](../xterm-220-udk/pairs/2026-11-17T210351Z-2026/run.lisp.card.txt) |
| u00231a-00fe0f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210415Z-0fa4](../xterm-220-udk/pairs/2026-11-17T210415Z-0fa4/run.lisp.card.txt) |
| u00263a-00fe0f | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T210438Z-4159](../xterm-220-udk/pairs/2026-11-17T210438Z-4159/run.lisp.card.txt) |
| u002764-00fe0f | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T210502Z-96a3](../xterm-220-udk/pairs/2026-11-17T210502Z-96a3/run.lisp.card.txt) |
| u01f600-00fe0f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210526Z-facc](../xterm-220-udk/pairs/2026-11-17T210526Z-facc/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-220-udk/pairs/2026-11-17T210550Z-78f4/run.lisp.evidence/2026-11-17T210550Z-78f4/1/1/captures/wcwidth-spec-width-vs16--demo.png"><img src="../xterm-220-udk/pairs/2026-11-17T210550Z-78f4/run.lisp.evidence/2026-11-17T210550Z-78f4/1/1/captures/wcwidth-spec-width-vs16--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T210550Z-78f4](../xterm-220-udk/pairs/2026-11-17T210550Z-78f4/run.lisp.card.txt) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · u00274e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210615Z-3575](../xterm-220-udk/pairs/2026-11-17T210615Z-3575/run.lisp.card.txt) |
| u003015 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210639Z-6cc1](../xterm-220-udk/pairs/2026-11-17T210639Z-6cc1/run.lisp.card.txt) |
| u0031ef | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210703Z-4feb](../xterm-220-udk/pairs/2026-11-17T210703Z-4feb/run.lisp.card.txt) |
| u00a016 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210727Z-6cf7](../xterm-220-udk/pairs/2026-11-17T210727Z-6cf7/run.lisp.card.txt) |
| u00ff05 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210751Z-3286](../xterm-220-udk/pairs/2026-11-17T210751Z-3286/run.lisp.card.txt) |
| u00ff0d | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210815Z-f5c0](../xterm-220-udk/pairs/2026-11-17T210815Z-f5c0/run.lisp.card.txt) |
| u00ff1f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210839Z-165a](../xterm-220-udk/pairs/2026-11-17T210839Z-165a/run.lisp.card.txt) |
| u00ff21 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210903Z-b8f4](../xterm-220-udk/pairs/2026-11-17T210903Z-b8f4/run.lisp.card.txt) |
| u00ff3d | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210927Z-c601](../xterm-220-udk/pairs/2026-11-17T210927Z-c601/run.lisp.card.txt) |
| u00ff41 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210950Z-a975](../xterm-220-udk/pairs/2026-11-17T210950Z-a975/run.lisp.card.txt) |
| u00ff5a | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211014Z-41f8](../xterm-220-udk/pairs/2026-11-17T211014Z-41f8/run.lisp.card.txt) |
| u00ff5c | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211038Z-b1d6](../xterm-220-udk/pairs/2026-11-17T211038Z-b1d6/run.lisp.card.txt) |
| u00ff5d | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211101Z-de4e](../xterm-220-udk/pairs/2026-11-17T211101Z-de4e/run.lisp.card.txt) |
| u00ffe2 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211125Z-e2d7](../xterm-220-udk/pairs/2026-11-17T211125Z-e2d7/run.lisp.card.txt) |
| u00ffe3 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211149Z-8e59](../xterm-220-udk/pairs/2026-11-17T211149Z-8e59/run.lisp.card.txt) |
| u00ffe6 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211212Z-3dda](../xterm-220-udk/pairs/2026-11-17T211212Z-3dda/run.lisp.card.txt) |
| u018d80 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211237Z-05c7](../xterm-220-udk/pairs/2026-11-17T211237Z-05c7/run.lisp.card.txt) |
| u01aff0 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211301Z-cc21](../xterm-220-udk/pairs/2026-11-17T211301Z-cc21/run.lisp.card.txt) |
| u01aff5 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211325Z-8c7b](../xterm-220-udk/pairs/2026-11-17T211325Z-8c7b/run.lisp.card.txt) |
| u01d300 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211351Z-0d7f](../xterm-220-udk/pairs/2026-11-17T211351Z-0d7f/run.lisp.card.txt) |
| u01f248 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211447Z-57ff](../xterm-220-udk/pairs/2026-11-17T211447Z-57ff/run.lisp.card.txt) |
| u01f3c4 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211643Z-1d25](../xterm-220-udk/pairs/2026-11-17T211643Z-1d25/run.lisp.card.txt) |
| u01f3c7 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211707Z-64d4](../xterm-220-udk/pairs/2026-11-17T211707Z-64d4/run.lisp.card.txt) |
| u01f48f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211831Z-12f2](../xterm-220-udk/pairs/2026-11-17T211831Z-12f2/run.lisp.card.txt) |
| u01f54b | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211855Z-94e6](../xterm-220-udk/pairs/2026-11-17T211855Z-94e6/run.lisp.card.txt) |
| u01f595 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211919Z-b329](../xterm-220-udk/pairs/2026-11-17T211919Z-b329/run.lisp.card.txt) |
| u01f645 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211943Z-0cfd](../xterm-220-udk/pairs/2026-11-17T211943Z-0cfd/run.lisp.card.txt) |
| u01f6a3 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T212007Z-2b6f](../xterm-220-udk/pairs/2026-11-17T212007Z-2b6f/run.lisp.card.txt) |
| u01f6b4 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T212031Z-31c1](../xterm-220-udk/pairs/2026-11-17T212031Z-31c1/run.lisp.card.txt) |
| u01f6d8 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T212055Z-d6e4](../xterm-220-udk/pairs/2026-11-17T212055Z-d6e4/run.lisp.card.txt) |
| u01f6d9 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T212119Z-219d](../xterm-220-udk/pairs/2026-11-17T212119Z-219d/run.lisp.card.txt) |
| u01f919 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T212143Z-b059](../xterm-220-udk/pairs/2026-11-17T212143Z-b059/run.lisp.card.txt) |
| u01f939 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T212207Z-e27a](../xterm-220-udk/pairs/2026-11-17T212207Z-e27a/run.lisp.card.txt) |
| u01f945 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T212231Z-336a](../xterm-220-udk/pairs/2026-11-17T212231Z-336a/run.lisp.card.txt) |
| u01f9b9 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T212256Z-59d6](../xterm-220-udk/pairs/2026-11-17T212256Z-59d6/run.lisp.card.txt) |
| u01fa8b | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T212320Z-49b5](../xterm-220-udk/pairs/2026-11-17T212320Z-49b5/run.lisp.card.txt) |
| u01fa8c | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T212344Z-4fca](../xterm-220-udk/pairs/2026-11-17T212344Z-4fca/run.lisp.card.txt) |
| u01fa8d | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T212407Z-fdd1](../xterm-220-udk/pairs/2026-11-17T212407Z-fdd1/run.lisp.card.txt) |
| u01facc | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T212431Z-c984](../xterm-220-udk/pairs/2026-11-17T212431Z-c984/run.lisp.card.txt) |
| u01fadd | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T212455Z-2da9](../xterm-220-udk/pairs/2026-11-17T212455Z-2da9/run.lisp.card.txt) |
| u01fae8 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T212519Z-9a93](../xterm-220-udk/pairs/2026-11-17T212519Z-9a93/run.lisp.card.txt) |
| u01faeb | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T212543Z-8ff4](../xterm-220-udk/pairs/2026-11-17T212543Z-8ff4/run.lisp.card.txt) |
| u01faf9 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T212607Z-0003](../xterm-220-udk/pairs/2026-11-17T212607Z-0003/run.lisp.card.txt) |
| u01fafa | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T212630Z-824e](../xterm-220-udk/pairs/2026-11-17T212630Z-824e/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-220-udk/pairs/2026-11-17T212654Z-5a12/run.lisp.evidence/2026-11-17T212654Z-5a12/1/1/captures/wcwidth-spec-width-wide--demo.png"><img src="../xterm-220-udk/pairs/2026-11-17T212654Z-5a12/run.lisp.evidence/2026-11-17T212654Z-5a12/1/1/captures/wcwidth-spec-width-wide--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T212654Z-5a12](../xterm-220-udk/pairs/2026-11-17T212654Z-5a12/run.lisp.card.txt) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · u01f469-00200d-01f4bb | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T212720Z-a32f](../xterm-220-udk/pairs/2026-11-17T212720Z-a32f/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../xterm-220-udk/pairs/2026-11-17T212746Z-2ff2/run.lisp.evidence/2026-11-17T212746Z-2ff2/1/1/captures/wcwidth-spec-width-zwj--demo.png"><img src="../xterm-220-udk/pairs/2026-11-17T212746Z-2ff2/run.lisp.evidence/2026-11-17T212746Z-2ff2/1/1/captures/wcwidth-spec-width-zwj--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T212746Z-2ff2](../xterm-220-udk/pairs/2026-11-17T212746Z-2ff2/run.lisp.card.txt) |
