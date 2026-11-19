# alacritty--wcwidth-spec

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
| wcwidth-spec | EAW:H | 10 / 11 | 11 / 11 |
| wcwidth-spec | EAW:N | 12 / 12 | 12 / 12 |
| wcwidth-spec | EAW:Na | 12 / 12 | 12 / 12 |
| wcwidth-spec | EAW:W | 11 / 11 | 11 / 11 |
| wcwidth-spec | Emoji-18.0 | 0 / 9 | 9 / 9 |
| wcwidth-spec | Emoji\_Modifier | 2 / 2 | 2 / 2 |
| wcwidth-spec | Emoji\_Modifier\_Base | 12 / 12 | 12 / 12 |
| wcwidth-spec | GC:Cf | 0 / 1 | 1 / 1 |
| wcwidth-spec | GC:Mc | 0 / 12 | 12 / 12 |
| wcwidth-spec | GC:Me | 9 / 9 | 9 / 9 |
| wcwidth-spec | GC:Mn | 12 / 12 | 12 / 12 |
| wcwidth-spec | ISC:Consonant | 12 / 12 | 12 / 12 |
| wcwidth-spec | ISC:Virama | 12 / 12 | 12 / 12 |
| wcwidth-spec | base-mark | 1 / 1 | 1 / 1 |
| wcwidth-spec | boundary | 9 / 11 | 11 / 11 |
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
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · u0000ad | fail ×2 | expected Expected advance: 1 cells; Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T101555Z-ac62](../alacritty/pairs/2026-11-17T101555Z-ac62/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 1 cells; Observed advance: 0 cells; mode 2027: 0 | <a href="../alacritty/pairs/2026-11-17T101732Z-131f/run.lisp.evidence/2026-11-17T101732Z-131f/1/1/captures/wcwidth-spec-width-exceptions--demo.png"><img src="../alacritty/pairs/2026-11-17T101732Z-131f/run.lisp.evidence/2026-11-17T101732Z-131f/1/1/captures/wcwidth-spec-width-exceptions--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T101732Z-131f](../alacritty/pairs/2026-11-17T101732Z-131f/run.lisp.card.txt) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../alacritty/pairs/2026-11-16T201112Z-16ab/run.lisp.evidence/2026-11-16T201112Z-16ab/1/1/captures/wcwidth-spec-width-hangul--demo.png"><img src="../alacritty/pairs/2026-11-16T201112Z-16ab/run.lisp.evidence/2026-11-16T201112Z-16ab/1/1/captures/wcwidth-spec-width-hangul--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T201112Z-16ab](../alacritty/pairs/2026-11-16T201112Z-16ab/run.lisp.card.txt) |
| u00d7b0 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201112Z-2b27](../alacritty/pairs/2026-11-16T201112Z-2b27/run.lisp.card.txt) |
| u0011ff | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201112Z-433c](../alacritty/pairs/2026-11-16T201112Z-433c/run.lisp.card.txt) |
| u001160 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201112Z-5a38](../alacritty/pairs/2026-11-16T201112Z-5a38/run.lisp.card.txt) |
| u001100-001161-0011a8 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T101821Z-b9e7](../alacritty/pairs/2026-11-17T101821Z-b9e7/run.lisp.card.txt) |
| u00115f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T101844Z-18e5](../alacritty/pairs/2026-11-17T101844Z-18e5/run.lisp.card.txt) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · u000915-00093e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201200Z-7aaa](../alacritty/pairs/2026-11-16T201200Z-7aaa/run.lisp.card.txt) |
| u000915-00093c-00094d-00200d-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201200Z-b723](../alacritty/pairs/2026-11-16T201200Z-b723/run.lisp.card.txt) |
| u000915-00093c-00093e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201201Z-6b87](../alacritty/pairs/2026-11-16T201201Z-6b87/run.lisp.card.txt) |
| u000915-00094d-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201202Z-9e7c](../alacritty/pairs/2026-11-16T201202Z-9e7c/run.lisp.card.txt) |
| u000c95-000ccd-000c95 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201226Z-820a](../alacritty/pairs/2026-11-16T201226Z-820a/run.lisp.card.txt) |
| u000b95-000bcd-000b95 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201226Z-a5de](../alacritty/pairs/2026-11-16T201226Z-a5de/run.lisp.card.txt) |
| u000915-00094d-00200c-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201226Z-cd31](../alacritty/pairs/2026-11-16T201226Z-cd31/run.lisp.card.txt) |
| u000d9a-000dca-000d9a | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201228Z-cfcc](../alacritty/pairs/2026-11-16T201228Z-cfcc/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../alacritty/pairs/2026-11-17T101619Z-4152/run.lisp.evidence/2026-11-17T101619Z-4152/1/1/captures/wcwidth-spec-width-indic--demo.png"><img src="../alacritty/pairs/2026-11-17T101619Z-4152/run.lisp.evidence/2026-11-17T101619Z-4152/1/1/captures/wcwidth-spec-width-indic--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T101619Z-4152](../alacritty/pairs/2026-11-17T101619Z-4152/run.lisp.card.txt) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · u000670 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201325Z-2aef](../alacritty/pairs/2026-11-16T201325Z-2aef/run.lisp.card.txt) |
| u000489 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201326Z-624c](../alacritty/pairs/2026-11-16T201326Z-624c/run.lisp.card.txt) |
| u0009cd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201327Z-50ef](../alacritty/pairs/2026-11-16T201327Z-50ef/run.lisp.card.txt) |
| u000488 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201327Z-e129](../alacritty/pairs/2026-11-16T201327Z-e129/run.lisp.card.txt) |
| u000bcd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201356Z-25c8](../alacritty/pairs/2026-11-16T201356Z-25c8/run.lisp.card.txt) |
| u000acd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201357Z-89fc](../alacritty/pairs/2026-11-16T201357Z-89fc/run.lisp.card.txt) |
| u000c4d | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201357Z-b482](../alacritty/pairs/2026-11-16T201357Z-b482/run.lisp.card.txt) |
| u000b63 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201357Z-e220](../alacritty/pairs/2026-11-16T201357Z-e220/run.lisp.card.txt) |
| u000d4d | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201428Z-15a3](../alacritty/pairs/2026-11-16T201428Z-15a3/run.lisp.card.txt) |
| u001086 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201428Z-6d86](../alacritty/pairs/2026-11-16T201428Z-6d86/run.lisp.card.txt) |
| u000d41 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201428Z-8bea](../alacritty/pairs/2026-11-16T201428Z-8bea/run.lisp.card.txt) |
| u001074 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201428Z-acbb](../alacritty/pairs/2026-11-16T201428Z-acbb/run.lisp.card.txt) |
| u001752 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201457Z-2e4f](../alacritty/pairs/2026-11-16T201457Z-2e4f/run.lisp.card.txt) |
| u001ade | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201457Z-30d5](../alacritty/pairs/2026-11-16T201457Z-30d5/run.lisp.card.txt) |
| u001aec | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201457Z-56f7](../alacritty/pairs/2026-11-16T201457Z-56f7/run.lisp.card.txt) |
| u001abe | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201457Z-b0ab](../alacritty/pairs/2026-11-16T201457Z-b0ab/run.lisp.card.txt) |
| u001dff | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201526Z-278a](../alacritty/pairs/2026-11-16T201526Z-278a/run.lisp.card.txt) |
| u0020dd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201526Z-ae39](../alacritty/pairs/2026-11-16T201526Z-ae39/run.lisp.card.txt) |
| u0020e0 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201527Z-7c42](../alacritty/pairs/2026-11-16T201527Z-7c42/run.lisp.card.txt) |
| u001b73 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201527Z-8d9f](../alacritty/pairs/2026-11-16T201527Z-8d9f/run.lisp.card.txt) |
| u00a670 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201555Z-059d](../alacritty/pairs/2026-11-16T201555Z-059d/run.lisp.card.txt) |
| u0020e4 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201555Z-aa62](../alacritty/pairs/2026-11-16T201555Z-aa62/run.lisp.card.txt) |
| u0020e2 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201556Z-67da](../alacritty/pairs/2026-11-16T201556Z-67da/run.lisp.card.txt) |
| u00a672 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201556Z-cac0](../alacritty/pairs/2026-11-16T201556Z-cac0/run.lisp.card.txt) |
| u010a06 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201624Z-3d8d](../alacritty/pairs/2026-11-16T201624Z-3d8d/run.lisp.card.txt) |
| u011046 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201624Z-428e](../alacritty/pairs/2026-11-16T201624Z-428e/run.lisp.card.txt) |
| u0110b9 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201624Z-673b](../alacritty/pairs/2026-11-16T201624Z-673b/run.lisp.card.txt) |
| u00a8c4 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201624Z-d484](../alacritty/pairs/2026-11-16T201624Z-d484/run.lisp.card.txt) |
| u011839 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201652Z-1fc0](../alacritty/pairs/2026-11-16T201652Z-1fc0/run.lisp.card.txt) |
| u011442 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201652Z-9030](../alacritty/pairs/2026-11-16T201652Z-9030/run.lisp.card.txt) |
| u011301 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201652Z-b5c6](../alacritty/pairs/2026-11-16T201652Z-b5c6/run.lisp.card.txt) |
| u0114c2 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201652Z-de42](../alacritty/pairs/2026-11-16T201652Z-de42/run.lisp.card.txt) |
| u011df0 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201720Z-6b31](../alacritty/pairs/2026-11-16T201720Z-6b31/run.lisp.card.txt) |
| u01da3b | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201720Z-9795](../alacritty/pairs/2026-11-16T201720Z-9795/run.lisp.card.txt) |
| u011cb2 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201720Z-dadc](../alacritty/pairs/2026-11-16T201720Z-dadc/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../alacritty/pairs/2026-11-16T201753Z-c6e0/run.lisp.evidence/2026-11-16T201753Z-c6e0/1/1/captures/wcwidth-spec-width-marks--demo.png"><img src="../alacritty/pairs/2026-11-16T201753Z-c6e0/run.lisp.evidence/2026-11-16T201753Z-c6e0/1/1/captures/wcwidth-spec-width-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T201753Z-c6e0](../alacritty/pairs/2026-11-16T201753Z-c6e0/run.lisp.card.txt) |
| latin-combining-acute | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T101644Z-b2ab](../alacritty/pairs/2026-11-17T101644Z-b2ab/run.lisp.card.txt) |
| u000061-000301-000308 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T101708Z-98ea](../alacritty/pairs/2026-11-17T101708Z-98ea/run.lisp.card.txt) |
| u000301 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T101757Z-33df](../alacritty/pairs/2026-11-17T101757Z-33df/run.lisp.card.txt) |
| u01e08f | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T101908Z-df34](../alacritty/pairs/2026-11-17T101908Z-df34/run.lisp.card.txt) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · u01f3ff | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201739Z-132d](../alacritty/pairs/2026-11-16T201739Z-132d/run.lisp.card.txt) |
| u000041-01f3fb | pass ×2 | Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-16T201752Z-76cd](../alacritty/pairs/2026-11-16T201752Z-76cd/run.lisp.card.txt) |
| u01f3fb | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201752Z-aac0](../alacritty/pairs/2026-11-16T201752Z-aac0/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../alacritty/pairs/2026-11-16T201821Z-bc90/run.lisp.evidence/2026-11-16T201821Z-bc90/1/1/captures/wcwidth-spec-width-modifiers--demo.png"><img src="../alacritty/pairs/2026-11-16T201821Z-bc90/run.lisp.evidence/2026-11-16T201821Z-bc90/1/1/captures/wcwidth-spec-width-modifiers--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T201821Z-bc90](../alacritty/pairs/2026-11-16T201821Z-bc90/run.lisp.card.txt) |
| u01f44d-01f3fb | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-16T201823Z-76c4](../alacritty/pairs/2026-11-16T201823Z-76c4/run.lisp.card.txt) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · u000021 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201807Z-07b7](../alacritty/pairs/2026-11-16T201807Z-07b7/run.lisp.card.txt) |
| u000020 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201821Z-e43e](../alacritty/pairs/2026-11-16T201821Z-e43e/run.lisp.card.txt) |
| u000025 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201836Z-24d2](../alacritty/pairs/2026-11-16T201836Z-24d2/run.lisp.card.txt) |
| u000024 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201850Z-fb90](../alacritty/pairs/2026-11-16T201850Z-fb90/run.lisp.card.txt) |
| u000022 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201852Z-8801](../alacritty/pairs/2026-11-16T201852Z-8801/run.lisp.card.txt) |
| u000023 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201852Z-e2ae](../alacritty/pairs/2026-11-16T201852Z-e2ae/run.lisp.card.txt) |
| u000029 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201905Z-eb8c](../alacritty/pairs/2026-11-16T201905Z-eb8c/run.lisp.card.txt) |
| u000028 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201919Z-fa2d](../alacritty/pairs/2026-11-16T201919Z-fa2d/run.lisp.card.txt) |
| u000027 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201920Z-8c2f](../alacritty/pairs/2026-11-16T201920Z-8c2f/run.lisp.card.txt) |
| u000026 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201920Z-d8f9](../alacritty/pairs/2026-11-16T201920Z-d8f9/run.lisp.card.txt) |
| u00002d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201931Z-e914](../alacritty/pairs/2026-11-16T201931Z-e914/run.lisp.card.txt) |
| u00002a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201946Z-94c6](../alacritty/pairs/2026-11-16T201946Z-94c6/run.lisp.card.txt) |
| u00002c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201946Z-a630](../alacritty/pairs/2026-11-16T201946Z-a630/run.lisp.card.txt) |
| u00002b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201947Z-bcb1](../alacritty/pairs/2026-11-16T201947Z-bcb1/run.lisp.card.txt) |
| u000031 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201957Z-d71b](../alacritty/pairs/2026-11-16T201957Z-d71b/run.lisp.card.txt) |
| u000030 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202012Z-1b65](../alacritty/pairs/2026-11-16T202012Z-1b65/run.lisp.card.txt) |
| u00002f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202012Z-c6b2](../alacritty/pairs/2026-11-16T202012Z-c6b2/run.lisp.card.txt) |
| u00002e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202012Z-f46b](../alacritty/pairs/2026-11-16T202012Z-f46b/run.lisp.card.txt) |
| u000035 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202023Z-2344](../alacritty/pairs/2026-11-16T202023Z-2344/run.lisp.card.txt) |
| u000033 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202038Z-5bb1](../alacritty/pairs/2026-11-16T202038Z-5bb1/run.lisp.card.txt) |
| u000032 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202038Z-cb66](../alacritty/pairs/2026-11-16T202038Z-cb66/run.lisp.card.txt) |
| u000034 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202038Z-d6a9](../alacritty/pairs/2026-11-16T202038Z-d6a9/run.lisp.card.txt) |
| u000039 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202049Z-b62d](../alacritty/pairs/2026-11-16T202049Z-b62d/run.lisp.card.txt) |
| u000036 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202104Z-0e4f](../alacritty/pairs/2026-11-16T202104Z-0e4f/run.lisp.card.txt) |
| u000037 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202104Z-4395](../alacritty/pairs/2026-11-16T202104Z-4395/run.lisp.card.txt) |
| u000038 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202104Z-ed0d](../alacritty/pairs/2026-11-16T202104Z-ed0d/run.lisp.card.txt) |
| u00003d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202115Z-1336](../alacritty/pairs/2026-11-16T202115Z-1336/run.lisp.card.txt) |
| u00003a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202130Z-525f](../alacritty/pairs/2026-11-16T202130Z-525f/run.lisp.card.txt) |
| u00003c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202130Z-9d66](../alacritty/pairs/2026-11-16T202130Z-9d66/run.lisp.card.txt) |
| u00003b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202130Z-bec9](../alacritty/pairs/2026-11-16T202130Z-bec9/run.lisp.card.txt) |
| u000041 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202141Z-91c7](../alacritty/pairs/2026-11-16T202141Z-91c7/run.lisp.card.txt) |
| u000040 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202156Z-a78b](../alacritty/pairs/2026-11-16T202156Z-a78b/run.lisp.card.txt) |
| u00003f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202156Z-dc71](../alacritty/pairs/2026-11-16T202156Z-dc71/run.lisp.card.txt) |
| u00003e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202156Z-e6f1](../alacritty/pairs/2026-11-16T202156Z-e6f1/run.lisp.card.txt) |
| u000045 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202207Z-60a2](../alacritty/pairs/2026-11-16T202207Z-60a2/run.lisp.card.txt) |
| u000042 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202222Z-088a](../alacritty/pairs/2026-11-16T202222Z-088a/run.lisp.card.txt) |
| u000043 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202222Z-84c6](../alacritty/pairs/2026-11-16T202222Z-84c6/run.lisp.card.txt) |
| u000044 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202222Z-e5aa](../alacritty/pairs/2026-11-16T202222Z-e5aa/run.lisp.card.txt) |
| u000049 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202233Z-8800](../alacritty/pairs/2026-11-16T202233Z-8800/run.lisp.card.txt) |
| u000048 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202248Z-9286](../alacritty/pairs/2026-11-16T202248Z-9286/run.lisp.card.txt) |
| u000047 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202248Z-ab19](../alacritty/pairs/2026-11-16T202248Z-ab19/run.lisp.card.txt) |
| u000046 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202248Z-ddbf](../alacritty/pairs/2026-11-16T202248Z-ddbf/run.lisp.card.txt) |
| u00004d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202258Z-6e20](../alacritty/pairs/2026-11-16T202258Z-6e20/run.lisp.card.txt) |
| u00004c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202314Z-6407](../alacritty/pairs/2026-11-16T202314Z-6407/run.lisp.card.txt) |
| u00004b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202314Z-99fb](../alacritty/pairs/2026-11-16T202314Z-99fb/run.lisp.card.txt) |
| u00004a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202314Z-b921](../alacritty/pairs/2026-11-16T202314Z-b921/run.lisp.card.txt) |
| u000051 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202324Z-f56c](../alacritty/pairs/2026-11-16T202324Z-f56c/run.lisp.card.txt) |
| u00004e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202339Z-1fb7](../alacritty/pairs/2026-11-16T202339Z-1fb7/run.lisp.card.txt) |
| u000050 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202339Z-d9ab](../alacritty/pairs/2026-11-16T202339Z-d9ab/run.lisp.card.txt) |
| u00004f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202339Z-ea0a](../alacritty/pairs/2026-11-16T202339Z-ea0a/run.lisp.card.txt) |
| u000055 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202349Z-f4f8](../alacritty/pairs/2026-11-16T202349Z-f4f8/run.lisp.card.txt) |
| u000053 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202405Z-bfb8](../alacritty/pairs/2026-11-16T202405Z-bfb8/run.lisp.card.txt) |
| u000052 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202405Z-ca13](../alacritty/pairs/2026-11-16T202405Z-ca13/run.lisp.card.txt) |
| u000054 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202405Z-da5a](../alacritty/pairs/2026-11-16T202405Z-da5a/run.lisp.card.txt) |
| u000059 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202415Z-605f](../alacritty/pairs/2026-11-16T202415Z-605f/run.lisp.card.txt) |
| u000056 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202431Z-8b3b](../alacritty/pairs/2026-11-16T202431Z-8b3b/run.lisp.card.txt) |
| u000057 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202431Z-ab43](../alacritty/pairs/2026-11-16T202431Z-ab43/run.lisp.card.txt) |
| u000058 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202431Z-de7c](../alacritty/pairs/2026-11-16T202431Z-de7c/run.lisp.card.txt) |
| u00005d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202441Z-e960](../alacritty/pairs/2026-11-16T202441Z-e960/run.lisp.card.txt) |
| u00005c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202457Z-8d12](../alacritty/pairs/2026-11-16T202457Z-8d12/run.lisp.card.txt) |
| u00005a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202457Z-bf39](../alacritty/pairs/2026-11-16T202457Z-bf39/run.lisp.card.txt) |
| u00005b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202457Z-dab9](../alacritty/pairs/2026-11-16T202457Z-dab9/run.lisp.card.txt) |
| u000061 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202507Z-29d9](../alacritty/pairs/2026-11-16T202507Z-29d9/run.lisp.card.txt) |
| u00005f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202523Z-7260](../alacritty/pairs/2026-11-16T202523Z-7260/run.lisp.card.txt) |
| u00005e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202523Z-8c50](../alacritty/pairs/2026-11-16T202523Z-8c50/run.lisp.card.txt) |
| u000060 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202523Z-e3e0](../alacritty/pairs/2026-11-16T202523Z-e3e0/run.lisp.card.txt) |
| u000065 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202532Z-6598](../alacritty/pairs/2026-11-16T202532Z-6598/run.lisp.card.txt) |
| u000063 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202549Z-1cd1](../alacritty/pairs/2026-11-16T202549Z-1cd1/run.lisp.card.txt) |
| u000062 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202549Z-3f73](../alacritty/pairs/2026-11-16T202549Z-3f73/run.lisp.card.txt) |
| u000064 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202549Z-5a8d](../alacritty/pairs/2026-11-16T202549Z-5a8d/run.lisp.card.txt) |
| u000069 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202558Z-0029](../alacritty/pairs/2026-11-16T202558Z-0029/run.lisp.card.txt) |
| u000068 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202615Z-bbce](../alacritty/pairs/2026-11-16T202615Z-bbce/run.lisp.card.txt) |
| u000067 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202615Z-c13c](../alacritty/pairs/2026-11-16T202615Z-c13c/run.lisp.card.txt) |
| u000066 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202615Z-d3a0](../alacritty/pairs/2026-11-16T202615Z-d3a0/run.lisp.card.txt) |
| u00006d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202624Z-1025](../alacritty/pairs/2026-11-16T202624Z-1025/run.lisp.card.txt) |
| u00006c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202640Z-dc8a](../alacritty/pairs/2026-11-16T202640Z-dc8a/run.lisp.card.txt) |
| u00006b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202641Z-943c](../alacritty/pairs/2026-11-16T202641Z-943c/run.lisp.card.txt) |
| u00006a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202641Z-ab5e](../alacritty/pairs/2026-11-16T202641Z-ab5e/run.lisp.card.txt) |
| u000071 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202649Z-dc71](../alacritty/pairs/2026-11-16T202649Z-dc71/run.lisp.card.txt) |
| u00006e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202706Z-677a](../alacritty/pairs/2026-11-16T202706Z-677a/run.lisp.card.txt) |
| u00006f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202706Z-cd0b](../alacritty/pairs/2026-11-16T202706Z-cd0b/run.lisp.card.txt) |
| u000070 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202706Z-e9df](../alacritty/pairs/2026-11-16T202706Z-e9df/run.lisp.card.txt) |
| u000075 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202715Z-bd0b](../alacritty/pairs/2026-11-16T202715Z-bd0b/run.lisp.card.txt) |
| u000074 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202732Z-f0b9](../alacritty/pairs/2026-11-16T202732Z-f0b9/run.lisp.card.txt) |
| u000072 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202733Z-941a](../alacritty/pairs/2026-11-16T202733Z-941a/run.lisp.card.txt) |
| u000073 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202733Z-e7e6](../alacritty/pairs/2026-11-16T202733Z-e7e6/run.lisp.card.txt) |
| u000079 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202742Z-3ebd](../alacritty/pairs/2026-11-16T202742Z-3ebd/run.lisp.card.txt) |
| u000078 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202759Z-1350](../alacritty/pairs/2026-11-16T202759Z-1350/run.lisp.card.txt) |
| u000076 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202759Z-79a5](../alacritty/pairs/2026-11-16T202759Z-79a5/run.lisp.card.txt) |
| u000077 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202759Z-f0e1](../alacritty/pairs/2026-11-16T202759Z-f0e1/run.lisp.card.txt) |
| u00007d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202809Z-aee4](../alacritty/pairs/2026-11-16T202809Z-aee4/run.lisp.card.txt) |
| u00007b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202826Z-0da4](../alacritty/pairs/2026-11-16T202826Z-0da4/run.lisp.card.txt) |
| u00007c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202826Z-1afb](../alacritty/pairs/2026-11-16T202826Z-1afb/run.lisp.card.txt) |
| u00007a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202827Z-8d84](../alacritty/pairs/2026-11-16T202827Z-8d84/run.lisp.card.txt) |
| u0000b0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202835Z-bfb2](../alacritty/pairs/2026-11-16T202835Z-bfb2/run.lisp.card.txt) |
| u0000a0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202853Z-4f8d](../alacritty/pairs/2026-11-16T202853Z-4f8d/run.lisp.card.txt) |
| u0000aa | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202853Z-b7dd](../alacritty/pairs/2026-11-16T202853Z-b7dd/run.lisp.card.txt) |
| u00007e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202853Z-ffdc](../alacritty/pairs/2026-11-16T202853Z-ffdc/run.lisp.card.txt) |
| u0003b1 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202902Z-6a36](../alacritty/pairs/2026-11-16T202902Z-6a36/run.lisp.card.txt) |
| u0001cd | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202919Z-b5a3](../alacritty/pairs/2026-11-16T202919Z-b5a3/run.lisp.card.txt) |
| u0000b8 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202920Z-2394](../alacritty/pairs/2026-11-16T202920Z-2394/run.lisp.card.txt) |
| u000142 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202920Z-e31b](../alacritty/pairs/2026-11-16T202920Z-e31b/run.lisp.card.txt) |
| u000a33 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202928Z-0f20](../alacritty/pairs/2026-11-16T202928Z-0f20/run.lisp.card.txt) |
| u000a2a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202946Z-1bc2](../alacritty/pairs/2026-11-16T202946Z-1bc2/run.lisp.card.txt) |
| u00058c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202947Z-6e0f](../alacritty/pairs/2026-11-16T202947Z-6e0f/run.lisp.card.txt) |
| u0009dd | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202947Z-9ef2](../alacritty/pairs/2026-11-16T202947Z-9ef2/run.lisp.card.txt) |
| u00108e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202955Z-48a4](../alacritty/pairs/2026-11-16T202955Z-48a4/run.lisp.card.txt) |
| u000db3 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203013Z-1e2f](../alacritty/pairs/2026-11-16T203013Z-1e2f/run.lisp.card.txt) |
| u000e45 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203013Z-c6ab](../alacritty/pairs/2026-11-16T203013Z-c6ab/run.lisp.card.txt) |
| u000a36 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203014Z-28c4](../alacritty/pairs/2026-11-16T203014Z-28c4/run.lisp.card.txt) |
| u002033 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203021Z-3f27](../alacritty/pairs/2026-11-16T203021Z-3f27/run.lisp.card.txt) |
| u001b33 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203040Z-56b7](../alacritty/pairs/2026-11-16T203040Z-56b7/run.lisp.card.txt) |
| u00201d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203040Z-7a84](../alacritty/pairs/2026-11-16T203040Z-7a84/run.lisp.card.txt) |
| u001a4c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203040Z-8e46](../alacritty/pairs/2026-11-16T203040Z-8e46/run.lisp.card.txt) |
| u00249c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203048Z-8b18](../alacritty/pairs/2026-11-16T203048Z-8b18/run.lisp.card.txt) |
| u002206 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203106Z-4351](../alacritty/pairs/2026-11-16T203106Z-4351/run.lisp.card.txt) |
| u0020c4 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203106Z-e2b4](../alacritty/pairs/2026-11-16T203106Z-e2b4/run.lisp.card.txt) |
| u002135 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203107Z-4bb0](../alacritty/pairs/2026-11-16T203107Z-4bb0/run.lisp.card.txt) |
| u002642 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203115Z-63b2](../alacritty/pairs/2026-11-16T203115Z-63b2/run.lisp.card.txt) |
| u0025cb | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203133Z-1e64](../alacritty/pairs/2026-11-16T203133Z-1e64/run.lisp.card.txt) |
| u0025c1 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203133Z-7a3e](../alacritty/pairs/2026-11-16T203133Z-7a3e/run.lisp.card.txt) |
| u002596 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203133Z-7a57](../alacritty/pairs/2026-11-16T203133Z-7a57/run.lisp.card.txt) |
| u002986 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203141Z-81bd](../alacritty/pairs/2026-11-16T203141Z-81bd/run.lisp.card.txt) |
| u0027e8 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203158Z-185b](../alacritty/pairs/2026-11-16T203158Z-185b/run.lisp.card.txt) |
| u00270d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203158Z-3904](../alacritty/pairs/2026-11-16T203158Z-3904/run.lisp.card.txt) |
| u0027ed | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203158Z-3daa](../alacritty/pairs/2026-11-16T203158Z-3daa/run.lisp.card.txt) |
| u00ff64 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203206Z-7933](../alacritty/pairs/2026-11-16T203206Z-7933/run.lisp.card.txt) |
| u00ab6c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203224Z-6983](../alacritty/pairs/2026-11-16T203224Z-6983/run.lisp.card.txt) |
| u00abd0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203224Z-bc32](../alacritty/pairs/2026-11-16T203224Z-bc32/run.lisp.card.txt) |
| u00a7dd | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203224Z-fd26](../alacritty/pairs/2026-11-16T203224Z-fd26/run.lisp.card.txt) |
| u00ff9f | fail ×2 | expected Expected advance: 1 cells; Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T203231Z-e3a0](../alacritty/pairs/2026-11-16T203231Z-e3a0/run.lisp.card.txt) |
| u00ff66 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203249Z-1eba](../alacritty/pairs/2026-11-16T203249Z-1eba/run.lisp.card.txt) |
| u00ff6f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203249Z-49d8](../alacritty/pairs/2026-11-16T203249Z-49d8/run.lisp.card.txt) |
| u00ff71 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203249Z-f6cf](../alacritty/pairs/2026-11-16T203249Z-f6cf/run.lisp.card.txt) |
| u00ffe8 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203256Z-d049](../alacritty/pairs/2026-11-16T203256Z-d049/run.lisp.card.txt) |
| u00ffda | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203314Z-30ad](../alacritty/pairs/2026-11-16T203314Z-30ad/run.lisp.card.txt) |
| u00ffd2 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203314Z-3f7c](../alacritty/pairs/2026-11-16T203314Z-3f7c/run.lisp.card.txt) |
| u00ffd7 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203314Z-a582](../alacritty/pairs/2026-11-16T203314Z-a582/run.lisp.card.txt) |
| u011172 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203321Z-8605](../alacritty/pairs/2026-11-16T203321Z-8605/run.lisp.card.txt) |
| u00ffed | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203340Z-6560](../alacritty/pairs/2026-11-16T203340Z-6560/run.lisp.card.txt) |
| u010ec9 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203340Z-8f35](../alacritty/pairs/2026-11-16T203340Z-8f35/run.lisp.card.txt) |
| u00ffee | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203340Z-e6d8](../alacritty/pairs/2026-11-16T203340Z-e6d8/run.lisp.card.txt) |
| u016100 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203346Z-b8f1](../alacritty/pairs/2026-11-16T203346Z-b8f1/run.lisp.card.txt) |
| u012550 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203406Z-3d00](../alacritty/pairs/2026-11-16T203406Z-3d00/run.lisp.card.txt) |
| u01247f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203406Z-68b1](../alacritty/pairs/2026-11-16T203406Z-68b1/run.lisp.card.txt) |
| u011a83 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203406Z-d524](../alacritty/pairs/2026-11-16T203406Z-d524/run.lisp.card.txt) |
| u01e12c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203412Z-17de](../alacritty/pairs/2026-11-16T203412Z-17de/run.lisp.card.txt) |
| u01cec0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203432Z-389c](../alacritty/pairs/2026-11-16T203432Z-389c/run.lisp.card.txt) |
| u01d74e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203432Z-a2cb](../alacritty/pairs/2026-11-16T203432Z-a2cb/run.lisp.card.txt) |
| u016800 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203432Z-e830](../alacritty/pairs/2026-11-16T203432Z-e830/run.lisp.card.txt) |
| u01f67f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203437Z-c43a](../alacritty/pairs/2026-11-16T203437Z-c43a/run.lisp.card.txt) |
| u01f093 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203458Z-373b](../alacritty/pairs/2026-11-16T203458Z-373b/run.lisp.card.txt) |
| u01f3cb | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203458Z-8eda](../alacritty/pairs/2026-11-16T203458Z-8eda/run.lisp.card.txt) |
| u01f18d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203458Z-a498](../alacritty/pairs/2026-11-16T203458Z-a498/run.lisp.card.txt) |
| u01f7ff | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203525Z-5c52](../alacritty/pairs/2026-11-16T203525Z-5c52/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../alacritty/pairs/2026-11-16T203525Z-9121/run.lisp.evidence/2026-11-16T203525Z-9121/1/1/captures/wcwidth-spec-width-narrow--demo.png"><img src="../alacritty/pairs/2026-11-16T203525Z-9121/run.lisp.evidence/2026-11-16T203525Z-9121/1/1/captures/wcwidth-spec-width-narrow--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T203525Z-9121](../alacritty/pairs/2026-11-16T203525Z-9121/run.lisp.card.txt) |
| u01f7f1 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203525Z-95ca](../alacritty/pairs/2026-11-16T203525Z-95ca/run.lisp.card.txt) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · u01f1e6 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203502Z-512d](../alacritty/pairs/2026-11-16T203502Z-512d/run.lisp.card.txt) |
| u01f1ff | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203529Z-ec08](../alacritty/pairs/2026-11-16T203529Z-ec08/run.lisp.card.txt) |
| u01f1e6-01f1e7-01f1e8 | fail ×2 | expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-16T203551Z-25dc](../alacritty/pairs/2026-11-16T203551Z-25dc/run.lisp.card.txt) |
| u01f1e6-01f1e7 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203552Z-bf4e](../alacritty/pairs/2026-11-16T203552Z-bf4e/run.lisp.card.txt) |
| u01f1e6-01f1e7-01f1e8-01f1e9 | pass ×2 | Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-16T203553Z-8590](../alacritty/pairs/2026-11-16T203553Z-8590/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../alacritty/pairs/2026-11-16T203618Z-3320/run.lisp.evidence/2026-11-16T203618Z-3320/1/1/captures/wcwidth-spec-width-regional--demo.png"><img src="../alacritty/pairs/2026-11-16T203618Z-3320/run.lisp.evidence/2026-11-16T203618Z-3320/1/1/captures/wcwidth-spec-width-regional--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T203618Z-3320](../alacritty/pairs/2026-11-16T203618Z-3320/run.lisp.card.txt) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · u000d02 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203555Z-b2e5](../alacritty/pairs/2026-11-16T203555Z-b2e5/run.lisp.card.txt) |
| u00093b | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203618Z-e063](../alacritty/pairs/2026-11-16T203618Z-e063/run.lisp.card.txt) |
| u000c44 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203620Z-bcbb](../alacritty/pairs/2026-11-16T203620Z-bcbb/run.lisp.card.txt) |
| u00aaee | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203622Z-48e3](../alacritty/pairs/2026-11-16T203622Z-48e3/run.lisp.card.txt) |
| u001ba7 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203645Z-b29f](../alacritty/pairs/2026-11-16T203645Z-b29f/run.lisp.card.txt) |
| u00a952 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203647Z-866a](../alacritty/pairs/2026-11-16T203647Z-866a/run.lisp.card.txt) |
| u00102c | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203647Z-9ea8](../alacritty/pairs/2026-11-16T203647Z-9ea8/run.lisp.card.txt) |
| u0110b7 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203648Z-d4d0](../alacritty/pairs/2026-11-16T203648Z-d4d0/run.lisp.card.txt) |
| u011002 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203712Z-600b](../alacritty/pairs/2026-11-16T203712Z-600b/run.lisp.card.txt) |
| u00abe9 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203714Z-4178](../alacritty/pairs/2026-11-16T203714Z-4178/run.lisp.card.txt) |
| u011082 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203714Z-5f70](../alacritty/pairs/2026-11-16T203714Z-5f70/run.lisp.card.txt) |
| u0119d1 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203739Z-2409](../alacritty/pairs/2026-11-16T203739Z-2409/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../alacritty/pairs/2026-11-16T203740Z-5f90/run.lisp.evidence/2026-11-16T203740Z-5f90/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png"><img src="../alacritty/pairs/2026-11-16T203740Z-5f90/run.lisp.evidence/2026-11-16T203740Z-5f90/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T203740Z-5f90](../alacritty/pairs/2026-11-16T203740Z-5f90/run.lisp.card.txt) |
| u0116b6 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T203741Z-470a](../alacritty/pairs/2026-11-16T203741Z-470a/run.lisp.card.txt) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · u000041-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203714Z-9670](../alacritty/pairs/2026-11-16T203714Z-9670/run.lisp.card.txt) |
| u01f600-00fe0e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203741Z-850c](../alacritty/pairs/2026-11-16T203741Z-850c/run.lisp.card.txt) |
| u00263a-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203806Z-fb39](../alacritty/pairs/2026-11-16T203806Z-fb39/run.lisp.card.txt) |
| u00231a-00fe0e | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203808Z-5dce](../alacritty/pairs/2026-11-16T203808Z-5dce/run.lisp.card.txt) |
| u002764-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203809Z-5ce9](../alacritty/pairs/2026-11-16T203809Z-5ce9/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 | <a href="../alacritty/pairs/2026-11-17T102043Z-db82/run.lisp.evidence/2026-11-17T102043Z-db82/1/1/captures/wcwidth-spec-width-vs15--demo.png"><img src="../alacritty/pairs/2026-11-17T102043Z-db82/run.lisp.evidence/2026-11-17T102043Z-db82/1/1/captures/wcwidth-spec-width-vs15--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T102043Z-db82](../alacritty/pairs/2026-11-17T102043Z-db82/run.lisp.card.txt) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · u00263a-00fe0f | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203808Z-697f](../alacritty/pairs/2026-11-16T203808Z-697f/run.lisp.card.txt) |
| u000041-00fe0f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203832Z-d26c](../alacritty/pairs/2026-11-16T203832Z-d26c/run.lisp.card.txt) |
| u00231a-00fe0f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203836Z-77df](../alacritty/pairs/2026-11-16T203836Z-77df/run.lisp.card.txt) |
| u01f600-00fe0f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203859Z-3dec](../alacritty/pairs/2026-11-16T203859Z-3dec/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../alacritty/pairs/2026-11-16T203903Z-9999/run.lisp.evidence/2026-11-16T203903Z-9999/1/1/captures/wcwidth-spec-width-vs16--demo.png"><img src="../alacritty/pairs/2026-11-16T203903Z-9999/run.lisp.evidence/2026-11-16T203903Z-9999/1/1/captures/wcwidth-spec-width-vs16--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T203903Z-9999](../alacritty/pairs/2026-11-16T203903Z-9999/run.lisp.card.txt) |
| u002764-00fe0f | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203904Z-2571](../alacritty/pairs/2026-11-16T203904Z-2571/run.lisp.card.txt) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · u00274e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203835Z-e20c](../alacritty/pairs/2026-11-16T203835Z-e20c/run.lisp.card.txt) |
| u00ff05 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203902Z-183c](../alacritty/pairs/2026-11-16T203902Z-183c/run.lisp.card.txt) |
| u0031ef | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203925Z-c358](../alacritty/pairs/2026-11-16T203925Z-c358/run.lisp.card.txt) |
| u00ff3d | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203928Z-849d](../alacritty/pairs/2026-11-16T203928Z-849d/run.lisp.card.txt) |
| u003015 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203929Z-0a1a](../alacritty/pairs/2026-11-16T203929Z-0a1a/run.lisp.card.txt) |
| u00a016 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203930Z-05b7](../alacritty/pairs/2026-11-16T203930Z-05b7/run.lisp.card.txt) |
| u00ff1f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203950Z-630b](../alacritty/pairs/2026-11-16T203950Z-630b/run.lisp.card.txt) |
| u00ff0d | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203954Z-0a11](../alacritty/pairs/2026-11-16T203954Z-0a11/run.lisp.card.txt) |
| u00ff5d | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203954Z-30b7](../alacritty/pairs/2026-11-16T203954Z-30b7/run.lisp.card.txt) |
| u00ff21 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203955Z-bb6a](../alacritty/pairs/2026-11-16T203955Z-bb6a/run.lisp.card.txt) |
| u00ff5a | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204016Z-064e](../alacritty/pairs/2026-11-16T204016Z-064e/run.lisp.card.txt) |
| u018d80 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204019Z-7721](../alacritty/pairs/2026-11-16T204019Z-7721/run.lisp.card.txt) |
| u00ff41 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204019Z-84e1](../alacritty/pairs/2026-11-16T204019Z-84e1/run.lisp.card.txt) |
| u00ff5c | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204020Z-2899](../alacritty/pairs/2026-11-16T204020Z-2899/run.lisp.card.txt) |
| u00ffe3 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204042Z-0aab](../alacritty/pairs/2026-11-16T204042Z-0aab/run.lisp.card.txt) |
| u01f248 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204045Z-0fc6](../alacritty/pairs/2026-11-16T204045Z-0fc6/run.lisp.card.txt) |
| u00ffe6 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204045Z-4e2b](../alacritty/pairs/2026-11-16T204045Z-4e2b/run.lisp.card.txt) |
| u00ffe2 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204045Z-e453](../alacritty/pairs/2026-11-16T204045Z-e453/run.lisp.card.txt) |
| u01aff5 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204108Z-d366](../alacritty/pairs/2026-11-16T204108Z-d366/run.lisp.card.txt) |
| u01f54b | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204111Z-0380](../alacritty/pairs/2026-11-16T204111Z-0380/run.lisp.card.txt) |
| u01aff0 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204111Z-9d1f](../alacritty/pairs/2026-11-16T204111Z-9d1f/run.lisp.card.txt) |
| u01d300 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204111Z-cedb](../alacritty/pairs/2026-11-16T204111Z-cedb/run.lisp.card.txt) |
| u01f3c7 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204134Z-b7a7](../alacritty/pairs/2026-11-16T204134Z-b7a7/run.lisp.card.txt) |
| u01f6b4 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204137Z-a6b3](../alacritty/pairs/2026-11-16T204137Z-a6b3/run.lisp.card.txt) |
| u01f3c4 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204137Z-f80d](../alacritty/pairs/2026-11-16T204137Z-f80d/run.lisp.card.txt) |
| u01f48f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204137Z-fb3a](../alacritty/pairs/2026-11-16T204137Z-fb3a/run.lisp.card.txt) |
| u01f645 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204200Z-13c9](../alacritty/pairs/2026-11-16T204200Z-13c9/run.lisp.card.txt) |
| u01f595 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204202Z-07b6](../alacritty/pairs/2026-11-16T204202Z-07b6/run.lisp.card.txt) |
| u01f6a3 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204202Z-6c42](../alacritty/pairs/2026-11-16T204202Z-6c42/run.lisp.card.txt) |
| u01f939 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204203Z-c015](../alacritty/pairs/2026-11-16T204203Z-c015/run.lisp.card.txt) |
| u01f6d9 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T204226Z-383e](../alacritty/pairs/2026-11-16T204226Z-383e/run.lisp.card.txt) |
| u01f919 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204227Z-e3b6](../alacritty/pairs/2026-11-16T204227Z-e3b6/run.lisp.card.txt) |
| u01fa8c | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T204228Z-82ae](../alacritty/pairs/2026-11-16T204228Z-82ae/run.lisp.card.txt) |
| u01f6d8 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204228Z-a533](../alacritty/pairs/2026-11-16T204228Z-a533/run.lisp.card.txt) |
| u01f9b9 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204251Z-4bb0](../alacritty/pairs/2026-11-16T204251Z-4bb0/run.lisp.card.txt) |
| u01fa8b | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T204253Z-837e](../alacritty/pairs/2026-11-16T204253Z-837e/run.lisp.card.txt) |
| u01f945 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204253Z-adeb](../alacritty/pairs/2026-11-16T204253Z-adeb/run.lisp.card.txt) |
| u01fae8 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204254Z-6161](../alacritty/pairs/2026-11-16T204254Z-6161/run.lisp.card.txt) |
| u01facc | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T204317Z-d73e](../alacritty/pairs/2026-11-16T204317Z-d73e/run.lisp.card.txt) |
| u01fa8d | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T204318Z-5b28](../alacritty/pairs/2026-11-16T204318Z-5b28/run.lisp.card.txt) |
| u01fadd | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T204318Z-cc24](../alacritty/pairs/2026-11-16T204318Z-cc24/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../alacritty/pairs/2026-11-16T204319Z-e60b/run.lisp.evidence/2026-11-16T204319Z-e60b/1/1/captures/wcwidth-spec-width-wide--demo.png"><img src="../alacritty/pairs/2026-11-16T204319Z-e60b/run.lisp.evidence/2026-11-16T204319Z-e60b/1/1/captures/wcwidth-spec-width-wide--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T204319Z-e60b](../alacritty/pairs/2026-11-16T204319Z-e60b/run.lisp.card.txt) |
| u01faf9 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T204341Z-7560](../alacritty/pairs/2026-11-16T204341Z-7560/run.lisp.card.txt) |
| u01fafa | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T204343Z-26bb](../alacritty/pairs/2026-11-16T204343Z-26bb/run.lisp.card.txt) |
| u01faeb | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T204343Z-7d5c](../alacritty/pairs/2026-11-16T204343Z-7d5c/run.lisp.card.txt) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../alacritty/pairs/2026-11-16T204407Z-6553/run.lisp.evidence/2026-11-16T204407Z-6553/1/1/captures/wcwidth-spec-width-zwj--demo.png"><img src="../alacritty/pairs/2026-11-16T204407Z-6553/run.lisp.evidence/2026-11-16T204407Z-6553/1/1/captures/wcwidth-spec-width-zwj--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T204407Z-6553](../alacritty/pairs/2026-11-16T204407Z-6553/run.lisp.card.txt) |
| u01f469-00200d-01f4bb | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-16T204408Z-c11a](../alacritty/pairs/2026-11-16T204408Z-c11a/run.lisp.card.txt) |
