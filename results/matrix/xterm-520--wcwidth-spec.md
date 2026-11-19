# xterm-520--wcwidth-spec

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
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · u0000ad | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T030919Z-3a88](../xterm-520/pairs/2026-11-18T030919Z-3a88/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-520/pairs/2026-11-18T030943Z-1604/run.lisp.evidence/2026-11-18T030943Z-1604/1/1/captures/wcwidth-spec-width-exceptions--demo.png"><img src="../xterm-520/pairs/2026-11-18T030943Z-1604/run.lisp.evidence/2026-11-18T030943Z-1604/1/1/captures/wcwidth-spec-width-exceptions--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T030943Z-1604](../xterm-520/pairs/2026-11-18T030943Z-1604/run.lisp.card.txt) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · u001100-001161-0011a8 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T031008Z-faad](../xterm-520/pairs/2026-11-18T031008Z-faad/run.lisp.card.txt) |
| u00115f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T031031Z-4c5c](../xterm-520/pairs/2026-11-18T031031Z-4c5c/run.lisp.card.txt) |
| u001160 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T031055Z-18a4](../xterm-520/pairs/2026-11-18T031055Z-18a4/run.lisp.card.txt) |
| u0011ff | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T031119Z-718a](../xterm-520/pairs/2026-11-18T031119Z-718a/run.lisp.card.txt) |
| u00d7b0 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T031142Z-e5d1](../xterm-520/pairs/2026-11-18T031142Z-e5d1/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-520/pairs/2026-11-18T031206Z-e7f5/run.lisp.evidence/2026-11-18T031206Z-e7f5/1/1/captures/wcwidth-spec-width-hangul--demo.png"><img src="../xterm-520/pairs/2026-11-18T031206Z-e7f5/run.lisp.evidence/2026-11-18T031206Z-e7f5/1/1/captures/wcwidth-spec-width-hangul--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T031206Z-e7f5](../xterm-520/pairs/2026-11-18T031206Z-e7f5/run.lisp.card.txt) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · u000915-00093c-00093e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T031231Z-0a27](../xterm-520/pairs/2026-11-18T031231Z-0a27/run.lisp.card.txt) |
| u000915-00093c-00094d-00200d-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T031254Z-aa2d](../xterm-520/pairs/2026-11-18T031254Z-aa2d/run.lisp.card.txt) |
| u000915-00093e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T031318Z-7e28](../xterm-520/pairs/2026-11-18T031318Z-7e28/run.lisp.card.txt) |
| u000915-00094d-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T031342Z-e37c](../xterm-520/pairs/2026-11-18T031342Z-e37c/run.lisp.card.txt) |
| u000915-00094d-00200c-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T031406Z-446f](../xterm-520/pairs/2026-11-18T031406Z-446f/run.lisp.card.txt) |
| u000b95-000bcd-000b95 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T031429Z-7011](../xterm-520/pairs/2026-11-18T031429Z-7011/run.lisp.card.txt) |
| u000c95-000ccd-000c95 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T031453Z-bbdb](../xterm-520/pairs/2026-11-18T031453Z-bbdb/run.lisp.card.txt) |
| u000d9a-000dca-000d9a | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T031516Z-8d60](../xterm-520/pairs/2026-11-18T031516Z-8d60/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-520/pairs/2026-11-18T031540Z-cc1d/run.lisp.evidence/2026-11-18T031540Z-cc1d/1/1/captures/wcwidth-spec-width-indic--demo.png"><img src="../xterm-520/pairs/2026-11-18T031540Z-cc1d/run.lisp.evidence/2026-11-18T031540Z-cc1d/1/1/captures/wcwidth-spec-width-indic--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T031540Z-cc1d](../xterm-520/pairs/2026-11-18T031540Z-cc1d/run.lisp.card.txt) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · latin-combining-acute | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T031606Z-4be3](../xterm-520/pairs/2026-11-18T031606Z-4be3/run.lisp.card.txt) |
| u000061-000301-000308 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T031630Z-5ca1](../xterm-520/pairs/2026-11-18T031630Z-5ca1/run.lisp.card.txt) |
| u000301 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T031653Z-66ae](../xterm-520/pairs/2026-11-18T031653Z-66ae/run.lisp.card.txt) |
| u000488 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T031717Z-e1ae](../xterm-520/pairs/2026-11-18T031717Z-e1ae/run.lisp.card.txt) |
| u000489 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T031740Z-dd19](../xterm-520/pairs/2026-11-18T031740Z-dd19/run.lisp.card.txt) |
| u000670 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T031804Z-e4fd](../xterm-520/pairs/2026-11-18T031804Z-e4fd/run.lisp.card.txt) |
| u0009cd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T031827Z-9cd4](../xterm-520/pairs/2026-11-18T031827Z-9cd4/run.lisp.card.txt) |
| u000acd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T031851Z-ecb8](../xterm-520/pairs/2026-11-18T031851Z-ecb8/run.lisp.card.txt) |
| u000b63 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T031914Z-9621](../xterm-520/pairs/2026-11-18T031914Z-9621/run.lisp.card.txt) |
| u000bcd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T031937Z-83d0](../xterm-520/pairs/2026-11-18T031937Z-83d0/run.lisp.card.txt) |
| u000c4d | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032001Z-699f](../xterm-520/pairs/2026-11-18T032001Z-699f/run.lisp.card.txt) |
| u000d41 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032025Z-7363](../xterm-520/pairs/2026-11-18T032025Z-7363/run.lisp.card.txt) |
| u000d4d | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032048Z-56a7](../xterm-520/pairs/2026-11-18T032048Z-56a7/run.lisp.card.txt) |
| u001074 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032112Z-f75c](../xterm-520/pairs/2026-11-18T032112Z-f75c/run.lisp.card.txt) |
| u001086 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032135Z-48b9](../xterm-520/pairs/2026-11-18T032135Z-48b9/run.lisp.card.txt) |
| u001752 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032158Z-5cd4](../xterm-520/pairs/2026-11-18T032158Z-5cd4/run.lisp.card.txt) |
| u001abe | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032223Z-70a2](../xterm-520/pairs/2026-11-18T032223Z-70a2/run.lisp.card.txt) |
| u001ade | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T032247Z-33bf](../xterm-520/pairs/2026-11-18T032247Z-33bf/run.lisp.card.txt) |
| u001aec | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T032313Z-4940](../xterm-520/pairs/2026-11-18T032313Z-4940/run.lisp.card.txt) |
| u001b73 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032339Z-69da](../xterm-520/pairs/2026-11-18T032339Z-69da/run.lisp.card.txt) |
| u001dff | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032504Z-2acb](../xterm-520/pairs/2026-11-18T032504Z-2acb/run.lisp.card.txt) |
| u0020dd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032528Z-757c](../xterm-520/pairs/2026-11-18T032528Z-757c/run.lisp.card.txt) |
| u0020e0 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032653Z-2615](../xterm-520/pairs/2026-11-18T032653Z-2615/run.lisp.card.txt) |
| u0020e2 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032716Z-6d49](../xterm-520/pairs/2026-11-18T032716Z-6d49/run.lisp.card.txt) |
| u0020e4 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032743Z-efdb](../xterm-520/pairs/2026-11-18T032743Z-efdb/run.lisp.card.txt) |
| u00a670 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032838Z-52f5](../xterm-520/pairs/2026-11-18T032838Z-52f5/run.lisp.card.txt) |
| u00a672 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032903Z-93be](../xterm-520/pairs/2026-11-18T032903Z-93be/run.lisp.card.txt) |
| u00a8c4 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032928Z-455b](../xterm-520/pairs/2026-11-18T032928Z-455b/run.lisp.card.txt) |
| u010a06 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032953Z-e917](../xterm-520/pairs/2026-11-18T032953Z-e917/run.lisp.card.txt) |
| u011046 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T033018Z-d7b5](../xterm-520/pairs/2026-11-18T033018Z-d7b5/run.lisp.card.txt) |
| u0110b9 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T033044Z-152b](../xterm-520/pairs/2026-11-18T033044Z-152b/run.lisp.card.txt) |
| u011301 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T033110Z-2154](../xterm-520/pairs/2026-11-18T033110Z-2154/run.lisp.card.txt) |
| u011442 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T033135Z-813a](../xterm-520/pairs/2026-11-18T033135Z-813a/run.lisp.card.txt) |
| u0114c2 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T033200Z-0083](../xterm-520/pairs/2026-11-18T033200Z-0083/run.lisp.card.txt) |
| u011839 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T033324Z-266c](../xterm-520/pairs/2026-11-18T033324Z-266c/run.lisp.card.txt) |
| u011cb2 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T033348Z-2c29](../xterm-520/pairs/2026-11-18T033348Z-2c29/run.lisp.card.txt) |
| u011df0 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T033412Z-1fce](../xterm-520/pairs/2026-11-18T033412Z-1fce/run.lisp.card.txt) |
| u01da3b | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T033436Z-a5c9](../xterm-520/pairs/2026-11-18T033436Z-a5c9/run.lisp.card.txt) |
| u01e08f | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T033501Z-6b76](../xterm-520/pairs/2026-11-18T033501Z-6b76/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-520/pairs/2026-11-18T033526Z-820a/run.lisp.evidence/2026-11-18T033526Z-820a/1/1/captures/wcwidth-spec-width-marks--demo.png"><img src="../xterm-520/pairs/2026-11-18T033526Z-820a/run.lisp.evidence/2026-11-18T033526Z-820a/1/1/captures/wcwidth-spec-width-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T033526Z-820a](../xterm-520/pairs/2026-11-18T033526Z-820a/run.lisp.card.txt) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · u000041-01f3fb | pass ×2 | Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-18T033553Z-f3b7](../xterm-520/pairs/2026-11-18T033553Z-f3b7/run.lisp.card.txt) |
| u01f3fb | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T033618Z-de7c](../xterm-520/pairs/2026-11-18T033618Z-de7c/run.lisp.card.txt) |
| u01f3ff | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T033643Z-b2c8](../xterm-520/pairs/2026-11-18T033643Z-b2c8/run.lisp.card.txt) |
| u01f44d-01f3fb | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-18T033709Z-b21e](../xterm-520/pairs/2026-11-18T033709Z-b21e/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../xterm-520/pairs/2026-11-18T033733Z-2502/run.lisp.evidence/2026-11-18T033733Z-2502/1/1/captures/wcwidth-spec-width-modifiers--demo.png"><img src="../xterm-520/pairs/2026-11-18T033733Z-2502/run.lisp.evidence/2026-11-18T033733Z-2502/1/1/captures/wcwidth-spec-width-modifiers--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T033733Z-2502](../xterm-520/pairs/2026-11-18T033733Z-2502/run.lisp.card.txt) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · u000020 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T033800Z-5de6](../xterm-520/pairs/2026-11-18T033800Z-5de6/run.lisp.card.txt) |
| u000021 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T033825Z-1a5e](../xterm-520/pairs/2026-11-18T033825Z-1a5e/run.lisp.card.txt) |
| u000022 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T033849Z-b7ff](../xterm-520/pairs/2026-11-18T033849Z-b7ff/run.lisp.card.txt) |
| u000023 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T033912Z-a4b2](../xterm-520/pairs/2026-11-18T033912Z-a4b2/run.lisp.card.txt) |
| u000024 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T033935Z-557f](../xterm-520/pairs/2026-11-18T033935Z-557f/run.lisp.card.txt) |
| u000025 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T033959Z-fee7](../xterm-520/pairs/2026-11-18T033959Z-fee7/run.lisp.card.txt) |
| u000026 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034023Z-c37b](../xterm-520/pairs/2026-11-18T034023Z-c37b/run.lisp.card.txt) |
| u000027 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034047Z-a29c](../xterm-520/pairs/2026-11-18T034047Z-a29c/run.lisp.card.txt) |
| u000028 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034111Z-bfc5](../xterm-520/pairs/2026-11-18T034111Z-bfc5/run.lisp.card.txt) |
| u000029 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034135Z-1108](../xterm-520/pairs/2026-11-18T034135Z-1108/run.lisp.card.txt) |
| u00002a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034158Z-64ca](../xterm-520/pairs/2026-11-18T034158Z-64ca/run.lisp.card.txt) |
| u00002b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034221Z-0272](../xterm-520/pairs/2026-11-18T034221Z-0272/run.lisp.card.txt) |
| u00002c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034245Z-29ae](../xterm-520/pairs/2026-11-18T034245Z-29ae/run.lisp.card.txt) |
| u00002d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034309Z-9d0b](../xterm-520/pairs/2026-11-18T034309Z-9d0b/run.lisp.card.txt) |
| u00002e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034333Z-85d5](../xterm-520/pairs/2026-11-18T034333Z-85d5/run.lisp.card.txt) |
| u00002f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034359Z-be5f](../xterm-520/pairs/2026-11-18T034359Z-be5f/run.lisp.card.txt) |
| u000030 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034424Z-6adc](../xterm-520/pairs/2026-11-18T034424Z-6adc/run.lisp.card.txt) |
| u000031 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034451Z-d97c](../xterm-520/pairs/2026-11-18T034451Z-d97c/run.lisp.card.txt) |
| u000032 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034616Z-ce89](../xterm-520/pairs/2026-11-18T034616Z-ce89/run.lisp.card.txt) |
| u000033 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034641Z-7016](../xterm-520/pairs/2026-11-18T034641Z-7016/run.lisp.card.txt) |
| u000034 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034805Z-17d3](../xterm-520/pairs/2026-11-18T034805Z-17d3/run.lisp.card.txt) |
| u000035 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034829Z-99b6](../xterm-520/pairs/2026-11-18T034829Z-99b6/run.lisp.card.txt) |
| u000036 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034854Z-67ac](../xterm-520/pairs/2026-11-18T034854Z-67ac/run.lisp.card.txt) |
| u000037 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034918Z-4eaf](../xterm-520/pairs/2026-11-18T034918Z-4eaf/run.lisp.card.txt) |
| u000038 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034942Z-a27a](../xterm-520/pairs/2026-11-18T034942Z-a27a/run.lisp.card.txt) |
| u000039 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035006Z-4e48](../xterm-520/pairs/2026-11-18T035006Z-4e48/run.lisp.card.txt) |
| u00003a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035030Z-972f](../xterm-520/pairs/2026-11-18T035030Z-972f/run.lisp.card.txt) |
| u00003b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035054Z-1cb4](../xterm-520/pairs/2026-11-18T035054Z-1cb4/run.lisp.card.txt) |
| u00003c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035119Z-ff84](../xterm-520/pairs/2026-11-18T035119Z-ff84/run.lisp.card.txt) |
| u00003d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035143Z-532f](../xterm-520/pairs/2026-11-18T035143Z-532f/run.lisp.card.txt) |
| u00003e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035207Z-47aa](../xterm-520/pairs/2026-11-18T035207Z-47aa/run.lisp.card.txt) |
| u00003f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035231Z-4741](../xterm-520/pairs/2026-11-18T035231Z-4741/run.lisp.card.txt) |
| u000040 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035255Z-e7e5](../xterm-520/pairs/2026-11-18T035255Z-e7e5/run.lisp.card.txt) |
| u000041 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035319Z-edce](../xterm-520/pairs/2026-11-18T035319Z-edce/run.lisp.card.txt) |
| u000042 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035343Z-209a](../xterm-520/pairs/2026-11-18T035343Z-209a/run.lisp.card.txt) |
| u000043 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035407Z-f598](../xterm-520/pairs/2026-11-18T035407Z-f598/run.lisp.card.txt) |
| u000044 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035431Z-3d21](../xterm-520/pairs/2026-11-18T035431Z-3d21/run.lisp.card.txt) |
| u000045 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035455Z-c72c](../xterm-520/pairs/2026-11-18T035455Z-c72c/run.lisp.card.txt) |
| u000046 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035519Z-74db](../xterm-520/pairs/2026-11-18T035519Z-74db/run.lisp.card.txt) |
| u000047 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035542Z-21f8](../xterm-520/pairs/2026-11-18T035542Z-21f8/run.lisp.card.txt) |
| u000048 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035606Z-3967](../xterm-520/pairs/2026-11-18T035606Z-3967/run.lisp.card.txt) |
| u000049 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035631Z-a0d7](../xterm-520/pairs/2026-11-18T035631Z-a0d7/run.lisp.card.txt) |
| u00004a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035657Z-da83](../xterm-520/pairs/2026-11-18T035657Z-da83/run.lisp.card.txt) |
| u00004b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035722Z-2e3a](../xterm-520/pairs/2026-11-18T035722Z-2e3a/run.lisp.card.txt) |
| u00004c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035748Z-aaf2](../xterm-520/pairs/2026-11-18T035748Z-aaf2/run.lisp.card.txt) |
| u00004d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035912Z-1461](../xterm-520/pairs/2026-11-18T035912Z-1461/run.lisp.card.txt) |
| u00004e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035937Z-5e68](../xterm-520/pairs/2026-11-18T035937Z-5e68/run.lisp.card.txt) |
| u00004f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040002Z-3ebd](../xterm-520/pairs/2026-11-18T040002Z-3ebd/run.lisp.card.txt) |
| u000050 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040028Z-2d19](../xterm-520/pairs/2026-11-18T040028Z-2d19/run.lisp.card.txt) |
| u000051 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040153Z-cfd5](../xterm-520/pairs/2026-11-18T040153Z-cfd5/run.lisp.card.txt) |
| u000052 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040217Z-c737](../xterm-520/pairs/2026-11-18T040217Z-c737/run.lisp.card.txt) |
| u000053 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040241Z-9251](../xterm-520/pairs/2026-11-18T040241Z-9251/run.lisp.card.txt) |
| u000054 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040305Z-6c18](../xterm-520/pairs/2026-11-18T040305Z-6c18/run.lisp.card.txt) |
| u000055 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040329Z-8557](../xterm-520/pairs/2026-11-18T040329Z-8557/run.lisp.card.txt) |
| u000056 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040354Z-0472](../xterm-520/pairs/2026-11-18T040354Z-0472/run.lisp.card.txt) |
| u000057 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040420Z-064f](../xterm-520/pairs/2026-11-18T040420Z-064f/run.lisp.card.txt) |
| u000058 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040516Z-0abb](../xterm-520/pairs/2026-11-18T040516Z-0abb/run.lisp.card.txt) |
| u000059 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040613Z-ccb7](../xterm-520/pairs/2026-11-18T040613Z-ccb7/run.lisp.card.txt) |
| u00005a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040639Z-8c95](../xterm-520/pairs/2026-11-18T040639Z-8c95/run.lisp.card.txt) |
| u00005b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040703Z-723b](../xterm-520/pairs/2026-11-18T040703Z-723b/run.lisp.card.txt) |
| u00005c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040729Z-e2d1](../xterm-520/pairs/2026-11-18T040729Z-e2d1/run.lisp.card.txt) |
| u00005d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040824Z-7dea](../xterm-520/pairs/2026-11-18T040824Z-7dea/run.lisp.card.txt) |
| u00005e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040849Z-c779](../xterm-520/pairs/2026-11-18T040849Z-c779/run.lisp.card.txt) |
| u00005f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040914Z-54b8](../xterm-520/pairs/2026-11-18T040914Z-54b8/run.lisp.card.txt) |
| u000060 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040939Z-c687](../xterm-520/pairs/2026-11-18T040939Z-c687/run.lisp.card.txt) |
| u000061 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041004Z-ec62](../xterm-520/pairs/2026-11-18T041004Z-ec62/run.lisp.card.txt) |
| u000062 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041030Z-cbd9](../xterm-520/pairs/2026-11-18T041030Z-cbd9/run.lisp.card.txt) |
| u000063 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041124Z-dbda](../xterm-520/pairs/2026-11-18T041124Z-dbda/run.lisp.card.txt) |
| u000064 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041151Z-63fb](../xterm-520/pairs/2026-11-18T041151Z-63fb/run.lisp.card.txt) |
| u000065 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041247Z-899c](../xterm-520/pairs/2026-11-18T041247Z-899c/run.lisp.card.txt) |
| u000066 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041312Z-ee56](../xterm-520/pairs/2026-11-18T041312Z-ee56/run.lisp.card.txt) |
| u000067 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041407Z-099f](../xterm-520/pairs/2026-11-18T041407Z-099f/run.lisp.card.txt) |
| u000068 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041431Z-5d7e](../xterm-520/pairs/2026-11-18T041431Z-5d7e/run.lisp.card.txt) |
| u000069 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041455Z-f629](../xterm-520/pairs/2026-11-18T041455Z-f629/run.lisp.card.txt) |
| u00006a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041520Z-e555](../xterm-520/pairs/2026-11-18T041520Z-e555/run.lisp.card.txt) |
| u00006b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041544Z-d21a](../xterm-520/pairs/2026-11-18T041544Z-d21a/run.lisp.card.txt) |
| u00006c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041608Z-4eea](../xterm-520/pairs/2026-11-18T041608Z-4eea/run.lisp.card.txt) |
| u00006d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041633Z-0cc2](../xterm-520/pairs/2026-11-18T041633Z-0cc2/run.lisp.card.txt) |
| u00006e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041657Z-2aaa](../xterm-520/pairs/2026-11-18T041657Z-2aaa/run.lisp.card.txt) |
| u00006f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041723Z-5ebf](../xterm-520/pairs/2026-11-18T041723Z-5ebf/run.lisp.card.txt) |
| u000070 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041818Z-4362](../xterm-520/pairs/2026-11-18T041818Z-4362/run.lisp.card.txt) |
| u000071 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041942Z-f112](../xterm-520/pairs/2026-11-18T041942Z-f112/run.lisp.card.txt) |
| u000072 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042006Z-69d5](../xterm-520/pairs/2026-11-18T042006Z-69d5/run.lisp.card.txt) |
| u000073 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042031Z-cbd4](../xterm-520/pairs/2026-11-18T042031Z-cbd4/run.lisp.card.txt) |
| u000074 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042057Z-f1c0](../xterm-520/pairs/2026-11-18T042057Z-f1c0/run.lisp.card.txt) |
| u000075 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042122Z-c16e](../xterm-520/pairs/2026-11-18T042122Z-c16e/run.lisp.card.txt) |
| u000076 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042148Z-499d](../xterm-520/pairs/2026-11-18T042148Z-499d/run.lisp.card.txt) |
| u000077 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042313Z-b9e0](../xterm-520/pairs/2026-11-18T042313Z-b9e0/run.lisp.card.txt) |
| u000078 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042337Z-2eaf](../xterm-520/pairs/2026-11-18T042337Z-2eaf/run.lisp.card.txt) |
| u000079 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042402Z-b3fc](../xterm-520/pairs/2026-11-18T042402Z-b3fc/run.lisp.card.txt) |
| u00007a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042426Z-7ec0](../xterm-520/pairs/2026-11-18T042426Z-7ec0/run.lisp.card.txt) |
| u00007b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042450Z-fa68](../xterm-520/pairs/2026-11-18T042450Z-fa68/run.lisp.card.txt) |
| u00007c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042515Z-88a7](../xterm-520/pairs/2026-11-18T042515Z-88a7/run.lisp.card.txt) |
| u00007d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042541Z-b499](../xterm-520/pairs/2026-11-18T042541Z-b499/run.lisp.card.txt) |
| u00007e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042607Z-6d96](../xterm-520/pairs/2026-11-18T042607Z-6d96/run.lisp.card.txt) |
| u0000a0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042704Z-8cb7](../xterm-520/pairs/2026-11-18T042704Z-8cb7/run.lisp.card.txt) |
| u0000aa | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042731Z-ecbb](../xterm-520/pairs/2026-11-18T042731Z-ecbb/run.lisp.card.txt) |
| u0000b0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042759Z-a480](../xterm-520/pairs/2026-11-18T042759Z-a480/run.lisp.card.txt) |
| u0000b8 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042826Z-d829](../xterm-520/pairs/2026-11-18T042826Z-d829/run.lisp.card.txt) |
| u000142 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042856Z-96b6](../xterm-520/pairs/2026-11-18T042856Z-96b6/run.lisp.card.txt) |
| u0001cd | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042926Z-d119](../xterm-520/pairs/2026-11-18T042926Z-d119/run.lisp.card.txt) |
| u0003b1 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043051Z-cf0a](../xterm-520/pairs/2026-11-18T043051Z-cf0a/run.lisp.card.txt) |
| u00058c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043121Z-5948](../xterm-520/pairs/2026-11-18T043121Z-5948/run.lisp.card.txt) |
| u0009dd | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043150Z-f33f](../xterm-520/pairs/2026-11-18T043150Z-f33f/run.lisp.card.txt) |
| u000a2a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043219Z-ac8a](../xterm-520/pairs/2026-11-18T043219Z-ac8a/run.lisp.card.txt) |
| u000a33 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043346Z-ef2a](../xterm-520/pairs/2026-11-18T043346Z-ef2a/run.lisp.card.txt) |
| u000a36 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043412Z-6148](../xterm-520/pairs/2026-11-18T043412Z-6148/run.lisp.card.txt) |
| u000db3 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043440Z-dfc3](../xterm-520/pairs/2026-11-18T043440Z-dfc3/run.lisp.card.txt) |
| u000e45 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043511Z-99cb](../xterm-520/pairs/2026-11-18T043511Z-99cb/run.lisp.card.txt) |
| u00108e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043544Z-7d02](../xterm-520/pairs/2026-11-18T043544Z-7d02/run.lisp.card.txt) |
| u001a4c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043712Z-8ec8](../xterm-520/pairs/2026-11-18T043712Z-8ec8/run.lisp.card.txt) |
| u001b33 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043737Z-5f9b](../xterm-520/pairs/2026-11-18T043737Z-5f9b/run.lisp.card.txt) |
| u00201d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043804Z-4baa](../xterm-520/pairs/2026-11-18T043804Z-4baa/run.lisp.card.txt) |
| u002033 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043830Z-8bba](../xterm-520/pairs/2026-11-18T043830Z-8bba/run.lisp.card.txt) |
| u0020c4 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043856Z-dd4c](../xterm-520/pairs/2026-11-18T043856Z-dd4c/run.lisp.card.txt) |
| u002135 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043923Z-17d5](../xterm-520/pairs/2026-11-18T043923Z-17d5/run.lisp.card.txt) |
| u002206 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043949Z-23de](../xterm-520/pairs/2026-11-18T043949Z-23de/run.lisp.card.txt) |
| u00249c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044015Z-d798](../xterm-520/pairs/2026-11-18T044015Z-d798/run.lisp.card.txt) |
| u002596 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044040Z-484b](../xterm-520/pairs/2026-11-18T044040Z-484b/run.lisp.card.txt) |
| u0025c1 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044106Z-b494](../xterm-520/pairs/2026-11-18T044106Z-b494/run.lisp.card.txt) |
| u0025cb | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044131Z-53a1](../xterm-520/pairs/2026-11-18T044131Z-53a1/run.lisp.card.txt) |
| u002642 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044157Z-6bae](../xterm-520/pairs/2026-11-18T044157Z-6bae/run.lisp.card.txt) |
| u00270d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044222Z-7475](../xterm-520/pairs/2026-11-18T044222Z-7475/run.lisp.card.txt) |
| u0027e8 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044247Z-8830](../xterm-520/pairs/2026-11-18T044247Z-8830/run.lisp.card.txt) |
| u0027ed | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044313Z-c7da](../xterm-520/pairs/2026-11-18T044313Z-c7da/run.lisp.card.txt) |
| u002986 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044339Z-d094](../xterm-520/pairs/2026-11-18T044339Z-d094/run.lisp.card.txt) |
| u00a7dd | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044404Z-31ee](../xterm-520/pairs/2026-11-18T044404Z-31ee/run.lisp.card.txt) |
| u00ab6c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044429Z-a54a](../xterm-520/pairs/2026-11-18T044429Z-a54a/run.lisp.card.txt) |
| u00abd0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044455Z-2b12](../xterm-520/pairs/2026-11-18T044455Z-2b12/run.lisp.card.txt) |
| u00ff64 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044522Z-9731](../xterm-520/pairs/2026-11-18T044522Z-9731/run.lisp.card.txt) |
| u00ff66 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044548Z-c881](../xterm-520/pairs/2026-11-18T044548Z-c881/run.lisp.card.txt) |
| u00ff6f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044617Z-ad9e](../xterm-520/pairs/2026-11-18T044617Z-ad9e/run.lisp.card.txt) |
| u00ff71 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044744Z-9c2c](../xterm-520/pairs/2026-11-18T044744Z-9c2c/run.lisp.card.txt) |
| u00ff9f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044811Z-800c](../xterm-520/pairs/2026-11-18T044811Z-800c/run.lisp.card.txt) |
| u00ffd2 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044837Z-9de6](../xterm-520/pairs/2026-11-18T044837Z-9de6/run.lisp.card.txt) |
| u00ffd7 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044903Z-f0ad](../xterm-520/pairs/2026-11-18T044903Z-f0ad/run.lisp.card.txt) |
| u00ffda | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044931Z-ba0e](../xterm-520/pairs/2026-11-18T044931Z-ba0e/run.lisp.card.txt) |
| u00ffe8 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044957Z-b472](../xterm-520/pairs/2026-11-18T044957Z-b472/run.lisp.card.txt) |
| u00ffed | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045026Z-7816](../xterm-520/pairs/2026-11-18T045026Z-7816/run.lisp.card.txt) |
| u00ffee | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045052Z-df40](../xterm-520/pairs/2026-11-18T045052Z-df40/run.lisp.card.txt) |
| u010ec9 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045118Z-490b](../xterm-520/pairs/2026-11-18T045118Z-490b/run.lisp.card.txt) |
| u011172 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045144Z-a146](../xterm-520/pairs/2026-11-18T045144Z-a146/run.lisp.card.txt) |
| u011a83 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045210Z-4ccf](../xterm-520/pairs/2026-11-18T045210Z-4ccf/run.lisp.card.txt) |
| u01247f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045236Z-ab98](../xterm-520/pairs/2026-11-18T045236Z-ab98/run.lisp.card.txt) |
| u012550 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045302Z-8650](../xterm-520/pairs/2026-11-18T045302Z-8650/run.lisp.card.txt) |
| u016100 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045330Z-3234](../xterm-520/pairs/2026-11-18T045330Z-3234/run.lisp.card.txt) |
| u016800 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045358Z-c7a8](../xterm-520/pairs/2026-11-18T045358Z-c7a8/run.lisp.card.txt) |
| u01cec0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045426Z-830e](../xterm-520/pairs/2026-11-18T045426Z-830e/run.lisp.card.txt) |
| u01d74e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045522Z-268a](../xterm-520/pairs/2026-11-18T045522Z-268a/run.lisp.card.txt) |
| u01e12c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045549Z-f37e](../xterm-520/pairs/2026-11-18T045549Z-f37e/run.lisp.card.txt) |
| u01f093 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045615Z-7a05](../xterm-520/pairs/2026-11-18T045615Z-7a05/run.lisp.card.txt) |
| u01f18d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045641Z-8a9d](../xterm-520/pairs/2026-11-18T045641Z-8a9d/run.lisp.card.txt) |
| u01f3cb | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045707Z-095d](../xterm-520/pairs/2026-11-18T045707Z-095d/run.lisp.card.txt) |
| u01f67f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045733Z-22c5](../xterm-520/pairs/2026-11-18T045733Z-22c5/run.lisp.card.txt) |
| u01f7f1 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045759Z-fa24](../xterm-520/pairs/2026-11-18T045759Z-fa24/run.lisp.card.txt) |
| u01f7ff | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045825Z-2e7a](../xterm-520/pairs/2026-11-18T045825Z-2e7a/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-520/pairs/2026-11-18T045850Z-445e/run.lisp.evidence/2026-11-18T045850Z-445e/1/1/captures/wcwidth-spec-width-narrow--demo.png"><img src="../xterm-520/pairs/2026-11-18T045850Z-445e/run.lisp.evidence/2026-11-18T045850Z-445e/1/1/captures/wcwidth-spec-width-narrow--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T045850Z-445e](../xterm-520/pairs/2026-11-18T045850Z-445e/run.lisp.card.txt) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · u01f1e6 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045920Z-4b8c](../xterm-520/pairs/2026-11-18T045920Z-4b8c/run.lisp.card.txt) |
| u01f1e6-01f1e7 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T045947Z-3a13](../xterm-520/pairs/2026-11-18T045947Z-3a13/run.lisp.card.txt) |
| u01f1e6-01f1e7-01f1e8 | fail ×2 | expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-18T050012Z-4c09](../xterm-520/pairs/2026-11-18T050012Z-4c09/run.lisp.card.txt) |
| u01f1e6-01f1e7-01f1e8-01f1e9 | pass ×2 | Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-18T050038Z-d18c](../xterm-520/pairs/2026-11-18T050038Z-d18c/run.lisp.card.txt) |
| u01f1ff | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050104Z-fdda](../xterm-520/pairs/2026-11-18T050104Z-fdda/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-520/pairs/2026-11-18T050130Z-ee90/run.lisp.evidence/2026-11-18T050130Z-ee90/1/1/captures/wcwidth-spec-width-regional--demo.png"><img src="../xterm-520/pairs/2026-11-18T050130Z-ee90/run.lisp.evidence/2026-11-18T050130Z-ee90/1/1/captures/wcwidth-spec-width-regional--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T050130Z-ee90](../xterm-520/pairs/2026-11-18T050130Z-ee90/run.lisp.card.txt) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · u00093b | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050157Z-b954](../xterm-520/pairs/2026-11-18T050157Z-b954/run.lisp.card.txt) |
| u000c44 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050223Z-5a81](../xterm-520/pairs/2026-11-18T050223Z-5a81/run.lisp.card.txt) |
| u000d02 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050248Z-4df8](../xterm-520/pairs/2026-11-18T050248Z-4df8/run.lisp.card.txt) |
| u00102c | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050314Z-4c3c](../xterm-520/pairs/2026-11-18T050314Z-4c3c/run.lisp.card.txt) |
| u001ba7 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050339Z-3610](../xterm-520/pairs/2026-11-18T050339Z-3610/run.lisp.card.txt) |
| u00a952 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050406Z-1b82](../xterm-520/pairs/2026-11-18T050406Z-1b82/run.lisp.card.txt) |
| u00aaee | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050431Z-7e06](../xterm-520/pairs/2026-11-18T050431Z-7e06/run.lisp.card.txt) |
| u00abe9 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050458Z-34c9](../xterm-520/pairs/2026-11-18T050458Z-34c9/run.lisp.card.txt) |
| u011002 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050525Z-3b71](../xterm-520/pairs/2026-11-18T050525Z-3b71/run.lisp.card.txt) |
| u011082 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050552Z-b071](../xterm-520/pairs/2026-11-18T050552Z-b071/run.lisp.card.txt) |
| u0110b7 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050619Z-af0a](../xterm-520/pairs/2026-11-18T050619Z-af0a/run.lisp.card.txt) |
| u0116b6 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050644Z-b0d9](../xterm-520/pairs/2026-11-18T050644Z-b0d9/run.lisp.card.txt) |
| u0119d1 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050710Z-114d](../xterm-520/pairs/2026-11-18T050710Z-114d/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-520/pairs/2026-11-18T050736Z-9cca/run.lisp.evidence/2026-11-18T050736Z-9cca/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png"><img src="../xterm-520/pairs/2026-11-18T050736Z-9cca/run.lisp.evidence/2026-11-18T050736Z-9cca/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T050736Z-9cca](../xterm-520/pairs/2026-11-18T050736Z-9cca/run.lisp.card.txt) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · demo | fail · visual-unconfirmed ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-520/pairs/2026-11-16T202006Z-aceb/run.lisp.evidence/2026-11-16T202006Z-aceb/1/1/captures/wcwidth-spec-width-vs15--demo.png"><img src="../xterm-520/pairs/2026-11-16T202006Z-aceb/run.lisp.evidence/2026-11-16T202006Z-aceb/1/1/captures/wcwidth-spec-width-vs15--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T202006Z-aceb](../xterm-520/pairs/2026-11-16T202006Z-aceb/run.lisp.card.txt) |
| u000041-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050805Z-42d8](../xterm-520/pairs/2026-11-18T050805Z-42d8/run.lisp.card.txt) |
| u00231a-00fe0e | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T050833Z-92d4](../xterm-520/pairs/2026-11-18T050833Z-92d4/run.lisp.card.txt) |
| u00263a-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050901Z-e396](../xterm-520/pairs/2026-11-18T050901Z-e396/run.lisp.card.txt) |
| u002764-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T051027Z-8025](../xterm-520/pairs/2026-11-18T051027Z-8025/run.lisp.card.txt) |
| u01f600-00fe0e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051052Z-37f2](../xterm-520/pairs/2026-11-18T051052Z-37f2/run.lisp.card.txt) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · u000041-00fe0f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T051216Z-033b](../xterm-520/pairs/2026-11-18T051216Z-033b/run.lisp.card.txt) |
| u00231a-00fe0f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051242Z-542f](../xterm-520/pairs/2026-11-18T051242Z-542f/run.lisp.card.txt) |
| u00263a-00fe0f | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T051307Z-05f5](../xterm-520/pairs/2026-11-18T051307Z-05f5/run.lisp.card.txt) |
| u002764-00fe0f | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T051332Z-3a84](../xterm-520/pairs/2026-11-18T051332Z-3a84/run.lisp.card.txt) |
| u01f600-00fe0f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051356Z-b902](../xterm-520/pairs/2026-11-18T051356Z-b902/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-520/pairs/2026-11-18T051421Z-19df/run.lisp.evidence/2026-11-18T051421Z-19df/1/1/captures/wcwidth-spec-width-vs16--demo.png"><img src="../xterm-520/pairs/2026-11-18T051421Z-19df/run.lisp.evidence/2026-11-18T051421Z-19df/1/1/captures/wcwidth-spec-width-vs16--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T051421Z-19df](../xterm-520/pairs/2026-11-18T051421Z-19df/run.lisp.card.txt) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · u00274e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051447Z-ffbe](../xterm-520/pairs/2026-11-18T051447Z-ffbe/run.lisp.card.txt) |
| u003015 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051513Z-3774](../xterm-520/pairs/2026-11-18T051513Z-3774/run.lisp.card.txt) |
| u0031ef | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051537Z-7ca5](../xterm-520/pairs/2026-11-18T051537Z-7ca5/run.lisp.card.txt) |
| u00a016 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051602Z-f6cd](../xterm-520/pairs/2026-11-18T051602Z-f6cd/run.lisp.card.txt) |
| u00ff05 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051627Z-dc19](../xterm-520/pairs/2026-11-18T051627Z-dc19/run.lisp.card.txt) |
| u00ff0d | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051652Z-e552](../xterm-520/pairs/2026-11-18T051652Z-e552/run.lisp.card.txt) |
| u00ff1f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051718Z-f13e](../xterm-520/pairs/2026-11-18T051718Z-f13e/run.lisp.card.txt) |
| u00ff21 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051742Z-6c82](../xterm-520/pairs/2026-11-18T051742Z-6c82/run.lisp.card.txt) |
| u00ff3d | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051808Z-55e1](../xterm-520/pairs/2026-11-18T051808Z-55e1/run.lisp.card.txt) |
| u00ff41 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051834Z-fa0d](../xterm-520/pairs/2026-11-18T051834Z-fa0d/run.lisp.card.txt) |
| u00ff5a | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051859Z-e303](../xterm-520/pairs/2026-11-18T051859Z-e303/run.lisp.card.txt) |
| u00ff5c | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051925Z-077f](../xterm-520/pairs/2026-11-18T051925Z-077f/run.lisp.card.txt) |
| u00ff5d | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051950Z-200c](../xterm-520/pairs/2026-11-18T051950Z-200c/run.lisp.card.txt) |
| u00ffe2 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052044Z-cc17](../xterm-520/pairs/2026-11-18T052044Z-cc17/run.lisp.card.txt) |
| u00ffe3 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052109Z-5265](../xterm-520/pairs/2026-11-18T052109Z-5265/run.lisp.card.txt) |
| u00ffe6 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052134Z-072e](../xterm-520/pairs/2026-11-18T052134Z-072e/run.lisp.card.txt) |
| u018d80 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052158Z-fcb9](../xterm-520/pairs/2026-11-18T052158Z-fcb9/run.lisp.card.txt) |
| u01aff0 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052224Z-5d27](../xterm-520/pairs/2026-11-18T052224Z-5d27/run.lisp.card.txt) |
| u01aff5 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052249Z-c36c](../xterm-520/pairs/2026-11-18T052249Z-c36c/run.lisp.card.txt) |
| u01d300 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052314Z-c770](../xterm-520/pairs/2026-11-18T052314Z-c770/run.lisp.card.txt) |
| u01f248 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052339Z-3402](../xterm-520/pairs/2026-11-18T052339Z-3402/run.lisp.card.txt) |
| u01f3c4 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052404Z-7cb8](../xterm-520/pairs/2026-11-18T052404Z-7cb8/run.lisp.card.txt) |
| u01f3c7 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052430Z-a7e6](../xterm-520/pairs/2026-11-18T052430Z-a7e6/run.lisp.card.txt) |
| u01f48f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052556Z-44f7](../xterm-520/pairs/2026-11-18T052556Z-44f7/run.lisp.card.txt) |
| u01f54b | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052720Z-fb79](../xterm-520/pairs/2026-11-18T052720Z-fb79/run.lisp.card.txt) |
| u01f595 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052746Z-e06a](../xterm-520/pairs/2026-11-18T052746Z-e06a/run.lisp.card.txt) |
| u01f645 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052813Z-7692](../xterm-520/pairs/2026-11-18T052813Z-7692/run.lisp.card.txt) |
| u01f6a3 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052839Z-ec70](../xterm-520/pairs/2026-11-18T052839Z-ec70/run.lisp.card.txt) |
| u01f6b4 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052905Z-6377](../xterm-520/pairs/2026-11-18T052905Z-6377/run.lisp.card.txt) |
| u01f6d8 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052932Z-0a90](../xterm-520/pairs/2026-11-18T052932Z-0a90/run.lisp.card.txt) |
| u01f6d9 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T052958Z-c3e2](../xterm-520/pairs/2026-11-18T052958Z-c3e2/run.lisp.card.txt) |
| u01f919 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T053025Z-c96a](../xterm-520/pairs/2026-11-18T053025Z-c96a/run.lisp.card.txt) |
| u01f939 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T053052Z-a45d](../xterm-520/pairs/2026-11-18T053052Z-a45d/run.lisp.card.txt) |
| u01f945 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T053118Z-0689](../xterm-520/pairs/2026-11-18T053118Z-0689/run.lisp.card.txt) |
| u01f9b9 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T053144Z-0e46](../xterm-520/pairs/2026-11-18T053144Z-0e46/run.lisp.card.txt) |
| u01fa8b | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T053209Z-6a47](../xterm-520/pairs/2026-11-18T053209Z-6a47/run.lisp.card.txt) |
| u01fa8c | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T053234Z-f504](../xterm-520/pairs/2026-11-18T053234Z-f504/run.lisp.card.txt) |
| u01fa8d | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T053259Z-e8ed](../xterm-520/pairs/2026-11-18T053259Z-e8ed/run.lisp.card.txt) |
| u01facc | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T053324Z-920f](../xterm-520/pairs/2026-11-18T053324Z-920f/run.lisp.card.txt) |
| u01fadd | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T053349Z-2004](../xterm-520/pairs/2026-11-18T053349Z-2004/run.lisp.card.txt) |
| u01fae8 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T053414Z-aa6c](../xterm-520/pairs/2026-11-18T053414Z-aa6c/run.lisp.card.txt) |
| u01faeb | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T053440Z-8d98](../xterm-520/pairs/2026-11-18T053440Z-8d98/run.lisp.card.txt) |
| u01faf9 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T053506Z-b764](../xterm-520/pairs/2026-11-18T053506Z-b764/run.lisp.card.txt) |
| u01fafa | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T053532Z-b55e](../xterm-520/pairs/2026-11-18T053532Z-b55e/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-520/pairs/2026-11-18T053558Z-6e7d/run.lisp.evidence/2026-11-18T053558Z-6e7d/1/1/captures/wcwidth-spec-width-wide--demo.png"><img src="../xterm-520/pairs/2026-11-18T053558Z-6e7d/run.lisp.evidence/2026-11-18T053558Z-6e7d/1/1/captures/wcwidth-spec-width-wide--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T053558Z-6e7d](../xterm-520/pairs/2026-11-18T053558Z-6e7d/run.lisp.card.txt) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · u01f469-00200d-01f4bb | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-18T053626Z-75ed](../xterm-520/pairs/2026-11-18T053626Z-75ed/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../xterm-520/pairs/2026-11-18T053652Z-711c/run.lisp.evidence/2026-11-18T053652Z-711c/1/1/captures/wcwidth-spec-width-zwj--demo.png"><img src="../xterm-520/pairs/2026-11-18T053652Z-711c/run.lisp.evidence/2026-11-18T053652Z-711c/1/1/captures/wcwidth-spec-width-zwj--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T053652Z-711c](../xterm-520/pairs/2026-11-18T053652Z-711c/run.lisp.card.txt) |
