# st--wcwidth-spec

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
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN | <a href="../st/pairs/2026-11-16T211437Z-9071/run.lisp.evidence/2026-11-16T211437Z-9071/1/1/captures/wcwidth-spec-width-exceptions--demo.png"><img src="../st/pairs/2026-11-16T211437Z-9071/run.lisp.evidence/2026-11-16T211437Z-9071/1/1/captures/wcwidth-spec-width-exceptions--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T211437Z-9071](../st/pairs/2026-11-16T211437Z-9071/run.lisp.card.txt) |
| u0000ad | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T211511Z-6734](../st/pairs/2026-11-16T211511Z-6734/run.lisp.card.txt) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · u001100-001161-0011a8 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T211316Z-76ac](../st/pairs/2026-11-16T211316Z-76ac/run.lisp.card.txt) |
| u00d7b0 | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211341Z-53ce](../st/pairs/2026-11-16T211341Z-53ce/run.lisp.card.txt) |
| u00115f | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T211417Z-5594](../st/pairs/2026-11-16T211417Z-5594/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN | <a href="../st/pairs/2026-11-16T211443Z-ccb9/run.lisp.evidence/2026-11-16T211443Z-ccb9/1/1/captures/wcwidth-spec-width-hangul--demo.png"><img src="../st/pairs/2026-11-16T211443Z-ccb9/run.lisp.evidence/2026-11-16T211443Z-ccb9/1/1/captures/wcwidth-spec-width-hangul--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T211443Z-ccb9](../st/pairs/2026-11-16T211443Z-ccb9/run.lisp.card.txt) |
| u0011ff | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211506Z-1a0a](../st/pairs/2026-11-16T211506Z-1a0a/run.lisp.card.txt) |
| u001160 | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211538Z-cae8](../st/pairs/2026-11-16T211538Z-cae8/run.lisp.card.txt) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · u000915-00093e | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T211406Z-997e](../st/pairs/2026-11-16T211406Z-997e/run.lisp.card.txt) |
| u000c95-000ccd-000c95 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T211431Z-c9a2](../st/pairs/2026-11-16T211431Z-c9a2/run.lisp.card.txt) |
| u000915-00094d-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T211512Z-1915](../st/pairs/2026-11-16T211512Z-1915/run.lisp.card.txt) |
| u000915-00093c-00094d-00200d-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T211535Z-7a7f](../st/pairs/2026-11-16T211535Z-7a7f/run.lisp.card.txt) |
| u000d9a-000dca-000d9a | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T211539Z-09a9](../st/pairs/2026-11-16T211539Z-09a9/run.lisp.card.txt) |
| u000b95-000bcd-000b95 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T211603Z-41be](../st/pairs/2026-11-16T211603Z-41be/run.lisp.card.txt) |
| u000915-00093c-00093e | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T211605Z-1a1e](../st/pairs/2026-11-16T211605Z-1a1e/run.lisp.card.txt) |
| u000915-00094d-00200c-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T211631Z-db8d](../st/pairs/2026-11-16T211631Z-db8d/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN | <a href="../st/pairs/2026-11-16T211657Z-9b45/run.lisp.evidence/2026-11-16T211657Z-9b45/1/1/captures/wcwidth-spec-width-indic--demo.png"><img src="../st/pairs/2026-11-16T211657Z-9b45/run.lisp.evidence/2026-11-16T211657Z-9b45/1/1/captures/wcwidth-spec-width-indic--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T211657Z-9b45](../st/pairs/2026-11-16T211657Z-9b45/run.lisp.card.txt) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · u000061-000301-000308 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T211458Z-1def](../st/pairs/2026-11-16T211458Z-1def/run.lisp.card.txt) |
| u000670 | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211525Z-4974](../st/pairs/2026-11-16T211525Z-4974/run.lisp.card.txt) |
| u000bcd | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211552Z-4b1c](../st/pairs/2026-11-16T211552Z-4b1c/run.lisp.card.txt) |
| u000301 | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211605Z-e5d5](../st/pairs/2026-11-16T211605Z-e5d5/run.lisp.card.txt) |
| u001074 | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211620Z-c0d2](../st/pairs/2026-11-16T211620Z-c0d2/run.lisp.card.txt) |
| latin-combining-acute | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T211630Z-1ff4](../st/pairs/2026-11-16T211630Z-1ff4/run.lisp.card.txt) |
| u0009cd | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211631Z-010c](../st/pairs/2026-11-16T211631Z-010c/run.lisp.card.txt) |
| u001ade | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T211645Z-11e7](../st/pairs/2026-11-16T211645Z-11e7/run.lisp.card.txt) |
| u000489 | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211655Z-ebb4](../st/pairs/2026-11-16T211655Z-ebb4/run.lisp.card.txt) |
| u000c4d | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211657Z-8d60](../st/pairs/2026-11-16T211657Z-8d60/run.lisp.card.txt) |
| u0020dd | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211710Z-b401](../st/pairs/2026-11-16T211710Z-b401/run.lisp.card.txt) |
| u000b63 | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211720Z-d091](../st/pairs/2026-11-16T211720Z-d091/run.lisp.card.txt) |
| u001086 | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211722Z-3fbd](../st/pairs/2026-11-16T211722Z-3fbd/run.lisp.card.txt) |
| u000488 | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211724Z-fde0](../st/pairs/2026-11-16T211724Z-fde0/run.lisp.card.txt) |
| u00a670 | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211735Z-0c68](../st/pairs/2026-11-16T211735Z-0c68/run.lisp.card.txt) |
| u000d4d | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211746Z-b594](../st/pairs/2026-11-16T211746Z-b594/run.lisp.card.txt) |
| u001aec | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T211747Z-2f7d](../st/pairs/2026-11-16T211747Z-2f7d/run.lisp.card.txt) |
| u000acd | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211749Z-6a6c](../st/pairs/2026-11-16T211749Z-6a6c/run.lisp.card.txt) |
| u011046 | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211801Z-8c8f](../st/pairs/2026-11-16T211801Z-8c8f/run.lisp.card.txt) |
| u001abe | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211811Z-31a0](../st/pairs/2026-11-16T211811Z-31a0/run.lisp.card.txt) |
| u0020e0 | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211812Z-3c44](../st/pairs/2026-11-16T211812Z-3c44/run.lisp.card.txt) |
| u000d41 | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211814Z-4ceb](../st/pairs/2026-11-16T211814Z-4ceb/run.lisp.card.txt) |
| u0114c2 | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211825Z-0b6a](../st/pairs/2026-11-16T211825Z-0b6a/run.lisp.card.txt) |
| u001dff | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211836Z-7213](../st/pairs/2026-11-16T211836Z-7213/run.lisp.card.txt) |
| u00a672 | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211837Z-e6df](../st/pairs/2026-11-16T211837Z-e6df/run.lisp.card.txt) |
| u001752 | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211839Z-a7cb](../st/pairs/2026-11-16T211839Z-a7cb/run.lisp.card.txt) |
| u01da3b | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211851Z-3a8d](../st/pairs/2026-11-16T211851Z-3a8d/run.lisp.card.txt) |
| u0020e4 | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211901Z-ceba](../st/pairs/2026-11-16T211901Z-ceba/run.lisp.card.txt) |
| u0110b9 | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211902Z-ade1](../st/pairs/2026-11-16T211902Z-ade1/run.lisp.card.txt) |
| u001b73 | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211904Z-9faf](../st/pairs/2026-11-16T211904Z-9faf/run.lisp.card.txt) |
| u010a06 | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211926Z-6f5b](../st/pairs/2026-11-16T211926Z-6f5b/run.lisp.card.txt) |
| u011839 | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211927Z-dfc2](../st/pairs/2026-11-16T211927Z-dfc2/run.lisp.card.txt) |
| u0020e2 | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211928Z-b6bc](../st/pairs/2026-11-16T211928Z-b6bc/run.lisp.card.txt) |
| u01e08f | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211952Z-12ac](../st/pairs/2026-11-16T211952Z-12ac/run.lisp.card.txt) |
| u011442 | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211952Z-7cce](../st/pairs/2026-11-16T211952Z-7cce/run.lisp.card.txt) |
| u00a8c4 | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211953Z-9b7a](../st/pairs/2026-11-16T211953Z-9b7a/run.lisp.card.txt) |
| u011df0 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212017Z-912b](../st/pairs/2026-11-16T212017Z-912b/run.lisp.card.txt) |
| u011301 | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T212018Z-bed2](../st/pairs/2026-11-16T212018Z-bed2/run.lisp.card.txt) |
| u011cb2 | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T212044Z-7a32](../st/pairs/2026-11-16T212044Z-7a32/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN | <a href="../st/pairs/2026-11-16T212108Z-8a64/run.lisp.evidence/2026-11-16T212108Z-8a64/1/1/captures/wcwidth-spec-width-marks--demo.png"><img src="../st/pairs/2026-11-16T212108Z-8a64/run.lisp.evidence/2026-11-16T212108Z-8a64/1/1/captures/wcwidth-spec-width-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T212108Z-8a64](../st/pairs/2026-11-16T212108Z-8a64/run.lisp.card.txt) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · u01f3fb | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T211915Z-e319](../st/pairs/2026-11-16T211915Z-e319/run.lisp.card.txt) |
| u01f3ff | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T212018Z-9157](../st/pairs/2026-11-16T212018Z-9157/run.lisp.card.txt) |
| u000041-01f3fb | pass ×2 | Observed advance: 3 cells; mode 2027: UNKNOWN |  | [2026-11-16T212043Z-75b4](../st/pairs/2026-11-16T212043Z-75b4/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: UNKNOWN | <a href="../st/pairs/2026-11-16T212107Z-bbb7/run.lisp.evidence/2026-11-16T212107Z-bbb7/1/1/captures/wcwidth-spec-width-modifiers--demo.png"><img src="../st/pairs/2026-11-16T212107Z-bbb7/run.lisp.evidence/2026-11-16T212107Z-bbb7/1/1/captures/wcwidth-spec-width-modifiers--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T212107Z-bbb7](../st/pairs/2026-11-16T212107Z-bbb7/run.lisp.card.txt) |
| u01f44d-01f3fb | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: UNKNOWN |  | [2026-11-16T212135Z-e5c0](../st/pairs/2026-11-16T212135Z-e5c0/run.lisp.card.txt) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · u000020 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T211940Z-acdb](../st/pairs/2026-11-16T211940Z-acdb/run.lisp.card.txt) |
| u000024 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212006Z-93ad](../st/pairs/2026-11-16T212006Z-93ad/run.lisp.card.txt) |
| u000028 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212031Z-565a](../st/pairs/2026-11-16T212031Z-565a/run.lisp.card.txt) |
| u000021 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212043Z-2789](../st/pairs/2026-11-16T212043Z-2789/run.lisp.card.txt) |
| u00002c | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212056Z-9c1b](../st/pairs/2026-11-16T212056Z-9c1b/run.lisp.card.txt) |
| u000025 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212108Z-bab2](../st/pairs/2026-11-16T212108Z-bab2/run.lisp.card.txt) |
| u000030 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212120Z-090d](../st/pairs/2026-11-16T212120Z-090d/run.lisp.card.txt) |
| u000029 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212133Z-03bb](../st/pairs/2026-11-16T212133Z-03bb/run.lisp.card.txt) |
| u000023 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212134Z-bd20](../st/pairs/2026-11-16T212134Z-bd20/run.lisp.card.txt) |
| u000034 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212145Z-370a](../st/pairs/2026-11-16T212145Z-370a/run.lisp.card.txt) |
| u00002d | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212158Z-bae4](../st/pairs/2026-11-16T212158Z-bae4/run.lisp.card.txt) |
| u000027 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212159Z-b0c4](../st/pairs/2026-11-16T212159Z-b0c4/run.lisp.card.txt) |
| u000022 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212200Z-6bdf](../st/pairs/2026-11-16T212200Z-6bdf/run.lisp.card.txt) |
| u000038 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212209Z-b7eb](../st/pairs/2026-11-16T212209Z-b7eb/run.lisp.card.txt) |
| u000031 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212223Z-ed1b](../st/pairs/2026-11-16T212223Z-ed1b/run.lisp.card.txt) |
| u000026 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212224Z-9a32](../st/pairs/2026-11-16T212224Z-9a32/run.lisp.card.txt) |
| u00002b | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212224Z-b619](../st/pairs/2026-11-16T212224Z-b619/run.lisp.card.txt) |
| u00003c | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212234Z-eecb](../st/pairs/2026-11-16T212234Z-eecb/run.lisp.card.txt) |
| u000035 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212249Z-ffcc](../st/pairs/2026-11-16T212249Z-ffcc/run.lisp.card.txt) |
| u00002f | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212251Z-4afd](../st/pairs/2026-11-16T212251Z-4afd/run.lisp.card.txt) |
| u00002a | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212251Z-59bf](../st/pairs/2026-11-16T212251Z-59bf/run.lisp.card.txt) |
| u000040 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212302Z-c8dd](../st/pairs/2026-11-16T212302Z-c8dd/run.lisp.card.txt) |
| u000039 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212317Z-00bd](../st/pairs/2026-11-16T212317Z-00bd/run.lisp.card.txt) |
| u000033 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212318Z-2797](../st/pairs/2026-11-16T212318Z-2797/run.lisp.card.txt) |
| u00002e | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212318Z-8546](../st/pairs/2026-11-16T212318Z-8546/run.lisp.card.txt) |
| u000044 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212328Z-108c](../st/pairs/2026-11-16T212328Z-108c/run.lisp.card.txt) |
| u000032 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212344Z-07c0](../st/pairs/2026-11-16T212344Z-07c0/run.lisp.card.txt) |
| u00003d | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212344Z-bc54](../st/pairs/2026-11-16T212344Z-bc54/run.lisp.card.txt) |
| u000037 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212344Z-f2ae](../st/pairs/2026-11-16T212344Z-f2ae/run.lisp.card.txt) |
| u000048 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212355Z-062e](../st/pairs/2026-11-16T212355Z-062e/run.lisp.card.txt) |
| u000041 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212412Z-534e](../st/pairs/2026-11-16T212412Z-534e/run.lisp.card.txt) |
| u00003b | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212412Z-739e](../st/pairs/2026-11-16T212412Z-739e/run.lisp.card.txt) |
| u000036 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212412Z-f2cc](../st/pairs/2026-11-16T212412Z-f2cc/run.lisp.card.txt) |
| u00004c | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212423Z-4596](../st/pairs/2026-11-16T212423Z-4596/run.lisp.card.txt) |
| u00003a | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212438Z-db5a](../st/pairs/2026-11-16T212438Z-db5a/run.lisp.card.txt) |
| u00003f | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212439Z-8d73](../st/pairs/2026-11-16T212439Z-8d73/run.lisp.card.txt) |
| u000045 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212439Z-cc27](../st/pairs/2026-11-16T212439Z-cc27/run.lisp.card.txt) |
| u000050 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212448Z-8123](../st/pairs/2026-11-16T212448Z-8123/run.lisp.card.txt) |
| u00003e | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212504Z-0063](../st/pairs/2026-11-16T212504Z-0063/run.lisp.card.txt) |
| u000043 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212504Z-831e](../st/pairs/2026-11-16T212504Z-831e/run.lisp.card.txt) |
| u000049 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212504Z-e17e](../st/pairs/2026-11-16T212504Z-e17e/run.lisp.card.txt) |
| u000054 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212513Z-71b5](../st/pairs/2026-11-16T212513Z-71b5/run.lisp.card.txt) |
| u000042 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212529Z-2559](../st/pairs/2026-11-16T212529Z-2559/run.lisp.card.txt) |
| u00004d | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212529Z-b963](../st/pairs/2026-11-16T212529Z-b963/run.lisp.card.txt) |
| u000047 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212530Z-0cd9](../st/pairs/2026-11-16T212530Z-0cd9/run.lisp.card.txt) |
| u000058 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212538Z-9b13](../st/pairs/2026-11-16T212538Z-9b13/run.lisp.card.txt) |
| u000051 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212554Z-d185](../st/pairs/2026-11-16T212554Z-d185/run.lisp.card.txt) |
| u000046 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212554Z-e193](../st/pairs/2026-11-16T212554Z-e193/run.lisp.card.txt) |
| u00004b | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212555Z-bb9a](../st/pairs/2026-11-16T212555Z-bb9a/run.lisp.card.txt) |
| u00005c | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212603Z-f0f8](../st/pairs/2026-11-16T212603Z-f0f8/run.lisp.card.txt) |
| u000055 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212619Z-ab31](../st/pairs/2026-11-16T212619Z-ab31/run.lisp.card.txt) |
| u00004a | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212619Z-dd44](../st/pairs/2026-11-16T212619Z-dd44/run.lisp.card.txt) |
| u00004f | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212620Z-6f95](../st/pairs/2026-11-16T212620Z-6f95/run.lisp.card.txt) |
| u000060 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212629Z-74f7](../st/pairs/2026-11-16T212629Z-74f7/run.lisp.card.txt) |
| u00004e | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212644Z-a88e](../st/pairs/2026-11-16T212644Z-a88e/run.lisp.card.txt) |
| u000059 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212645Z-332f](../st/pairs/2026-11-16T212645Z-332f/run.lisp.card.txt) |
| u000053 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212645Z-47e8](../st/pairs/2026-11-16T212645Z-47e8/run.lisp.card.txt) |
| u000064 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212654Z-c296](../st/pairs/2026-11-16T212654Z-c296/run.lisp.card.txt) |
| u000057 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212710Z-6466](../st/pairs/2026-11-16T212710Z-6466/run.lisp.card.txt) |
| u000052 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212710Z-9b7e](../st/pairs/2026-11-16T212710Z-9b7e/run.lisp.card.txt) |
| u00005d | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212710Z-aa95](../st/pairs/2026-11-16T212710Z-aa95/run.lisp.card.txt) |
| u000068 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212719Z-40a9](../st/pairs/2026-11-16T212719Z-40a9/run.lisp.card.txt) |
| u000056 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212736Z-4180](../st/pairs/2026-11-16T212736Z-4180/run.lisp.card.txt) |
| u00005b | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212737Z-d41e](../st/pairs/2026-11-16T212737Z-d41e/run.lisp.card.txt) |
| u000061 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212737Z-da59](../st/pairs/2026-11-16T212737Z-da59/run.lisp.card.txt) |
| u00006c | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212746Z-3ead](../st/pairs/2026-11-16T212746Z-3ead/run.lisp.card.txt) |
| u00005a | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212803Z-f1e5](../st/pairs/2026-11-16T212803Z-f1e5/run.lisp.card.txt) |
| u00005f | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212804Z-1218](../st/pairs/2026-11-16T212804Z-1218/run.lisp.card.txt) |
| u000065 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212804Z-ff4a](../st/pairs/2026-11-16T212804Z-ff4a/run.lisp.card.txt) |
| u000070 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212812Z-07f2](../st/pairs/2026-11-16T212812Z-07f2/run.lisp.card.txt) |
| u00005e | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212830Z-44c2](../st/pairs/2026-11-16T212830Z-44c2/run.lisp.card.txt) |
| u000069 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212831Z-e145](../st/pairs/2026-11-16T212831Z-e145/run.lisp.card.txt) |
| u000063 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212831Z-e6a0](../st/pairs/2026-11-16T212831Z-e6a0/run.lisp.card.txt) |
| u000074 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212839Z-528d](../st/pairs/2026-11-16T212839Z-528d/run.lisp.card.txt) |
| u000062 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212857Z-8402](../st/pairs/2026-11-16T212857Z-8402/run.lisp.card.txt) |
| u00006d | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212857Z-e87f](../st/pairs/2026-11-16T212857Z-e87f/run.lisp.card.txt) |
| u000067 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212858Z-75ed](../st/pairs/2026-11-16T212858Z-75ed/run.lisp.card.txt) |
| u000078 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212906Z-a98b](../st/pairs/2026-11-16T212906Z-a98b/run.lisp.card.txt) |
| u00006b | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212924Z-038c](../st/pairs/2026-11-16T212924Z-038c/run.lisp.card.txt) |
| u000066 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212925Z-43aa](../st/pairs/2026-11-16T212925Z-43aa/run.lisp.card.txt) |
| u000071 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212925Z-8411](../st/pairs/2026-11-16T212925Z-8411/run.lisp.card.txt) |
| u00007c | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212933Z-e06f](../st/pairs/2026-11-16T212933Z-e06f/run.lisp.card.txt) |
| u00006f | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212950Z-ac74](../st/pairs/2026-11-16T212950Z-ac74/run.lisp.card.txt) |
| u000075 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212951Z-8032](../st/pairs/2026-11-16T212951Z-8032/run.lisp.card.txt) |
| u00006a | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212951Z-8aea](../st/pairs/2026-11-16T212951Z-8aea/run.lisp.card.txt) |
| u0000aa | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213000Z-ebf4](../st/pairs/2026-11-16T213000Z-ebf4/run.lisp.card.txt) |
| u000079 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213017Z-38c0](../st/pairs/2026-11-16T213017Z-38c0/run.lisp.card.txt) |
| u000073 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213017Z-c9f2](../st/pairs/2026-11-16T213017Z-c9f2/run.lisp.card.txt) |
| u00006e | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213017Z-eff8](../st/pairs/2026-11-16T213017Z-eff8/run.lisp.card.txt) |
| u0001cd | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213027Z-f918](../st/pairs/2026-11-16T213027Z-f918/run.lisp.card.txt) |
| u00007d | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213044Z-ebed](../st/pairs/2026-11-16T213044Z-ebed/run.lisp.card.txt) |
| u000072 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213044Z-eeea](../st/pairs/2026-11-16T213044Z-eeea/run.lisp.card.txt) |
| u000077 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213045Z-7deb](../st/pairs/2026-11-16T213045Z-7deb/run.lisp.card.txt) |
| u000a2a | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213054Z-9e0c](../st/pairs/2026-11-16T213054Z-9e0c/run.lisp.card.txt) |
| u0000b0 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213108Z-af73](../st/pairs/2026-11-16T213108Z-af73/run.lisp.card.txt) |
| u000076 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213109Z-4949](../st/pairs/2026-11-16T213109Z-4949/run.lisp.card.txt) |
| u00007b | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213111Z-b560](../st/pairs/2026-11-16T213111Z-b560/run.lisp.card.txt) |
| u000e45 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213121Z-1508](../st/pairs/2026-11-16T213121Z-1508/run.lisp.card.txt) |
| u00007a | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213135Z-0a17](../st/pairs/2026-11-16T213135Z-0a17/run.lisp.card.txt) |
| u0003b1 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213135Z-5353](../st/pairs/2026-11-16T213135Z-5353/run.lisp.card.txt) |
| u0000a0 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213137Z-a608](../st/pairs/2026-11-16T213137Z-a608/run.lisp.card.txt) |
| u00201d | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213146Z-6f96](../st/pairs/2026-11-16T213146Z-6f96/run.lisp.card.txt) |
| u00007e | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213200Z-6e80](../st/pairs/2026-11-16T213200Z-6e80/run.lisp.card.txt) |
| u000a33 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213200Z-f3f1](../st/pairs/2026-11-16T213200Z-f3f1/run.lisp.card.txt) |
| u000142 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213202Z-5999](../st/pairs/2026-11-16T213202Z-5999/run.lisp.card.txt) |
| u002206 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213211Z-a1c6](../st/pairs/2026-11-16T213211Z-a1c6/run.lisp.card.txt) |
| u00108e | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213225Z-30e9](../st/pairs/2026-11-16T213225Z-30e9/run.lisp.card.txt) |
| u0000b8 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213225Z-f9c2](../st/pairs/2026-11-16T213225Z-f9c2/run.lisp.card.txt) |
| u0009dd | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213227Z-4c1e](../st/pairs/2026-11-16T213227Z-4c1e/run.lisp.card.txt) |
| u0025cb | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213236Z-5477](../st/pairs/2026-11-16T213236Z-5477/run.lisp.card.txt) |
| u00058c | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213249Z-51cf](../st/pairs/2026-11-16T213249Z-51cf/run.lisp.card.txt) |
| u002033 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213250Z-ec08](../st/pairs/2026-11-16T213250Z-ec08/run.lisp.card.txt) |
| u000db3 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213252Z-994d](../st/pairs/2026-11-16T213252Z-994d/run.lisp.card.txt) |
| u0027ed | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213301Z-cf05](../st/pairs/2026-11-16T213301Z-cf05/run.lisp.card.txt) |
| u000a36 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213314Z-e1bb](../st/pairs/2026-11-16T213314Z-e1bb/run.lisp.card.txt) |
| u00249c | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213315Z-6e22](../st/pairs/2026-11-16T213315Z-6e22/run.lisp.card.txt) |
| u001b33 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213316Z-e40d](../st/pairs/2026-11-16T213316Z-e40d/run.lisp.card.txt) |
| u00abd0 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213325Z-d935](../st/pairs/2026-11-16T213325Z-d935/run.lisp.card.txt) |
| u002642 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213339Z-30d7](../st/pairs/2026-11-16T213339Z-30d7/run.lisp.card.txt) |
| u001a4c | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213339Z-9b86](../st/pairs/2026-11-16T213339Z-9b86/run.lisp.card.txt) |
| u002135 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213341Z-fcac](../st/pairs/2026-11-16T213341Z-fcac/run.lisp.card.txt) |
| u00ff71 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213350Z-bb0f](../st/pairs/2026-11-16T213350Z-bb0f/run.lisp.card.txt) |
| u0020c4 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213404Z-475f](../st/pairs/2026-11-16T213404Z-475f/run.lisp.card.txt) |
| u002986 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213405Z-63f6](../st/pairs/2026-11-16T213405Z-63f6/run.lisp.card.txt) |
| u0025c1 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213406Z-8549](../st/pairs/2026-11-16T213406Z-8549/run.lisp.card.txt) |
| u00ffda | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213415Z-b96f](../st/pairs/2026-11-16T213415Z-b96f/run.lisp.card.txt) |
| u002596 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213429Z-d1b6](../st/pairs/2026-11-16T213429Z-d1b6/run.lisp.card.txt) |
| u00ff64 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213430Z-7e62](../st/pairs/2026-11-16T213430Z-7e62/run.lisp.card.txt) |
| u0027e8 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213430Z-ef75](../st/pairs/2026-11-16T213430Z-ef75/run.lisp.card.txt) |
| u010ec9 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213440Z-8b45](../st/pairs/2026-11-16T213440Z-8b45/run.lisp.card.txt) |
| u00ff9f | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213455Z-94c9](../st/pairs/2026-11-16T213455Z-94c9/run.lisp.card.txt) |
| u00270d | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213455Z-99ce](../st/pairs/2026-11-16T213455Z-99ce/run.lisp.card.txt) |
| u00ab6c | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213456Z-f105](../st/pairs/2026-11-16T213456Z-f105/run.lisp.card.txt) |
| u012550 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213505Z-470b](../st/pairs/2026-11-16T213505Z-470b/run.lisp.card.txt) |
| u00a7dd | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213520Z-1f0f](../st/pairs/2026-11-16T213520Z-1f0f/run.lisp.card.txt) |
| u00ffe8 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213520Z-874d](../st/pairs/2026-11-16T213520Z-874d/run.lisp.card.txt) |
| u00ff6f | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213521Z-d8b7](../st/pairs/2026-11-16T213521Z-d8b7/run.lisp.card.txt) |
| u01d74e | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213530Z-c993](../st/pairs/2026-11-16T213530Z-c993/run.lisp.card.txt) |
| u00ffd7 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213545Z-5256](../st/pairs/2026-11-16T213545Z-5256/run.lisp.card.txt) |
| u011172 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213545Z-67d3](../st/pairs/2026-11-16T213545Z-67d3/run.lisp.card.txt) |
| u00ff66 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213545Z-adcb](../st/pairs/2026-11-16T213545Z-adcb/run.lisp.card.txt) |
| u01f3cb | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213555Z-2843](../st/pairs/2026-11-16T213555Z-2843/run.lisp.card.txt) |
| u00ffd2 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213609Z-6575](../st/pairs/2026-11-16T213609Z-6575/run.lisp.card.txt) |
| u016100 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213610Z-7bfd](../st/pairs/2026-11-16T213610Z-7bfd/run.lisp.card.txt) |
| u00ffee | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213610Z-d1ee](../st/pairs/2026-11-16T213610Z-d1ee/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN | <a href="../st/pairs/2026-11-16T213620Z-e2b5/run.lisp.evidence/2026-11-16T213620Z-e2b5/1/1/captures/wcwidth-spec-width-narrow--demo.png"><img src="../st/pairs/2026-11-16T213620Z-e2b5/run.lisp.evidence/2026-11-16T213620Z-e2b5/1/1/captures/wcwidth-spec-width-narrow--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T213620Z-e2b5](../st/pairs/2026-11-16T213620Z-e2b5/run.lisp.card.txt) |
| u00ffed | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213634Z-a247](../st/pairs/2026-11-16T213634Z-a247/run.lisp.card.txt) |
| u01247f | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213635Z-2d95](../st/pairs/2026-11-16T213635Z-2d95/run.lisp.card.txt) |
| u01e12c | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213635Z-7d39](../st/pairs/2026-11-16T213635Z-7d39/run.lisp.card.txt) |
| u01f67f | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213700Z-08e2](../st/pairs/2026-11-16T213700Z-08e2/run.lisp.card.txt) |
| u011a83 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213700Z-2a23](../st/pairs/2026-11-16T213700Z-2a23/run.lisp.card.txt) |
| u01cec0 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213701Z-1515](../st/pairs/2026-11-16T213701Z-1515/run.lisp.card.txt) |
| u016800 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213724Z-83b2](../st/pairs/2026-11-16T213724Z-83b2/run.lisp.card.txt) |
| u01f18d | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213726Z-7782](../st/pairs/2026-11-16T213726Z-7782/run.lisp.card.txt) |
| u01f093 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213750Z-2a16](../st/pairs/2026-11-16T213750Z-2a16/run.lisp.card.txt) |
| u01f7ff | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213751Z-8707](../st/pairs/2026-11-16T213751Z-8707/run.lisp.card.txt) |
| u01f7f1 | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213815Z-0d63](../st/pairs/2026-11-16T213815Z-0d63/run.lisp.card.txt) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · u01f1e6-01f1e7-01f1e8-01f1e9 | pass ×2 | Observed advance: 4 cells; mode 2027: UNKNOWN |  | [2026-11-16T213646Z-37f9](../st/pairs/2026-11-16T213646Z-37f9/run.lisp.card.txt) |
| u01f1e6 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213725Z-0aa7](../st/pairs/2026-11-16T213725Z-0aa7/run.lisp.card.txt) |
| u01f1ff | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213750Z-80bc](../st/pairs/2026-11-16T213750Z-80bc/run.lisp.card.txt) |
| u01f1e6-01f1e7-01f1e8 | fail ×2 | expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: UNKNOWN |  | [2026-11-16T213816Z-fb12](../st/pairs/2026-11-16T213816Z-fb12/run.lisp.card.txt) |
| u01f1e6-01f1e7 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T213841Z-5e92](../st/pairs/2026-11-16T213841Z-5e92/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN | <a href="../st/pairs/2026-11-16T213908Z-545e/run.lisp.evidence/2026-11-16T213908Z-545e/1/1/captures/wcwidth-spec-width-regional--demo.png"><img src="../st/pairs/2026-11-16T213908Z-545e/run.lisp.evidence/2026-11-16T213908Z-545e/1/1/captures/wcwidth-spec-width-regional--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T213908Z-545e](../st/pairs/2026-11-16T213908Z-545e/run.lisp.card.txt) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · u000c44 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213711Z-ade6](../st/pairs/2026-11-16T213711Z-ade6/run.lisp.card.txt) |
| u00a952 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213736Z-e4be](../st/pairs/2026-11-16T213736Z-e4be/run.lisp.card.txt) |
| u011082 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213801Z-7e4e](../st/pairs/2026-11-16T213801Z-7e4e/run.lisp.card.txt) |
| u000d02 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213815Z-8577](../st/pairs/2026-11-16T213815Z-8577/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN | <a href="../st/pairs/2026-11-16T213826Z-c1cf/run.lisp.evidence/2026-11-16T213826Z-c1cf/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png"><img src="../st/pairs/2026-11-16T213826Z-c1cf/run.lisp.evidence/2026-11-16T213826Z-c1cf/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T213826Z-c1cf](../st/pairs/2026-11-16T213826Z-c1cf/run.lisp.card.txt) |
| u00aaee | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213842Z-0a70](../st/pairs/2026-11-16T213842Z-0a70/run.lisp.card.txt) |
| u00093b | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213842Z-4ca0](../st/pairs/2026-11-16T213842Z-4ca0/run.lisp.card.txt) |
| u0110b7 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213908Z-5fd0](../st/pairs/2026-11-16T213908Z-5fd0/run.lisp.card.txt) |
| u001ba7 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213909Z-6ffa](../st/pairs/2026-11-16T213909Z-6ffa/run.lisp.card.txt) |
| u011002 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213935Z-0873](../st/pairs/2026-11-16T213935Z-0873/run.lisp.card.txt) |
| u00102c | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213936Z-8847](../st/pairs/2026-11-16T213936Z-8847/run.lisp.card.txt) |
| u0119d1 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214001Z-86cc](../st/pairs/2026-11-16T214001Z-86cc/run.lisp.card.txt) |
| u00abe9 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214002Z-0510](../st/pairs/2026-11-16T214002Z-0510/run.lisp.card.txt) |
| u0116b6 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214028Z-7a35](../st/pairs/2026-11-16T214028Z-7a35/run.lisp.card.txt) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · demo | fail · visual-unconfirmed ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: UNKNOWN | <a href="../st/pairs/2026-11-16T200500Z-1c8b/run.lisp.evidence/2026-11-16T200500Z-1c8b/1/1/captures/wcwidth-spec-width-vs15--demo.png"><img src="../st/pairs/2026-11-16T200500Z-1c8b/run.lisp.evidence/2026-11-16T200500Z-1c8b/1/1/captures/wcwidth-spec-width-vs15--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T200500Z-1c8b](../st/pairs/2026-11-16T200500Z-1c8b/run.lisp.card.txt) |
| u002764-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213854Z-3b57](../st/pairs/2026-11-16T213854Z-3b57/run.lisp.card.txt) |
| u000041-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213934Z-3ddb](../st/pairs/2026-11-16T213934Z-3ddb/run.lisp.card.txt) |
| u01f600-00fe0e | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214001Z-31a5](../st/pairs/2026-11-16T214001Z-31a5/run.lisp.card.txt) |
| u00263a-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214028Z-6f05](../st/pairs/2026-11-16T214028Z-6f05/run.lisp.card.txt) |
| u00231a-00fe0e | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214056Z-dbc8](../st/pairs/2026-11-16T214056Z-dbc8/run.lisp.card.txt) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · u00263a-00fe0f | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213920Z-fe94](../st/pairs/2026-11-16T213920Z-fe94/run.lisp.card.txt) |
| u002764-00fe0f | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214028Z-9450](../st/pairs/2026-11-16T214028Z-9450/run.lisp.card.txt) |
| u00231a-00fe0f | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214056Z-3590](../st/pairs/2026-11-16T214056Z-3590/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN | <a href="../st/pairs/2026-11-16T214123Z-5691/run.lisp.evidence/2026-11-16T214123Z-5691/1/1/captures/wcwidth-spec-width-vs16--demo.png"><img src="../st/pairs/2026-11-16T214123Z-5691/run.lisp.evidence/2026-11-16T214123Z-5691/1/1/captures/wcwidth-spec-width-vs16--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T214123Z-5691](../st/pairs/2026-11-16T214123Z-5691/run.lisp.card.txt) |
| u000041-00fe0f | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214124Z-b770](../st/pairs/2026-11-16T214124Z-b770/run.lisp.card.txt) |
| u01f600-00fe0f | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214155Z-b097](../st/pairs/2026-11-16T214155Z-b097/run.lisp.card.txt) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · u00274e | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T213946Z-737e](../st/pairs/2026-11-16T213946Z-737e/run.lisp.card.txt) |
| u00ff05 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214012Z-fdbd](../st/pairs/2026-11-16T214012Z-fdbd/run.lisp.card.txt) |
| u00ff3d | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214039Z-8d65](../st/pairs/2026-11-16T214039Z-8d65/run.lisp.card.txt) |
| u003015 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214056Z-b2f4](../st/pairs/2026-11-16T214056Z-b2f4/run.lisp.card.txt) |
| u00ff5d | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214108Z-4dbd](../st/pairs/2026-11-16T214108Z-4dbd/run.lisp.card.txt) |
| u00ff0d | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214123Z-c4f1](../st/pairs/2026-11-16T214123Z-c4f1/run.lisp.card.txt) |
| u018d80 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214135Z-2277](../st/pairs/2026-11-16T214135Z-2277/run.lisp.card.txt) |
| u00ff41 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214153Z-2be8](../st/pairs/2026-11-16T214153Z-2be8/run.lisp.card.txt) |
| u00a016 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214155Z-0d66](../st/pairs/2026-11-16T214155Z-0d66/run.lisp.card.txt) |
| u01f248 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214205Z-1589](../st/pairs/2026-11-16T214205Z-1589/run.lisp.card.txt) |
| u00ffe2 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214222Z-d668](../st/pairs/2026-11-16T214222Z-d668/run.lisp.card.txt) |
| u00ff21 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214224Z-f18c](../st/pairs/2026-11-16T214224Z-f18c/run.lisp.card.txt) |
| u0031ef | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214226Z-b6f7](../st/pairs/2026-11-16T214226Z-b6f7/run.lisp.card.txt) |
| u01f54b | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214235Z-8a40](../st/pairs/2026-11-16T214235Z-8a40/run.lisp.card.txt) |
| u01aff0 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214251Z-d039](../st/pairs/2026-11-16T214251Z-d039/run.lisp.card.txt) |
| u00ff1f | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214253Z-aa96](../st/pairs/2026-11-16T214253Z-aa96/run.lisp.card.txt) |
| u00ff5c | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214253Z-cc0a](../st/pairs/2026-11-16T214253Z-cc0a/run.lisp.card.txt) |
| u01f6b4 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214304Z-3a34](../st/pairs/2026-11-16T214304Z-3a34/run.lisp.card.txt) |
| u01f3c4 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214318Z-871f](../st/pairs/2026-11-16T214318Z-871f/run.lisp.card.txt) |
| u00ff5a | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214319Z-883d](../st/pairs/2026-11-16T214319Z-883d/run.lisp.card.txt) |
| u00ffe6 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214319Z-9b06](../st/pairs/2026-11-16T214319Z-9b06/run.lisp.card.txt) |
| u01f939 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214329Z-2146](../st/pairs/2026-11-16T214329Z-2146/run.lisp.card.txt) |
| u01f595 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214345Z-510a](../st/pairs/2026-11-16T214345Z-510a/run.lisp.card.txt) |
| u01d300 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214346Z-0c18](../st/pairs/2026-11-16T214346Z-0c18/run.lisp.card.txt) |
| u00ffe3 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214346Z-cb37](../st/pairs/2026-11-16T214346Z-cb37/run.lisp.card.txt) |
| u01fa8c | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214357Z-efc1](../st/pairs/2026-11-16T214357Z-efc1/run.lisp.card.txt) |
| u01f6d8 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214414Z-848a](../st/pairs/2026-11-16T214414Z-848a/run.lisp.card.txt) |
| u01f48f | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214414Z-bcfa](../st/pairs/2026-11-16T214414Z-bcfa/run.lisp.card.txt) |
| u01aff5 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214415Z-383c](../st/pairs/2026-11-16T214415Z-383c/run.lisp.card.txt) |
| u01fae8 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214426Z-6d0e](../st/pairs/2026-11-16T214426Z-6d0e/run.lisp.card.txt) |
| u01f945 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214442Z-0b49](../st/pairs/2026-11-16T214442Z-0b49/run.lisp.card.txt) |
| u01f6a3 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214442Z-a0c3](../st/pairs/2026-11-16T214442Z-a0c3/run.lisp.card.txt) |
| u01f3c7 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214443Z-7023](../st/pairs/2026-11-16T214443Z-7023/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN | <a href="../st/pairs/2026-11-16T214454Z-8892/run.lisp.evidence/2026-11-16T214454Z-8892/1/1/captures/wcwidth-spec-width-wide--demo.png"><img src="../st/pairs/2026-11-16T214454Z-8892/run.lisp.evidence/2026-11-16T214454Z-8892/1/1/captures/wcwidth-spec-width-wide--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T214454Z-8892](../st/pairs/2026-11-16T214454Z-8892/run.lisp.card.txt) |
| u01fa8d | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214509Z-39ce](../st/pairs/2026-11-16T214509Z-39ce/run.lisp.card.txt) |
| u01f919 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214509Z-4660](../st/pairs/2026-11-16T214509Z-4660/run.lisp.card.txt) |
| u01f645 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214510Z-b415](../st/pairs/2026-11-16T214510Z-b415/run.lisp.card.txt) |
| u01faeb | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214536Z-5dcc](../st/pairs/2026-11-16T214536Z-5dcc/run.lisp.card.txt) |
| u01fa8b | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214536Z-aacf](../st/pairs/2026-11-16T214536Z-aacf/run.lisp.card.txt) |
| u01f6d9 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214536Z-c825](../st/pairs/2026-11-16T214536Z-c825/run.lisp.card.txt) |
| u01fadd | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214603Z-c838](../st/pairs/2026-11-16T214603Z-c838/run.lisp.card.txt) |
| u01f9b9 | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214603Z-daa2](../st/pairs/2026-11-16T214603Z-daa2/run.lisp.card.txt) |
| u01fafa | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214629Z-1dca](../st/pairs/2026-11-16T214629Z-1dca/run.lisp.card.txt) |
| u01facc | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214629Z-a27a](../st/pairs/2026-11-16T214629Z-a27a/run.lisp.card.txt) |
| u01faf9 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214657Z-f177](../st/pairs/2026-11-16T214657Z-f177/run.lisp.card.txt) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · u01f469-00200d-01f4bb | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: UNKNOWN |  | [2026-11-16T214603Z-9bb5](../st/pairs/2026-11-16T214603Z-9bb5/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: UNKNOWN | <a href="../st/pairs/2026-11-16T214725Z-d4f5/run.lisp.evidence/2026-11-16T214725Z-d4f5/1/1/captures/wcwidth-spec-width-zwj--demo.png"><img src="../st/pairs/2026-11-16T214725Z-d4f5/run.lisp.evidence/2026-11-16T214725Z-d4f5/1/1/captures/wcwidth-spec-width-zwj--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T214725Z-d4f5](../st/pairs/2026-11-16T214725Z-d4f5/run.lisp.card.txt) |
