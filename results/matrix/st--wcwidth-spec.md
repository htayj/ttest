# st--wcwidth-spec

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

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
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · u0000ad <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T211511Z-6734](../st/pairs/2026-11-16T211511Z-6734.tar.zst) |
| demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN | <img src="../media/3f/3fd87222f5bb20f3d9d99065bcac6305a78c86c14ee6af67645bb9f3e6219232.png" alt="Captured terminal output" width="240"> | [2026-11-16T211437Z-9071](../st/pairs/2026-11-16T211437Z-9071.tar.zst) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · u001160 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211538Z-cae8](../st/pairs/2026-11-16T211538Z-cae8.tar.zst) |
| u0011ff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211506Z-1a0a](../st/pairs/2026-11-16T211506Z-1a0a.tar.zst) |
| demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN | <img src="../media/e3/e3656c3a4a9d488fcd1da06d0bd40fb43611d8c5f5b38376f82e0b5d8f201eb3.png" alt="Captured terminal output" width="240"> | [2026-11-16T211443Z-ccb9](../st/pairs/2026-11-16T211443Z-ccb9.tar.zst) |
| u00115f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T211417Z-5594](../st/pairs/2026-11-16T211417Z-5594.tar.zst) |
| u00d7b0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211341Z-53ce](../st/pairs/2026-11-16T211341Z-53ce.tar.zst) |
| u001100-001161-0011a8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T211316Z-76ac](../st/pairs/2026-11-16T211316Z-76ac.tar.zst) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN | <img src="../media/d9/d92c2440cf916729f1dc510ef46f0b4b5f1e4c43ef57b7a2b29a5949e11f95f3.png" alt="Captured terminal output" width="240"> | [2026-11-16T211657Z-9b45](../st/pairs/2026-11-16T211657Z-9b45.tar.zst) |
| u000915-00094d-00200c-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T211631Z-db8d](../st/pairs/2026-11-16T211631Z-db8d.tar.zst) |
| u000915-00093c-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T211605Z-1a1e](../st/pairs/2026-11-16T211605Z-1a1e.tar.zst) |
| u000b95-000bcd-000b95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T211603Z-41be](../st/pairs/2026-11-16T211603Z-41be.tar.zst) |
| u000d9a-000dca-000d9a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T211539Z-09a9](../st/pairs/2026-11-16T211539Z-09a9.tar.zst) |
| u000915-00093c-00094d-00200d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T211535Z-7a7f](../st/pairs/2026-11-16T211535Z-7a7f.tar.zst) |
| u000915-00094d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T211512Z-1915](../st/pairs/2026-11-16T211512Z-1915.tar.zst) |
| u000c95-000ccd-000c95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T211431Z-c9a2](../st/pairs/2026-11-16T211431Z-c9a2.tar.zst) |
| u000915-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T211406Z-997e](../st/pairs/2026-11-16T211406Z-997e.tar.zst) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN | <img src="../media/b8/b8b9523760e1cd2241ca9e538750d21a91c3c29144ba95fce023168ea617c7bc.png" alt="Captured terminal output" width="240"> | [2026-11-16T212108Z-8a64](../st/pairs/2026-11-16T212108Z-8a64.tar.zst) |
| u011cb2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T212044Z-7a32](../st/pairs/2026-11-16T212044Z-7a32.tar.zst) |
| u011301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T212018Z-bed2](../st/pairs/2026-11-16T212018Z-bed2.tar.zst) |
| u011df0 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212017Z-912b](../st/pairs/2026-11-16T212017Z-912b.tar.zst) |
| u00a8c4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211953Z-9b7a](../st/pairs/2026-11-16T211953Z-9b7a.tar.zst) |
| u011442 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211952Z-7cce](../st/pairs/2026-11-16T211952Z-7cce.tar.zst) |
| u01e08f <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211952Z-12ac](../st/pairs/2026-11-16T211952Z-12ac.tar.zst) |
| u0020e2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211928Z-b6bc](../st/pairs/2026-11-16T211928Z-b6bc.tar.zst) |
| u011839 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211927Z-dfc2](../st/pairs/2026-11-16T211927Z-dfc2.tar.zst) |
| u010a06 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211926Z-6f5b](../st/pairs/2026-11-16T211926Z-6f5b.tar.zst) |
| u001b73 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211904Z-9faf](../st/pairs/2026-11-16T211904Z-9faf.tar.zst) |
| u0110b9 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211902Z-ade1](../st/pairs/2026-11-16T211902Z-ade1.tar.zst) |
| u0020e4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211901Z-ceba](../st/pairs/2026-11-16T211901Z-ceba.tar.zst) |
| u01da3b <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211851Z-3a8d](../st/pairs/2026-11-16T211851Z-3a8d.tar.zst) |
| u001752 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211839Z-a7cb](../st/pairs/2026-11-16T211839Z-a7cb.tar.zst) |
| u00a672 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211837Z-e6df](../st/pairs/2026-11-16T211837Z-e6df.tar.zst) |
| u001dff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211836Z-7213](../st/pairs/2026-11-16T211836Z-7213.tar.zst) |
| u0114c2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211825Z-0b6a](../st/pairs/2026-11-16T211825Z-0b6a.tar.zst) |
| u000d41 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211814Z-4ceb](../st/pairs/2026-11-16T211814Z-4ceb.tar.zst) |
| u0020e0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211812Z-3c44](../st/pairs/2026-11-16T211812Z-3c44.tar.zst) |
| u001abe <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211811Z-31a0](../st/pairs/2026-11-16T211811Z-31a0.tar.zst) |
| u011046 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211801Z-8c8f](../st/pairs/2026-11-16T211801Z-8c8f.tar.zst) |
| u000acd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211749Z-6a6c](../st/pairs/2026-11-16T211749Z-6a6c.tar.zst) |
| u001aec <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T211747Z-2f7d](../st/pairs/2026-11-16T211747Z-2f7d.tar.zst) |
| u000d4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211746Z-b594](../st/pairs/2026-11-16T211746Z-b594.tar.zst) |
| u00a670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211735Z-0c68](../st/pairs/2026-11-16T211735Z-0c68.tar.zst) |
| u000488 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211724Z-fde0](../st/pairs/2026-11-16T211724Z-fde0.tar.zst) |
| u001086 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211722Z-3fbd](../st/pairs/2026-11-16T211722Z-3fbd.tar.zst) |
| u000b63 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211720Z-d091](../st/pairs/2026-11-16T211720Z-d091.tar.zst) |
| u0020dd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211710Z-b401](../st/pairs/2026-11-16T211710Z-b401.tar.zst) |
| u000c4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211657Z-8d60](../st/pairs/2026-11-16T211657Z-8d60.tar.zst) |
| u000489 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211655Z-ebb4](../st/pairs/2026-11-16T211655Z-ebb4.tar.zst) |
| u001ade <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T211645Z-11e7](../st/pairs/2026-11-16T211645Z-11e7.tar.zst) |
| u0009cd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211631Z-010c](../st/pairs/2026-11-16T211631Z-010c.tar.zst) |
| latin-combining-acute <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T211630Z-1ff4](../st/pairs/2026-11-16T211630Z-1ff4.tar.zst) |
| u001074 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211620Z-c0d2](../st/pairs/2026-11-16T211620Z-c0d2.tar.zst) |
| u000301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211605Z-e5d5](../st/pairs/2026-11-16T211605Z-e5d5.tar.zst) |
| u000bcd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211552Z-4b1c](../st/pairs/2026-11-16T211552Z-4b1c.tar.zst) |
| u000670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: UNKNOWN |  | [2026-11-16T211525Z-4974](../st/pairs/2026-11-16T211525Z-4974.tar.zst) |
| u000061-000301-000308 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T211458Z-1def](../st/pairs/2026-11-16T211458Z-1def.tar.zst) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · u01f44d-01f3fb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: UNKNOWN |  | [2026-11-16T212135Z-e5c0](../st/pairs/2026-11-16T212135Z-e5c0.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: UNKNOWN | <img src="../media/4c/4c2796c9a94a22a12a00e67a345a2f23864ac3e47f2864fec4c0de1cc6217c2f.png" alt="Captured terminal output" width="240"> | [2026-11-16T212107Z-bbb7](../st/pairs/2026-11-16T212107Z-bbb7.tar.zst) |
| u000041-01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 3 cells; mode 2027: UNKNOWN |  | [2026-11-16T212043Z-75b4](../st/pairs/2026-11-16T212043Z-75b4.tar.zst) |
| u01f3ff <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T212018Z-9157](../st/pairs/2026-11-16T212018Z-9157.tar.zst) |
| u01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T211915Z-e319](../st/pairs/2026-11-16T211915Z-e319.tar.zst) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · u01f7f1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213815Z-0d63](../st/pairs/2026-11-16T213815Z-0d63.tar.zst) |
| u01f7ff <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213751Z-8707](../st/pairs/2026-11-16T213751Z-8707.tar.zst) |
| u01f093 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213750Z-2a16](../st/pairs/2026-11-16T213750Z-2a16.tar.zst) |
| u01f18d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213726Z-7782](../st/pairs/2026-11-16T213726Z-7782.tar.zst) |
| u016800 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213724Z-83b2](../st/pairs/2026-11-16T213724Z-83b2.tar.zst) |
| u01cec0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213701Z-1515](../st/pairs/2026-11-16T213701Z-1515.tar.zst) |
| u011a83 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213700Z-2a23](../st/pairs/2026-11-16T213700Z-2a23.tar.zst) |
| u01f67f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213700Z-08e2](../st/pairs/2026-11-16T213700Z-08e2.tar.zst) |
| u01e12c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213635Z-7d39](../st/pairs/2026-11-16T213635Z-7d39.tar.zst) |
| u01247f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213635Z-2d95](../st/pairs/2026-11-16T213635Z-2d95.tar.zst) |
| u00ffed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213634Z-a247](../st/pairs/2026-11-16T213634Z-a247.tar.zst) |
| demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN | <img src="../media/e0/e025b9f6022972a010f85065c8081d7e5c1e666dda58921df939310078b82708.png" alt="Captured terminal output" width="240"> | [2026-11-16T213620Z-e2b5](../st/pairs/2026-11-16T213620Z-e2b5.tar.zst) |
| u00ffee <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213610Z-d1ee](../st/pairs/2026-11-16T213610Z-d1ee.tar.zst) |
| u016100 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213610Z-7bfd](../st/pairs/2026-11-16T213610Z-7bfd.tar.zst) |
| u00ffd2 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213609Z-6575](../st/pairs/2026-11-16T213609Z-6575.tar.zst) |
| u01f3cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213555Z-2843](../st/pairs/2026-11-16T213555Z-2843.tar.zst) |
| u00ff66 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213545Z-adcb](../st/pairs/2026-11-16T213545Z-adcb.tar.zst) |
| u011172 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213545Z-67d3](../st/pairs/2026-11-16T213545Z-67d3.tar.zst) |
| u00ffd7 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213545Z-5256](../st/pairs/2026-11-16T213545Z-5256.tar.zst) |
| u01d74e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213530Z-c993](../st/pairs/2026-11-16T213530Z-c993.tar.zst) |
| u00ff6f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213521Z-d8b7](../st/pairs/2026-11-16T213521Z-d8b7.tar.zst) |
| u00ffe8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213520Z-874d](../st/pairs/2026-11-16T213520Z-874d.tar.zst) |
| u00a7dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213520Z-1f0f](../st/pairs/2026-11-16T213520Z-1f0f.tar.zst) |
| u012550 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213505Z-470b](../st/pairs/2026-11-16T213505Z-470b.tar.zst) |
| u00ab6c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213456Z-f105](../st/pairs/2026-11-16T213456Z-f105.tar.zst) |
| u00270d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213455Z-99ce](../st/pairs/2026-11-16T213455Z-99ce.tar.zst) |
| u00ff9f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213455Z-94c9](../st/pairs/2026-11-16T213455Z-94c9.tar.zst) |
| u010ec9 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213440Z-8b45](../st/pairs/2026-11-16T213440Z-8b45.tar.zst) |
| u0027e8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213430Z-ef75](../st/pairs/2026-11-16T213430Z-ef75.tar.zst) |
| u00ff64 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213430Z-7e62](../st/pairs/2026-11-16T213430Z-7e62.tar.zst) |
| u002596 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213429Z-d1b6](../st/pairs/2026-11-16T213429Z-d1b6.tar.zst) |
| u00ffda <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213415Z-b96f](../st/pairs/2026-11-16T213415Z-b96f.tar.zst) |
| u0025c1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213406Z-8549](../st/pairs/2026-11-16T213406Z-8549.tar.zst) |
| u002986 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213405Z-63f6](../st/pairs/2026-11-16T213405Z-63f6.tar.zst) |
| u0020c4 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213404Z-475f](../st/pairs/2026-11-16T213404Z-475f.tar.zst) |
| u00ff71 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213350Z-bb0f](../st/pairs/2026-11-16T213350Z-bb0f.tar.zst) |
| u002135 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213341Z-fcac](../st/pairs/2026-11-16T213341Z-fcac.tar.zst) |
| u001a4c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213339Z-9b86](../st/pairs/2026-11-16T213339Z-9b86.tar.zst) |
| u002642 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213339Z-30d7](../st/pairs/2026-11-16T213339Z-30d7.tar.zst) |
| u00abd0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213325Z-d935](../st/pairs/2026-11-16T213325Z-d935.tar.zst) |
| u001b33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213316Z-e40d](../st/pairs/2026-11-16T213316Z-e40d.tar.zst) |
| u00249c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213315Z-6e22](../st/pairs/2026-11-16T213315Z-6e22.tar.zst) |
| u000a36 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213314Z-e1bb](../st/pairs/2026-11-16T213314Z-e1bb.tar.zst) |
| u0027ed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213301Z-cf05](../st/pairs/2026-11-16T213301Z-cf05.tar.zst) |
| u000db3 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213252Z-994d](../st/pairs/2026-11-16T213252Z-994d.tar.zst) |
| u002033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213250Z-ec08](../st/pairs/2026-11-16T213250Z-ec08.tar.zst) |
| u00058c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213249Z-51cf](../st/pairs/2026-11-16T213249Z-51cf.tar.zst) |
| u0025cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213236Z-5477](../st/pairs/2026-11-16T213236Z-5477.tar.zst) |
| u0009dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213227Z-4c1e](../st/pairs/2026-11-16T213227Z-4c1e.tar.zst) |
| u0000b8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213225Z-f9c2](../st/pairs/2026-11-16T213225Z-f9c2.tar.zst) |
| u00108e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213225Z-30e9](../st/pairs/2026-11-16T213225Z-30e9.tar.zst) |
| u002206 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213211Z-a1c6](../st/pairs/2026-11-16T213211Z-a1c6.tar.zst) |
| u000142 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213202Z-5999](../st/pairs/2026-11-16T213202Z-5999.tar.zst) |
| u000a33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213200Z-f3f1](../st/pairs/2026-11-16T213200Z-f3f1.tar.zst) |
| u00007e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213200Z-6e80](../st/pairs/2026-11-16T213200Z-6e80.tar.zst) |
| u00201d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213146Z-6f96](../st/pairs/2026-11-16T213146Z-6f96.tar.zst) |
| u0000a0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213137Z-a608](../st/pairs/2026-11-16T213137Z-a608.tar.zst) |
| u0003b1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213135Z-5353](../st/pairs/2026-11-16T213135Z-5353.tar.zst) |
| u00007a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213135Z-0a17](../st/pairs/2026-11-16T213135Z-0a17.tar.zst) |
| u000e45 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213121Z-1508](../st/pairs/2026-11-16T213121Z-1508.tar.zst) |
| u00007b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213111Z-b560](../st/pairs/2026-11-16T213111Z-b560.tar.zst) |
| u000076 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213109Z-4949](../st/pairs/2026-11-16T213109Z-4949.tar.zst) |
| u0000b0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213108Z-af73](../st/pairs/2026-11-16T213108Z-af73.tar.zst) |
| u000a2a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213054Z-9e0c](../st/pairs/2026-11-16T213054Z-9e0c.tar.zst) |
| u000077 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213045Z-7deb](../st/pairs/2026-11-16T213045Z-7deb.tar.zst) |
| u000072 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213044Z-eeea](../st/pairs/2026-11-16T213044Z-eeea.tar.zst) |
| u00007d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213044Z-ebed](../st/pairs/2026-11-16T213044Z-ebed.tar.zst) |
| u0001cd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213027Z-f918](../st/pairs/2026-11-16T213027Z-f918.tar.zst) |
| u00006e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213017Z-eff8](../st/pairs/2026-11-16T213017Z-eff8.tar.zst) |
| u000073 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213017Z-c9f2](../st/pairs/2026-11-16T213017Z-c9f2.tar.zst) |
| u000079 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213017Z-38c0](../st/pairs/2026-11-16T213017Z-38c0.tar.zst) |
| u0000aa <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213000Z-ebf4](../st/pairs/2026-11-16T213000Z-ebf4.tar.zst) |
| u00006a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212951Z-8aea](../st/pairs/2026-11-16T212951Z-8aea.tar.zst) |
| u000075 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212951Z-8032](../st/pairs/2026-11-16T212951Z-8032.tar.zst) |
| u00006f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212950Z-ac74](../st/pairs/2026-11-16T212950Z-ac74.tar.zst) |
| u00007c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212933Z-e06f](../st/pairs/2026-11-16T212933Z-e06f.tar.zst) |
| u000071 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212925Z-8411](../st/pairs/2026-11-16T212925Z-8411.tar.zst) |
| u000066 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212925Z-43aa](../st/pairs/2026-11-16T212925Z-43aa.tar.zst) |
| u00006b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212924Z-038c](../st/pairs/2026-11-16T212924Z-038c.tar.zst) |
| u000078 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212906Z-a98b](../st/pairs/2026-11-16T212906Z-a98b.tar.zst) |
| u000067 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212858Z-75ed](../st/pairs/2026-11-16T212858Z-75ed.tar.zst) |
| u00006d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212857Z-e87f](../st/pairs/2026-11-16T212857Z-e87f.tar.zst) |
| u000062 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212857Z-8402](../st/pairs/2026-11-16T212857Z-8402.tar.zst) |
| u000074 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212839Z-528d](../st/pairs/2026-11-16T212839Z-528d.tar.zst) |
| u000063 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212831Z-e6a0](../st/pairs/2026-11-16T212831Z-e6a0.tar.zst) |
| u000069 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212831Z-e145](../st/pairs/2026-11-16T212831Z-e145.tar.zst) |
| u00005e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212830Z-44c2](../st/pairs/2026-11-16T212830Z-44c2.tar.zst) |
| u000070 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212812Z-07f2](../st/pairs/2026-11-16T212812Z-07f2.tar.zst) |
| u000065 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212804Z-ff4a](../st/pairs/2026-11-16T212804Z-ff4a.tar.zst) |
| u00005f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212804Z-1218](../st/pairs/2026-11-16T212804Z-1218.tar.zst) |
| u00005a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212803Z-f1e5](../st/pairs/2026-11-16T212803Z-f1e5.tar.zst) |
| u00006c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212746Z-3ead](../st/pairs/2026-11-16T212746Z-3ead.tar.zst) |
| u000061 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212737Z-da59](../st/pairs/2026-11-16T212737Z-da59.tar.zst) |
| u00005b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212737Z-d41e](../st/pairs/2026-11-16T212737Z-d41e.tar.zst) |
| u000056 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212736Z-4180](../st/pairs/2026-11-16T212736Z-4180.tar.zst) |
| u000068 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212719Z-40a9](../st/pairs/2026-11-16T212719Z-40a9.tar.zst) |
| u00005d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212710Z-aa95](../st/pairs/2026-11-16T212710Z-aa95.tar.zst) |
| u000052 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212710Z-9b7e](../st/pairs/2026-11-16T212710Z-9b7e.tar.zst) |
| u000057 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212710Z-6466](../st/pairs/2026-11-16T212710Z-6466.tar.zst) |
| u000064 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212654Z-c296](../st/pairs/2026-11-16T212654Z-c296.tar.zst) |
| u000053 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212645Z-47e8](../st/pairs/2026-11-16T212645Z-47e8.tar.zst) |
| u000059 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212645Z-332f](../st/pairs/2026-11-16T212645Z-332f.tar.zst) |
| u00004e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212644Z-a88e](../st/pairs/2026-11-16T212644Z-a88e.tar.zst) |
| u000060 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212629Z-74f7](../st/pairs/2026-11-16T212629Z-74f7.tar.zst) |
| u00004f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212620Z-6f95](../st/pairs/2026-11-16T212620Z-6f95.tar.zst) |
| u00004a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212619Z-dd44](../st/pairs/2026-11-16T212619Z-dd44.tar.zst) |
| u000055 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212619Z-ab31](../st/pairs/2026-11-16T212619Z-ab31.tar.zst) |
| u00005c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212603Z-f0f8](../st/pairs/2026-11-16T212603Z-f0f8.tar.zst) |
| u00004b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212555Z-bb9a](../st/pairs/2026-11-16T212555Z-bb9a.tar.zst) |
| u000046 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212554Z-e193](../st/pairs/2026-11-16T212554Z-e193.tar.zst) |
| u000051 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212554Z-d185](../st/pairs/2026-11-16T212554Z-d185.tar.zst) |
| u000058 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212538Z-9b13](../st/pairs/2026-11-16T212538Z-9b13.tar.zst) |
| u000047 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212530Z-0cd9](../st/pairs/2026-11-16T212530Z-0cd9.tar.zst) |
| u00004d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212529Z-b963](../st/pairs/2026-11-16T212529Z-b963.tar.zst) |
| u000042 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212529Z-2559](../st/pairs/2026-11-16T212529Z-2559.tar.zst) |
| u000054 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212513Z-71b5](../st/pairs/2026-11-16T212513Z-71b5.tar.zst) |
| u000049 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212504Z-e17e](../st/pairs/2026-11-16T212504Z-e17e.tar.zst) |
| u000043 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212504Z-831e](../st/pairs/2026-11-16T212504Z-831e.tar.zst) |
| u00003e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212504Z-0063](../st/pairs/2026-11-16T212504Z-0063.tar.zst) |
| u000050 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212448Z-8123](../st/pairs/2026-11-16T212448Z-8123.tar.zst) |
| u000045 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212439Z-cc27](../st/pairs/2026-11-16T212439Z-cc27.tar.zst) |
| u00003f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212439Z-8d73](../st/pairs/2026-11-16T212439Z-8d73.tar.zst) |
| u00003a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212438Z-db5a](../st/pairs/2026-11-16T212438Z-db5a.tar.zst) |
| u00004c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212423Z-4596](../st/pairs/2026-11-16T212423Z-4596.tar.zst) |
| u000036 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212412Z-f2cc](../st/pairs/2026-11-16T212412Z-f2cc.tar.zst) |
| u00003b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212412Z-739e](../st/pairs/2026-11-16T212412Z-739e.tar.zst) |
| u000041 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212412Z-534e](../st/pairs/2026-11-16T212412Z-534e.tar.zst) |
| u000048 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212355Z-062e](../st/pairs/2026-11-16T212355Z-062e.tar.zst) |
| u000037 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212344Z-f2ae](../st/pairs/2026-11-16T212344Z-f2ae.tar.zst) |
| u00003d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212344Z-bc54](../st/pairs/2026-11-16T212344Z-bc54.tar.zst) |
| u000032 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212344Z-07c0](../st/pairs/2026-11-16T212344Z-07c0.tar.zst) |
| u000044 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212328Z-108c](../st/pairs/2026-11-16T212328Z-108c.tar.zst) |
| u00002e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212318Z-8546](../st/pairs/2026-11-16T212318Z-8546.tar.zst) |
| u000033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212318Z-2797](../st/pairs/2026-11-16T212318Z-2797.tar.zst) |
| u000039 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212317Z-00bd](../st/pairs/2026-11-16T212317Z-00bd.tar.zst) |
| u000040 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212302Z-c8dd](../st/pairs/2026-11-16T212302Z-c8dd.tar.zst) |
| u00002a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212251Z-59bf](../st/pairs/2026-11-16T212251Z-59bf.tar.zst) |
| u00002f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212251Z-4afd](../st/pairs/2026-11-16T212251Z-4afd.tar.zst) |
| u000035 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212249Z-ffcc](../st/pairs/2026-11-16T212249Z-ffcc.tar.zst) |
| u00003c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212234Z-eecb](../st/pairs/2026-11-16T212234Z-eecb.tar.zst) |
| u00002b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212224Z-b619](../st/pairs/2026-11-16T212224Z-b619.tar.zst) |
| u000026 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212224Z-9a32](../st/pairs/2026-11-16T212224Z-9a32.tar.zst) |
| u000031 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212223Z-ed1b](../st/pairs/2026-11-16T212223Z-ed1b.tar.zst) |
| u000038 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212209Z-b7eb](../st/pairs/2026-11-16T212209Z-b7eb.tar.zst) |
| u000022 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212200Z-6bdf](../st/pairs/2026-11-16T212200Z-6bdf.tar.zst) |
| u000027 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212159Z-b0c4](../st/pairs/2026-11-16T212159Z-b0c4.tar.zst) |
| u00002d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212158Z-bae4](../st/pairs/2026-11-16T212158Z-bae4.tar.zst) |
| u000034 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212145Z-370a](../st/pairs/2026-11-16T212145Z-370a.tar.zst) |
| u000023 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212134Z-bd20](../st/pairs/2026-11-16T212134Z-bd20.tar.zst) |
| u000029 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212133Z-03bb](../st/pairs/2026-11-16T212133Z-03bb.tar.zst) |
| u000030 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212120Z-090d](../st/pairs/2026-11-16T212120Z-090d.tar.zst) |
| u000025 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212108Z-bab2](../st/pairs/2026-11-16T212108Z-bab2.tar.zst) |
| u00002c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212056Z-9c1b](../st/pairs/2026-11-16T212056Z-9c1b.tar.zst) |
| u000021 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212043Z-2789](../st/pairs/2026-11-16T212043Z-2789.tar.zst) |
| u000028 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212031Z-565a](../st/pairs/2026-11-16T212031Z-565a.tar.zst) |
| u000024 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T212006Z-93ad](../st/pairs/2026-11-16T212006Z-93ad.tar.zst) |
| u000020 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T211940Z-acdb](../st/pairs/2026-11-16T211940Z-acdb.tar.zst) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN | <img src="../media/48/48d33ff3bfd35d62dc47335c3ff29e975718ab50005f7fe566bb7b145ab73b7a.png" alt="Captured terminal output" width="240"> | [2026-11-16T213908Z-545e](../st/pairs/2026-11-16T213908Z-545e.tar.zst) |
| u01f1e6-01f1e7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T213841Z-5e92](../st/pairs/2026-11-16T213841Z-5e92.tar.zst) |
| u01f1e6-01f1e7-01f1e8 <sub>draft</sub> | fail ×2 | expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: UNKNOWN |  | [2026-11-16T213816Z-fb12](../st/pairs/2026-11-16T213816Z-fb12.tar.zst) |
| u01f1ff <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213750Z-80bc](../st/pairs/2026-11-16T213750Z-80bc.tar.zst) |
| u01f1e6 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213725Z-0aa7](../st/pairs/2026-11-16T213725Z-0aa7.tar.zst) |
| u01f1e6-01f1e7-01f1e8-01f1e9 <sub>draft</sub> | pass ×2 | Observed advance: 4 cells; mode 2027: UNKNOWN |  | [2026-11-16T213646Z-37f9](../st/pairs/2026-11-16T213646Z-37f9.tar.zst) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · u0116b6 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214028Z-7a35](../st/pairs/2026-11-16T214028Z-7a35.tar.zst) |
| u00abe9 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214002Z-0510](../st/pairs/2026-11-16T214002Z-0510.tar.zst) |
| u0119d1 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214001Z-86cc](../st/pairs/2026-11-16T214001Z-86cc.tar.zst) |
| u00102c <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213936Z-8847](../st/pairs/2026-11-16T213936Z-8847.tar.zst) |
| u011002 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213935Z-0873](../st/pairs/2026-11-16T213935Z-0873.tar.zst) |
| u001ba7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213909Z-6ffa](../st/pairs/2026-11-16T213909Z-6ffa.tar.zst) |
| u0110b7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213908Z-5fd0](../st/pairs/2026-11-16T213908Z-5fd0.tar.zst) |
| u00093b <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213842Z-4ca0](../st/pairs/2026-11-16T213842Z-4ca0.tar.zst) |
| u00aaee <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213842Z-0a70](../st/pairs/2026-11-16T213842Z-0a70.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN | <img src="../media/8c/8c884cba143e815c7b98fc7b99015716368e28dc711db24b3adcdbabe92f08a3.png" alt="Captured terminal output" width="240"> | [2026-11-16T213826Z-c1cf](../st/pairs/2026-11-16T213826Z-c1cf.tar.zst) |
| u000d02 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213815Z-8577](../st/pairs/2026-11-16T213815Z-8577.tar.zst) |
| u011082 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213801Z-7e4e](../st/pairs/2026-11-16T213801Z-7e4e.tar.zst) |
| u00a952 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213736Z-e4be](../st/pairs/2026-11-16T213736Z-e4be.tar.zst) |
| u000c44 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213711Z-ade6](../st/pairs/2026-11-16T213711Z-ade6.tar.zst) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · u00231a-00fe0e <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214056Z-dbc8](../st/pairs/2026-11-16T214056Z-dbc8.tar.zst) |
| u00263a-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214028Z-6f05](../st/pairs/2026-11-16T214028Z-6f05.tar.zst) |
| u01f600-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214001Z-31a5](../st/pairs/2026-11-16T214001Z-31a5.tar.zst) |
| u000041-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213934Z-3ddb](../st/pairs/2026-11-16T213934Z-3ddb.tar.zst) |
| u002764-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213854Z-3b57](../st/pairs/2026-11-16T213854Z-3b57.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: UNKNOWN | <img src="../media/0d/0d612f3a0af15a14c70bf930f612eb962016ca59ede259f0c37f2bd39f9b11c0.png" alt="Captured terminal output" width="240"> | [2026-11-16T200500Z-1c8b](../st/pairs/2026-11-16T200500Z-1c8b.tar.zst) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · u01f600-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214155Z-b097](../st/pairs/2026-11-16T214155Z-b097.tar.zst) |
| u000041-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214124Z-b770](../st/pairs/2026-11-16T214124Z-b770.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN | <img src="../media/bd/bdb6d02db5b1b9347dfddb0a957166e350a10d1bc38e5a4dd5624ef9707d405d.png" alt="Captured terminal output" width="240"> | [2026-11-16T214123Z-5691](../st/pairs/2026-11-16T214123Z-5691.tar.zst) |
| u00231a-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214056Z-3590](../st/pairs/2026-11-16T214056Z-3590.tar.zst) |
| u002764-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214028Z-9450](../st/pairs/2026-11-16T214028Z-9450.tar.zst) |
| u00263a-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T213920Z-fe94](../st/pairs/2026-11-16T213920Z-fe94.tar.zst) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · u01faf9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214657Z-f177](../st/pairs/2026-11-16T214657Z-f177.tar.zst) |
| u01facc <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214629Z-a27a](../st/pairs/2026-11-16T214629Z-a27a.tar.zst) |
| u01fafa <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214629Z-1dca](../st/pairs/2026-11-16T214629Z-1dca.tar.zst) |
| u01f9b9 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214603Z-daa2](../st/pairs/2026-11-16T214603Z-daa2.tar.zst) |
| u01fadd <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214603Z-c838](../st/pairs/2026-11-16T214603Z-c838.tar.zst) |
| u01f6d9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214536Z-c825](../st/pairs/2026-11-16T214536Z-c825.tar.zst) |
| u01fa8b <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214536Z-aacf](../st/pairs/2026-11-16T214536Z-aacf.tar.zst) |
| u01faeb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214536Z-5dcc](../st/pairs/2026-11-16T214536Z-5dcc.tar.zst) |
| u01f645 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214510Z-b415](../st/pairs/2026-11-16T214510Z-b415.tar.zst) |
| u01f919 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214509Z-4660](../st/pairs/2026-11-16T214509Z-4660.tar.zst) |
| u01fa8d <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214509Z-39ce](../st/pairs/2026-11-16T214509Z-39ce.tar.zst) |
| demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN | <img src="../media/5a/5a05e2b45c516c371048820e15566f7f12bbfcaccbbcd6001bf57f0796f7a1a6.png" alt="Captured terminal output" width="240"> | [2026-11-16T214454Z-8892](../st/pairs/2026-11-16T214454Z-8892.tar.zst) |
| u01f3c7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214443Z-7023](../st/pairs/2026-11-16T214443Z-7023.tar.zst) |
| u01f6a3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214442Z-a0c3](../st/pairs/2026-11-16T214442Z-a0c3.tar.zst) |
| u01f945 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214442Z-0b49](../st/pairs/2026-11-16T214442Z-0b49.tar.zst) |
| u01fae8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214426Z-6d0e](../st/pairs/2026-11-16T214426Z-6d0e.tar.zst) |
| u01aff5 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214415Z-383c](../st/pairs/2026-11-16T214415Z-383c.tar.zst) |
| u01f48f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214414Z-bcfa](../st/pairs/2026-11-16T214414Z-bcfa.tar.zst) |
| u01f6d8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214414Z-848a](../st/pairs/2026-11-16T214414Z-848a.tar.zst) |
| u01fa8c <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: UNKNOWN |  | [2026-11-16T214357Z-efc1](../st/pairs/2026-11-16T214357Z-efc1.tar.zst) |
| u00ffe3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214346Z-cb37](../st/pairs/2026-11-16T214346Z-cb37.tar.zst) |
| u01d300 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214346Z-0c18](../st/pairs/2026-11-16T214346Z-0c18.tar.zst) |
| u01f595 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214345Z-510a](../st/pairs/2026-11-16T214345Z-510a.tar.zst) |
| u01f939 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214329Z-2146](../st/pairs/2026-11-16T214329Z-2146.tar.zst) |
| u00ffe6 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214319Z-9b06](../st/pairs/2026-11-16T214319Z-9b06.tar.zst) |
| u00ff5a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214319Z-883d](../st/pairs/2026-11-16T214319Z-883d.tar.zst) |
| u01f3c4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214318Z-871f](../st/pairs/2026-11-16T214318Z-871f.tar.zst) |
| u01f6b4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214304Z-3a34](../st/pairs/2026-11-16T214304Z-3a34.tar.zst) |
| u00ff5c <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214253Z-cc0a](../st/pairs/2026-11-16T214253Z-cc0a.tar.zst) |
| u00ff1f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214253Z-aa96](../st/pairs/2026-11-16T214253Z-aa96.tar.zst) |
| u01aff0 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214251Z-d039](../st/pairs/2026-11-16T214251Z-d039.tar.zst) |
| u01f54b <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214235Z-8a40](../st/pairs/2026-11-16T214235Z-8a40.tar.zst) |
| u0031ef <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214226Z-b6f7](../st/pairs/2026-11-16T214226Z-b6f7.tar.zst) |
| u00ff21 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214224Z-f18c](../st/pairs/2026-11-16T214224Z-f18c.tar.zst) |
| u00ffe2 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214222Z-d668](../st/pairs/2026-11-16T214222Z-d668.tar.zst) |
| u01f248 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214205Z-1589](../st/pairs/2026-11-16T214205Z-1589.tar.zst) |
| u00a016 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214155Z-0d66](../st/pairs/2026-11-16T214155Z-0d66.tar.zst) |
| u00ff41 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214153Z-2be8](../st/pairs/2026-11-16T214153Z-2be8.tar.zst) |
| u018d80 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214135Z-2277](../st/pairs/2026-11-16T214135Z-2277.tar.zst) |
| u00ff0d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214123Z-c4f1](../st/pairs/2026-11-16T214123Z-c4f1.tar.zst) |
| u00ff5d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214108Z-4dbd](../st/pairs/2026-11-16T214108Z-4dbd.tar.zst) |
| u003015 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214056Z-b2f4](../st/pairs/2026-11-16T214056Z-b2f4.tar.zst) |
| u00ff3d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214039Z-8d65](../st/pairs/2026-11-16T214039Z-8d65.tar.zst) |
| u00ff05 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T214012Z-fdbd](../st/pairs/2026-11-16T214012Z-fdbd.tar.zst) |
| u00274e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: UNKNOWN |  | [2026-11-16T213946Z-737e](../st/pairs/2026-11-16T213946Z-737e.tar.zst) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: UNKNOWN | <img src="../media/8e/8e442158b5abce1315b66392c0eabcb5e48b625aef54521f951e4e0b816f191b.png" alt="Captured terminal output" width="240"> | [2026-11-16T214725Z-d4f5](../st/pairs/2026-11-16T214725Z-d4f5.tar.zst) |
| u01f469-00200d-01f4bb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: UNKNOWN |  | [2026-11-16T214603Z-9bb5](../st/pairs/2026-11-16T214603Z-9bb5.tar.zst) |
