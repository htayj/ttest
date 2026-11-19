# xterm-320--wcwidth-spec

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
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · u0000ad | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T213349Z-5dc9](../xterm-320/pairs/2026-11-17T213349Z-5dc9/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-320/pairs/2026-11-17T213413Z-13bc/run.lisp.evidence/2026-11-17T213413Z-13bc/1/1/captures/wcwidth-spec-width-exceptions--demo.png"><img src="../xterm-320/pairs/2026-11-17T213413Z-13bc/run.lisp.evidence/2026-11-17T213413Z-13bc/1/1/captures/wcwidth-spec-width-exceptions--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T213413Z-13bc](../xterm-320/pairs/2026-11-17T213413Z-13bc/run.lisp.card.txt) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · u001100-001161-0011a8 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T213440Z-9781](../xterm-320/pairs/2026-11-17T213440Z-9781/run.lisp.card.txt) |
| u00115f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T213505Z-ace7](../xterm-320/pairs/2026-11-17T213505Z-ace7/run.lisp.card.txt) |
| u001160 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T213530Z-c5e9](../xterm-320/pairs/2026-11-17T213530Z-c5e9/run.lisp.card.txt) |
| u0011ff | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T213555Z-05e2](../xterm-320/pairs/2026-11-17T213555Z-05e2/run.lisp.card.txt) |
| u00d7b0 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T213620Z-18f8](../xterm-320/pairs/2026-11-17T213620Z-18f8/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-320/pairs/2026-11-17T213645Z-a127/run.lisp.evidence/2026-11-17T213645Z-a127/1/1/captures/wcwidth-spec-width-hangul--demo.png"><img src="../xterm-320/pairs/2026-11-17T213645Z-a127/run.lisp.evidence/2026-11-17T213645Z-a127/1/1/captures/wcwidth-spec-width-hangul--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T213645Z-a127](../xterm-320/pairs/2026-11-17T213645Z-a127/run.lisp.card.txt) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · u000915-00093c-00093e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T213711Z-54e2](../xterm-320/pairs/2026-11-17T213711Z-54e2/run.lisp.card.txt) |
| u000915-00093c-00094d-00200d-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T213736Z-cea0](../xterm-320/pairs/2026-11-17T213736Z-cea0/run.lisp.card.txt) |
| u000915-00093e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T213801Z-441f](../xterm-320/pairs/2026-11-17T213801Z-441f/run.lisp.card.txt) |
| u000915-00094d-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T213826Z-526a](../xterm-320/pairs/2026-11-17T213826Z-526a/run.lisp.card.txt) |
| u000915-00094d-00200c-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T213849Z-c017](../xterm-320/pairs/2026-11-17T213849Z-c017/run.lisp.card.txt) |
| u000b95-000bcd-000b95 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T213913Z-22fe](../xterm-320/pairs/2026-11-17T213913Z-22fe/run.lisp.card.txt) |
| u000c95-000ccd-000c95 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T213937Z-3e5b](../xterm-320/pairs/2026-11-17T213937Z-3e5b/run.lisp.card.txt) |
| u000d9a-000dca-000d9a | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T214001Z-3011](../xterm-320/pairs/2026-11-17T214001Z-3011/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-320/pairs/2026-11-17T214024Z-62da/run.lisp.evidence/2026-11-17T214024Z-62da/1/1/captures/wcwidth-spec-width-indic--demo.png"><img src="../xterm-320/pairs/2026-11-17T214024Z-62da/run.lisp.evidence/2026-11-17T214024Z-62da/1/1/captures/wcwidth-spec-width-indic--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T214024Z-62da](../xterm-320/pairs/2026-11-17T214024Z-62da/run.lisp.card.txt) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · latin-combining-acute | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T214049Z-bb66](../xterm-320/pairs/2026-11-17T214049Z-bb66/run.lisp.card.txt) |
| u000061-000301-000308 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T214113Z-2755](../xterm-320/pairs/2026-11-17T214113Z-2755/run.lisp.card.txt) |
| u000301 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214136Z-febe](../xterm-320/pairs/2026-11-17T214136Z-febe/run.lisp.card.txt) |
| u000488 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214159Z-4713](../xterm-320/pairs/2026-11-17T214159Z-4713/run.lisp.card.txt) |
| u000489 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214222Z-7590](../xterm-320/pairs/2026-11-17T214222Z-7590/run.lisp.card.txt) |
| u000670 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214246Z-1540](../xterm-320/pairs/2026-11-17T214246Z-1540/run.lisp.card.txt) |
| u0009cd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214309Z-e8ac](../xterm-320/pairs/2026-11-17T214309Z-e8ac/run.lisp.card.txt) |
| u000acd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214332Z-57a0](../xterm-320/pairs/2026-11-17T214332Z-57a0/run.lisp.card.txt) |
| u000b63 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214356Z-8e0c](../xterm-320/pairs/2026-11-17T214356Z-8e0c/run.lisp.card.txt) |
| u000bcd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214419Z-3857](../xterm-320/pairs/2026-11-17T214419Z-3857/run.lisp.card.txt) |
| u000c4d | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214443Z-ad37](../xterm-320/pairs/2026-11-17T214443Z-ad37/run.lisp.card.txt) |
| u000d41 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214506Z-9d08](../xterm-320/pairs/2026-11-17T214506Z-9d08/run.lisp.card.txt) |
| u000d4d | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214529Z-b2be](../xterm-320/pairs/2026-11-17T214529Z-b2be/run.lisp.card.txt) |
| u001074 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214553Z-5586](../xterm-320/pairs/2026-11-17T214553Z-5586/run.lisp.card.txt) |
| u001086 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214616Z-dd93](../xterm-320/pairs/2026-11-17T214616Z-dd93/run.lisp.card.txt) |
| u001752 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214639Z-2b00](../xterm-320/pairs/2026-11-17T214639Z-2b00/run.lisp.card.txt) |
| u001abe | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214703Z-2535](../xterm-320/pairs/2026-11-17T214703Z-2535/run.lisp.card.txt) |
| u001ade | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T214726Z-b068](../xterm-320/pairs/2026-11-17T214726Z-b068/run.lisp.card.txt) |
| u001aec | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T214750Z-2f86](../xterm-320/pairs/2026-11-17T214750Z-2f86/run.lisp.card.txt) |
| u001b73 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214845Z-4877](../xterm-320/pairs/2026-11-17T214845Z-4877/run.lisp.card.txt) |
| u001dff | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214909Z-98b9](../xterm-320/pairs/2026-11-17T214909Z-98b9/run.lisp.card.txt) |
| u0020dd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215003Z-fc73](../xterm-320/pairs/2026-11-17T215003Z-fc73/run.lisp.card.txt) |
| u0020e0 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215026Z-1655](../xterm-320/pairs/2026-11-17T215026Z-1655/run.lisp.card.txt) |
| u0020e2 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215049Z-93b9](../xterm-320/pairs/2026-11-17T215049Z-93b9/run.lisp.card.txt) |
| u0020e4 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215113Z-b263](../xterm-320/pairs/2026-11-17T215113Z-b263/run.lisp.card.txt) |
| u00a670 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215136Z-1ad1](../xterm-320/pairs/2026-11-17T215136Z-1ad1/run.lisp.card.txt) |
| u00a672 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215200Z-832b](../xterm-320/pairs/2026-11-17T215200Z-832b/run.lisp.card.txt) |
| u00a8c4 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215223Z-7074](../xterm-320/pairs/2026-11-17T215223Z-7074/run.lisp.card.txt) |
| u010a06 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215247Z-98c2](../xterm-320/pairs/2026-11-17T215247Z-98c2/run.lisp.card.txt) |
| u011046 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215310Z-2647](../xterm-320/pairs/2026-11-17T215310Z-2647/run.lisp.card.txt) |
| u0110b9 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215334Z-fbe8](../xterm-320/pairs/2026-11-17T215334Z-fbe8/run.lisp.card.txt) |
| u011301 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215357Z-b14c](../xterm-320/pairs/2026-11-17T215357Z-b14c/run.lisp.card.txt) |
| u011442 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215421Z-6b22](../xterm-320/pairs/2026-11-17T215421Z-6b22/run.lisp.card.txt) |
| u0114c2 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215445Z-cfac](../xterm-320/pairs/2026-11-17T215445Z-cfac/run.lisp.card.txt) |
| u011839 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215509Z-c3b6](../xterm-320/pairs/2026-11-17T215509Z-c3b6/run.lisp.card.txt) |
| u011cb2 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215533Z-3fbd](../xterm-320/pairs/2026-11-17T215533Z-3fbd/run.lisp.card.txt) |
| u011df0 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T215557Z-64a5](../xterm-320/pairs/2026-11-17T215557Z-64a5/run.lisp.card.txt) |
| u01da3b | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215621Z-aab9](../xterm-320/pairs/2026-11-17T215621Z-aab9/run.lisp.card.txt) |
| u01e08f | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215645Z-ff55](../xterm-320/pairs/2026-11-17T215645Z-ff55/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-320/pairs/2026-11-17T215709Z-5c06/run.lisp.evidence/2026-11-17T215709Z-5c06/1/1/captures/wcwidth-spec-width-marks--demo.png"><img src="../xterm-320/pairs/2026-11-17T215709Z-5c06/run.lisp.evidence/2026-11-17T215709Z-5c06/1/1/captures/wcwidth-spec-width-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T215709Z-5c06](../xterm-320/pairs/2026-11-17T215709Z-5c06/run.lisp.card.txt) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · u000041-01f3fb | pass ×2 | Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-17T215734Z-7544](../xterm-320/pairs/2026-11-17T215734Z-7544/run.lisp.card.txt) |
| u01f3fb | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T215758Z-8f40](../xterm-320/pairs/2026-11-17T215758Z-8f40/run.lisp.card.txt) |
| u01f3ff | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T215822Z-2cbf](../xterm-320/pairs/2026-11-17T215822Z-2cbf/run.lisp.card.txt) |
| u01f44d-01f3fb | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T215846Z-1e11](../xterm-320/pairs/2026-11-17T215846Z-1e11/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../xterm-320/pairs/2026-11-17T215941Z-de75/run.lisp.evidence/2026-11-17T215941Z-de75/1/1/captures/wcwidth-spec-width-modifiers--demo.png"><img src="../xterm-320/pairs/2026-11-17T215941Z-de75/run.lisp.evidence/2026-11-17T215941Z-de75/1/1/captures/wcwidth-spec-width-modifiers--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T215941Z-de75](../xterm-320/pairs/2026-11-17T215941Z-de75/run.lisp.card.txt) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · u000020 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220107Z-f85e](../xterm-320/pairs/2026-11-17T220107Z-f85e/run.lisp.card.txt) |
| u000021 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220131Z-2868](../xterm-320/pairs/2026-11-17T220131Z-2868/run.lisp.card.txt) |
| u000022 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220155Z-35fe](../xterm-320/pairs/2026-11-17T220155Z-35fe/run.lisp.card.txt) |
| u000023 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220219Z-05ff](../xterm-320/pairs/2026-11-17T220219Z-05ff/run.lisp.card.txt) |
| u000024 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220243Z-776e](../xterm-320/pairs/2026-11-17T220243Z-776e/run.lisp.card.txt) |
| u000025 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220307Z-1f81](../xterm-320/pairs/2026-11-17T220307Z-1f81/run.lisp.card.txt) |
| u000026 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220331Z-cc02](../xterm-320/pairs/2026-11-17T220331Z-cc02/run.lisp.card.txt) |
| u000027 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220355Z-a916](../xterm-320/pairs/2026-11-17T220355Z-a916/run.lisp.card.txt) |
| u000028 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220419Z-263c](../xterm-320/pairs/2026-11-17T220419Z-263c/run.lisp.card.txt) |
| u000029 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220443Z-1a80](../xterm-320/pairs/2026-11-17T220443Z-1a80/run.lisp.card.txt) |
| u00002a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220507Z-582f](../xterm-320/pairs/2026-11-17T220507Z-582f/run.lisp.card.txt) |
| u00002b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220531Z-18f3](../xterm-320/pairs/2026-11-17T220531Z-18f3/run.lisp.card.txt) |
| u00002c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220556Z-b891](../xterm-320/pairs/2026-11-17T220556Z-b891/run.lisp.card.txt) |
| u00002d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220620Z-3f2b](../xterm-320/pairs/2026-11-17T220620Z-3f2b/run.lisp.card.txt) |
| u00002e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220644Z-cfd2](../xterm-320/pairs/2026-11-17T220644Z-cfd2/run.lisp.card.txt) |
| u00002f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220708Z-d872](../xterm-320/pairs/2026-11-17T220708Z-d872/run.lisp.card.txt) |
| u000030 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220731Z-224a](../xterm-320/pairs/2026-11-17T220731Z-224a/run.lisp.card.txt) |
| u000031 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220755Z-3092](../xterm-320/pairs/2026-11-17T220755Z-3092/run.lisp.card.txt) |
| u000032 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220820Z-26db](../xterm-320/pairs/2026-11-17T220820Z-26db/run.lisp.card.txt) |
| u000033 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220843Z-8f6f](../xterm-320/pairs/2026-11-17T220843Z-8f6f/run.lisp.card.txt) |
| u000034 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220908Z-f59a](../xterm-320/pairs/2026-11-17T220908Z-f59a/run.lisp.card.txt) |
| u000035 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220932Z-f42f](../xterm-320/pairs/2026-11-17T220932Z-f42f/run.lisp.card.txt) |
| u000036 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220956Z-3548](../xterm-320/pairs/2026-11-17T220956Z-3548/run.lisp.card.txt) |
| u000037 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221020Z-5b76](../xterm-320/pairs/2026-11-17T221020Z-5b76/run.lisp.card.txt) |
| u000038 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221044Z-ae76](../xterm-320/pairs/2026-11-17T221044Z-ae76/run.lisp.card.txt) |
| u000039 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221108Z-da86](../xterm-320/pairs/2026-11-17T221108Z-da86/run.lisp.card.txt) |
| u00003a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221131Z-6f48](../xterm-320/pairs/2026-11-17T221131Z-6f48/run.lisp.card.txt) |
| u00003b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221226Z-4484](../xterm-320/pairs/2026-11-17T221226Z-4484/run.lisp.card.txt) |
| u00003c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221349Z-6666](../xterm-320/pairs/2026-11-17T221349Z-6666/run.lisp.card.txt) |
| u00003d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221412Z-d0fc](../xterm-320/pairs/2026-11-17T221412Z-d0fc/run.lisp.card.txt) |
| u00003e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221436Z-c309](../xterm-320/pairs/2026-11-17T221436Z-c309/run.lisp.card.txt) |
| u00003f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221459Z-a863](../xterm-320/pairs/2026-11-17T221459Z-a863/run.lisp.card.txt) |
| u000040 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221523Z-0a1b](../xterm-320/pairs/2026-11-17T221523Z-0a1b/run.lisp.card.txt) |
| u000041 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221546Z-8889](../xterm-320/pairs/2026-11-17T221546Z-8889/run.lisp.card.txt) |
| u000042 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221610Z-f1e6](../xterm-320/pairs/2026-11-17T221610Z-f1e6/run.lisp.card.txt) |
| u000043 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221634Z-da42](../xterm-320/pairs/2026-11-17T221634Z-da42/run.lisp.card.txt) |
| u000044 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221658Z-97b4](../xterm-320/pairs/2026-11-17T221658Z-97b4/run.lisp.card.txt) |
| u000045 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221722Z-eab2](../xterm-320/pairs/2026-11-17T221722Z-eab2/run.lisp.card.txt) |
| u000046 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221746Z-d118](../xterm-320/pairs/2026-11-17T221746Z-d118/run.lisp.card.txt) |
| u000047 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221809Z-0d29](../xterm-320/pairs/2026-11-17T221809Z-0d29/run.lisp.card.txt) |
| u000048 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221833Z-7187](../xterm-320/pairs/2026-11-17T221833Z-7187/run.lisp.card.txt) |
| u000049 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221856Z-b9d4](../xterm-320/pairs/2026-11-17T221856Z-b9d4/run.lisp.card.txt) |
| u00004a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221920Z-cea3](../xterm-320/pairs/2026-11-17T221920Z-cea3/run.lisp.card.txt) |
| u00004b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221943Z-9394](../xterm-320/pairs/2026-11-17T221943Z-9394/run.lisp.card.txt) |
| u00004c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222006Z-22c4](../xterm-320/pairs/2026-11-17T222006Z-22c4/run.lisp.card.txt) |
| u00004d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222030Z-e37f](../xterm-320/pairs/2026-11-17T222030Z-e37f/run.lisp.card.txt) |
| u00004e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222055Z-1390](../xterm-320/pairs/2026-11-17T222055Z-1390/run.lisp.card.txt) |
| u00004f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222120Z-baa8](../xterm-320/pairs/2026-11-17T222120Z-baa8/run.lisp.card.txt) |
| u000050 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222144Z-d5c7](../xterm-320/pairs/2026-11-17T222144Z-d5c7/run.lisp.card.txt) |
| u000051 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222208Z-62c3](../xterm-320/pairs/2026-11-17T222208Z-62c3/run.lisp.card.txt) |
| u000052 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222234Z-1819](../xterm-320/pairs/2026-11-17T222234Z-1819/run.lisp.card.txt) |
| u000053 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222330Z-7a9f](../xterm-320/pairs/2026-11-17T222330Z-7a9f/run.lisp.card.txt) |
| u000054 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222453Z-32fb](../xterm-320/pairs/2026-11-17T222453Z-32fb/run.lisp.card.txt) |
| u000055 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222517Z-217b](../xterm-320/pairs/2026-11-17T222517Z-217b/run.lisp.card.txt) |
| u000056 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222541Z-4896](../xterm-320/pairs/2026-11-17T222541Z-4896/run.lisp.card.txt) |
| u000057 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222605Z-3eea](../xterm-320/pairs/2026-11-17T222605Z-3eea/run.lisp.card.txt) |
| u000058 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222628Z-3df0](../xterm-320/pairs/2026-11-17T222628Z-3df0/run.lisp.card.txt) |
| u000059 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222652Z-7e45](../xterm-320/pairs/2026-11-17T222652Z-7e45/run.lisp.card.txt) |
| u00005a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222716Z-7a89](../xterm-320/pairs/2026-11-17T222716Z-7a89/run.lisp.card.txt) |
| u00005b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222741Z-a3ec](../xterm-320/pairs/2026-11-17T222741Z-a3ec/run.lisp.card.txt) |
| u00005c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222806Z-cfbd](../xterm-320/pairs/2026-11-17T222806Z-cfbd/run.lisp.card.txt) |
| u00005d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222831Z-c4d9](../xterm-320/pairs/2026-11-17T222831Z-c4d9/run.lisp.card.txt) |
| u00005e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222855Z-0249](../xterm-320/pairs/2026-11-17T222855Z-0249/run.lisp.card.txt) |
| u00005f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222921Z-03b1](../xterm-320/pairs/2026-11-17T222921Z-03b1/run.lisp.card.txt) |
| u000060 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222948Z-57de](../xterm-320/pairs/2026-11-17T222948Z-57de/run.lisp.card.txt) |
| u000061 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223016Z-4c49](../xterm-320/pairs/2026-11-17T223016Z-4c49/run.lisp.card.txt) |
| u000062 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223043Z-227e](../xterm-320/pairs/2026-11-17T223043Z-227e/run.lisp.card.txt) |
| u000063 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223111Z-e617](../xterm-320/pairs/2026-11-17T223111Z-e617/run.lisp.card.txt) |
| u000064 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223237Z-8273](../xterm-320/pairs/2026-11-17T223237Z-8273/run.lisp.card.txt) |
| u000065 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223302Z-ec30](../xterm-320/pairs/2026-11-17T223302Z-ec30/run.lisp.card.txt) |
| u000066 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223357Z-ead3](../xterm-320/pairs/2026-11-17T223357Z-ead3/run.lisp.card.txt) |
| u000067 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223425Z-65ca](../xterm-320/pairs/2026-11-17T223425Z-65ca/run.lisp.card.txt) |
| u000068 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223452Z-beda](../xterm-320/pairs/2026-11-17T223452Z-beda/run.lisp.card.txt) |
| u000069 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223552Z-b14a](../xterm-320/pairs/2026-11-17T223552Z-b14a/run.lisp.card.txt) |
| u00006a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223649Z-3ef0](../xterm-320/pairs/2026-11-17T223649Z-3ef0/run.lisp.card.txt) |
| u00006b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223715Z-2579](../xterm-320/pairs/2026-11-17T223715Z-2579/run.lisp.card.txt) |
| u00006c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223742Z-d1bf](../xterm-320/pairs/2026-11-17T223742Z-d1bf/run.lisp.card.txt) |
| u00006d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223809Z-9e2b](../xterm-320/pairs/2026-11-17T223809Z-9e2b/run.lisp.card.txt) |
| u00006e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223837Z-8dc6](../xterm-320/pairs/2026-11-17T223837Z-8dc6/run.lisp.card.txt) |
| u00006f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223904Z-e22d](../xterm-320/pairs/2026-11-17T223904Z-e22d/run.lisp.card.txt) |
| u000070 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223932Z-233f](../xterm-320/pairs/2026-11-17T223932Z-233f/run.lisp.card.txt) |
| u000071 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224000Z-8443](../xterm-320/pairs/2026-11-17T224000Z-8443/run.lisp.card.txt) |
| u000072 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224028Z-7c60](../xterm-320/pairs/2026-11-17T224028Z-7c60/run.lisp.card.txt) |
| u000073 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224124Z-d15d](../xterm-320/pairs/2026-11-17T224124Z-d15d/run.lisp.card.txt) |
| u000074 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224149Z-692a](../xterm-320/pairs/2026-11-17T224149Z-692a/run.lisp.card.txt) |
| u000075 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224216Z-f2b1](../xterm-320/pairs/2026-11-17T224216Z-f2b1/run.lisp.card.txt) |
| u000076 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224242Z-ac48](../xterm-320/pairs/2026-11-17T224242Z-ac48/run.lisp.card.txt) |
| u000077 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224309Z-6020](../xterm-320/pairs/2026-11-17T224309Z-6020/run.lisp.card.txt) |
| u000078 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224435Z-46f2](../xterm-320/pairs/2026-11-17T224435Z-46f2/run.lisp.card.txt) |
| u000079 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224501Z-c3b0](../xterm-320/pairs/2026-11-17T224501Z-c3b0/run.lisp.card.txt) |
| u00007a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224527Z-d52b](../xterm-320/pairs/2026-11-17T224527Z-d52b/run.lisp.card.txt) |
| u00007b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224552Z-527b](../xterm-320/pairs/2026-11-17T224552Z-527b/run.lisp.card.txt) |
| u00007c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224617Z-f428](../xterm-320/pairs/2026-11-17T224617Z-f428/run.lisp.card.txt) |
| u00007d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224641Z-60b4](../xterm-320/pairs/2026-11-17T224641Z-60b4/run.lisp.card.txt) |
| u00007e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224706Z-768f](../xterm-320/pairs/2026-11-17T224706Z-768f/run.lisp.card.txt) |
| u0000a0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224732Z-e86d](../xterm-320/pairs/2026-11-17T224732Z-e86d/run.lisp.card.txt) |
| u0000aa | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224757Z-4315](../xterm-320/pairs/2026-11-17T224757Z-4315/run.lisp.card.txt) |
| u0000b0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224822Z-00e3](../xterm-320/pairs/2026-11-17T224822Z-00e3/run.lisp.card.txt) |
| u0000b8 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224847Z-57a2](../xterm-320/pairs/2026-11-17T224847Z-57a2/run.lisp.card.txt) |
| u000142 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224911Z-f989](../xterm-320/pairs/2026-11-17T224911Z-f989/run.lisp.card.txt) |
| u0001cd | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224936Z-dae3](../xterm-320/pairs/2026-11-17T224936Z-dae3/run.lisp.card.txt) |
| u0003b1 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225001Z-bd0d](../xterm-320/pairs/2026-11-17T225001Z-bd0d/run.lisp.card.txt) |
| u00058c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225027Z-3619](../xterm-320/pairs/2026-11-17T225027Z-3619/run.lisp.card.txt) |
| u0009dd | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225052Z-1481](../xterm-320/pairs/2026-11-17T225052Z-1481/run.lisp.card.txt) |
| u000a2a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225118Z-dff3](../xterm-320/pairs/2026-11-17T225118Z-dff3/run.lisp.card.txt) |
| u000a33 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225143Z-1962](../xterm-320/pairs/2026-11-17T225143Z-1962/run.lisp.card.txt) |
| u000a36 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225208Z-9b22](../xterm-320/pairs/2026-11-17T225208Z-9b22/run.lisp.card.txt) |
| u000db3 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225233Z-a733](../xterm-320/pairs/2026-11-17T225233Z-a733/run.lisp.card.txt) |
| u000e45 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225300Z-3b85](../xterm-320/pairs/2026-11-17T225300Z-3b85/run.lisp.card.txt) |
| u00108e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225326Z-9097](../xterm-320/pairs/2026-11-17T225326Z-9097/run.lisp.card.txt) |
| u001a4c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225352Z-4b2c](../xterm-320/pairs/2026-11-17T225352Z-4b2c/run.lisp.card.txt) |
| u001b33 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225419Z-2c50](../xterm-320/pairs/2026-11-17T225419Z-2c50/run.lisp.card.txt) |
| u00201d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225512Z-07a3](../xterm-320/pairs/2026-11-17T225512Z-07a3/run.lisp.card.txt) |
| u002033 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225538Z-f590](../xterm-320/pairs/2026-11-17T225538Z-f590/run.lisp.card.txt) |
| u0020c4 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225603Z-0776](../xterm-320/pairs/2026-11-17T225603Z-0776/run.lisp.card.txt) |
| u002135 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225628Z-3999](../xterm-320/pairs/2026-11-17T225628Z-3999/run.lisp.card.txt) |
| u002206 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225654Z-4e82](../xterm-320/pairs/2026-11-17T225654Z-4e82/run.lisp.card.txt) |
| u00249c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225719Z-0a37](../xterm-320/pairs/2026-11-17T225719Z-0a37/run.lisp.card.txt) |
| u002596 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225745Z-d449](../xterm-320/pairs/2026-11-17T225745Z-d449/run.lisp.card.txt) |
| u0025c1 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225811Z-18ec](../xterm-320/pairs/2026-11-17T225811Z-18ec/run.lisp.card.txt) |
| u0025cb | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225836Z-51df](../xterm-320/pairs/2026-11-17T225836Z-51df/run.lisp.card.txt) |
| u002642 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225903Z-e321](../xterm-320/pairs/2026-11-17T225903Z-e321/run.lisp.card.txt) |
| u00270d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225928Z-090d](../xterm-320/pairs/2026-11-17T225928Z-090d/run.lisp.card.txt) |
| u0027e8 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225954Z-95c4](../xterm-320/pairs/2026-11-17T225954Z-95c4/run.lisp.card.txt) |
| u0027ed | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230019Z-c572](../xterm-320/pairs/2026-11-17T230019Z-c572/run.lisp.card.txt) |
| u002986 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230045Z-599d](../xterm-320/pairs/2026-11-17T230045Z-599d/run.lisp.card.txt) |
| u00a7dd | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230111Z-e3bf](../xterm-320/pairs/2026-11-17T230111Z-e3bf/run.lisp.card.txt) |
| u00ab6c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230139Z-7831](../xterm-320/pairs/2026-11-17T230139Z-7831/run.lisp.card.txt) |
| u00abd0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230205Z-bb8d](../xterm-320/pairs/2026-11-17T230205Z-bb8d/run.lisp.card.txt) |
| u00ff64 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230330Z-fc7a](../xterm-320/pairs/2026-11-17T230330Z-fc7a/run.lisp.card.txt) |
| u00ff66 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230355Z-0f0e](../xterm-320/pairs/2026-11-17T230355Z-0f0e/run.lisp.card.txt) |
| u00ff6f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230519Z-8058](../xterm-320/pairs/2026-11-17T230519Z-8058/run.lisp.card.txt) |
| u00ff71 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230544Z-77ea](../xterm-320/pairs/2026-11-17T230544Z-77ea/run.lisp.card.txt) |
| u00ff9f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230609Z-73bb](../xterm-320/pairs/2026-11-17T230609Z-73bb/run.lisp.card.txt) |
| u00ffd2 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230634Z-7666](../xterm-320/pairs/2026-11-17T230634Z-7666/run.lisp.card.txt) |
| u00ffd7 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230730Z-58b0](../xterm-320/pairs/2026-11-17T230730Z-58b0/run.lisp.card.txt) |
| u00ffda | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230756Z-4dc0](../xterm-320/pairs/2026-11-17T230756Z-4dc0/run.lisp.card.txt) |
| u00ffe8 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230852Z-17f1](../xterm-320/pairs/2026-11-17T230852Z-17f1/run.lisp.card.txt) |
| u00ffed | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230917Z-a068](../xterm-320/pairs/2026-11-17T230917Z-a068/run.lisp.card.txt) |
| u00ffee | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230942Z-f1f9](../xterm-320/pairs/2026-11-17T230942Z-f1f9/run.lisp.card.txt) |
| u010ec9 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231008Z-9685](../xterm-320/pairs/2026-11-17T231008Z-9685/run.lisp.card.txt) |
| u011172 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231033Z-2bc9](../xterm-320/pairs/2026-11-17T231033Z-2bc9/run.lisp.card.txt) |
| u011a83 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231059Z-2736](../xterm-320/pairs/2026-11-17T231059Z-2736/run.lisp.card.txt) |
| u01247f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231124Z-f7c5](../xterm-320/pairs/2026-11-17T231124Z-f7c5/run.lisp.card.txt) |
| u012550 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231149Z-df88](../xterm-320/pairs/2026-11-17T231149Z-df88/run.lisp.card.txt) |
| u016100 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231215Z-bfba](../xterm-320/pairs/2026-11-17T231215Z-bfba/run.lisp.card.txt) |
| u016800 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231240Z-bed4](../xterm-320/pairs/2026-11-17T231240Z-bed4/run.lisp.card.txt) |
| u01cec0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231305Z-f0d4](../xterm-320/pairs/2026-11-17T231305Z-f0d4/run.lisp.card.txt) |
| u01d74e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231333Z-496a](../xterm-320/pairs/2026-11-17T231333Z-496a/run.lisp.card.txt) |
| u01e12c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231400Z-651b](../xterm-320/pairs/2026-11-17T231400Z-651b/run.lisp.card.txt) |
| u01f093 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231426Z-9a69](../xterm-320/pairs/2026-11-17T231426Z-9a69/run.lisp.card.txt) |
| u01f18d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231552Z-b62a](../xterm-320/pairs/2026-11-17T231552Z-b62a/run.lisp.card.txt) |
| u01f3cb | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231617Z-e9c1](../xterm-320/pairs/2026-11-17T231617Z-e9c1/run.lisp.card.txt) |
| u01f67f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231643Z-2a40](../xterm-320/pairs/2026-11-17T231643Z-2a40/run.lisp.card.txt) |
| u01f7f1 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231708Z-95bf](../xterm-320/pairs/2026-11-17T231708Z-95bf/run.lisp.card.txt) |
| u01f7ff | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231733Z-dea5](../xterm-320/pairs/2026-11-17T231733Z-dea5/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-320/pairs/2026-11-17T231759Z-ecf9/run.lisp.evidence/2026-11-17T231759Z-ecf9/1/1/captures/wcwidth-spec-width-narrow--demo.png"><img src="../xterm-320/pairs/2026-11-17T231759Z-ecf9/run.lisp.evidence/2026-11-17T231759Z-ecf9/1/1/captures/wcwidth-spec-width-narrow--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T231759Z-ecf9](../xterm-320/pairs/2026-11-17T231759Z-ecf9/run.lisp.card.txt) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · u01f1e6 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231825Z-9ca0](../xterm-320/pairs/2026-11-17T231825Z-9ca0/run.lisp.card.txt) |
| u01f1e6-01f1e7 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T231850Z-a427](../xterm-320/pairs/2026-11-17T231850Z-a427/run.lisp.card.txt) |
| u01f1e6-01f1e7-01f1e8 | fail ×2 | expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-17T231914Z-319f](../xterm-320/pairs/2026-11-17T231914Z-319f/run.lisp.card.txt) |
| u01f1e6-01f1e7-01f1e8-01f1e9 | pass ×2 | Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T231940Z-fda7](../xterm-320/pairs/2026-11-17T231940Z-fda7/run.lisp.card.txt) |
| u01f1ff | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T232005Z-280d](../xterm-320/pairs/2026-11-17T232005Z-280d/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-320/pairs/2026-11-17T232032Z-fd33/run.lisp.evidence/2026-11-17T232032Z-fd33/1/1/captures/wcwidth-spec-width-regional--demo.png"><img src="../xterm-320/pairs/2026-11-17T232032Z-fd33/run.lisp.evidence/2026-11-17T232032Z-fd33/1/1/captures/wcwidth-spec-width-regional--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T232032Z-fd33](../xterm-320/pairs/2026-11-17T232032Z-fd33/run.lisp.card.txt) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · u00093b | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T232100Z-851f](../xterm-320/pairs/2026-11-17T232100Z-851f/run.lisp.card.txt) |
| u000c44 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T232126Z-f8de](../xterm-320/pairs/2026-11-17T232126Z-f8de/run.lisp.card.txt) |
| u000d02 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T232153Z-663f](../xterm-320/pairs/2026-11-17T232153Z-663f/run.lisp.card.txt) |
| u00102c | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T232248Z-fddb](../xterm-320/pairs/2026-11-17T232248Z-fddb/run.lisp.card.txt) |
| u001ba7 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T232315Z-ead1](../xterm-320/pairs/2026-11-17T232315Z-ead1/run.lisp.card.txt) |
| u00a952 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T232412Z-7852](../xterm-320/pairs/2026-11-17T232412Z-7852/run.lisp.card.txt) |
| u00aaee | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T232538Z-78e4](../xterm-320/pairs/2026-11-17T232538Z-78e4/run.lisp.card.txt) |
| u00abe9 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T232603Z-b54b](../xterm-320/pairs/2026-11-17T232603Z-b54b/run.lisp.card.txt) |
| u011002 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T232629Z-5bbc](../xterm-320/pairs/2026-11-17T232629Z-5bbc/run.lisp.card.txt) |
| u011082 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T232725Z-34a8](../xterm-320/pairs/2026-11-17T232725Z-34a8/run.lisp.card.txt) |
| u0110b7 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T232923Z-aa1f](../xterm-320/pairs/2026-11-17T232923Z-aa1f/run.lisp.card.txt) |
| u0116b6 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T232951Z-dafd](../xterm-320/pairs/2026-11-17T232951Z-dafd/run.lisp.card.txt) |
| u0119d1 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T233020Z-fba9](../xterm-320/pairs/2026-11-17T233020Z-fba9/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-320/pairs/2026-11-17T233048Z-7129/run.lisp.evidence/2026-11-17T233048Z-7129/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png"><img src="../xterm-320/pairs/2026-11-17T233048Z-7129/run.lisp.evidence/2026-11-17T233048Z-7129/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T233048Z-7129](../xterm-320/pairs/2026-11-17T233048Z-7129/run.lisp.card.txt) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · demo | fail · visual-unconfirmed ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-320/pairs/2026-11-16T201649Z-f1e8/run.lisp.evidence/2026-11-16T201649Z-f1e8/1/1/captures/wcwidth-spec-width-vs15--demo.png"><img src="../xterm-320/pairs/2026-11-16T201649Z-f1e8/run.lisp.evidence/2026-11-16T201649Z-f1e8/1/1/captures/wcwidth-spec-width-vs15--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T201649Z-f1e8](../xterm-320/pairs/2026-11-16T201649Z-f1e8/run.lisp.card.txt) |
| u000041-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T233118Z-c5fb](../xterm-320/pairs/2026-11-17T233118Z-c5fb/run.lisp.card.txt) |
| u00231a-00fe0e | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T233215Z-cbb0](../xterm-320/pairs/2026-11-17T233215Z-cbb0/run.lisp.card.txt) |
| u00263a-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T233241Z-808d](../xterm-320/pairs/2026-11-17T233241Z-808d/run.lisp.card.txt) |
| u002764-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T233307Z-2d5a](../xterm-320/pairs/2026-11-17T233307Z-2d5a/run.lisp.card.txt) |
| u01f600-00fe0e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T233332Z-ff31](../xterm-320/pairs/2026-11-17T233332Z-ff31/run.lisp.card.txt) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · u000041-00fe0f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T233358Z-2ff0](../xterm-320/pairs/2026-11-17T233358Z-2ff0/run.lisp.card.txt) |
| u00231a-00fe0f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T233423Z-ab4c](../xterm-320/pairs/2026-11-17T233423Z-ab4c/run.lisp.card.txt) |
| u00263a-00fe0f | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T233449Z-2c2c](../xterm-320/pairs/2026-11-17T233449Z-2c2c/run.lisp.card.txt) |
| u002764-00fe0f | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T233518Z-8011](../xterm-320/pairs/2026-11-17T233518Z-8011/run.lisp.card.txt) |
| u01f600-00fe0f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T233616Z-1a77](../xterm-320/pairs/2026-11-17T233616Z-1a77/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-320/pairs/2026-11-17T233743Z-e903/run.lisp.evidence/2026-11-17T233743Z-e903/1/1/captures/wcwidth-spec-width-vs16--demo.png"><img src="../xterm-320/pairs/2026-11-17T233743Z-e903/run.lisp.evidence/2026-11-17T233743Z-e903/1/1/captures/wcwidth-spec-width-vs16--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T233743Z-e903](../xterm-320/pairs/2026-11-17T233743Z-e903/run.lisp.card.txt) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · u00274e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T233814Z-9da6](../xterm-320/pairs/2026-11-17T233814Z-9da6/run.lisp.card.txt) |
| u003015 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T233842Z-d0d7](../xterm-320/pairs/2026-11-17T233842Z-d0d7/run.lisp.card.txt) |
| u0031ef | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T233939Z-fe13](../xterm-320/pairs/2026-11-17T233939Z-fe13/run.lisp.card.txt) |
| u00a016 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234005Z-3ec7](../xterm-320/pairs/2026-11-17T234005Z-3ec7/run.lisp.card.txt) |
| u00ff05 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234030Z-4dd7](../xterm-320/pairs/2026-11-17T234030Z-4dd7/run.lisp.card.txt) |
| u00ff0d | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234057Z-4ef1](../xterm-320/pairs/2026-11-17T234057Z-4ef1/run.lisp.card.txt) |
| u00ff1f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234124Z-fff8](../xterm-320/pairs/2026-11-17T234124Z-fff8/run.lisp.card.txt) |
| u00ff21 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234150Z-341f](../xterm-320/pairs/2026-11-17T234150Z-341f/run.lisp.card.txt) |
| u00ff3d | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234317Z-0957](../xterm-320/pairs/2026-11-17T234317Z-0957/run.lisp.card.txt) |
| u00ff41 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234345Z-ce0f](../xterm-320/pairs/2026-11-17T234345Z-ce0f/run.lisp.card.txt) |
| u00ff5a | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234413Z-c542](../xterm-320/pairs/2026-11-17T234413Z-c542/run.lisp.card.txt) |
| u00ff5c | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234539Z-c191](../xterm-320/pairs/2026-11-17T234539Z-c191/run.lisp.card.txt) |
| u00ff5d | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234605Z-bd2e](../xterm-320/pairs/2026-11-17T234605Z-bd2e/run.lisp.card.txt) |
| u00ffe2 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234630Z-3237](../xterm-320/pairs/2026-11-17T234630Z-3237/run.lisp.card.txt) |
| u00ffe3 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234655Z-bd31](../xterm-320/pairs/2026-11-17T234655Z-bd31/run.lisp.card.txt) |
| u00ffe6 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234723Z-07fd](../xterm-320/pairs/2026-11-17T234723Z-07fd/run.lisp.card.txt) |
| u018d80 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234751Z-44c5](../xterm-320/pairs/2026-11-17T234751Z-44c5/run.lisp.card.txt) |
| u01aff0 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234820Z-5453](../xterm-320/pairs/2026-11-17T234820Z-5453/run.lisp.card.txt) |
| u01aff5 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234947Z-b3b6](../xterm-320/pairs/2026-11-17T234947Z-b3b6/run.lisp.card.txt) |
| u01d300 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235014Z-dc18](../xterm-320/pairs/2026-11-17T235014Z-dc18/run.lisp.card.txt) |
| u01f248 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235041Z-4fcd](../xterm-320/pairs/2026-11-17T235041Z-4fcd/run.lisp.card.txt) |
| u01f3c4 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235139Z-4720](../xterm-320/pairs/2026-11-17T235139Z-4720/run.lisp.card.txt) |
| u01f3c7 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235305Z-c836](../xterm-320/pairs/2026-11-17T235305Z-c836/run.lisp.card.txt) |
| u01f48f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235500Z-3208](../xterm-320/pairs/2026-11-17T235500Z-3208/run.lisp.card.txt) |
| u01f54b | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235556Z-5bb1](../xterm-320/pairs/2026-11-17T235556Z-5bb1/run.lisp.card.txt) |
| u01f595 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235622Z-7b42](../xterm-320/pairs/2026-11-17T235622Z-7b42/run.lisp.card.txt) |
| u01f645 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235648Z-eb4d](../xterm-320/pairs/2026-11-17T235648Z-eb4d/run.lisp.card.txt) |
| u01f6a3 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235714Z-680c](../xterm-320/pairs/2026-11-17T235714Z-680c/run.lisp.card.txt) |
| u01f6b4 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235740Z-673c](../xterm-320/pairs/2026-11-17T235740Z-673c/run.lisp.card.txt) |
| u01f6d8 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235805Z-1c16](../xterm-320/pairs/2026-11-17T235805Z-1c16/run.lisp.card.txt) |
| u01f6d9 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T235831Z-4c68](../xterm-320/pairs/2026-11-17T235831Z-4c68/run.lisp.card.txt) |
| u01f919 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235857Z-54b1](../xterm-320/pairs/2026-11-17T235857Z-54b1/run.lisp.card.txt) |
| u01f939 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235922Z-7c95](../xterm-320/pairs/2026-11-17T235922Z-7c95/run.lisp.card.txt) |
| u01f945 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235947Z-5c4f](../xterm-320/pairs/2026-11-17T235947Z-5c4f/run.lisp.card.txt) |
| u01f9b9 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T000011Z-f35c](../xterm-320/pairs/2026-11-18T000011Z-f35c/run.lisp.card.txt) |
| u01fa8b | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T000036Z-b07f](../xterm-320/pairs/2026-11-18T000036Z-b07f/run.lisp.card.txt) |
| u01fa8c | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T000100Z-6797](../xterm-320/pairs/2026-11-18T000100Z-6797/run.lisp.card.txt) |
| u01fa8d | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T000125Z-fd68](../xterm-320/pairs/2026-11-18T000125Z-fd68/run.lisp.card.txt) |
| u01facc | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T000149Z-7925](../xterm-320/pairs/2026-11-18T000149Z-7925/run.lisp.card.txt) |
| u01fadd | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T000214Z-3a16](../xterm-320/pairs/2026-11-18T000214Z-3a16/run.lisp.card.txt) |
| u01fae8 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T000239Z-56ce](../xterm-320/pairs/2026-11-18T000239Z-56ce/run.lisp.card.txt) |
| u01faeb | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T000304Z-e88d](../xterm-320/pairs/2026-11-18T000304Z-e88d/run.lisp.card.txt) |
| u01faf9 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T000329Z-af34](../xterm-320/pairs/2026-11-18T000329Z-af34/run.lisp.card.txt) |
| u01fafa | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T000354Z-6b09](../xterm-320/pairs/2026-11-18T000354Z-6b09/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-320/pairs/2026-11-18T000418Z-a77c/run.lisp.evidence/2026-11-18T000418Z-a77c/1/1/captures/wcwidth-spec-width-wide--demo.png"><img src="../xterm-320/pairs/2026-11-18T000418Z-a77c/run.lisp.evidence/2026-11-18T000418Z-a77c/1/1/captures/wcwidth-spec-width-wide--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T000418Z-a77c](../xterm-320/pairs/2026-11-18T000418Z-a77c/run.lisp.card.txt) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · u01f469-00200d-01f4bb | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-18T000444Z-bf37](../xterm-320/pairs/2026-11-18T000444Z-bf37/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../xterm-320/pairs/2026-11-18T000513Z-92ba/run.lisp.evidence/2026-11-18T000513Z-92ba/1/1/captures/wcwidth-spec-width-zwj--demo.png"><img src="../xterm-320/pairs/2026-11-18T000513Z-92ba/run.lisp.evidence/2026-11-18T000513Z-92ba/1/1/captures/wcwidth-spec-width-zwj--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T000513Z-92ba](../xterm-320/pairs/2026-11-18T000513Z-92ba/run.lisp.card.txt) |
