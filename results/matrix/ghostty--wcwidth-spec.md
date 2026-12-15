# ghostty--wcwidth-spec

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cell width: bounded sample agreement

Unicode 18.0.0; terminal Unicode version unknown. Of 330 candidates (budget 512), 286 are eligible for cell measurement and 44 are oracle-only. This selection contains 286 distinct samples. Categories overlap; these are numerical cursor advances, not a score for all Unicode.

| Standard | Category | Agree / observed | Observed / selected |
|---|---|---|---|
| wcwidth-spec | ASCII | 95 / 95 | 95 / 95 |
| wcwidth-spec | Age:18.0 | 12 / 12 | 12 / 12 |
| wcwidth-spec | Default\_Ignorable\_Code\_Point | 1 / 1 | 1 / 1 |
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
| wcwidth-spec | regional-indicator | 1 / 4 | 4 / 4 |
| wcwidth-spec | variation | 7 / 10 | 10 / 10 |

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 | <img src="../media/d8/d8ae2d4c1cc242f7e393ea2888dd907e2aa0969a1af7f08253d2db819c18e95e.png" alt="Captured terminal output" width="240"> | [2026-11-20T191542Z-0119](../ghostty/pairs/2026-11-20T191542Z-0119.tar.zst) |
| u0000ad <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 | <img src="../media/d3/d333d0a7c2f12fd445571f6caded43dc18650e946143b1c7348166cef4075df0.png" alt="Captured terminal output" width="240"> | [2026-11-20T191542Z-0119](../ghostty/pairs/2026-11-20T191542Z-0119.tar.zst) |
| u001100-001161-0011a8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00115f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u001160 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u0011ff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00d7b0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 | <img src="../media/f3/f3d0eddf310dcf9e4ac19c304f661260920b6010db336bce69730d0557fc351e.png" alt="Captured terminal output" width="240"> | [2026-11-20T191542Z-0119](../ghostty/pairs/2026-11-20T191542Z-0119.tar.zst) |
| u000915-00093c-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000915-00093c-00094d-00200d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000915-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000915-00094d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000915-00094d-00200c-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000b95-000bcd-000b95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000c95-000ccd-000c95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000d9a-000dca-000d9a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 | <img src="../media/6d/6dcc3659f1627309c0aebdff469c110ae6ea8ddbeb6845c58c23e7875d18685f.png" alt="Captured terminal output" width="240"> | [2026-11-20T191542Z-0119](../ghostty/pairs/2026-11-20T191542Z-0119.tar.zst) |
| latin-combining-acute <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000061-000301-000308 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000488 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000489 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u0009cd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000acd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000b63 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000bcd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000c4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000d41 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000d4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u001074 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u001086 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u001752 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u001abe <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u001ade <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u001aec <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u001b73 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u001dff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u0020dd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u0020e0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u0020e2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u0020e4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00a670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00a672 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00a8c4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u010a06 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u011046 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u0110b9 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u011301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u011442 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u0114c2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u011839 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u011cb2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u011df0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01da3b <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01e08f <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2 | <img src="../media/65/659dbf7e588d0c1ce68d5f07764a1cd0c1a7567f02cc86c30640146f6e7670a7.png" alt="Captured terminal output" width="240"> | [2026-11-20T191542Z-0119](../ghostty/pairs/2026-11-20T191542Z-0119.tar.zst) |
| u000041-01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 3 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f3ff <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f44d-01f3fb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 | <img src="../media/57/57322c8a3aebc79601a0da3a4897050ab5830dd91bc66e544d7dcc865bae9be7.png" alt="Captured terminal output" width="240"> | [2026-11-20T191542Z-0119](../ghostty/pairs/2026-11-20T191542Z-0119.tar.zst) |
| u000020 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000021 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000022 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000023 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000024 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000025 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000026 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000027 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000028 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000029 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00002a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00002b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00002c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00002d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00002e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00002f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000030 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000031 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000032 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000034 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000035 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000036 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000037 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000038 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000039 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00003a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00003b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00003c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00003d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00003e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00003f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000040 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000041 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000042 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000043 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000044 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000045 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000046 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000047 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000048 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000049 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00004a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00004b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00004c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00004d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00004e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00004f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000050 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000051 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000052 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000053 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000054 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000055 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000056 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000057 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000058 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000059 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00005a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00005b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00005c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00005d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00005e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00005f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000060 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000061 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000062 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000063 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000064 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000065 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000066 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000067 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000068 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000069 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00006a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00006b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00006c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00006d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00006e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00006f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000070 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000071 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000072 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000073 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000074 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000075 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000076 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000077 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000078 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000079 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00007a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00007b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00007c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00007d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00007e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u0000a0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u0000aa <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u0000b0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u0000b8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000142 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u0001cd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u0003b1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00058c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u0009dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000a2a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000a33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000a36 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000db3 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000e45 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00108e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u001a4c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u001b33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00201d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u002033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u0020c4 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u002135 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u002206 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00249c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u002596 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u0025c1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u0025cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u002642 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00270d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u0027e8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u0027ed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u002986 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00a7dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00ab6c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00abd0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00ff64 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00ff66 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00ff6f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00ff71 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00ff9f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00ffd2 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00ffd7 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00ffda <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00ffe8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00ffed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00ffee <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u010ec9 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u011172 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u011a83 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01247f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u012550 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u016100 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u016800 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01cec0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01d74e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01e12c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f093 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f18d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f3cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f67f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f7f1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f7ff <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2 | <img src="../media/f7/f72a4494ae12d6c375960d18bc2ee93c9e7cc407ab49b5598b0cfd67b07971f0.png" alt="Captured terminal output" width="240"> | [2026-11-20T191542Z-0119](../ghostty/pairs/2026-11-20T191542Z-0119.tar.zst) |
| u01f1e6 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f1e6-01f1e7 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f1e6-01f1e7-01f1e8 <sub>draft</sub> | fail ×2 | expected Expected advance: 4 cells; Observed advance: 6 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f1e6-01f1e7-01f1e8-01f1e9 <sub>draft</sub> | fail ×2 | expected Expected advance: 4 cells; Observed advance: 8 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f1ff <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2 | <img src="../media/15/150192aefd4981ac88e38f3f093e31a986924cfd32a4521a927ed3b5375db8f4.png" alt="Captured terminal output" width="240"> | [2026-11-20T191542Z-0119](../ghostty/pairs/2026-11-20T191542Z-0119.tar.zst) |
| u00093b <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000c44 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u000d02 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00102c <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u001ba7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00a952 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00aaee <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00abe9 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u011002 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u011082 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u0110b7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u0116b6 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u0119d1 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 2 | <img src="../media/b3/b3d7866d6c8207d262ea835ef91aa267be3eeac5dc88c45ce5b82d92878be1d3.png" alt="Captured terminal output" width="240"> | [2026-11-20T191542Z-0119](../ghostty/pairs/2026-11-20T191542Z-0119.tar.zst) |
| u000041-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00231a-00fe0e <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00263a-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u002764-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f600-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2 | <img src="../media/9d/9dc8a80fbf66040a65ceaba0a32f9adb5b59f85ebf1c9524ab7d026959472c71.png" alt="Captured terminal output" width="240"> | [2026-11-20T191542Z-0119](../ghostty/pairs/2026-11-20T191542Z-0119.tar.zst) |
| u000041-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00231a-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00263a-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u002764-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f600-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 | <img src="../media/2a/2ae89e2853322e5501a63ee0a56e7cd6ea2d2cd34471db335fcb180fbe4ed2b3.png" alt="Captured terminal output" width="240"> | [2026-11-20T191542Z-0119](../ghostty/pairs/2026-11-20T191542Z-0119.tar.zst) |
| u00274e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u003015 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u0031ef <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00a016 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00ff05 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00ff0d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00ff1f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00ff21 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00ff3d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00ff41 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00ff5a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00ff5c <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00ff5d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00ffe2 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00ffe3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u00ffe6 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u018d80 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01aff0 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01aff5 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01d300 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f248 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f3c4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f3c7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f48f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f54b <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f595 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f645 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f6a3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f6b4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f6d8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f6d9 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f919 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f939 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f945 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01f9b9 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01fa8b <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01fa8c <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01fa8d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01facc <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01fadd <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01fae8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01faeb <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01faf9 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| u01fafa <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2 | <img src="../media/d2/d21453b3e4f509dfc2517f6893515323a5fbc410a4d4fd93ed2974baafd7ff90.png" alt="Captured terminal output" width="240"> | [2026-11-20T191542Z-0119](../ghostty/pairs/2026-11-20T191542Z-0119.tar.zst) |
| u01f469-00200d-01f4bb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 2 |  | [2026-11-17T142240Z-137e](../ghostty/pairs/2026-11-17T142240Z-137e.tar.zst) |
