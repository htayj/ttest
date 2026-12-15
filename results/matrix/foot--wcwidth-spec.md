# foot--wcwidth-spec

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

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
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · u0000ad <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T140420Z-ea4d](../foot/pairs/2026-11-17T140420Z-ea4d.tar.zst) |
| demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 | <img src="../media/c4/c4a0118d2d77983e83e269f7361522fc9b53161c832d702f039d6b32fcc2c163.png" alt="Captured terminal output" width="240"> | [2026-11-16T201114Z-a0a6](../foot/pairs/2026-11-16T201114Z-a0a6.tar.zst) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · u00d7b0 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T140452Z-7774](../foot/pairs/2026-11-17T140452Z-7774.tar.zst) |
| u001160 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T140441Z-5ff5](../foot/pairs/2026-11-17T140441Z-5ff5.tar.zst) |
| u001100-001161-0011a8 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2 |  | [2026-11-17T140430Z-6d09](../foot/pairs/2026-11-17T140430Z-6d09.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2 | <img src="../media/ba/ba094c988cc98c348ebb1389238e6ebf2a727bd97deeba7eee56b2173b369b34.png" alt="Captured terminal output" width="240"> | [2026-11-16T201215Z-91eb](../foot/pairs/2026-11-16T201215Z-91eb.tar.zst) |
| u0011ff <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T201203Z-5107](../foot/pairs/2026-11-16T201203Z-5107.tar.zst) |
| u00115f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T201151Z-dbb1](../foot/pairs/2026-11-16T201151Z-dbb1.tar.zst) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 | <img src="../media/c6/c64e84e82ec432dc110098e2116de707663dbe5cd136fc8eaee285f9bbbaf96f.png" alt="Captured terminal output" width="240"> | [2026-11-17T140546Z-dce3](../foot/pairs/2026-11-17T140546Z-dce3.tar.zst) |
| u000c95-000ccd-000c95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T140535Z-e79d](../foot/pairs/2026-11-17T140535Z-e79d.tar.zst) |
| u000915-00094d-00200c-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T140524Z-2ec7](../foot/pairs/2026-11-17T140524Z-2ec7.tar.zst) |
| u000915-00093e <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T140513Z-c586](../foot/pairs/2026-11-17T140513Z-c586.tar.zst) |
| u000915-00093c-00093e <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T140502Z-f8b9](../foot/pairs/2026-11-17T140502Z-f8b9.tar.zst) |
| u000d9a-000dca-000d9a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T201305Z-a60d](../foot/pairs/2026-11-16T201305Z-a60d.tar.zst) |
| u000b95-000bcd-000b95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T201252Z-7509](../foot/pairs/2026-11-16T201252Z-7509.tar.zst) |
| u000915-00094d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T201240Z-fd8c](../foot/pairs/2026-11-16T201240Z-fd8c.tar.zst) |
| u000915-00093c-00094d-00200d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T201228Z-8a70](../foot/pairs/2026-11-16T201228Z-8a70.tar.zst) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 | <img src="../media/ae/ae93594fef470f2b8b3a047f84567d3836845a0cfc8979c8b067414ad53ecd9a.png" alt="Captured terminal output" width="240"> | [2026-11-17T141058Z-6b7b](../foot/pairs/2026-11-17T141058Z-6b7b.tar.zst) |
| u01da3b <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T141047Z-9a82](../foot/pairs/2026-11-17T141047Z-9a82.tar.zst) |
| u011cb2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T141036Z-91ce](../foot/pairs/2026-11-17T141036Z-91ce.tar.zst) |
| u0114c2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T141025Z-34e4](../foot/pairs/2026-11-17T141025Z-34e4.tar.zst) |
| u011301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T141014Z-241a](../foot/pairs/2026-11-17T141014Z-241a.tar.zst) |
| u011046 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140903Z-1bcd](../foot/pairs/2026-11-17T140903Z-1bcd.tar.zst) |
| u00a8c4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140851Z-95d3](../foot/pairs/2026-11-17T140851Z-95d3.tar.zst) |
| u00a670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140840Z-6567](../foot/pairs/2026-11-17T140840Z-6567.tar.zst) |
| u0020e2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140829Z-1d98](../foot/pairs/2026-11-17T140829Z-1d98.tar.zst) |
| u0020dd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140747Z-6049](../foot/pairs/2026-11-17T140747Z-6049.tar.zst) |
| u001b73 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140736Z-2e35](../foot/pairs/2026-11-17T140736Z-2e35.tar.zst) |
| u001ade <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140725Z-2644](../foot/pairs/2026-11-17T140725Z-2644.tar.zst) |
| u001752 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140714Z-7b1a](../foot/pairs/2026-11-17T140714Z-7b1a.tar.zst) |
| u001074 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140703Z-47fa](../foot/pairs/2026-11-17T140703Z-47fa.tar.zst) |
| u000d41 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140652Z-3d1b](../foot/pairs/2026-11-17T140652Z-3d1b.tar.zst) |
| u000bcd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140641Z-ece5](../foot/pairs/2026-11-17T140641Z-ece5.tar.zst) |
| u000acd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140630Z-d250](../foot/pairs/2026-11-17T140630Z-d250.tar.zst) |
| u000670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140619Z-940b](../foot/pairs/2026-11-17T140619Z-940b.tar.zst) |
| u000488 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T140608Z-3e88](../foot/pairs/2026-11-17T140608Z-3e88.tar.zst) |
| u000061-000301-000308 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T140557Z-5c2f](../foot/pairs/2026-11-17T140557Z-5c2f.tar.zst) |
| u01e08f <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201740Z-e5a4](../foot/pairs/2026-11-16T201740Z-e5a4.tar.zst) |
| u011df0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201722Z-e74a](../foot/pairs/2026-11-16T201722Z-e74a.tar.zst) |
| u011839 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201710Z-6f2d](../foot/pairs/2026-11-16T201710Z-6f2d.tar.zst) |
| u011442 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201657Z-b2cb](../foot/pairs/2026-11-16T201657Z-b2cb.tar.zst) |
| u0110b9 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201644Z-5c68](../foot/pairs/2026-11-16T201644Z-5c68.tar.zst) |
| u010a06 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201630Z-35e2](../foot/pairs/2026-11-16T201630Z-35e2.tar.zst) |
| u00a672 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201617Z-5c58](../foot/pairs/2026-11-16T201617Z-5c58.tar.zst) |
| u0020e4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201605Z-bae3](../foot/pairs/2026-11-16T201605Z-bae3.tar.zst) |
| u0020e0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201552Z-3791](../foot/pairs/2026-11-16T201552Z-3791.tar.zst) |
| u001dff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201538Z-c42e](../foot/pairs/2026-11-16T201538Z-c42e.tar.zst) |
| u001aec <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201524Z-67eb](../foot/pairs/2026-11-16T201524Z-67eb.tar.zst) |
| u001abe <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201511Z-0848](../foot/pairs/2026-11-16T201511Z-0848.tar.zst) |
| u001086 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201456Z-f183](../foot/pairs/2026-11-16T201456Z-f183.tar.zst) |
| u000d4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201442Z-ba30](../foot/pairs/2026-11-16T201442Z-ba30.tar.zst) |
| u000c4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201430Z-2276](../foot/pairs/2026-11-16T201430Z-2276.tar.zst) |
| u000b63 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201416Z-6d96](../foot/pairs/2026-11-16T201416Z-6d96.tar.zst) |
| u0009cd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201401Z-6265](../foot/pairs/2026-11-16T201401Z-6265.tar.zst) |
| u000489 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201345Z-df0c](../foot/pairs/2026-11-16T201345Z-df0c.tar.zst) |
| u000301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T201331Z-3a40](../foot/pairs/2026-11-16T201331Z-3a40.tar.zst) |
| latin-combining-acute <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T201319Z-d7dd](../foot/pairs/2026-11-16T201319Z-d7dd.tar.zst) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · u01f44d-01f3fb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2 |  | [2026-11-17T141120Z-4d33](../foot/pairs/2026-11-17T141120Z-4d33.tar.zst) |
| u01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T141109Z-ac8b](../foot/pairs/2026-11-17T141109Z-ac8b.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2 | <img src="../media/8a/8a4109b15b25037ee4593b19b14c6a33625b653ac35816942a3734112bf184a8.png" alt="Captured terminal output" width="240"> | [2026-11-16T201821Z-a258](../foot/pairs/2026-11-16T201821Z-a258.tar.zst) |
| u01f3ff <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T201807Z-9f6c](../foot/pairs/2026-11-16T201807Z-9f6c.tar.zst) |
| u000041-01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 3 cells; mode 2027: 2 |  | [2026-11-16T201753Z-7d66](../foot/pairs/2026-11-16T201753Z-7d66.tar.zst) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 | <img src="../media/4b/4b511d52dfa8141806d3c6329457c5395ae1449be2eabcc2e8cda4fc9fda6e48.png" alt="Captured terminal output" width="240"> | [2026-11-17T142542Z-69d6](../foot/pairs/2026-11-17T142542Z-69d6.tar.zst) |
| u01f7f1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142532Z-8c46](../foot/pairs/2026-11-17T142532Z-8c46.tar.zst) |
| u01f3cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142520Z-841d](../foot/pairs/2026-11-17T142520Z-841d.tar.zst) |
| u01f093 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142510Z-8089](../foot/pairs/2026-11-17T142510Z-8089.tar.zst) |
| u01d74e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142458Z-5d37](../foot/pairs/2026-11-17T142458Z-5d37.tar.zst) |
| u016800 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142447Z-547f](../foot/pairs/2026-11-17T142447Z-547f.tar.zst) |
| u012550 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142436Z-fb77](../foot/pairs/2026-11-17T142436Z-fb77.tar.zst) |
| u011a83 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142425Z-1681](../foot/pairs/2026-11-17T142425Z-1681.tar.zst) |
| u010ec9 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142414Z-32d0](../foot/pairs/2026-11-17T142414Z-32d0.tar.zst) |
| u00ffed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142403Z-da08](../foot/pairs/2026-11-17T142403Z-da08.tar.zst) |
| u00ffda <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142352Z-16e3](../foot/pairs/2026-11-17T142352Z-16e3.tar.zst) |
| u00ffd2 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142341Z-0340](../foot/pairs/2026-11-17T142341Z-0340.tar.zst) |
| u00ff71 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142331Z-c0e2](../foot/pairs/2026-11-17T142331Z-c0e2.tar.zst) |
| u00ff66 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142320Z-a819](../foot/pairs/2026-11-17T142320Z-a819.tar.zst) |
| u00abd0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142309Z-d1b4](../foot/pairs/2026-11-17T142309Z-d1b4.tar.zst) |
| u00a7dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142258Z-fad2](../foot/pairs/2026-11-17T142258Z-fad2.tar.zst) |
| u0027ed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142247Z-1841](../foot/pairs/2026-11-17T142247Z-1841.tar.zst) |
| u00270d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142236Z-9c2c](../foot/pairs/2026-11-17T142236Z-9c2c.tar.zst) |
| u0025cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142225Z-14b8](../foot/pairs/2026-11-17T142225Z-14b8.tar.zst) |
| u002596 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142215Z-8db2](../foot/pairs/2026-11-17T142215Z-8db2.tar.zst) |
| u002206 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142204Z-2ea7](../foot/pairs/2026-11-17T142204Z-2ea7.tar.zst) |
| u0020c4 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142153Z-5367](../foot/pairs/2026-11-17T142153Z-5367.tar.zst) |
| u00201d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142142Z-c95b](../foot/pairs/2026-11-17T142142Z-c95b.tar.zst) |
| u001a4c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142131Z-2105](../foot/pairs/2026-11-17T142131Z-2105.tar.zst) |
| u000e45 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142120Z-3038](../foot/pairs/2026-11-17T142120Z-3038.tar.zst) |
| u000a36 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142109Z-7162](../foot/pairs/2026-11-17T142109Z-7162.tar.zst) |
| u000a2a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142058Z-a976](../foot/pairs/2026-11-17T142058Z-a976.tar.zst) |
| u00058c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142047Z-b57c](../foot/pairs/2026-11-17T142047Z-b57c.tar.zst) |
| u0001cd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142036Z-f129](../foot/pairs/2026-11-17T142036Z-f129.tar.zst) |
| u0000b8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142025Z-4e44](../foot/pairs/2026-11-17T142025Z-4e44.tar.zst) |
| u0000aa <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142014Z-67d2](../foot/pairs/2026-11-17T142014Z-67d2.tar.zst) |
| u00007e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142004Z-3f9e](../foot/pairs/2026-11-17T142004Z-3f9e.tar.zst) |
| u00007c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141952Z-b2c7](../foot/pairs/2026-11-17T141952Z-b2c7.tar.zst) |
| u00007a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141942Z-f11b](../foot/pairs/2026-11-17T141942Z-f11b.tar.zst) |
| u000078 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141931Z-c86f](../foot/pairs/2026-11-17T141931Z-c86f.tar.zst) |
| u000076 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141920Z-fb1b](../foot/pairs/2026-11-17T141920Z-fb1b.tar.zst) |
| u000074 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141909Z-90d4](../foot/pairs/2026-11-17T141909Z-90d4.tar.zst) |
| u000072 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141858Z-9f77](../foot/pairs/2026-11-17T141858Z-9f77.tar.zst) |
| u000070 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141847Z-4e9a](../foot/pairs/2026-11-17T141847Z-4e9a.tar.zst) |
| u00006e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141836Z-e51b](../foot/pairs/2026-11-17T141836Z-e51b.tar.zst) |
| u00006c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141825Z-635e](../foot/pairs/2026-11-17T141825Z-635e.tar.zst) |
| u00006a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141814Z-55aa](../foot/pairs/2026-11-17T141814Z-55aa.tar.zst) |
| u000068 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141804Z-c3f5](../foot/pairs/2026-11-17T141804Z-c3f5.tar.zst) |
| u000066 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141753Z-4365](../foot/pairs/2026-11-17T141753Z-4365.tar.zst) |
| u000064 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141742Z-0b6e](../foot/pairs/2026-11-17T141742Z-0b6e.tar.zst) |
| u000062 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141731Z-0a2d](../foot/pairs/2026-11-17T141731Z-0a2d.tar.zst) |
| u000060 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141720Z-df22](../foot/pairs/2026-11-17T141720Z-df22.tar.zst) |
| u00005e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141709Z-2f31](../foot/pairs/2026-11-17T141709Z-2f31.tar.zst) |
| u00005c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141658Z-369f](../foot/pairs/2026-11-17T141658Z-369f.tar.zst) |
| u00005a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141647Z-0e7b](../foot/pairs/2026-11-17T141647Z-0e7b.tar.zst) |
| u000058 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141636Z-fad0](../foot/pairs/2026-11-17T141636Z-fad0.tar.zst) |
| u000056 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141625Z-6509](../foot/pairs/2026-11-17T141625Z-6509.tar.zst) |
| u000054 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141614Z-7543](../foot/pairs/2026-11-17T141614Z-7543.tar.zst) |
| u000052 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141603Z-8e85](../foot/pairs/2026-11-17T141603Z-8e85.tar.zst) |
| u000050 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141553Z-b5ae](../foot/pairs/2026-11-17T141553Z-b5ae.tar.zst) |
| u00004e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141542Z-20be](../foot/pairs/2026-11-17T141542Z-20be.tar.zst) |
| u00004c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141531Z-189d](../foot/pairs/2026-11-17T141531Z-189d.tar.zst) |
| u00004a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141520Z-1eaf](../foot/pairs/2026-11-17T141520Z-1eaf.tar.zst) |
| u000048 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141509Z-d92f](../foot/pairs/2026-11-17T141509Z-d92f.tar.zst) |
| u000046 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141458Z-45e7](../foot/pairs/2026-11-17T141458Z-45e7.tar.zst) |
| u000044 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141447Z-504e](../foot/pairs/2026-11-17T141447Z-504e.tar.zst) |
| u000042 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141436Z-c72a](../foot/pairs/2026-11-17T141436Z-c72a.tar.zst) |
| u000040 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141425Z-c5ee](../foot/pairs/2026-11-17T141425Z-c5ee.tar.zst) |
| u00003e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141414Z-ffa0](../foot/pairs/2026-11-17T141414Z-ffa0.tar.zst) |
| u00003c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141403Z-0e7d](../foot/pairs/2026-11-17T141403Z-0e7d.tar.zst) |
| u00003a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141352Z-c106](../foot/pairs/2026-11-17T141352Z-c106.tar.zst) |
| u000038 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141341Z-9ff1](../foot/pairs/2026-11-17T141341Z-9ff1.tar.zst) |
| u000036 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141330Z-2173](../foot/pairs/2026-11-17T141330Z-2173.tar.zst) |
| u000034 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141320Z-cb84](../foot/pairs/2026-11-17T141320Z-cb84.tar.zst) |
| u000032 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141309Z-1659](../foot/pairs/2026-11-17T141309Z-1659.tar.zst) |
| u000030 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141258Z-b50a](../foot/pairs/2026-11-17T141258Z-b50a.tar.zst) |
| u00002e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141247Z-4d3d](../foot/pairs/2026-11-17T141247Z-4d3d.tar.zst) |
| u00002c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141236Z-aaff](../foot/pairs/2026-11-17T141236Z-aaff.tar.zst) |
| u00002a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141225Z-069f](../foot/pairs/2026-11-17T141225Z-069f.tar.zst) |
| u000028 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141215Z-858f](../foot/pairs/2026-11-17T141215Z-858f.tar.zst) |
| u000026 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141204Z-6c88](../foot/pairs/2026-11-17T141204Z-6c88.tar.zst) |
| u000024 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141153Z-f1d9](../foot/pairs/2026-11-17T141153Z-f1d9.tar.zst) |
| u000022 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141142Z-bfb1](../foot/pairs/2026-11-17T141142Z-bfb1.tar.zst) |
| u000020 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T141131Z-168a](../foot/pairs/2026-11-17T141131Z-168a.tar.zst) |
| u01f7ff <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203407Z-49a3](../foot/pairs/2026-11-16T203407Z-49a3.tar.zst) |
| u01f67f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203356Z-555f](../foot/pairs/2026-11-16T203356Z-555f.tar.zst) |
| u01f18d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203344Z-5c2e](../foot/pairs/2026-11-16T203344Z-5c2e.tar.zst) |
| u01e12c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203332Z-6a1b](../foot/pairs/2026-11-16T203332Z-6a1b.tar.zst) |
| u01cec0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203321Z-0770](../foot/pairs/2026-11-16T203321Z-0770.tar.zst) |
| u016100 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203309Z-cd7e](../foot/pairs/2026-11-16T203309Z-cd7e.tar.zst) |
| u01247f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203258Z-5b74](../foot/pairs/2026-11-16T203258Z-5b74.tar.zst) |
| u011172 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203246Z-e4b1](../foot/pairs/2026-11-16T203246Z-e4b1.tar.zst) |
| u00ffee <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203235Z-cafd](../foot/pairs/2026-11-16T203235Z-cafd.tar.zst) |
| u00ffe8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203223Z-c579](../foot/pairs/2026-11-16T203223Z-c579.tar.zst) |
| u00ffd7 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203212Z-274e](../foot/pairs/2026-11-16T203212Z-274e.tar.zst) |
| u00ff9f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203200Z-6712](../foot/pairs/2026-11-16T203200Z-6712.tar.zst) |
| u00ff6f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203148Z-3620](../foot/pairs/2026-11-16T203148Z-3620.tar.zst) |
| u00ff64 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203136Z-8f96](../foot/pairs/2026-11-16T203136Z-8f96.tar.zst) |
| u00ab6c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203125Z-77ee](../foot/pairs/2026-11-16T203125Z-77ee.tar.zst) |
| u002986 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203112Z-14be](../foot/pairs/2026-11-16T203112Z-14be.tar.zst) |
| u0027e8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203100Z-298a](../foot/pairs/2026-11-16T203100Z-298a.tar.zst) |
| u002642 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203048Z-fa3f](../foot/pairs/2026-11-16T203048Z-fa3f.tar.zst) |
| u0025c1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203035Z-53f4](../foot/pairs/2026-11-16T203035Z-53f4.tar.zst) |
| u00249c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203023Z-81e6](../foot/pairs/2026-11-16T203023Z-81e6.tar.zst) |
| u002135 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203011Z-75de](../foot/pairs/2026-11-16T203011Z-75de.tar.zst) |
| u002033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202958Z-312b](../foot/pairs/2026-11-16T202958Z-312b.tar.zst) |
| u001b33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202946Z-c98c](../foot/pairs/2026-11-16T202946Z-c98c.tar.zst) |
| u00108e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202933Z-17be](../foot/pairs/2026-11-16T202933Z-17be.tar.zst) |
| u000db3 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202921Z-38e3](../foot/pairs/2026-11-16T202921Z-38e3.tar.zst) |
| u000a33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202909Z-2ae0](../foot/pairs/2026-11-16T202909Z-2ae0.tar.zst) |
| u0009dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202856Z-c5f4](../foot/pairs/2026-11-16T202856Z-c5f4.tar.zst) |
| u0003b1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202844Z-97d7](../foot/pairs/2026-11-16T202844Z-97d7.tar.zst) |
| u000142 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202832Z-0512](../foot/pairs/2026-11-16T202832Z-0512.tar.zst) |
| u0000b0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202819Z-1fd9](../foot/pairs/2026-11-16T202819Z-1fd9.tar.zst) |
| u0000a0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202807Z-6f7d](../foot/pairs/2026-11-16T202807Z-6f7d.tar.zst) |
| u00007d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202755Z-7429](../foot/pairs/2026-11-16T202755Z-7429.tar.zst) |
| u00007b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202742Z-035c](../foot/pairs/2026-11-16T202742Z-035c.tar.zst) |
| u000079 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202730Z-dd9b](../foot/pairs/2026-11-16T202730Z-dd9b.tar.zst) |
| u000077 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202717Z-bd9b](../foot/pairs/2026-11-16T202717Z-bd9b.tar.zst) |
| u000075 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202706Z-26e5](../foot/pairs/2026-11-16T202706Z-26e5.tar.zst) |
| u000073 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202654Z-47e7](../foot/pairs/2026-11-16T202654Z-47e7.tar.zst) |
| u000071 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202642Z-d47e](../foot/pairs/2026-11-16T202642Z-d47e.tar.zst) |
| u00006f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202630Z-1c8f](../foot/pairs/2026-11-16T202630Z-1c8f.tar.zst) |
| u00006d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202618Z-3b0f](../foot/pairs/2026-11-16T202618Z-3b0f.tar.zst) |
| u00006b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202607Z-a76f](../foot/pairs/2026-11-16T202607Z-a76f.tar.zst) |
| u000069 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202555Z-a313](../foot/pairs/2026-11-16T202555Z-a313.tar.zst) |
| u000067 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202543Z-8619](../foot/pairs/2026-11-16T202543Z-8619.tar.zst) |
| u000065 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202530Z-448b](../foot/pairs/2026-11-16T202530Z-448b.tar.zst) |
| u000063 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202519Z-e28a](../foot/pairs/2026-11-16T202519Z-e28a.tar.zst) |
| u000061 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202507Z-edfc](../foot/pairs/2026-11-16T202507Z-edfc.tar.zst) |
| u00005f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202455Z-8861](../foot/pairs/2026-11-16T202455Z-8861.tar.zst) |
| u00005d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202443Z-70ef](../foot/pairs/2026-11-16T202443Z-70ef.tar.zst) |
| u00005b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202431Z-d355](../foot/pairs/2026-11-16T202431Z-d355.tar.zst) |
| u000059 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202419Z-23d3](../foot/pairs/2026-11-16T202419Z-23d3.tar.zst) |
| u000057 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202408Z-fedb](../foot/pairs/2026-11-16T202408Z-fedb.tar.zst) |
| u000055 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202356Z-e2c2](../foot/pairs/2026-11-16T202356Z-e2c2.tar.zst) |
| u000053 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202344Z-d004](../foot/pairs/2026-11-16T202344Z-d004.tar.zst) |
| u000051 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202332Z-f495](../foot/pairs/2026-11-16T202332Z-f495.tar.zst) |
| u00004f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202320Z-c61a](../foot/pairs/2026-11-16T202320Z-c61a.tar.zst) |
| u00004d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202308Z-20b3](../foot/pairs/2026-11-16T202308Z-20b3.tar.zst) |
| u00004b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202256Z-66d2](../foot/pairs/2026-11-16T202256Z-66d2.tar.zst) |
| u000049 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202244Z-17b1](../foot/pairs/2026-11-16T202244Z-17b1.tar.zst) |
| u000047 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202233Z-d992](../foot/pairs/2026-11-16T202233Z-d992.tar.zst) |
| u000045 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202221Z-f677](../foot/pairs/2026-11-16T202221Z-f677.tar.zst) |
| u000043 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202209Z-65c3](../foot/pairs/2026-11-16T202209Z-65c3.tar.zst) |
| u000041 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202157Z-0a68](../foot/pairs/2026-11-16T202157Z-0a68.tar.zst) |
| u00003f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202144Z-3a10](../foot/pairs/2026-11-16T202144Z-3a10.tar.zst) |
| u00003d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202132Z-2222](../foot/pairs/2026-11-16T202132Z-2222.tar.zst) |
| u00003b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202121Z-67df](../foot/pairs/2026-11-16T202121Z-67df.tar.zst) |
| u000039 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202109Z-738f](../foot/pairs/2026-11-16T202109Z-738f.tar.zst) |
| u000037 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202057Z-e0e4](../foot/pairs/2026-11-16T202057Z-e0e4.tar.zst) |
| u000035 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202045Z-be4f](../foot/pairs/2026-11-16T202045Z-be4f.tar.zst) |
| u000033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202033Z-516c](../foot/pairs/2026-11-16T202033Z-516c.tar.zst) |
| u000031 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202021Z-fe36](../foot/pairs/2026-11-16T202021Z-fe36.tar.zst) |
| u00002f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T202009Z-968f](../foot/pairs/2026-11-16T202009Z-968f.tar.zst) |
| u00002d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T201957Z-70dd](../foot/pairs/2026-11-16T201957Z-70dd.tar.zst) |
| u00002b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T201945Z-7d9b](../foot/pairs/2026-11-16T201945Z-7d9b.tar.zst) |
| u000029 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T201932Z-3390](../foot/pairs/2026-11-16T201932Z-3390.tar.zst) |
| u000027 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T201919Z-3609](../foot/pairs/2026-11-16T201919Z-3609.tar.zst) |
| u000025 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T201905Z-f304](../foot/pairs/2026-11-16T201905Z-f304.tar.zst) |
| u000023 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T201850Z-ce58](../foot/pairs/2026-11-16T201850Z-ce58.tar.zst) |
| u000021 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T201835Z-fbc1](../foot/pairs/2026-11-16T201835Z-fbc1.tar.zst) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 | <img src="../media/b3/b3b3a246d720e489dab51605629d2419ee30c1ad578157bd12ff073e6c55fdc0.png" alt="Captured terminal output" width="240"> | [2026-11-17T142616Z-05c3](../foot/pairs/2026-11-17T142616Z-05c3.tar.zst) |
| u01f1e6-01f1e7-01f1e8-01f1e9 <sub>draft</sub> | pass ×2 | Observed advance: 4 cells; mode 2027: 2 |  | [2026-11-17T142605Z-3ea9](../foot/pairs/2026-11-17T142605Z-3ea9.tar.zst) |
| u01f1e6-01f1e7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142554Z-218c](../foot/pairs/2026-11-17T142554Z-218c.tar.zst) |
| u01f1ff <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203443Z-e647](../foot/pairs/2026-11-16T203443Z-e647.tar.zst) |
| u01f1e6-01f1e7-01f1e8 <sub>draft</sub> | fail ×2 | expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: 2 |  | [2026-11-16T203431Z-d440](../foot/pairs/2026-11-16T203431Z-d440.tar.zst) |
| u01f1e6 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203419Z-7fb5](../foot/pairs/2026-11-16T203419Z-7fb5.tar.zst) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 | <img src="../media/8a/8afef1e906e38661c7f0f55a53bf73aaa87fedeaa1dd6dd22e3a9bbb6167f5d3.png" alt="Captured terminal output" width="240"> | [2026-11-17T142734Z-49d3](../foot/pairs/2026-11-17T142734Z-49d3.tar.zst) |
| u0116b6 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142722Z-8318](../foot/pairs/2026-11-17T142722Z-8318.tar.zst) |
| u011082 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142711Z-e19c](../foot/pairs/2026-11-17T142711Z-e19c.tar.zst) |
| u00abe9 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142700Z-c8ef](../foot/pairs/2026-11-17T142700Z-c8ef.tar.zst) |
| u00a952 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142649Z-2e5c](../foot/pairs/2026-11-17T142649Z-2e5c.tar.zst) |
| u00102c <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142638Z-82cc](../foot/pairs/2026-11-17T142638Z-82cc.tar.zst) |
| u000c44 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142627Z-82cf](../foot/pairs/2026-11-17T142627Z-82cf.tar.zst) |
| u0119d1 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T203609Z-bcde](../foot/pairs/2026-11-16T203609Z-bcde.tar.zst) |
| u0110b7 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T203557Z-dcf2](../foot/pairs/2026-11-16T203557Z-dcf2.tar.zst) |
| u011002 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T203545Z-d31a](../foot/pairs/2026-11-16T203545Z-d31a.tar.zst) |
| u00aaee <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T203532Z-1aff](../foot/pairs/2026-11-16T203532Z-1aff.tar.zst) |
| u001ba7 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T203520Z-d472](../foot/pairs/2026-11-16T203520Z-d472.tar.zst) |
| u000d02 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T203507Z-8730](../foot/pairs/2026-11-16T203507Z-8730.tar.zst) |
| u00093b <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-16T203455Z-520f](../foot/pairs/2026-11-16T203455Z-520f.tar.zst) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 2 | <img src="../media/f8/f8baf2ab2bcca8788f7837daa88bdf5050c8503c1703f06afe66bd3cf1f89646.png" alt="Captured terminal output" width="240"> | [2026-11-17T142809Z-beb4](../foot/pairs/2026-11-17T142809Z-beb4.tar.zst) |
| u002764-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142757Z-dd1e](../foot/pairs/2026-11-17T142757Z-dd1e.tar.zst) |
| u00231a-00fe0e <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142746Z-48d6](../foot/pairs/2026-11-17T142746Z-48d6.tar.zst) |
| u01f600-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203647Z-071d](../foot/pairs/2026-11-16T203647Z-071d.tar.zst) |
| u00263a-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203635Z-16a0](../foot/pairs/2026-11-16T203635Z-16a0.tar.zst) |
| u000041-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203622Z-3635](../foot/pairs/2026-11-16T203622Z-3635.tar.zst) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2 | <img src="../media/6c/6c508e2fecf2d305ac48c9315f844027a9809b1fd4801c68779ccd4931bd683f.png" alt="Captured terminal output" width="240"> | [2026-11-17T142844Z-ad3d](../foot/pairs/2026-11-17T142844Z-ad3d.tar.zst) |
| u002764-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142832Z-117e](../foot/pairs/2026-11-17T142832Z-117e.tar.zst) |
| u00231a-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142821Z-d5b1](../foot/pairs/2026-11-17T142821Z-d5b1.tar.zst) |
| u01f600-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203724Z-876d](../foot/pairs/2026-11-16T203724Z-876d.tar.zst) |
| u00263a-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203712Z-d47f](../foot/pairs/2026-11-16T203712Z-d47f.tar.zst) |
| u000041-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-16T203659Z-bdeb](../foot/pairs/2026-11-16T203659Z-bdeb.tar.zst) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · u01fafa <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143253Z-3aa9](../foot/pairs/2026-11-17T143253Z-3aa9.tar.zst) |
| u01faeb <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143242Z-4dea](../foot/pairs/2026-11-17T143242Z-4dea.tar.zst) |
| u01fadd <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143232Z-c456](../foot/pairs/2026-11-17T143232Z-c456.tar.zst) |
| u01fa8d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143221Z-ba50](../foot/pairs/2026-11-17T143221Z-ba50.tar.zst) |
| u01fa8b <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143210Z-7694](../foot/pairs/2026-11-17T143210Z-7694.tar.zst) |
| u01f945 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143159Z-5121](../foot/pairs/2026-11-17T143159Z-5121.tar.zst) |
| u01f919 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143148Z-d49f](../foot/pairs/2026-11-17T143148Z-d49f.tar.zst) |
| u01f6d8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143136Z-228f](../foot/pairs/2026-11-17T143136Z-228f.tar.zst) |
| u01f6a3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143125Z-fcd4](../foot/pairs/2026-11-17T143125Z-fcd4.tar.zst) |
| u01f595 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143113Z-9600](../foot/pairs/2026-11-17T143113Z-9600.tar.zst) |
| u01f48f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143102Z-74b1](../foot/pairs/2026-11-17T143102Z-74b1.tar.zst) |
| u01f3c4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143051Z-5119](../foot/pairs/2026-11-17T143051Z-5119.tar.zst) |
| u01d300 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143039Z-2adc](../foot/pairs/2026-11-17T143039Z-2adc.tar.zst) |
| u01aff0 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143028Z-04f0](../foot/pairs/2026-11-17T143028Z-04f0.tar.zst) |
| u00ffe6 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143017Z-9f8c](../foot/pairs/2026-11-17T143017Z-9f8c.tar.zst) |
| u00ffe2 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T143005Z-eb7b](../foot/pairs/2026-11-17T143005Z-eb7b.tar.zst) |
| u00ff5c <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142954Z-deea](../foot/pairs/2026-11-17T142954Z-deea.tar.zst) |
| u00ff41 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142942Z-483b](../foot/pairs/2026-11-17T142942Z-483b.tar.zst) |
| u00ff21 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142931Z-a337](../foot/pairs/2026-11-17T142931Z-a337.tar.zst) |
| u00ff0d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142919Z-1f22](../foot/pairs/2026-11-17T142919Z-1f22.tar.zst) |
| u00a016 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142908Z-3389](../foot/pairs/2026-11-17T142908Z-3389.tar.zst) |
| u003015 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142856Z-b765](../foot/pairs/2026-11-17T142856Z-b765.tar.zst) |
| demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 | <img src="../media/05/053fa40a1c786f8e85e3ac0571597ca3e75cb7723577fcbeee7b4dd060657a0b.png" alt="Captured terminal output" width="240"> | [2026-11-16T204202Z-b4a5](../foot/pairs/2026-11-16T204202Z-b4a5.tar.zst) |
| u01faf9 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T204150Z-416e](../foot/pairs/2026-11-16T204150Z-416e.tar.zst) |
| u01fae8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T204138Z-865d](../foot/pairs/2026-11-16T204138Z-865d.tar.zst) |
| u01facc <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T204126Z-652c](../foot/pairs/2026-11-16T204126Z-652c.tar.zst) |
| u01fa8c <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T204114Z-635d](../foot/pairs/2026-11-16T204114Z-635d.tar.zst) |
| u01f9b9 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T204102Z-f402](../foot/pairs/2026-11-16T204102Z-f402.tar.zst) |
| u01f939 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T204050Z-9db3](../foot/pairs/2026-11-16T204050Z-9db3.tar.zst) |
| u01f6d9 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T204038Z-5044](../foot/pairs/2026-11-16T204038Z-5044.tar.zst) |
| u01f6b4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T204027Z-8553](../foot/pairs/2026-11-16T204027Z-8553.tar.zst) |
| u01f645 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T204015Z-1d46](../foot/pairs/2026-11-16T204015Z-1d46.tar.zst) |
| u01f54b <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T204003Z-6aea](../foot/pairs/2026-11-16T204003Z-6aea.tar.zst) |
| u01f3c7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203951Z-59b7](../foot/pairs/2026-11-16T203951Z-59b7.tar.zst) |
| u01f248 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203939Z-b362](../foot/pairs/2026-11-16T203939Z-b362.tar.zst) |
| u01aff5 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203927Z-9978](../foot/pairs/2026-11-16T203927Z-9978.tar.zst) |
| u018d80 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203915Z-d3ab](../foot/pairs/2026-11-16T203915Z-d3ab.tar.zst) |
| u00ffe3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203904Z-a21d](../foot/pairs/2026-11-16T203904Z-a21d.tar.zst) |
| u00ff5d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203851Z-1982](../foot/pairs/2026-11-16T203851Z-1982.tar.zst) |
| u00ff5a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203839Z-0bc5](../foot/pairs/2026-11-16T203839Z-0bc5.tar.zst) |
| u00ff3d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203826Z-7313](../foot/pairs/2026-11-16T203826Z-7313.tar.zst) |
| u00ff1f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203814Z-39f1](../foot/pairs/2026-11-16T203814Z-39f1.tar.zst) |
| u00ff05 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203801Z-e473](../foot/pairs/2026-11-16T203801Z-e473.tar.zst) |
| u0031ef <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203749Z-cd62](../foot/pairs/2026-11-16T203749Z-cd62.tar.zst) |
| u00274e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-16T203736Z-d22a](../foot/pairs/2026-11-16T203736Z-d22a.tar.zst) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · u01f469-00200d-01f4bb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2 |  | [2026-11-17T143304Z-22ec](../foot/pairs/2026-11-17T143304Z-22ec.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2 | <img src="../media/18/186ed72a30561fc70918c6262687a203d08f2fc86796c91664b7fb07dd588d65.png" alt="Captured terminal output" width="240"> | [2026-11-16T204215Z-e661](../foot/pairs/2026-11-16T204215Z-e661.tar.zst) |
