# alacritty--wcwidth-spec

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
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · u0000ad <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T101555Z-ac62](../alacritty/pairs/2026-11-17T101555Z-ac62/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 1 cells; Observed advance: 0 cells; mode 2027: 0 | <a href="../alacritty/pairs/2026-11-17T101732Z-131f/run.lisp.evidence/2026-11-17T101732Z-131f/1/1/captures/wcwidth-spec-width-exceptions--demo.png"><img src="../alacritty/pairs/2026-11-17T101732Z-131f/run.lisp.evidence/2026-11-17T101732Z-131f/1/1/captures/wcwidth-spec-width-exceptions--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T101732Z-131f](../alacritty/pairs/2026-11-17T101732Z-131f/run.lisp) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../alacritty/pairs/2026-11-16T201112Z-16ab/run.lisp.evidence/2026-11-16T201112Z-16ab/1/1/captures/wcwidth-spec-width-hangul--demo.png"><img src="../alacritty/pairs/2026-11-16T201112Z-16ab/run.lisp.evidence/2026-11-16T201112Z-16ab/1/1/captures/wcwidth-spec-width-hangul--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T201112Z-16ab](../alacritty/pairs/2026-11-16T201112Z-16ab/run.lisp) |
| u00d7b0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201112Z-2b27](../alacritty/pairs/2026-11-16T201112Z-2b27/run.lisp) |
| u0011ff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201112Z-433c](../alacritty/pairs/2026-11-16T201112Z-433c/run.lisp) |
| u001160 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201112Z-5a38](../alacritty/pairs/2026-11-16T201112Z-5a38/run.lisp) |
| u001100-001161-0011a8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T101821Z-b9e7](../alacritty/pairs/2026-11-17T101821Z-b9e7/run.lisp) |
| u00115f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T101844Z-18e5](../alacritty/pairs/2026-11-17T101844Z-18e5/run.lisp) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · u000915-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201200Z-7aaa](../alacritty/pairs/2026-11-16T201200Z-7aaa/run.lisp) |
| u000915-00093c-00094d-00200d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201200Z-b723](../alacritty/pairs/2026-11-16T201200Z-b723/run.lisp) |
| u000915-00093c-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201201Z-6b87](../alacritty/pairs/2026-11-16T201201Z-6b87/run.lisp) |
| u000915-00094d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201202Z-9e7c](../alacritty/pairs/2026-11-16T201202Z-9e7c/run.lisp) |
| u000c95-000ccd-000c95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201226Z-820a](../alacritty/pairs/2026-11-16T201226Z-820a/run.lisp) |
| u000b95-000bcd-000b95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201226Z-a5de](../alacritty/pairs/2026-11-16T201226Z-a5de/run.lisp) |
| u000915-00094d-00200c-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201226Z-cd31](../alacritty/pairs/2026-11-16T201226Z-cd31/run.lisp) |
| u000d9a-000dca-000d9a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201228Z-cfcc](../alacritty/pairs/2026-11-16T201228Z-cfcc/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../alacritty/pairs/2026-11-17T101619Z-4152/run.lisp.evidence/2026-11-17T101619Z-4152/1/1/captures/wcwidth-spec-width-indic--demo.png"><img src="../alacritty/pairs/2026-11-17T101619Z-4152/run.lisp.evidence/2026-11-17T101619Z-4152/1/1/captures/wcwidth-spec-width-indic--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T101619Z-4152](../alacritty/pairs/2026-11-17T101619Z-4152/run.lisp) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · u000670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201325Z-2aef](../alacritty/pairs/2026-11-16T201325Z-2aef/run.lisp) |
| u000489 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201326Z-624c](../alacritty/pairs/2026-11-16T201326Z-624c/run.lisp) |
| u0009cd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201327Z-50ef](../alacritty/pairs/2026-11-16T201327Z-50ef/run.lisp) |
| u000488 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201327Z-e129](../alacritty/pairs/2026-11-16T201327Z-e129/run.lisp) |
| u000bcd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201356Z-25c8](../alacritty/pairs/2026-11-16T201356Z-25c8/run.lisp) |
| u000acd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201357Z-89fc](../alacritty/pairs/2026-11-16T201357Z-89fc/run.lisp) |
| u000c4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201357Z-b482](../alacritty/pairs/2026-11-16T201357Z-b482/run.lisp) |
| u000b63 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201357Z-e220](../alacritty/pairs/2026-11-16T201357Z-e220/run.lisp) |
| u000d4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201428Z-15a3](../alacritty/pairs/2026-11-16T201428Z-15a3/run.lisp) |
| u001086 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201428Z-6d86](../alacritty/pairs/2026-11-16T201428Z-6d86/run.lisp) |
| u000d41 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201428Z-8bea](../alacritty/pairs/2026-11-16T201428Z-8bea/run.lisp) |
| u001074 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201428Z-acbb](../alacritty/pairs/2026-11-16T201428Z-acbb/run.lisp) |
| u001752 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201457Z-2e4f](../alacritty/pairs/2026-11-16T201457Z-2e4f/run.lisp) |
| u001ade <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201457Z-30d5](../alacritty/pairs/2026-11-16T201457Z-30d5/run.lisp) |
| u001aec <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201457Z-56f7](../alacritty/pairs/2026-11-16T201457Z-56f7/run.lisp) |
| u001abe <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201457Z-b0ab](../alacritty/pairs/2026-11-16T201457Z-b0ab/run.lisp) |
| u001dff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201526Z-278a](../alacritty/pairs/2026-11-16T201526Z-278a/run.lisp) |
| u0020dd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201526Z-ae39](../alacritty/pairs/2026-11-16T201526Z-ae39/run.lisp) |
| u0020e0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201527Z-7c42](../alacritty/pairs/2026-11-16T201527Z-7c42/run.lisp) |
| u001b73 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201527Z-8d9f](../alacritty/pairs/2026-11-16T201527Z-8d9f/run.lisp) |
| u00a670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201555Z-059d](../alacritty/pairs/2026-11-16T201555Z-059d/run.lisp) |
| u0020e4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201555Z-aa62](../alacritty/pairs/2026-11-16T201555Z-aa62/run.lisp) |
| u0020e2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201556Z-67da](../alacritty/pairs/2026-11-16T201556Z-67da/run.lisp) |
| u00a672 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201556Z-cac0](../alacritty/pairs/2026-11-16T201556Z-cac0/run.lisp) |
| u010a06 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201624Z-3d8d](../alacritty/pairs/2026-11-16T201624Z-3d8d/run.lisp) |
| u011046 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201624Z-428e](../alacritty/pairs/2026-11-16T201624Z-428e/run.lisp) |
| u0110b9 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201624Z-673b](../alacritty/pairs/2026-11-16T201624Z-673b/run.lisp) |
| u00a8c4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201624Z-d484](../alacritty/pairs/2026-11-16T201624Z-d484/run.lisp) |
| u011839 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201652Z-1fc0](../alacritty/pairs/2026-11-16T201652Z-1fc0/run.lisp) |
| u011442 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201652Z-9030](../alacritty/pairs/2026-11-16T201652Z-9030/run.lisp) |
| u011301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201652Z-b5c6](../alacritty/pairs/2026-11-16T201652Z-b5c6/run.lisp) |
| u0114c2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201652Z-de42](../alacritty/pairs/2026-11-16T201652Z-de42/run.lisp) |
| u011df0 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201720Z-6b31](../alacritty/pairs/2026-11-16T201720Z-6b31/run.lisp) |
| u01da3b <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201720Z-9795](../alacritty/pairs/2026-11-16T201720Z-9795/run.lisp) |
| u011cb2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201720Z-dadc](../alacritty/pairs/2026-11-16T201720Z-dadc/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../alacritty/pairs/2026-11-16T201753Z-c6e0/run.lisp.evidence/2026-11-16T201753Z-c6e0/1/1/captures/wcwidth-spec-width-marks--demo.png"><img src="../alacritty/pairs/2026-11-16T201753Z-c6e0/run.lisp.evidence/2026-11-16T201753Z-c6e0/1/1/captures/wcwidth-spec-width-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T201753Z-c6e0](../alacritty/pairs/2026-11-16T201753Z-c6e0/run.lisp) |
| latin-combining-acute <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T101644Z-b2ab](../alacritty/pairs/2026-11-17T101644Z-b2ab/run.lisp) |
| u000061-000301-000308 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T101708Z-98ea](../alacritty/pairs/2026-11-17T101708Z-98ea/run.lisp) |
| u000301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T101757Z-33df](../alacritty/pairs/2026-11-17T101757Z-33df/run.lisp) |
| u01e08f <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T101908Z-df34](../alacritty/pairs/2026-11-17T101908Z-df34/run.lisp) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · u01f3ff <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201739Z-132d](../alacritty/pairs/2026-11-16T201739Z-132d/run.lisp) |
| u000041-01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-16T201752Z-76cd](../alacritty/pairs/2026-11-16T201752Z-76cd/run.lisp) |
| u01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201752Z-aac0](../alacritty/pairs/2026-11-16T201752Z-aac0/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../alacritty/pairs/2026-11-16T201821Z-bc90/run.lisp.evidence/2026-11-16T201821Z-bc90/1/1/captures/wcwidth-spec-width-modifiers--demo.png"><img src="../alacritty/pairs/2026-11-16T201821Z-bc90/run.lisp.evidence/2026-11-16T201821Z-bc90/1/1/captures/wcwidth-spec-width-modifiers--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T201821Z-bc90](../alacritty/pairs/2026-11-16T201821Z-bc90/run.lisp) |
| u01f44d-01f3fb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-16T201823Z-76c4](../alacritty/pairs/2026-11-16T201823Z-76c4/run.lisp) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · u000021 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201807Z-07b7](../alacritty/pairs/2026-11-16T201807Z-07b7/run.lisp) |
| u000020 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201821Z-e43e](../alacritty/pairs/2026-11-16T201821Z-e43e/run.lisp) |
| u000025 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201836Z-24d2](../alacritty/pairs/2026-11-16T201836Z-24d2/run.lisp) |
| u000024 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201850Z-fb90](../alacritty/pairs/2026-11-16T201850Z-fb90/run.lisp) |
| u000022 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201852Z-8801](../alacritty/pairs/2026-11-16T201852Z-8801/run.lisp) |
| u000023 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201852Z-e2ae](../alacritty/pairs/2026-11-16T201852Z-e2ae/run.lisp) |
| u000029 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201905Z-eb8c](../alacritty/pairs/2026-11-16T201905Z-eb8c/run.lisp) |
| u000028 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201919Z-fa2d](../alacritty/pairs/2026-11-16T201919Z-fa2d/run.lisp) |
| u000027 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201920Z-8c2f](../alacritty/pairs/2026-11-16T201920Z-8c2f/run.lisp) |
| u000026 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201920Z-d8f9](../alacritty/pairs/2026-11-16T201920Z-d8f9/run.lisp) |
| u00002d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201931Z-e914](../alacritty/pairs/2026-11-16T201931Z-e914/run.lisp) |
| u00002a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201946Z-94c6](../alacritty/pairs/2026-11-16T201946Z-94c6/run.lisp) |
| u00002c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201946Z-a630](../alacritty/pairs/2026-11-16T201946Z-a630/run.lisp) |
| u00002b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201947Z-bcb1](../alacritty/pairs/2026-11-16T201947Z-bcb1/run.lisp) |
| u000031 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201957Z-d71b](../alacritty/pairs/2026-11-16T201957Z-d71b/run.lisp) |
| u000030 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202012Z-1b65](../alacritty/pairs/2026-11-16T202012Z-1b65/run.lisp) |
| u00002f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202012Z-c6b2](../alacritty/pairs/2026-11-16T202012Z-c6b2/run.lisp) |
| u00002e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202012Z-f46b](../alacritty/pairs/2026-11-16T202012Z-f46b/run.lisp) |
| u000035 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202023Z-2344](../alacritty/pairs/2026-11-16T202023Z-2344/run.lisp) |
| u000033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202038Z-5bb1](../alacritty/pairs/2026-11-16T202038Z-5bb1/run.lisp) |
| u000032 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202038Z-cb66](../alacritty/pairs/2026-11-16T202038Z-cb66/run.lisp) |
| u000034 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202038Z-d6a9](../alacritty/pairs/2026-11-16T202038Z-d6a9/run.lisp) |
| u000039 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202049Z-b62d](../alacritty/pairs/2026-11-16T202049Z-b62d/run.lisp) |
| u000036 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202104Z-0e4f](../alacritty/pairs/2026-11-16T202104Z-0e4f/run.lisp) |
| u000037 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202104Z-4395](../alacritty/pairs/2026-11-16T202104Z-4395/run.lisp) |
| u000038 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202104Z-ed0d](../alacritty/pairs/2026-11-16T202104Z-ed0d/run.lisp) |
| u00003d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202115Z-1336](../alacritty/pairs/2026-11-16T202115Z-1336/run.lisp) |
| u00003a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202130Z-525f](../alacritty/pairs/2026-11-16T202130Z-525f/run.lisp) |
| u00003c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202130Z-9d66](../alacritty/pairs/2026-11-16T202130Z-9d66/run.lisp) |
| u00003b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202130Z-bec9](../alacritty/pairs/2026-11-16T202130Z-bec9/run.lisp) |
| u000041 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202141Z-91c7](../alacritty/pairs/2026-11-16T202141Z-91c7/run.lisp) |
| u000040 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202156Z-a78b](../alacritty/pairs/2026-11-16T202156Z-a78b/run.lisp) |
| u00003f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202156Z-dc71](../alacritty/pairs/2026-11-16T202156Z-dc71/run.lisp) |
| u00003e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202156Z-e6f1](../alacritty/pairs/2026-11-16T202156Z-e6f1/run.lisp) |
| u000045 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202207Z-60a2](../alacritty/pairs/2026-11-16T202207Z-60a2/run.lisp) |
| u000042 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202222Z-088a](../alacritty/pairs/2026-11-16T202222Z-088a/run.lisp) |
| u000043 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202222Z-84c6](../alacritty/pairs/2026-11-16T202222Z-84c6/run.lisp) |
| u000044 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202222Z-e5aa](../alacritty/pairs/2026-11-16T202222Z-e5aa/run.lisp) |
| u000049 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202233Z-8800](../alacritty/pairs/2026-11-16T202233Z-8800/run.lisp) |
| u000048 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202248Z-9286](../alacritty/pairs/2026-11-16T202248Z-9286/run.lisp) |
| u000047 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202248Z-ab19](../alacritty/pairs/2026-11-16T202248Z-ab19/run.lisp) |
| u000046 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202248Z-ddbf](../alacritty/pairs/2026-11-16T202248Z-ddbf/run.lisp) |
| u00004d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202258Z-6e20](../alacritty/pairs/2026-11-16T202258Z-6e20/run.lisp) |
| u00004c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202314Z-6407](../alacritty/pairs/2026-11-16T202314Z-6407/run.lisp) |
| u00004b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202314Z-99fb](../alacritty/pairs/2026-11-16T202314Z-99fb/run.lisp) |
| u00004a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202314Z-b921](../alacritty/pairs/2026-11-16T202314Z-b921/run.lisp) |
| u000051 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202324Z-f56c](../alacritty/pairs/2026-11-16T202324Z-f56c/run.lisp) |
| u00004e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202339Z-1fb7](../alacritty/pairs/2026-11-16T202339Z-1fb7/run.lisp) |
| u000050 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202339Z-d9ab](../alacritty/pairs/2026-11-16T202339Z-d9ab/run.lisp) |
| u00004f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202339Z-ea0a](../alacritty/pairs/2026-11-16T202339Z-ea0a/run.lisp) |
| u000055 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202349Z-f4f8](../alacritty/pairs/2026-11-16T202349Z-f4f8/run.lisp) |
| u000053 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202405Z-bfb8](../alacritty/pairs/2026-11-16T202405Z-bfb8/run.lisp) |
| u000052 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202405Z-ca13](../alacritty/pairs/2026-11-16T202405Z-ca13/run.lisp) |
| u000054 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202405Z-da5a](../alacritty/pairs/2026-11-16T202405Z-da5a/run.lisp) |
| u000059 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202415Z-605f](../alacritty/pairs/2026-11-16T202415Z-605f/run.lisp) |
| u000056 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202431Z-8b3b](../alacritty/pairs/2026-11-16T202431Z-8b3b/run.lisp) |
| u000057 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202431Z-ab43](../alacritty/pairs/2026-11-16T202431Z-ab43/run.lisp) |
| u000058 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202431Z-de7c](../alacritty/pairs/2026-11-16T202431Z-de7c/run.lisp) |
| u00005d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202441Z-e960](../alacritty/pairs/2026-11-16T202441Z-e960/run.lisp) |
| u00005c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202457Z-8d12](../alacritty/pairs/2026-11-16T202457Z-8d12/run.lisp) |
| u00005a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202457Z-bf39](../alacritty/pairs/2026-11-16T202457Z-bf39/run.lisp) |
| u00005b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202457Z-dab9](../alacritty/pairs/2026-11-16T202457Z-dab9/run.lisp) |
| u000061 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202507Z-29d9](../alacritty/pairs/2026-11-16T202507Z-29d9/run.lisp) |
| u00005f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202523Z-7260](../alacritty/pairs/2026-11-16T202523Z-7260/run.lisp) |
| u00005e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202523Z-8c50](../alacritty/pairs/2026-11-16T202523Z-8c50/run.lisp) |
| u000060 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202523Z-e3e0](../alacritty/pairs/2026-11-16T202523Z-e3e0/run.lisp) |
| u000065 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202532Z-6598](../alacritty/pairs/2026-11-16T202532Z-6598/run.lisp) |
| u000063 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202549Z-1cd1](../alacritty/pairs/2026-11-16T202549Z-1cd1/run.lisp) |
| u000062 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202549Z-3f73](../alacritty/pairs/2026-11-16T202549Z-3f73/run.lisp) |
| u000064 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202549Z-5a8d](../alacritty/pairs/2026-11-16T202549Z-5a8d/run.lisp) |
| u000069 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202558Z-0029](../alacritty/pairs/2026-11-16T202558Z-0029/run.lisp) |
| u000068 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202615Z-bbce](../alacritty/pairs/2026-11-16T202615Z-bbce/run.lisp) |
| u000067 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202615Z-c13c](../alacritty/pairs/2026-11-16T202615Z-c13c/run.lisp) |
| u000066 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202615Z-d3a0](../alacritty/pairs/2026-11-16T202615Z-d3a0/run.lisp) |
| u00006d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202624Z-1025](../alacritty/pairs/2026-11-16T202624Z-1025/run.lisp) |
| u00006c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202640Z-dc8a](../alacritty/pairs/2026-11-16T202640Z-dc8a/run.lisp) |
| u00006b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202641Z-943c](../alacritty/pairs/2026-11-16T202641Z-943c/run.lisp) |
| u00006a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202641Z-ab5e](../alacritty/pairs/2026-11-16T202641Z-ab5e/run.lisp) |
| u000071 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202649Z-dc71](../alacritty/pairs/2026-11-16T202649Z-dc71/run.lisp) |
| u00006e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202706Z-677a](../alacritty/pairs/2026-11-16T202706Z-677a/run.lisp) |
| u00006f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202706Z-cd0b](../alacritty/pairs/2026-11-16T202706Z-cd0b/run.lisp) |
| u000070 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202706Z-e9df](../alacritty/pairs/2026-11-16T202706Z-e9df/run.lisp) |
| u000075 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202715Z-bd0b](../alacritty/pairs/2026-11-16T202715Z-bd0b/run.lisp) |
| u000074 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202732Z-f0b9](../alacritty/pairs/2026-11-16T202732Z-f0b9/run.lisp) |
| u000072 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202733Z-941a](../alacritty/pairs/2026-11-16T202733Z-941a/run.lisp) |
| u000073 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202733Z-e7e6](../alacritty/pairs/2026-11-16T202733Z-e7e6/run.lisp) |
| u000079 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202742Z-3ebd](../alacritty/pairs/2026-11-16T202742Z-3ebd/run.lisp) |
| u000078 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202759Z-1350](../alacritty/pairs/2026-11-16T202759Z-1350/run.lisp) |
| u000076 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202759Z-79a5](../alacritty/pairs/2026-11-16T202759Z-79a5/run.lisp) |
| u000077 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202759Z-f0e1](../alacritty/pairs/2026-11-16T202759Z-f0e1/run.lisp) |
| u00007d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202809Z-aee4](../alacritty/pairs/2026-11-16T202809Z-aee4/run.lisp) |
| u00007b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202826Z-0da4](../alacritty/pairs/2026-11-16T202826Z-0da4/run.lisp) |
| u00007c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202826Z-1afb](../alacritty/pairs/2026-11-16T202826Z-1afb/run.lisp) |
| u00007a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202827Z-8d84](../alacritty/pairs/2026-11-16T202827Z-8d84/run.lisp) |
| u0000b0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202835Z-bfb2](../alacritty/pairs/2026-11-16T202835Z-bfb2/run.lisp) |
| u0000a0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202853Z-4f8d](../alacritty/pairs/2026-11-16T202853Z-4f8d/run.lisp) |
| u0000aa <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202853Z-b7dd](../alacritty/pairs/2026-11-16T202853Z-b7dd/run.lisp) |
| u00007e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202853Z-ffdc](../alacritty/pairs/2026-11-16T202853Z-ffdc/run.lisp) |
| u0003b1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202902Z-6a36](../alacritty/pairs/2026-11-16T202902Z-6a36/run.lisp) |
| u0001cd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202919Z-b5a3](../alacritty/pairs/2026-11-16T202919Z-b5a3/run.lisp) |
| u0000b8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202920Z-2394](../alacritty/pairs/2026-11-16T202920Z-2394/run.lisp) |
| u000142 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202920Z-e31b](../alacritty/pairs/2026-11-16T202920Z-e31b/run.lisp) |
| u000a33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202928Z-0f20](../alacritty/pairs/2026-11-16T202928Z-0f20/run.lisp) |
| u000a2a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202946Z-1bc2](../alacritty/pairs/2026-11-16T202946Z-1bc2/run.lisp) |
| u00058c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202947Z-6e0f](../alacritty/pairs/2026-11-16T202947Z-6e0f/run.lisp) |
| u0009dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202947Z-9ef2](../alacritty/pairs/2026-11-16T202947Z-9ef2/run.lisp) |
| u00108e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202955Z-48a4](../alacritty/pairs/2026-11-16T202955Z-48a4/run.lisp) |
| u000db3 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203013Z-1e2f](../alacritty/pairs/2026-11-16T203013Z-1e2f/run.lisp) |
| u000e45 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203013Z-c6ab](../alacritty/pairs/2026-11-16T203013Z-c6ab/run.lisp) |
| u000a36 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203014Z-28c4](../alacritty/pairs/2026-11-16T203014Z-28c4/run.lisp) |
| u002033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203021Z-3f27](../alacritty/pairs/2026-11-16T203021Z-3f27/run.lisp) |
| u001b33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203040Z-56b7](../alacritty/pairs/2026-11-16T203040Z-56b7/run.lisp) |
| u00201d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203040Z-7a84](../alacritty/pairs/2026-11-16T203040Z-7a84/run.lisp) |
| u001a4c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203040Z-8e46](../alacritty/pairs/2026-11-16T203040Z-8e46/run.lisp) |
| u00249c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203048Z-8b18](../alacritty/pairs/2026-11-16T203048Z-8b18/run.lisp) |
| u002206 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203106Z-4351](../alacritty/pairs/2026-11-16T203106Z-4351/run.lisp) |
| u0020c4 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203106Z-e2b4](../alacritty/pairs/2026-11-16T203106Z-e2b4/run.lisp) |
| u002135 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203107Z-4bb0](../alacritty/pairs/2026-11-16T203107Z-4bb0/run.lisp) |
| u002642 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203115Z-63b2](../alacritty/pairs/2026-11-16T203115Z-63b2/run.lisp) |
| u0025cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203133Z-1e64](../alacritty/pairs/2026-11-16T203133Z-1e64/run.lisp) |
| u0025c1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203133Z-7a3e](../alacritty/pairs/2026-11-16T203133Z-7a3e/run.lisp) |
| u002596 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203133Z-7a57](../alacritty/pairs/2026-11-16T203133Z-7a57/run.lisp) |
| u002986 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203141Z-81bd](../alacritty/pairs/2026-11-16T203141Z-81bd/run.lisp) |
| u0027e8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203158Z-185b](../alacritty/pairs/2026-11-16T203158Z-185b/run.lisp) |
| u00270d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203158Z-3904](../alacritty/pairs/2026-11-16T203158Z-3904/run.lisp) |
| u0027ed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203158Z-3daa](../alacritty/pairs/2026-11-16T203158Z-3daa/run.lisp) |
| u00ff64 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203206Z-7933](../alacritty/pairs/2026-11-16T203206Z-7933/run.lisp) |
| u00ab6c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203224Z-6983](../alacritty/pairs/2026-11-16T203224Z-6983/run.lisp) |
| u00abd0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203224Z-bc32](../alacritty/pairs/2026-11-16T203224Z-bc32/run.lisp) |
| u00a7dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203224Z-fd26](../alacritty/pairs/2026-11-16T203224Z-fd26/run.lisp) |
| u00ff9f <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T203231Z-e3a0](../alacritty/pairs/2026-11-16T203231Z-e3a0/run.lisp) |
| u00ff66 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203249Z-1eba](../alacritty/pairs/2026-11-16T203249Z-1eba/run.lisp) |
| u00ff6f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203249Z-49d8](../alacritty/pairs/2026-11-16T203249Z-49d8/run.lisp) |
| u00ff71 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203249Z-f6cf](../alacritty/pairs/2026-11-16T203249Z-f6cf/run.lisp) |
| u00ffe8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203256Z-d049](../alacritty/pairs/2026-11-16T203256Z-d049/run.lisp) |
| u00ffda <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203314Z-30ad](../alacritty/pairs/2026-11-16T203314Z-30ad/run.lisp) |
| u00ffd2 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203314Z-3f7c](../alacritty/pairs/2026-11-16T203314Z-3f7c/run.lisp) |
| u00ffd7 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203314Z-a582](../alacritty/pairs/2026-11-16T203314Z-a582/run.lisp) |
| u011172 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203321Z-8605](../alacritty/pairs/2026-11-16T203321Z-8605/run.lisp) |
| u00ffed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203340Z-6560](../alacritty/pairs/2026-11-16T203340Z-6560/run.lisp) |
| u010ec9 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203340Z-8f35](../alacritty/pairs/2026-11-16T203340Z-8f35/run.lisp) |
| u00ffee <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203340Z-e6d8](../alacritty/pairs/2026-11-16T203340Z-e6d8/run.lisp) |
| u016100 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203346Z-b8f1](../alacritty/pairs/2026-11-16T203346Z-b8f1/run.lisp) |
| u012550 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203406Z-3d00](../alacritty/pairs/2026-11-16T203406Z-3d00/run.lisp) |
| u01247f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203406Z-68b1](../alacritty/pairs/2026-11-16T203406Z-68b1/run.lisp) |
| u011a83 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203406Z-d524](../alacritty/pairs/2026-11-16T203406Z-d524/run.lisp) |
| u01e12c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203412Z-17de](../alacritty/pairs/2026-11-16T203412Z-17de/run.lisp) |
| u01cec0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203432Z-389c](../alacritty/pairs/2026-11-16T203432Z-389c/run.lisp) |
| u01d74e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203432Z-a2cb](../alacritty/pairs/2026-11-16T203432Z-a2cb/run.lisp) |
| u016800 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203432Z-e830](../alacritty/pairs/2026-11-16T203432Z-e830/run.lisp) |
| u01f67f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203437Z-c43a](../alacritty/pairs/2026-11-16T203437Z-c43a/run.lisp) |
| u01f093 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203458Z-373b](../alacritty/pairs/2026-11-16T203458Z-373b/run.lisp) |
| u01f3cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203458Z-8eda](../alacritty/pairs/2026-11-16T203458Z-8eda/run.lisp) |
| u01f18d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203458Z-a498](../alacritty/pairs/2026-11-16T203458Z-a498/run.lisp) |
| u01f7ff <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203525Z-5c52](../alacritty/pairs/2026-11-16T203525Z-5c52/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../alacritty/pairs/2026-11-16T203525Z-9121/run.lisp.evidence/2026-11-16T203525Z-9121/1/1/captures/wcwidth-spec-width-narrow--demo.png"><img src="../alacritty/pairs/2026-11-16T203525Z-9121/run.lisp.evidence/2026-11-16T203525Z-9121/1/1/captures/wcwidth-spec-width-narrow--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T203525Z-9121](../alacritty/pairs/2026-11-16T203525Z-9121/run.lisp) |
| u01f7f1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203525Z-95ca](../alacritty/pairs/2026-11-16T203525Z-95ca/run.lisp) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · u01f1e6 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203502Z-512d](../alacritty/pairs/2026-11-16T203502Z-512d/run.lisp) |
| u01f1ff <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203529Z-ec08](../alacritty/pairs/2026-11-16T203529Z-ec08/run.lisp) |
| u01f1e6-01f1e7-01f1e8 <sub>draft</sub> | fail ×2 | expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-16T203551Z-25dc](../alacritty/pairs/2026-11-16T203551Z-25dc/run.lisp) |
| u01f1e6-01f1e7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203552Z-bf4e](../alacritty/pairs/2026-11-16T203552Z-bf4e/run.lisp) |
| u01f1e6-01f1e7-01f1e8-01f1e9 <sub>draft</sub> | pass ×2 | Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-16T203553Z-8590](../alacritty/pairs/2026-11-16T203553Z-8590/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../alacritty/pairs/2026-11-16T203618Z-3320/run.lisp.evidence/2026-11-16T203618Z-3320/1/1/captures/wcwidth-spec-width-regional--demo.png"><img src="../alacritty/pairs/2026-11-16T203618Z-3320/run.lisp.evidence/2026-11-16T203618Z-3320/1/1/captures/wcwidth-spec-width-regional--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T203618Z-3320](../alacritty/pairs/2026-11-16T203618Z-3320/run.lisp) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · u000d02 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203555Z-b2e5](../alacritty/pairs/2026-11-16T203555Z-b2e5/run.lisp) |
| u00093b <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203618Z-e063](../alacritty/pairs/2026-11-16T203618Z-e063/run.lisp) |
| u000c44 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203620Z-bcbb](../alacritty/pairs/2026-11-16T203620Z-bcbb/run.lisp) |
| u00aaee <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203622Z-48e3](../alacritty/pairs/2026-11-16T203622Z-48e3/run.lisp) |
| u001ba7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203645Z-b29f](../alacritty/pairs/2026-11-16T203645Z-b29f/run.lisp) |
| u00a952 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203647Z-866a](../alacritty/pairs/2026-11-16T203647Z-866a/run.lisp) |
| u00102c <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203647Z-9ea8](../alacritty/pairs/2026-11-16T203647Z-9ea8/run.lisp) |
| u0110b7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203648Z-d4d0](../alacritty/pairs/2026-11-16T203648Z-d4d0/run.lisp) |
| u011002 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203712Z-600b](../alacritty/pairs/2026-11-16T203712Z-600b/run.lisp) |
| u00abe9 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203714Z-4178](../alacritty/pairs/2026-11-16T203714Z-4178/run.lisp) |
| u011082 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203714Z-5f70](../alacritty/pairs/2026-11-16T203714Z-5f70/run.lisp) |
| u0119d1 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203739Z-2409](../alacritty/pairs/2026-11-16T203739Z-2409/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../alacritty/pairs/2026-11-16T203740Z-5f90/run.lisp.evidence/2026-11-16T203740Z-5f90/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png"><img src="../alacritty/pairs/2026-11-16T203740Z-5f90/run.lisp.evidence/2026-11-16T203740Z-5f90/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T203740Z-5f90](../alacritty/pairs/2026-11-16T203740Z-5f90/run.lisp) |
| u0116b6 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T203741Z-470a](../alacritty/pairs/2026-11-16T203741Z-470a/run.lisp) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · u000041-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203714Z-9670](../alacritty/pairs/2026-11-16T203714Z-9670/run.lisp) |
| u01f600-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203741Z-850c](../alacritty/pairs/2026-11-16T203741Z-850c/run.lisp) |
| u00263a-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203806Z-fb39](../alacritty/pairs/2026-11-16T203806Z-fb39/run.lisp) |
| u00231a-00fe0e <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203808Z-5dce](../alacritty/pairs/2026-11-16T203808Z-5dce/run.lisp) |
| u002764-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203809Z-5ce9](../alacritty/pairs/2026-11-16T203809Z-5ce9/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 | <a href="../alacritty/pairs/2026-11-17T102043Z-db82/run.lisp.evidence/2026-11-17T102043Z-db82/1/1/captures/wcwidth-spec-width-vs15--demo.png"><img src="../alacritty/pairs/2026-11-17T102043Z-db82/run.lisp.evidence/2026-11-17T102043Z-db82/1/1/captures/wcwidth-spec-width-vs15--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T102043Z-db82](../alacritty/pairs/2026-11-17T102043Z-db82/run.lisp) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · u00263a-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203808Z-697f](../alacritty/pairs/2026-11-16T203808Z-697f/run.lisp) |
| u000041-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203832Z-d26c](../alacritty/pairs/2026-11-16T203832Z-d26c/run.lisp) |
| u00231a-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203836Z-77df](../alacritty/pairs/2026-11-16T203836Z-77df/run.lisp) |
| u01f600-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203859Z-3dec](../alacritty/pairs/2026-11-16T203859Z-3dec/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../alacritty/pairs/2026-11-16T203903Z-9999/run.lisp.evidence/2026-11-16T203903Z-9999/1/1/captures/wcwidth-spec-width-vs16--demo.png"><img src="../alacritty/pairs/2026-11-16T203903Z-9999/run.lisp.evidence/2026-11-16T203903Z-9999/1/1/captures/wcwidth-spec-width-vs16--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T203903Z-9999](../alacritty/pairs/2026-11-16T203903Z-9999/run.lisp) |
| u002764-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203904Z-2571](../alacritty/pairs/2026-11-16T203904Z-2571/run.lisp) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · u00274e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203835Z-e20c](../alacritty/pairs/2026-11-16T203835Z-e20c/run.lisp) |
| u00ff05 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203902Z-183c](../alacritty/pairs/2026-11-16T203902Z-183c/run.lisp) |
| u0031ef <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203925Z-c358](../alacritty/pairs/2026-11-16T203925Z-c358/run.lisp) |
| u00ff3d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203928Z-849d](../alacritty/pairs/2026-11-16T203928Z-849d/run.lisp) |
| u003015 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203929Z-0a1a](../alacritty/pairs/2026-11-16T203929Z-0a1a/run.lisp) |
| u00a016 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203930Z-05b7](../alacritty/pairs/2026-11-16T203930Z-05b7/run.lisp) |
| u00ff1f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203950Z-630b](../alacritty/pairs/2026-11-16T203950Z-630b/run.lisp) |
| u00ff0d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203954Z-0a11](../alacritty/pairs/2026-11-16T203954Z-0a11/run.lisp) |
| u00ff5d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203954Z-30b7](../alacritty/pairs/2026-11-16T203954Z-30b7/run.lisp) |
| u00ff21 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203955Z-bb6a](../alacritty/pairs/2026-11-16T203955Z-bb6a/run.lisp) |
| u00ff5a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204016Z-064e](../alacritty/pairs/2026-11-16T204016Z-064e/run.lisp) |
| u018d80 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204019Z-7721](../alacritty/pairs/2026-11-16T204019Z-7721/run.lisp) |
| u00ff41 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204019Z-84e1](../alacritty/pairs/2026-11-16T204019Z-84e1/run.lisp) |
| u00ff5c <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204020Z-2899](../alacritty/pairs/2026-11-16T204020Z-2899/run.lisp) |
| u00ffe3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204042Z-0aab](../alacritty/pairs/2026-11-16T204042Z-0aab/run.lisp) |
| u01f248 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204045Z-0fc6](../alacritty/pairs/2026-11-16T204045Z-0fc6/run.lisp) |
| u00ffe6 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204045Z-4e2b](../alacritty/pairs/2026-11-16T204045Z-4e2b/run.lisp) |
| u00ffe2 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204045Z-e453](../alacritty/pairs/2026-11-16T204045Z-e453/run.lisp) |
| u01aff5 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204108Z-d366](../alacritty/pairs/2026-11-16T204108Z-d366/run.lisp) |
| u01f54b <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204111Z-0380](../alacritty/pairs/2026-11-16T204111Z-0380/run.lisp) |
| u01aff0 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204111Z-9d1f](../alacritty/pairs/2026-11-16T204111Z-9d1f/run.lisp) |
| u01d300 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204111Z-cedb](../alacritty/pairs/2026-11-16T204111Z-cedb/run.lisp) |
| u01f3c7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204134Z-b7a7](../alacritty/pairs/2026-11-16T204134Z-b7a7/run.lisp) |
| u01f6b4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204137Z-a6b3](../alacritty/pairs/2026-11-16T204137Z-a6b3/run.lisp) |
| u01f3c4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204137Z-f80d](../alacritty/pairs/2026-11-16T204137Z-f80d/run.lisp) |
| u01f48f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204137Z-fb3a](../alacritty/pairs/2026-11-16T204137Z-fb3a/run.lisp) |
| u01f645 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204200Z-13c9](../alacritty/pairs/2026-11-16T204200Z-13c9/run.lisp) |
| u01f595 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204202Z-07b6](../alacritty/pairs/2026-11-16T204202Z-07b6/run.lisp) |
| u01f6a3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204202Z-6c42](../alacritty/pairs/2026-11-16T204202Z-6c42/run.lisp) |
| u01f939 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204203Z-c015](../alacritty/pairs/2026-11-16T204203Z-c015/run.lisp) |
| u01f6d9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T204226Z-383e](../alacritty/pairs/2026-11-16T204226Z-383e/run.lisp) |
| u01f919 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204227Z-e3b6](../alacritty/pairs/2026-11-16T204227Z-e3b6/run.lisp) |
| u01fa8c <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T204228Z-82ae](../alacritty/pairs/2026-11-16T204228Z-82ae/run.lisp) |
| u01f6d8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204228Z-a533](../alacritty/pairs/2026-11-16T204228Z-a533/run.lisp) |
| u01f9b9 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204251Z-4bb0](../alacritty/pairs/2026-11-16T204251Z-4bb0/run.lisp) |
| u01fa8b <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T204253Z-837e](../alacritty/pairs/2026-11-16T204253Z-837e/run.lisp) |
| u01f945 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204253Z-adeb](../alacritty/pairs/2026-11-16T204253Z-adeb/run.lisp) |
| u01fae8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204254Z-6161](../alacritty/pairs/2026-11-16T204254Z-6161/run.lisp) |
| u01facc <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T204317Z-d73e](../alacritty/pairs/2026-11-16T204317Z-d73e/run.lisp) |
| u01fa8d <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T204318Z-5b28](../alacritty/pairs/2026-11-16T204318Z-5b28/run.lisp) |
| u01fadd <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T204318Z-cc24](../alacritty/pairs/2026-11-16T204318Z-cc24/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../alacritty/pairs/2026-11-16T204319Z-e60b/run.lisp.evidence/2026-11-16T204319Z-e60b/1/1/captures/wcwidth-spec-width-wide--demo.png"><img src="../alacritty/pairs/2026-11-16T204319Z-e60b/run.lisp.evidence/2026-11-16T204319Z-e60b/1/1/captures/wcwidth-spec-width-wide--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T204319Z-e60b](../alacritty/pairs/2026-11-16T204319Z-e60b/run.lisp) |
| u01faf9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T204341Z-7560](../alacritty/pairs/2026-11-16T204341Z-7560/run.lisp) |
| u01fafa <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T204343Z-26bb](../alacritty/pairs/2026-11-16T204343Z-26bb/run.lisp) |
| u01faeb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T204343Z-7d5c](../alacritty/pairs/2026-11-16T204343Z-7d5c/run.lisp) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../alacritty/pairs/2026-11-16T204407Z-6553/run.lisp.evidence/2026-11-16T204407Z-6553/1/1/captures/wcwidth-spec-width-zwj--demo.png"><img src="../alacritty/pairs/2026-11-16T204407Z-6553/run.lisp.evidence/2026-11-16T204407Z-6553/1/1/captures/wcwidth-spec-width-zwj--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T204407Z-6553](../alacritty/pairs/2026-11-16T204407Z-6553/run.lisp) |
| u01f469-00200d-01f4bb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-16T204408Z-c11a](../alacritty/pairs/2026-11-16T204408Z-c11a/run.lisp) |
