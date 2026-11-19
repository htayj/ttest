# foot--wcwidth-spec

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Each generation link opens the original text scorecard for that selection.

## Cell width: bounded sample agreement

Unicode 18.0.0; terminal Unicode version unknown. Of 330 candidates (budget 512), 286 are eligible for cell measurement and 44 are oracle-only. This selection contains 286 distinct samples. Categories overlap; these are numerical cursor advances, not a score for all Unicode.

| Standard | Category | Agree / observed | Observed / selected |
|---|---|---|---|
| wcwidth-spec | ASCII | 95 / 95 | 95 / 95 |
| wcwidth-spec | Age:18.0 | 12 / 12 | 12 / 12 |
| wcwidth-spec | Default\_Ignorable\_Code\_Point | 0 / 1 | 1 / 1 |
| wcwidth-spec | EAW:A | 12 / 12 | 12 / 12 |
| wcwidth-spec | EAW:F | 12 / 12 | 12 / 12 |
| wcwidth-spec | EAW:H | 11 / 11 | 11 / 11 |
| wcwidth-spec | EAW:N | 12 / 12 | 12 / 12 |
| wcwidth-spec | EAW:Na | 12 / 12 | 12 / 12 |
| wcwidth-spec | EAW:W | 11 / 11 | 11 / 11 |
| wcwidth-spec | Emoji-18.0 | 9 / 9 | 9 / 9 |
| wcwidth-spec | Emoji\_Modifier | 2 / 2 | 2 / 2 |
| wcwidth-spec | Emoji\_Modifier\_Base | 12 / 12 | 12 / 12 |
| wcwidth-spec | GC:Cf | 1 / 1 | 1 / 1 |
| wcwidth-spec | GC:Mc | 12 / 12 | 12 / 12 |
| wcwidth-spec | GC:Me | 9 / 9 | 9 / 9 |
| wcwidth-spec | GC:Mn | 12 / 12 | 12 / 12 |
| wcwidth-spec | ISC:Consonant | 12 / 12 | 12 / 12 |
| wcwidth-spec | ISC:Virama | 12 / 12 | 12 / 12 |
| wcwidth-spec | base-mark | 1 / 1 | 1 / 1 |
| wcwidth-spec | boundary | 7 / 11 | 11 / 11 |
| wcwidth-spec | emoji-zwj | 0 / 1 | 1 / 1 |
| wcwidth-spec | hangul | 0 / 1 | 1 / 1 |
| wcwidth-spec | indic | 6 / 8 | 8 / 8 |
| wcwidth-spec | isolated-mark | 1 / 1 | 1 / 1 |
| wcwidth-spec | modifier | 0 / 1 | 1 / 1 |
| wcwidth-spec | modifier-without-base | 1 / 1 | 1 / 1 |
| wcwidth-spec | multiple-marks | 1 / 1 | 1 / 1 |
| wcwidth-spec | regional-indicator | 2 / 4 | 4 / 4 |
| wcwidth-spec | variation | 7 / 10 | 10 / 10 |

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 2 | <a href="../foot/pairs/2026-11-16T201114Z-a0a6/run.lisp.evidence/2026-11-16T201114Z-a0a6/1/1/captures/wcwidth-spec-width-exceptions--demo.png"><img src="../foot/pairs/2026-11-16T201114Z-a0a6/run.lisp.evidence/2026-11-16T201114Z-a0a6/1/1/captures/wcwidth-spec-width-exceptions--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T201114Z-a0a6](../foot/pairs/2026-11-16T201114Z-a0a6/run.lisp.card.txt) |
| u0000ad | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T140420Z-ea4d](../foot/pairs/2026-11-17T140420Z-ea4d/run.lisp.card.txt) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · u00115f | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T201151Z-dbb1](../foot/pairs/2026-11-16T201151Z-dbb1/run.lisp.card.txt) |
| u0011ff | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T201203Z-5107](../foot/pairs/2026-11-16T201203Z-5107/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2 | <a href="../foot/pairs/2026-11-16T201215Z-91eb/run.lisp.evidence/2026-11-16T201215Z-91eb/1/1/captures/wcwidth-spec-width-hangul--demo.png"><img src="../foot/pairs/2026-11-16T201215Z-91eb/run.lisp.evidence/2026-11-16T201215Z-91eb/1/1/captures/wcwidth-spec-width-hangul--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T201215Z-91eb](../foot/pairs/2026-11-16T201215Z-91eb/run.lisp.card.txt) |
| u001100-001161-0011a8 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2 |  | [2026-11-17T140430Z-6d09](../foot/pairs/2026-11-17T140430Z-6d09/run.lisp.card.txt) |
| u001160 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T140441Z-5ff5](../foot/pairs/2026-11-17T140441Z-5ff5/run.lisp.card.txt) |
| u00d7b0 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T140452Z-7774](../foot/pairs/2026-11-17T140452Z-7774/run.lisp.card.txt) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · u000915-00093c-00094d-00200d-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T201228Z-8a70](../foot/pairs/2026-11-16T201228Z-8a70/run.lisp.card.txt) |
| u000915-00094d-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T201240Z-fd8c](../foot/pairs/2026-11-16T201240Z-fd8c/run.lisp.card.txt) |
| u000b95-000bcd-000b95 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T201252Z-7509](../foot/pairs/2026-11-16T201252Z-7509/run.lisp.card.txt) |
| u000d9a-000dca-000d9a | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T201305Z-a60d](../foot/pairs/2026-11-16T201305Z-a60d/run.lisp.card.txt) |
| u000915-00093c-00093e | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T140502Z-f8b9](../foot/pairs/2026-11-17T140502Z-f8b9/run.lisp.card.txt) |
| u000915-00093e | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T140513Z-c586](../foot/pairs/2026-11-17T140513Z-c586/run.lisp.card.txt) |
| u000915-00094d-00200c-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T140524Z-2ec7](../foot/pairs/2026-11-17T140524Z-2ec7/run.lisp.card.txt) |
| u000c95-000ccd-000c95 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T140535Z-e79d](../foot/pairs/2026-11-17T140535Z-e79d/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 2 | <a href="../foot/pairs/2026-11-17T140546Z-dce3/run.lisp.evidence/2026-11-17T140546Z-dce3/1/1/captures/wcwidth-spec-width-indic--demo.png"><img src="../foot/pairs/2026-11-17T140546Z-dce3/run.lisp.evidence/2026-11-17T140546Z-dce3/1/1/captures/wcwidth-spec-width-indic--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T140546Z-dce3](../foot/pairs/2026-11-17T140546Z-dce3/run.lisp.card.txt) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · latin-combining-acute | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T201319Z-d7dd](../foot/pairs/2026-11-16T201319Z-d7dd/run.lisp.card.txt) |
| u000301 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201331Z-3a40](../foot/pairs/2026-11-16T201331Z-3a40/run.lisp.card.txt) |
| u000489 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201345Z-df0c](../foot/pairs/2026-11-16T201345Z-df0c/run.lisp.card.txt) |
| u0009cd | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201401Z-6265](../foot/pairs/2026-11-16T201401Z-6265/run.lisp.card.txt) |
| u000b63 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201416Z-6d96](../foot/pairs/2026-11-16T201416Z-6d96/run.lisp.card.txt) |
| u000c4d | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201430Z-2276](../foot/pairs/2026-11-16T201430Z-2276/run.lisp.card.txt) |
| u000d4d | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201442Z-ba30](../foot/pairs/2026-11-16T201442Z-ba30/run.lisp.card.txt) |
| u001086 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201456Z-f183](../foot/pairs/2026-11-16T201456Z-f183/run.lisp.card.txt) |
| u001abe | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201511Z-0848](../foot/pairs/2026-11-16T201511Z-0848/run.lisp.card.txt) |
| u001aec | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201524Z-67eb](../foot/pairs/2026-11-16T201524Z-67eb/run.lisp.card.txt) |
| u001dff | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201538Z-c42e](../foot/pairs/2026-11-16T201538Z-c42e/run.lisp.card.txt) |
| u0020e0 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201552Z-3791](../foot/pairs/2026-11-16T201552Z-3791/run.lisp.card.txt) |
| u0020e4 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201605Z-bae3](../foot/pairs/2026-11-16T201605Z-bae3/run.lisp.card.txt) |
| u00a672 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201617Z-5c58](../foot/pairs/2026-11-16T201617Z-5c58/run.lisp.card.txt) |
| u010a06 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201630Z-35e2](../foot/pairs/2026-11-16T201630Z-35e2/run.lisp.card.txt) |
| u0110b9 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201644Z-5c68](../foot/pairs/2026-11-16T201644Z-5c68/run.lisp.card.txt) |
| u011442 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201657Z-b2cb](../foot/pairs/2026-11-16T201657Z-b2cb/run.lisp.card.txt) |
| u011839 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201710Z-6f2d](../foot/pairs/2026-11-16T201710Z-6f2d/run.lisp.card.txt) |
| u011df0 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201722Z-e74a](../foot/pairs/2026-11-16T201722Z-e74a/run.lisp.card.txt) |
| u01e08f | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201740Z-e5a4](../foot/pairs/2026-11-16T201740Z-e5a4/run.lisp.card.txt) |
| u000061-000301-000308 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T140557Z-5c2f](../foot/pairs/2026-11-17T140557Z-5c2f/run.lisp.card.txt) |
| u000488 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140608Z-3e88](../foot/pairs/2026-11-17T140608Z-3e88/run.lisp.card.txt) |
| u000670 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140619Z-940b](../foot/pairs/2026-11-17T140619Z-940b/run.lisp.card.txt) |
| u000acd | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140630Z-d250](../foot/pairs/2026-11-17T140630Z-d250/run.lisp.card.txt) |
| u000bcd | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140641Z-ece5](../foot/pairs/2026-11-17T140641Z-ece5/run.lisp.card.txt) |
| u000d41 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140652Z-3d1b](../foot/pairs/2026-11-17T140652Z-3d1b/run.lisp.card.txt) |
| u001074 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140703Z-47fa](../foot/pairs/2026-11-17T140703Z-47fa/run.lisp.card.txt) |
| u001752 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140714Z-7b1a](../foot/pairs/2026-11-17T140714Z-7b1a/run.lisp.card.txt) |
| u001ade | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140725Z-2644](../foot/pairs/2026-11-17T140725Z-2644/run.lisp.card.txt) |
| u001b73 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140736Z-2e35](../foot/pairs/2026-11-17T140736Z-2e35/run.lisp.card.txt) |
| u0020dd | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140747Z-6049](../foot/pairs/2026-11-17T140747Z-6049/run.lisp.card.txt) |
| u0020e2 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140829Z-1d98](../foot/pairs/2026-11-17T140829Z-1d98/run.lisp.card.txt) |
| u00a670 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140840Z-6567](../foot/pairs/2026-11-17T140840Z-6567/run.lisp.card.txt) |
| u00a8c4 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140851Z-95d3](../foot/pairs/2026-11-17T140851Z-95d3/run.lisp.card.txt) |
| u011046 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140903Z-1bcd](../foot/pairs/2026-11-17T140903Z-1bcd/run.lisp.card.txt) |
| u011301 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T141014Z-241a](../foot/pairs/2026-11-17T141014Z-241a/run.lisp.card.txt) |
| u0114c2 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T141025Z-34e4](../foot/pairs/2026-11-17T141025Z-34e4/run.lisp.card.txt) |
| u011cb2 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T141036Z-91ce](../foot/pairs/2026-11-17T141036Z-91ce/run.lisp.card.txt) |
| u01da3b | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T141047Z-9a82](../foot/pairs/2026-11-17T141047Z-9a82/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 2 | <a href="../foot/pairs/2026-11-17T141058Z-6b7b/run.lisp.evidence/2026-11-17T141058Z-6b7b/1/1/captures/wcwidth-spec-width-marks--demo.png"><img src="../foot/pairs/2026-11-17T141058Z-6b7b/run.lisp.evidence/2026-11-17T141058Z-6b7b/1/1/captures/wcwidth-spec-width-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T141058Z-6b7b](../foot/pairs/2026-11-17T141058Z-6b7b/run.lisp.card.txt) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · u000041-01f3fb | pass ×2 | Observed advance: 3 cells; mode 2027: 2 |  | [2026-11-16T201753Z-7d66](../foot/pairs/2026-11-16T201753Z-7d66/run.lisp.card.txt) |
| u01f3ff | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T201807Z-9f6c](../foot/pairs/2026-11-16T201807Z-9f6c/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2 | <a href="../foot/pairs/2026-11-16T201821Z-a258/run.lisp.evidence/2026-11-16T201821Z-a258/1/1/captures/wcwidth-spec-width-modifiers--demo.png"><img src="../foot/pairs/2026-11-16T201821Z-a258/run.lisp.evidence/2026-11-16T201821Z-a258/1/1/captures/wcwidth-spec-width-modifiers--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T201821Z-a258](../foot/pairs/2026-11-16T201821Z-a258/run.lisp.card.txt) |
| u01f3fb | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T141109Z-ac8b](../foot/pairs/2026-11-17T141109Z-ac8b/run.lisp.card.txt) |
| u01f44d-01f3fb | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2 |  | [2026-11-17T141120Z-4d33](../foot/pairs/2026-11-17T141120Z-4d33/run.lisp.card.txt) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · u000021 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T201835Z-fbc1](../foot/pairs/2026-11-16T201835Z-fbc1/run.lisp.card.txt) |
| u000023 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T201850Z-ce58](../foot/pairs/2026-11-16T201850Z-ce58/run.lisp.card.txt) |
| u000025 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T201905Z-f304](../foot/pairs/2026-11-16T201905Z-f304/run.lisp.card.txt) |
| u000027 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T201919Z-3609](../foot/pairs/2026-11-16T201919Z-3609/run.lisp.card.txt) |
| u000029 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T201932Z-3390](../foot/pairs/2026-11-16T201932Z-3390/run.lisp.card.txt) |
| u00002b | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T201945Z-7d9b](../foot/pairs/2026-11-16T201945Z-7d9b/run.lisp.card.txt) |
| u00002d | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T201957Z-70dd](../foot/pairs/2026-11-16T201957Z-70dd/run.lisp.card.txt) |
| u00002f | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202009Z-968f](../foot/pairs/2026-11-16T202009Z-968f/run.lisp.card.txt) |
| u000031 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202021Z-fe36](../foot/pairs/2026-11-16T202021Z-fe36/run.lisp.card.txt) |
| u000033 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202033Z-516c](../foot/pairs/2026-11-16T202033Z-516c/run.lisp.card.txt) |
| u000035 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202045Z-be4f](../foot/pairs/2026-11-16T202045Z-be4f/run.lisp.card.txt) |
| u000037 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202057Z-e0e4](../foot/pairs/2026-11-16T202057Z-e0e4/run.lisp.card.txt) |
| u000039 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202109Z-738f](../foot/pairs/2026-11-16T202109Z-738f/run.lisp.card.txt) |
| u00003b | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202121Z-67df](../foot/pairs/2026-11-16T202121Z-67df/run.lisp.card.txt) |
| u00003d | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202132Z-2222](../foot/pairs/2026-11-16T202132Z-2222/run.lisp.card.txt) |
| u00003f | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202144Z-3a10](../foot/pairs/2026-11-16T202144Z-3a10/run.lisp.card.txt) |
| u000041 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202157Z-0a68](../foot/pairs/2026-11-16T202157Z-0a68/run.lisp.card.txt) |
| u000043 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202209Z-65c3](../foot/pairs/2026-11-16T202209Z-65c3/run.lisp.card.txt) |
| u000045 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202221Z-f677](../foot/pairs/2026-11-16T202221Z-f677/run.lisp.card.txt) |
| u000047 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202233Z-d992](../foot/pairs/2026-11-16T202233Z-d992/run.lisp.card.txt) |
| u000049 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202244Z-17b1](../foot/pairs/2026-11-16T202244Z-17b1/run.lisp.card.txt) |
| u00004b | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202256Z-66d2](../foot/pairs/2026-11-16T202256Z-66d2/run.lisp.card.txt) |
| u00004d | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202308Z-20b3](../foot/pairs/2026-11-16T202308Z-20b3/run.lisp.card.txt) |
| u00004f | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202320Z-c61a](../foot/pairs/2026-11-16T202320Z-c61a/run.lisp.card.txt) |
| u000051 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202332Z-f495](../foot/pairs/2026-11-16T202332Z-f495/run.lisp.card.txt) |
| u000053 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202344Z-d004](../foot/pairs/2026-11-16T202344Z-d004/run.lisp.card.txt) |
| u000055 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202356Z-e2c2](../foot/pairs/2026-11-16T202356Z-e2c2/run.lisp.card.txt) |
| u000057 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202408Z-fedb](../foot/pairs/2026-11-16T202408Z-fedb/run.lisp.card.txt) |
| u000059 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202419Z-23d3](../foot/pairs/2026-11-16T202419Z-23d3/run.lisp.card.txt) |
| u00005b | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202431Z-d355](../foot/pairs/2026-11-16T202431Z-d355/run.lisp.card.txt) |
| u00005d | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202443Z-70ef](../foot/pairs/2026-11-16T202443Z-70ef/run.lisp.card.txt) |
| u00005f | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202455Z-8861](../foot/pairs/2026-11-16T202455Z-8861/run.lisp.card.txt) |
| u000061 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202507Z-edfc](../foot/pairs/2026-11-16T202507Z-edfc/run.lisp.card.txt) |
| u000063 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202519Z-e28a](../foot/pairs/2026-11-16T202519Z-e28a/run.lisp.card.txt) |
| u000065 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202530Z-448b](../foot/pairs/2026-11-16T202530Z-448b/run.lisp.card.txt) |
| u000067 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202543Z-8619](../foot/pairs/2026-11-16T202543Z-8619/run.lisp.card.txt) |
| u000069 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202555Z-a313](../foot/pairs/2026-11-16T202555Z-a313/run.lisp.card.txt) |
| u00006b | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202607Z-a76f](../foot/pairs/2026-11-16T202607Z-a76f/run.lisp.card.txt) |
| u00006d | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202618Z-3b0f](../foot/pairs/2026-11-16T202618Z-3b0f/run.lisp.card.txt) |
| u00006f | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202630Z-1c8f](../foot/pairs/2026-11-16T202630Z-1c8f/run.lisp.card.txt) |
| u000071 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202642Z-d47e](../foot/pairs/2026-11-16T202642Z-d47e/run.lisp.card.txt) |
| u000073 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202654Z-47e7](../foot/pairs/2026-11-16T202654Z-47e7/run.lisp.card.txt) |
| u000075 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202706Z-26e5](../foot/pairs/2026-11-16T202706Z-26e5/run.lisp.card.txt) |
| u000077 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202717Z-bd9b](../foot/pairs/2026-11-16T202717Z-bd9b/run.lisp.card.txt) |
| u000079 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202730Z-dd9b](../foot/pairs/2026-11-16T202730Z-dd9b/run.lisp.card.txt) |
| u00007b | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202742Z-035c](../foot/pairs/2026-11-16T202742Z-035c/run.lisp.card.txt) |
| u00007d | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202755Z-7429](../foot/pairs/2026-11-16T202755Z-7429/run.lisp.card.txt) |
| u0000a0 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202807Z-6f7d](../foot/pairs/2026-11-16T202807Z-6f7d/run.lisp.card.txt) |
| u0000b0 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202819Z-1fd9](../foot/pairs/2026-11-16T202819Z-1fd9/run.lisp.card.txt) |
| u000142 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202832Z-0512](../foot/pairs/2026-11-16T202832Z-0512/run.lisp.card.txt) |
| u0003b1 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202844Z-97d7](../foot/pairs/2026-11-16T202844Z-97d7/run.lisp.card.txt) |
| u0009dd | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202856Z-c5f4](../foot/pairs/2026-11-16T202856Z-c5f4/run.lisp.card.txt) |
| u000a33 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202909Z-2ae0](../foot/pairs/2026-11-16T202909Z-2ae0/run.lisp.card.txt) |
| u000db3 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202921Z-38e3](../foot/pairs/2026-11-16T202921Z-38e3/run.lisp.card.txt) |
| u00108e | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202933Z-17be](../foot/pairs/2026-11-16T202933Z-17be/run.lisp.card.txt) |
| u001b33 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202946Z-c98c](../foot/pairs/2026-11-16T202946Z-c98c/run.lisp.card.txt) |
| u002033 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202958Z-312b](../foot/pairs/2026-11-16T202958Z-312b/run.lisp.card.txt) |
| u002135 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203011Z-75de](../foot/pairs/2026-11-16T203011Z-75de/run.lisp.card.txt) |
| u00249c | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203023Z-81e6](../foot/pairs/2026-11-16T203023Z-81e6/run.lisp.card.txt) |
| u0025c1 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203035Z-53f4](../foot/pairs/2026-11-16T203035Z-53f4/run.lisp.card.txt) |
| u002642 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203048Z-fa3f](../foot/pairs/2026-11-16T203048Z-fa3f/run.lisp.card.txt) |
| u0027e8 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203100Z-298a](../foot/pairs/2026-11-16T203100Z-298a/run.lisp.card.txt) |
| u002986 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203112Z-14be](../foot/pairs/2026-11-16T203112Z-14be/run.lisp.card.txt) |
| u00ab6c | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203125Z-77ee](../foot/pairs/2026-11-16T203125Z-77ee/run.lisp.card.txt) |
| u00ff64 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203136Z-8f96](../foot/pairs/2026-11-16T203136Z-8f96/run.lisp.card.txt) |
| u00ff6f | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203148Z-3620](../foot/pairs/2026-11-16T203148Z-3620/run.lisp.card.txt) |
| u00ff9f | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203200Z-6712](../foot/pairs/2026-11-16T203200Z-6712/run.lisp.card.txt) |
| u00ffd7 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203212Z-274e](../foot/pairs/2026-11-16T203212Z-274e/run.lisp.card.txt) |
| u00ffe8 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203223Z-c579](../foot/pairs/2026-11-16T203223Z-c579/run.lisp.card.txt) |
| u00ffee | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203235Z-cafd](../foot/pairs/2026-11-16T203235Z-cafd/run.lisp.card.txt) |
| u011172 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203246Z-e4b1](../foot/pairs/2026-11-16T203246Z-e4b1/run.lisp.card.txt) |
| u01247f | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203258Z-5b74](../foot/pairs/2026-11-16T203258Z-5b74/run.lisp.card.txt) |
| u016100 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203309Z-cd7e](../foot/pairs/2026-11-16T203309Z-cd7e/run.lisp.card.txt) |
| u01cec0 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203321Z-0770](../foot/pairs/2026-11-16T203321Z-0770/run.lisp.card.txt) |
| u01e12c | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203332Z-6a1b](../foot/pairs/2026-11-16T203332Z-6a1b/run.lisp.card.txt) |
| u01f18d | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203344Z-5c2e](../foot/pairs/2026-11-16T203344Z-5c2e/run.lisp.card.txt) |
| u01f67f | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203356Z-555f](../foot/pairs/2026-11-16T203356Z-555f/run.lisp.card.txt) |
| u01f7ff | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203407Z-49a3](../foot/pairs/2026-11-16T203407Z-49a3/run.lisp.card.txt) |
| u000020 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141131Z-168a](../foot/pairs/2026-11-17T141131Z-168a/run.lisp.card.txt) |
| u000022 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141142Z-bfb1](../foot/pairs/2026-11-17T141142Z-bfb1/run.lisp.card.txt) |
| u000024 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141153Z-f1d9](../foot/pairs/2026-11-17T141153Z-f1d9/run.lisp.card.txt) |
| u000026 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141204Z-6c88](../foot/pairs/2026-11-17T141204Z-6c88/run.lisp.card.txt) |
| u000028 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141215Z-858f](../foot/pairs/2026-11-17T141215Z-858f/run.lisp.card.txt) |
| u00002a | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141225Z-069f](../foot/pairs/2026-11-17T141225Z-069f/run.lisp.card.txt) |
| u00002c | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141236Z-aaff](../foot/pairs/2026-11-17T141236Z-aaff/run.lisp.card.txt) |
| u00002e | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141247Z-4d3d](../foot/pairs/2026-11-17T141247Z-4d3d/run.lisp.card.txt) |
| u000030 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141258Z-b50a](../foot/pairs/2026-11-17T141258Z-b50a/run.lisp.card.txt) |
| u000032 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141309Z-1659](../foot/pairs/2026-11-17T141309Z-1659/run.lisp.card.txt) |
| u000034 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141320Z-cb84](../foot/pairs/2026-11-17T141320Z-cb84/run.lisp.card.txt) |
| u000036 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141330Z-2173](../foot/pairs/2026-11-17T141330Z-2173/run.lisp.card.txt) |
| u000038 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141341Z-9ff1](../foot/pairs/2026-11-17T141341Z-9ff1/run.lisp.card.txt) |
| u00003a | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141352Z-c106](../foot/pairs/2026-11-17T141352Z-c106/run.lisp.card.txt) |
| u00003c | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141403Z-0e7d](../foot/pairs/2026-11-17T141403Z-0e7d/run.lisp.card.txt) |
| u00003e | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141414Z-ffa0](../foot/pairs/2026-11-17T141414Z-ffa0/run.lisp.card.txt) |
| u000040 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141425Z-c5ee](../foot/pairs/2026-11-17T141425Z-c5ee/run.lisp.card.txt) |
| u000042 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141436Z-c72a](../foot/pairs/2026-11-17T141436Z-c72a/run.lisp.card.txt) |
| u000044 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141447Z-504e](../foot/pairs/2026-11-17T141447Z-504e/run.lisp.card.txt) |
| u000046 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141458Z-45e7](../foot/pairs/2026-11-17T141458Z-45e7/run.lisp.card.txt) |
| u000048 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141509Z-d92f](../foot/pairs/2026-11-17T141509Z-d92f/run.lisp.card.txt) |
| u00004a | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141520Z-1eaf](../foot/pairs/2026-11-17T141520Z-1eaf/run.lisp.card.txt) |
| u00004c | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141531Z-189d](../foot/pairs/2026-11-17T141531Z-189d/run.lisp.card.txt) |
| u00004e | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141542Z-20be](../foot/pairs/2026-11-17T141542Z-20be/run.lisp.card.txt) |
| u000050 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141553Z-b5ae](../foot/pairs/2026-11-17T141553Z-b5ae/run.lisp.card.txt) |
| u000052 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141603Z-8e85](../foot/pairs/2026-11-17T141603Z-8e85/run.lisp.card.txt) |
| u000054 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141614Z-7543](../foot/pairs/2026-11-17T141614Z-7543/run.lisp.card.txt) |
| u000056 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141625Z-6509](../foot/pairs/2026-11-17T141625Z-6509/run.lisp.card.txt) |
| u000058 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141636Z-fad0](../foot/pairs/2026-11-17T141636Z-fad0/run.lisp.card.txt) |
| u00005a | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141647Z-0e7b](../foot/pairs/2026-11-17T141647Z-0e7b/run.lisp.card.txt) |
| u00005c | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141658Z-369f](../foot/pairs/2026-11-17T141658Z-369f/run.lisp.card.txt) |
| u00005e | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141709Z-2f31](../foot/pairs/2026-11-17T141709Z-2f31/run.lisp.card.txt) |
| u000060 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141720Z-df22](../foot/pairs/2026-11-17T141720Z-df22/run.lisp.card.txt) |
| u000062 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141731Z-0a2d](../foot/pairs/2026-11-17T141731Z-0a2d/run.lisp.card.txt) |
| u000064 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141742Z-0b6e](../foot/pairs/2026-11-17T141742Z-0b6e/run.lisp.card.txt) |
| u000066 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141753Z-4365](../foot/pairs/2026-11-17T141753Z-4365/run.lisp.card.txt) |
| u000068 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141804Z-c3f5](../foot/pairs/2026-11-17T141804Z-c3f5/run.lisp.card.txt) |
| u00006a | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141814Z-55aa](../foot/pairs/2026-11-17T141814Z-55aa/run.lisp.card.txt) |
| u00006c | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141825Z-635e](../foot/pairs/2026-11-17T141825Z-635e/run.lisp.card.txt) |
| u00006e | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141836Z-e51b](../foot/pairs/2026-11-17T141836Z-e51b/run.lisp.card.txt) |
| u000070 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141847Z-4e9a](../foot/pairs/2026-11-17T141847Z-4e9a/run.lisp.card.txt) |
| u000072 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141858Z-9f77](../foot/pairs/2026-11-17T141858Z-9f77/run.lisp.card.txt) |
| u000074 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141909Z-90d4](../foot/pairs/2026-11-17T141909Z-90d4/run.lisp.card.txt) |
| u000076 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141920Z-fb1b](../foot/pairs/2026-11-17T141920Z-fb1b/run.lisp.card.txt) |
| u000078 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141931Z-c86f](../foot/pairs/2026-11-17T141931Z-c86f/run.lisp.card.txt) |
| u00007a | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141942Z-f11b](../foot/pairs/2026-11-17T141942Z-f11b/run.lisp.card.txt) |
| u00007c | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141952Z-b2c7](../foot/pairs/2026-11-17T141952Z-b2c7/run.lisp.card.txt) |
| u00007e | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142004Z-3f9e](../foot/pairs/2026-11-17T142004Z-3f9e/run.lisp.card.txt) |
| u0000aa | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142014Z-67d2](../foot/pairs/2026-11-17T142014Z-67d2/run.lisp.card.txt) |
| u0000b8 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142025Z-4e44](../foot/pairs/2026-11-17T142025Z-4e44/run.lisp.card.txt) |
| u0001cd | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142036Z-f129](../foot/pairs/2026-11-17T142036Z-f129/run.lisp.card.txt) |
| u00058c | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142047Z-b57c](../foot/pairs/2026-11-17T142047Z-b57c/run.lisp.card.txt) |
| u000a2a | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142058Z-a976](../foot/pairs/2026-11-17T142058Z-a976/run.lisp.card.txt) |
| u000a36 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142109Z-7162](../foot/pairs/2026-11-17T142109Z-7162/run.lisp.card.txt) |
| u000e45 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142120Z-3038](../foot/pairs/2026-11-17T142120Z-3038/run.lisp.card.txt) |
| u001a4c | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142131Z-2105](../foot/pairs/2026-11-17T142131Z-2105/run.lisp.card.txt) |
| u00201d | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142142Z-c95b](../foot/pairs/2026-11-17T142142Z-c95b/run.lisp.card.txt) |
| u0020c4 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142153Z-5367](../foot/pairs/2026-11-17T142153Z-5367/run.lisp.card.txt) |
| u002206 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142204Z-2ea7](../foot/pairs/2026-11-17T142204Z-2ea7/run.lisp.card.txt) |
| u002596 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142215Z-8db2](../foot/pairs/2026-11-17T142215Z-8db2/run.lisp.card.txt) |
| u0025cb | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142225Z-14b8](../foot/pairs/2026-11-17T142225Z-14b8/run.lisp.card.txt) |
| u00270d | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142236Z-9c2c](../foot/pairs/2026-11-17T142236Z-9c2c/run.lisp.card.txt) |
| u0027ed | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142247Z-1841](../foot/pairs/2026-11-17T142247Z-1841/run.lisp.card.txt) |
| u00a7dd | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142258Z-fad2](../foot/pairs/2026-11-17T142258Z-fad2/run.lisp.card.txt) |
| u00abd0 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142309Z-d1b4](../foot/pairs/2026-11-17T142309Z-d1b4/run.lisp.card.txt) |
| u00ff66 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142320Z-a819](../foot/pairs/2026-11-17T142320Z-a819/run.lisp.card.txt) |
| u00ff71 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142331Z-c0e2](../foot/pairs/2026-11-17T142331Z-c0e2/run.lisp.card.txt) |
| u00ffd2 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142341Z-0340](../foot/pairs/2026-11-17T142341Z-0340/run.lisp.card.txt) |
| u00ffda | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142352Z-16e3](../foot/pairs/2026-11-17T142352Z-16e3/run.lisp.card.txt) |
| u00ffed | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142403Z-da08](../foot/pairs/2026-11-17T142403Z-da08/run.lisp.card.txt) |
| u010ec9 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142414Z-32d0](../foot/pairs/2026-11-17T142414Z-32d0/run.lisp.card.txt) |
| u011a83 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142425Z-1681](../foot/pairs/2026-11-17T142425Z-1681/run.lisp.card.txt) |
| u012550 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142436Z-fb77](../foot/pairs/2026-11-17T142436Z-fb77/run.lisp.card.txt) |
| u016800 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142447Z-547f](../foot/pairs/2026-11-17T142447Z-547f/run.lisp.card.txt) |
| u01d74e | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142458Z-5d37](../foot/pairs/2026-11-17T142458Z-5d37/run.lisp.card.txt) |
| u01f093 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142510Z-8089](../foot/pairs/2026-11-17T142510Z-8089/run.lisp.card.txt) |
| u01f3cb | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142520Z-841d](../foot/pairs/2026-11-17T142520Z-841d/run.lisp.card.txt) |
| u01f7f1 | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142532Z-8c46](../foot/pairs/2026-11-17T142532Z-8c46/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 2 | <a href="../foot/pairs/2026-11-17T142542Z-69d6/run.lisp.evidence/2026-11-17T142542Z-69d6/1/1/captures/wcwidth-spec-width-narrow--demo.png"><img src="../foot/pairs/2026-11-17T142542Z-69d6/run.lisp.evidence/2026-11-17T142542Z-69d6/1/1/captures/wcwidth-spec-width-narrow--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T142542Z-69d6](../foot/pairs/2026-11-17T142542Z-69d6/run.lisp.card.txt) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · u01f1e6 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203419Z-7fb5](../foot/pairs/2026-11-16T203419Z-7fb5/run.lisp.card.txt) |
| u01f1e6-01f1e7-01f1e8 | fail ×2 | expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: 2 |  | [2026-11-16T203431Z-d440](../foot/pairs/2026-11-16T203431Z-d440/run.lisp.card.txt) |
| u01f1ff | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203443Z-e647](../foot/pairs/2026-11-16T203443Z-e647/run.lisp.card.txt) |
| u01f1e6-01f1e7 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142554Z-218c](../foot/pairs/2026-11-17T142554Z-218c/run.lisp.card.txt) |
| u01f1e6-01f1e7-01f1e8-01f1e9 | pass ×2 | Observed advance: 4 cells; mode 2027: 2 |  | [2026-11-17T142605Z-3ea9](../foot/pairs/2026-11-17T142605Z-3ea9/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 2 | <a href="../foot/pairs/2026-11-17T142616Z-05c3/run.lisp.evidence/2026-11-17T142616Z-05c3/1/1/captures/wcwidth-spec-width-regional--demo.png"><img src="../foot/pairs/2026-11-17T142616Z-05c3/run.lisp.evidence/2026-11-17T142616Z-05c3/1/1/captures/wcwidth-spec-width-regional--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T142616Z-05c3](../foot/pairs/2026-11-17T142616Z-05c3/run.lisp.card.txt) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · u00093b | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T203455Z-520f](../foot/pairs/2026-11-16T203455Z-520f/run.lisp.card.txt) |
| u000d02 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T203507Z-8730](../foot/pairs/2026-11-16T203507Z-8730/run.lisp.card.txt) |
| u001ba7 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T203520Z-d472](../foot/pairs/2026-11-16T203520Z-d472/run.lisp.card.txt) |
| u00aaee | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T203532Z-1aff](../foot/pairs/2026-11-16T203532Z-1aff/run.lisp.card.txt) |
| u011002 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T203545Z-d31a](../foot/pairs/2026-11-16T203545Z-d31a/run.lisp.card.txt) |
| u0110b7 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T203557Z-dcf2](../foot/pairs/2026-11-16T203557Z-dcf2/run.lisp.card.txt) |
| u0119d1 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T203609Z-bcde](../foot/pairs/2026-11-16T203609Z-bcde/run.lisp.card.txt) |
| u000c44 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142627Z-82cf](../foot/pairs/2026-11-17T142627Z-82cf/run.lisp.card.txt) |
| u00102c | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142638Z-82cc](../foot/pairs/2026-11-17T142638Z-82cc/run.lisp.card.txt) |
| u00a952 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142649Z-2e5c](../foot/pairs/2026-11-17T142649Z-2e5c/run.lisp.card.txt) |
| u00abe9 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142700Z-c8ef](../foot/pairs/2026-11-17T142700Z-c8ef/run.lisp.card.txt) |
| u011082 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142711Z-e19c](../foot/pairs/2026-11-17T142711Z-e19c/run.lisp.card.txt) |
| u0116b6 | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142722Z-8318](../foot/pairs/2026-11-17T142722Z-8318/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 0 cells; mode 2027: 2 | <a href="../foot/pairs/2026-11-17T142734Z-49d3/run.lisp.evidence/2026-11-17T142734Z-49d3/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png"><img src="../foot/pairs/2026-11-17T142734Z-49d3/run.lisp.evidence/2026-11-17T142734Z-49d3/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T142734Z-49d3](../foot/pairs/2026-11-17T142734Z-49d3/run.lisp.card.txt) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · u000041-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203622Z-3635](../foot/pairs/2026-11-16T203622Z-3635/run.lisp.card.txt) |
| u00263a-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203635Z-16a0](../foot/pairs/2026-11-16T203635Z-16a0/run.lisp.card.txt) |
| u01f600-00fe0e | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203647Z-071d](../foot/pairs/2026-11-16T203647Z-071d/run.lisp.card.txt) |
| u00231a-00fe0e | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142746Z-48d6](../foot/pairs/2026-11-17T142746Z-48d6/run.lisp.card.txt) |
| u002764-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142757Z-dd1e](../foot/pairs/2026-11-17T142757Z-dd1e/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 2 | <a href="../foot/pairs/2026-11-17T142809Z-beb4/run.lisp.evidence/2026-11-17T142809Z-beb4/1/1/captures/wcwidth-spec-width-vs15--demo.png"><img src="../foot/pairs/2026-11-17T142809Z-beb4/run.lisp.evidence/2026-11-17T142809Z-beb4/1/1/captures/wcwidth-spec-width-vs15--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T142809Z-beb4](../foot/pairs/2026-11-17T142809Z-beb4/run.lisp.card.txt) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · u000041-00fe0f | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203659Z-bdeb](../foot/pairs/2026-11-16T203659Z-bdeb/run.lisp.card.txt) |
| u00263a-00fe0f | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203712Z-d47f](../foot/pairs/2026-11-16T203712Z-d47f/run.lisp.card.txt) |
| u01f600-00fe0f | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203724Z-876d](../foot/pairs/2026-11-16T203724Z-876d/run.lisp.card.txt) |
| u00231a-00fe0f | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142821Z-d5b1](../foot/pairs/2026-11-17T142821Z-d5b1/run.lisp.card.txt) |
| u002764-00fe0f | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142832Z-117e](../foot/pairs/2026-11-17T142832Z-117e/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2 | <a href="../foot/pairs/2026-11-17T142844Z-ad3d/run.lisp.evidence/2026-11-17T142844Z-ad3d/1/1/captures/wcwidth-spec-width-vs16--demo.png"><img src="../foot/pairs/2026-11-17T142844Z-ad3d/run.lisp.evidence/2026-11-17T142844Z-ad3d/1/1/captures/wcwidth-spec-width-vs16--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T142844Z-ad3d](../foot/pairs/2026-11-17T142844Z-ad3d/run.lisp.card.txt) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · u00274e | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203736Z-d22a](../foot/pairs/2026-11-16T203736Z-d22a/run.lisp.card.txt) |
| u0031ef | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203749Z-cd62](../foot/pairs/2026-11-16T203749Z-cd62/run.lisp.card.txt) |
| u00ff05 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203801Z-e473](../foot/pairs/2026-11-16T203801Z-e473/run.lisp.card.txt) |
| u00ff1f | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203814Z-39f1](../foot/pairs/2026-11-16T203814Z-39f1/run.lisp.card.txt) |
| u00ff3d | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203826Z-7313](../foot/pairs/2026-11-16T203826Z-7313/run.lisp.card.txt) |
| u00ff5a | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203839Z-0bc5](../foot/pairs/2026-11-16T203839Z-0bc5/run.lisp.card.txt) |
| u00ff5d | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203851Z-1982](../foot/pairs/2026-11-16T203851Z-1982/run.lisp.card.txt) |
| u00ffe3 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203904Z-a21d](../foot/pairs/2026-11-16T203904Z-a21d/run.lisp.card.txt) |
| u018d80 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203915Z-d3ab](../foot/pairs/2026-11-16T203915Z-d3ab/run.lisp.card.txt) |
| u01aff5 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203927Z-9978](../foot/pairs/2026-11-16T203927Z-9978/run.lisp.card.txt) |
| u01f248 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203939Z-b362](../foot/pairs/2026-11-16T203939Z-b362/run.lisp.card.txt) |
| u01f3c7 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203951Z-59b7](../foot/pairs/2026-11-16T203951Z-59b7/run.lisp.card.txt) |
| u01f54b | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T204003Z-6aea](../foot/pairs/2026-11-16T204003Z-6aea/run.lisp.card.txt) |
| u01f645 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T204015Z-1d46](../foot/pairs/2026-11-16T204015Z-1d46/run.lisp.card.txt) |
| u01f6b4 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T204027Z-8553](../foot/pairs/2026-11-16T204027Z-8553/run.lisp.card.txt) |
| u01f6d9 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T204038Z-5044](../foot/pairs/2026-11-16T204038Z-5044/run.lisp.card.txt) |
| u01f939 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T204050Z-9db3](../foot/pairs/2026-11-16T204050Z-9db3/run.lisp.card.txt) |
| u01f9b9 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T204102Z-f402](../foot/pairs/2026-11-16T204102Z-f402/run.lisp.card.txt) |
| u01fa8c | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T204114Z-635d](../foot/pairs/2026-11-16T204114Z-635d/run.lisp.card.txt) |
| u01facc | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T204126Z-652c](../foot/pairs/2026-11-16T204126Z-652c/run.lisp.card.txt) |
| u01fae8 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T204138Z-865d](../foot/pairs/2026-11-16T204138Z-865d/run.lisp.card.txt) |
| u01faf9 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T204150Z-416e](../foot/pairs/2026-11-16T204150Z-416e/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 2 | <a href="../foot/pairs/2026-11-16T204202Z-b4a5/run.lisp.evidence/2026-11-16T204202Z-b4a5/1/1/captures/wcwidth-spec-width-wide--demo.png"><img src="../foot/pairs/2026-11-16T204202Z-b4a5/run.lisp.evidence/2026-11-16T204202Z-b4a5/1/1/captures/wcwidth-spec-width-wide--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T204202Z-b4a5](../foot/pairs/2026-11-16T204202Z-b4a5/run.lisp.card.txt) |
| u003015 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142856Z-b765](../foot/pairs/2026-11-17T142856Z-b765/run.lisp.card.txt) |
| u00a016 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142908Z-3389](../foot/pairs/2026-11-17T142908Z-3389/run.lisp.card.txt) |
| u00ff0d | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142919Z-1f22](../foot/pairs/2026-11-17T142919Z-1f22/run.lisp.card.txt) |
| u00ff21 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142931Z-a337](../foot/pairs/2026-11-17T142931Z-a337/run.lisp.card.txt) |
| u00ff41 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142942Z-483b](../foot/pairs/2026-11-17T142942Z-483b/run.lisp.card.txt) |
| u00ff5c | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142954Z-deea](../foot/pairs/2026-11-17T142954Z-deea/run.lisp.card.txt) |
| u00ffe2 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143005Z-eb7b](../foot/pairs/2026-11-17T143005Z-eb7b/run.lisp.card.txt) |
| u00ffe6 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143017Z-9f8c](../foot/pairs/2026-11-17T143017Z-9f8c/run.lisp.card.txt) |
| u01aff0 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143028Z-04f0](../foot/pairs/2026-11-17T143028Z-04f0/run.lisp.card.txt) |
| u01d300 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143039Z-2adc](../foot/pairs/2026-11-17T143039Z-2adc/run.lisp.card.txt) |
| u01f3c4 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143051Z-5119](../foot/pairs/2026-11-17T143051Z-5119/run.lisp.card.txt) |
| u01f48f | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143102Z-74b1](../foot/pairs/2026-11-17T143102Z-74b1/run.lisp.card.txt) |
| u01f595 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143113Z-9600](../foot/pairs/2026-11-17T143113Z-9600/run.lisp.card.txt) |
| u01f6a3 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143125Z-fcd4](../foot/pairs/2026-11-17T143125Z-fcd4/run.lisp.card.txt) |
| u01f6d8 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143136Z-228f](../foot/pairs/2026-11-17T143136Z-228f/run.lisp.card.txt) |
| u01f919 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143148Z-d49f](../foot/pairs/2026-11-17T143148Z-d49f/run.lisp.card.txt) |
| u01f945 | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143159Z-5121](../foot/pairs/2026-11-17T143159Z-5121/run.lisp.card.txt) |
| u01fa8b | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143210Z-7694](../foot/pairs/2026-11-17T143210Z-7694/run.lisp.card.txt) |
| u01fa8d | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143221Z-ba50](../foot/pairs/2026-11-17T143221Z-ba50/run.lisp.card.txt) |
| u01fadd | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143232Z-c456](../foot/pairs/2026-11-17T143232Z-c456/run.lisp.card.txt) |
| u01faeb | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143242Z-4dea](../foot/pairs/2026-11-17T143242Z-4dea/run.lisp.card.txt) |
| u01fafa | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143253Z-3aa9](../foot/pairs/2026-11-17T143253Z-3aa9/run.lisp.card.txt) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2 | <a href="../foot/pairs/2026-11-16T204215Z-e661/run.lisp.evidence/2026-11-16T204215Z-e661/1/1/captures/wcwidth-spec-width-zwj--demo.png"><img src="../foot/pairs/2026-11-16T204215Z-e661/run.lisp.evidence/2026-11-16T204215Z-e661/1/1/captures/wcwidth-spec-width-zwj--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T204215Z-e661](../foot/pairs/2026-11-16T204215Z-e661/run.lisp.card.txt) |
| u01f469-00200d-01f4bb | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2 |  | [2026-11-17T143304Z-22ec](../foot/pairs/2026-11-17T143304Z-22ec/run.lisp.card.txt) |
