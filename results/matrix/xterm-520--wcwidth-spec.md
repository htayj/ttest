# xterm-520--wcwidth-spec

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
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 | <img src="../media/51/512e9df6646e8232836e9bc58d43c70a6ef22462ba6017cb00dd772166a66bae.png" alt="Captured terminal output" width="240"> | [2026-11-18T030943Z-1604](../xterm-520/pairs/2026-11-18T030943Z-1604.tar.zst) |
| u0000ad <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T030919Z-3a88](../xterm-520/pairs/2026-11-18T030919Z-3a88.tar.zst) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/76/760d25196dfee64d8b1767974ab19145b33867f92bd7c25f6d2112b809709cf0.png" alt="Captured terminal output" width="240"> | [2026-11-18T031206Z-e7f5](../xterm-520/pairs/2026-11-18T031206Z-e7f5.tar.zst) |
| u00d7b0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T031142Z-e5d1](../xterm-520/pairs/2026-11-18T031142Z-e5d1.tar.zst) |
| u0011ff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T031119Z-718a](../xterm-520/pairs/2026-11-18T031119Z-718a.tar.zst) |
| u001160 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T031055Z-18a4](../xterm-520/pairs/2026-11-18T031055Z-18a4.tar.zst) |
| u00115f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T031031Z-4c5c](../xterm-520/pairs/2026-11-18T031031Z-4c5c.tar.zst) |
| u001100-001161-0011a8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T031008Z-faad](../xterm-520/pairs/2026-11-18T031008Z-faad.tar.zst) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/c2/c214460a154ab85e8d8de1295003f4be5131a46033cab25d9e028478b42c4b24.png" alt="Captured terminal output" width="240"> | [2026-11-18T031540Z-cc1d](../xterm-520/pairs/2026-11-18T031540Z-cc1d.tar.zst) |
| u000d9a-000dca-000d9a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T031516Z-8d60](../xterm-520/pairs/2026-11-18T031516Z-8d60.tar.zst) |
| u000c95-000ccd-000c95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T031453Z-bbdb](../xterm-520/pairs/2026-11-18T031453Z-bbdb.tar.zst) |
| u000b95-000bcd-000b95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T031429Z-7011](../xterm-520/pairs/2026-11-18T031429Z-7011.tar.zst) |
| u000915-00094d-00200c-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T031406Z-446f](../xterm-520/pairs/2026-11-18T031406Z-446f.tar.zst) |
| u000915-00094d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T031342Z-e37c](../xterm-520/pairs/2026-11-18T031342Z-e37c.tar.zst) |
| u000915-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T031318Z-7e28](../xterm-520/pairs/2026-11-18T031318Z-7e28.tar.zst) |
| u000915-00093c-00094d-00200d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T031254Z-aa2d](../xterm-520/pairs/2026-11-18T031254Z-aa2d.tar.zst) |
| u000915-00093c-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T031231Z-0a27](../xterm-520/pairs/2026-11-18T031231Z-0a27.tar.zst) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 | <img src="../media/62/62528d48ad4ff71080733969e5a27a7c5252ba160249bbf6e4399d5ede06ac03.png" alt="Captured terminal output" width="240"> | [2026-11-18T033526Z-820a](../xterm-520/pairs/2026-11-18T033526Z-820a.tar.zst) |
| u01e08f <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T033501Z-6b76](../xterm-520/pairs/2026-11-18T033501Z-6b76.tar.zst) |
| u01da3b <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T033436Z-a5c9](../xterm-520/pairs/2026-11-18T033436Z-a5c9.tar.zst) |
| u011df0 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T033412Z-1fce](../xterm-520/pairs/2026-11-18T033412Z-1fce.tar.zst) |
| u011cb2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T033348Z-2c29](../xterm-520/pairs/2026-11-18T033348Z-2c29.tar.zst) |
| u011839 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T033324Z-266c](../xterm-520/pairs/2026-11-18T033324Z-266c.tar.zst) |
| u0114c2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T033200Z-0083](../xterm-520/pairs/2026-11-18T033200Z-0083.tar.zst) |
| u011442 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T033135Z-813a](../xterm-520/pairs/2026-11-18T033135Z-813a.tar.zst) |
| u011301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T033110Z-2154](../xterm-520/pairs/2026-11-18T033110Z-2154.tar.zst) |
| u0110b9 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T033044Z-152b](../xterm-520/pairs/2026-11-18T033044Z-152b.tar.zst) |
| u011046 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T033018Z-d7b5](../xterm-520/pairs/2026-11-18T033018Z-d7b5.tar.zst) |
| u010a06 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032953Z-e917](../xterm-520/pairs/2026-11-18T032953Z-e917.tar.zst) |
| u00a8c4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032928Z-455b](../xterm-520/pairs/2026-11-18T032928Z-455b.tar.zst) |
| u00a672 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032903Z-93be](../xterm-520/pairs/2026-11-18T032903Z-93be.tar.zst) |
| u00a670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032838Z-52f5](../xterm-520/pairs/2026-11-18T032838Z-52f5.tar.zst) |
| u0020e4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032743Z-efdb](../xterm-520/pairs/2026-11-18T032743Z-efdb.tar.zst) |
| u0020e2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032716Z-6d49](../xterm-520/pairs/2026-11-18T032716Z-6d49.tar.zst) |
| u0020e0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032653Z-2615](../xterm-520/pairs/2026-11-18T032653Z-2615.tar.zst) |
| u0020dd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032528Z-757c](../xterm-520/pairs/2026-11-18T032528Z-757c.tar.zst) |
| u001dff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032504Z-2acb](../xterm-520/pairs/2026-11-18T032504Z-2acb.tar.zst) |
| u001b73 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032339Z-69da](../xterm-520/pairs/2026-11-18T032339Z-69da.tar.zst) |
| u001aec <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T032313Z-4940](../xterm-520/pairs/2026-11-18T032313Z-4940.tar.zst) |
| u001ade <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T032247Z-33bf](../xterm-520/pairs/2026-11-18T032247Z-33bf.tar.zst) |
| u001abe <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032223Z-70a2](../xterm-520/pairs/2026-11-18T032223Z-70a2.tar.zst) |
| u001752 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032158Z-5cd4](../xterm-520/pairs/2026-11-18T032158Z-5cd4.tar.zst) |
| u001086 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032135Z-48b9](../xterm-520/pairs/2026-11-18T032135Z-48b9.tar.zst) |
| u001074 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032112Z-f75c](../xterm-520/pairs/2026-11-18T032112Z-f75c.tar.zst) |
| u000d4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032048Z-56a7](../xterm-520/pairs/2026-11-18T032048Z-56a7.tar.zst) |
| u000d41 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032025Z-7363](../xterm-520/pairs/2026-11-18T032025Z-7363.tar.zst) |
| u000c4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T032001Z-699f](../xterm-520/pairs/2026-11-18T032001Z-699f.tar.zst) |
| u000bcd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T031937Z-83d0](../xterm-520/pairs/2026-11-18T031937Z-83d0.tar.zst) |
| u000b63 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T031914Z-9621](../xterm-520/pairs/2026-11-18T031914Z-9621.tar.zst) |
| u000acd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T031851Z-ecb8](../xterm-520/pairs/2026-11-18T031851Z-ecb8.tar.zst) |
| u0009cd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T031827Z-9cd4](../xterm-520/pairs/2026-11-18T031827Z-9cd4.tar.zst) |
| u000670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T031804Z-e4fd](../xterm-520/pairs/2026-11-18T031804Z-e4fd.tar.zst) |
| u000489 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T031740Z-dd19](../xterm-520/pairs/2026-11-18T031740Z-dd19.tar.zst) |
| u000488 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T031717Z-e1ae](../xterm-520/pairs/2026-11-18T031717Z-e1ae.tar.zst) |
| u000301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T031653Z-66ae](../xterm-520/pairs/2026-11-18T031653Z-66ae.tar.zst) |
| u000061-000301-000308 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T031630Z-5ca1](../xterm-520/pairs/2026-11-18T031630Z-5ca1.tar.zst) |
| latin-combining-acute <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T031606Z-4be3](../xterm-520/pairs/2026-11-18T031606Z-4be3.tar.zst) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <img src="../media/4b/4be05d7fb4ca82dbdf32dbcac44ebc7fd0d293129be5bdab7388dc99ede3fd6f.png" alt="Captured terminal output" width="240"> | [2026-11-18T033733Z-2502](../xterm-520/pairs/2026-11-18T033733Z-2502.tar.zst) |
| u01f44d-01f3fb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-18T033709Z-b21e](../xterm-520/pairs/2026-11-18T033709Z-b21e.tar.zst) |
| u01f3ff <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T033643Z-b2c8](../xterm-520/pairs/2026-11-18T033643Z-b2c8.tar.zst) |
| u01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T033618Z-de7c](../xterm-520/pairs/2026-11-18T033618Z-de7c.tar.zst) |
| u000041-01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-18T033553Z-f3b7](../xterm-520/pairs/2026-11-18T033553Z-f3b7.tar.zst) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 | <img src="../media/c9/c9aed09693df8935207e1795e4fb401bf310723d47669a734127f43c5611d3f0.png" alt="Captured terminal output" width="240"> | [2026-11-18T045850Z-445e](../xterm-520/pairs/2026-11-18T045850Z-445e.tar.zst) |
| u01f7ff <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045825Z-2e7a](../xterm-520/pairs/2026-11-18T045825Z-2e7a.tar.zst) |
| u01f7f1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045759Z-fa24](../xterm-520/pairs/2026-11-18T045759Z-fa24.tar.zst) |
| u01f67f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045733Z-22c5](../xterm-520/pairs/2026-11-18T045733Z-22c5.tar.zst) |
| u01f3cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045707Z-095d](../xterm-520/pairs/2026-11-18T045707Z-095d.tar.zst) |
| u01f18d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045641Z-8a9d](../xterm-520/pairs/2026-11-18T045641Z-8a9d.tar.zst) |
| u01f093 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045615Z-7a05](../xterm-520/pairs/2026-11-18T045615Z-7a05.tar.zst) |
| u01e12c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045549Z-f37e](../xterm-520/pairs/2026-11-18T045549Z-f37e.tar.zst) |
| u01d74e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045522Z-268a](../xterm-520/pairs/2026-11-18T045522Z-268a.tar.zst) |
| u01cec0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045426Z-830e](../xterm-520/pairs/2026-11-18T045426Z-830e.tar.zst) |
| u016800 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045358Z-c7a8](../xterm-520/pairs/2026-11-18T045358Z-c7a8.tar.zst) |
| u016100 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045330Z-3234](../xterm-520/pairs/2026-11-18T045330Z-3234.tar.zst) |
| u012550 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045302Z-8650](../xterm-520/pairs/2026-11-18T045302Z-8650.tar.zst) |
| u01247f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045236Z-ab98](../xterm-520/pairs/2026-11-18T045236Z-ab98.tar.zst) |
| u011a83 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045210Z-4ccf](../xterm-520/pairs/2026-11-18T045210Z-4ccf.tar.zst) |
| u011172 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045144Z-a146](../xterm-520/pairs/2026-11-18T045144Z-a146.tar.zst) |
| u010ec9 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045118Z-490b](../xterm-520/pairs/2026-11-18T045118Z-490b.tar.zst) |
| u00ffee <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045052Z-df40](../xterm-520/pairs/2026-11-18T045052Z-df40.tar.zst) |
| u00ffed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045026Z-7816](../xterm-520/pairs/2026-11-18T045026Z-7816.tar.zst) |
| u00ffe8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044957Z-b472](../xterm-520/pairs/2026-11-18T044957Z-b472.tar.zst) |
| u00ffda <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044931Z-ba0e](../xterm-520/pairs/2026-11-18T044931Z-ba0e.tar.zst) |
| u00ffd7 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044903Z-f0ad](../xterm-520/pairs/2026-11-18T044903Z-f0ad.tar.zst) |
| u00ffd2 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044837Z-9de6](../xterm-520/pairs/2026-11-18T044837Z-9de6.tar.zst) |
| u00ff9f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044811Z-800c](../xterm-520/pairs/2026-11-18T044811Z-800c.tar.zst) |
| u00ff71 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044744Z-9c2c](../xterm-520/pairs/2026-11-18T044744Z-9c2c.tar.zst) |
| u00ff6f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044617Z-ad9e](../xterm-520/pairs/2026-11-18T044617Z-ad9e.tar.zst) |
| u00ff66 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044548Z-c881](../xterm-520/pairs/2026-11-18T044548Z-c881.tar.zst) |
| u00ff64 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044522Z-9731](../xterm-520/pairs/2026-11-18T044522Z-9731.tar.zst) |
| u00abd0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044455Z-2b12](../xterm-520/pairs/2026-11-18T044455Z-2b12.tar.zst) |
| u00ab6c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044429Z-a54a](../xterm-520/pairs/2026-11-18T044429Z-a54a.tar.zst) |
| u00a7dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044404Z-31ee](../xterm-520/pairs/2026-11-18T044404Z-31ee.tar.zst) |
| u002986 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044339Z-d094](../xterm-520/pairs/2026-11-18T044339Z-d094.tar.zst) |
| u0027ed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044313Z-c7da](../xterm-520/pairs/2026-11-18T044313Z-c7da.tar.zst) |
| u0027e8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044247Z-8830](../xterm-520/pairs/2026-11-18T044247Z-8830.tar.zst) |
| u00270d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044222Z-7475](../xterm-520/pairs/2026-11-18T044222Z-7475.tar.zst) |
| u002642 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044157Z-6bae](../xterm-520/pairs/2026-11-18T044157Z-6bae.tar.zst) |
| u0025cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044131Z-53a1](../xterm-520/pairs/2026-11-18T044131Z-53a1.tar.zst) |
| u0025c1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044106Z-b494](../xterm-520/pairs/2026-11-18T044106Z-b494.tar.zst) |
| u002596 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044040Z-484b](../xterm-520/pairs/2026-11-18T044040Z-484b.tar.zst) |
| u00249c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T044015Z-d798](../xterm-520/pairs/2026-11-18T044015Z-d798.tar.zst) |
| u002206 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043949Z-23de](../xterm-520/pairs/2026-11-18T043949Z-23de.tar.zst) |
| u002135 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043923Z-17d5](../xterm-520/pairs/2026-11-18T043923Z-17d5.tar.zst) |
| u0020c4 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043856Z-dd4c](../xterm-520/pairs/2026-11-18T043856Z-dd4c.tar.zst) |
| u002033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043830Z-8bba](../xterm-520/pairs/2026-11-18T043830Z-8bba.tar.zst) |
| u00201d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043804Z-4baa](../xterm-520/pairs/2026-11-18T043804Z-4baa.tar.zst) |
| u001b33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043737Z-5f9b](../xterm-520/pairs/2026-11-18T043737Z-5f9b.tar.zst) |
| u001a4c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043712Z-8ec8](../xterm-520/pairs/2026-11-18T043712Z-8ec8.tar.zst) |
| u00108e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043544Z-7d02](../xterm-520/pairs/2026-11-18T043544Z-7d02.tar.zst) |
| u000e45 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043511Z-99cb](../xterm-520/pairs/2026-11-18T043511Z-99cb.tar.zst) |
| u000db3 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043440Z-dfc3](../xterm-520/pairs/2026-11-18T043440Z-dfc3.tar.zst) |
| u000a36 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043412Z-6148](../xterm-520/pairs/2026-11-18T043412Z-6148.tar.zst) |
| u000a33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043346Z-ef2a](../xterm-520/pairs/2026-11-18T043346Z-ef2a.tar.zst) |
| u000a2a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043219Z-ac8a](../xterm-520/pairs/2026-11-18T043219Z-ac8a.tar.zst) |
| u0009dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043150Z-f33f](../xterm-520/pairs/2026-11-18T043150Z-f33f.tar.zst) |
| u00058c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043121Z-5948](../xterm-520/pairs/2026-11-18T043121Z-5948.tar.zst) |
| u0003b1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T043051Z-cf0a](../xterm-520/pairs/2026-11-18T043051Z-cf0a.tar.zst) |
| u0001cd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042926Z-d119](../xterm-520/pairs/2026-11-18T042926Z-d119.tar.zst) |
| u000142 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042856Z-96b6](../xterm-520/pairs/2026-11-18T042856Z-96b6.tar.zst) |
| u0000b8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042826Z-d829](../xterm-520/pairs/2026-11-18T042826Z-d829.tar.zst) |
| u0000b0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042759Z-a480](../xterm-520/pairs/2026-11-18T042759Z-a480.tar.zst) |
| u0000aa <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042731Z-ecbb](../xterm-520/pairs/2026-11-18T042731Z-ecbb.tar.zst) |
| u0000a0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042704Z-8cb7](../xterm-520/pairs/2026-11-18T042704Z-8cb7.tar.zst) |
| u00007e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042607Z-6d96](../xterm-520/pairs/2026-11-18T042607Z-6d96.tar.zst) |
| u00007d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042541Z-b499](../xterm-520/pairs/2026-11-18T042541Z-b499.tar.zst) |
| u00007c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042515Z-88a7](../xterm-520/pairs/2026-11-18T042515Z-88a7.tar.zst) |
| u00007b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042450Z-fa68](../xterm-520/pairs/2026-11-18T042450Z-fa68.tar.zst) |
| u00007a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042426Z-7ec0](../xterm-520/pairs/2026-11-18T042426Z-7ec0.tar.zst) |
| u000079 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042402Z-b3fc](../xterm-520/pairs/2026-11-18T042402Z-b3fc.tar.zst) |
| u000078 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042337Z-2eaf](../xterm-520/pairs/2026-11-18T042337Z-2eaf.tar.zst) |
| u000077 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042313Z-b9e0](../xterm-520/pairs/2026-11-18T042313Z-b9e0.tar.zst) |
| u000076 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042148Z-499d](../xterm-520/pairs/2026-11-18T042148Z-499d.tar.zst) |
| u000075 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042122Z-c16e](../xterm-520/pairs/2026-11-18T042122Z-c16e.tar.zst) |
| u000074 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042057Z-f1c0](../xterm-520/pairs/2026-11-18T042057Z-f1c0.tar.zst) |
| u000073 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042031Z-cbd4](../xterm-520/pairs/2026-11-18T042031Z-cbd4.tar.zst) |
| u000072 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T042006Z-69d5](../xterm-520/pairs/2026-11-18T042006Z-69d5.tar.zst) |
| u000071 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041942Z-f112](../xterm-520/pairs/2026-11-18T041942Z-f112.tar.zst) |
| u000070 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041818Z-4362](../xterm-520/pairs/2026-11-18T041818Z-4362.tar.zst) |
| u00006f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041723Z-5ebf](../xterm-520/pairs/2026-11-18T041723Z-5ebf.tar.zst) |
| u00006e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041657Z-2aaa](../xterm-520/pairs/2026-11-18T041657Z-2aaa.tar.zst) |
| u00006d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041633Z-0cc2](../xterm-520/pairs/2026-11-18T041633Z-0cc2.tar.zst) |
| u00006c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041608Z-4eea](../xterm-520/pairs/2026-11-18T041608Z-4eea.tar.zst) |
| u00006b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041544Z-d21a](../xterm-520/pairs/2026-11-18T041544Z-d21a.tar.zst) |
| u00006a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041520Z-e555](../xterm-520/pairs/2026-11-18T041520Z-e555.tar.zst) |
| u000069 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041455Z-f629](../xterm-520/pairs/2026-11-18T041455Z-f629.tar.zst) |
| u000068 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041431Z-5d7e](../xterm-520/pairs/2026-11-18T041431Z-5d7e.tar.zst) |
| u000067 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041407Z-099f](../xterm-520/pairs/2026-11-18T041407Z-099f.tar.zst) |
| u000066 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041312Z-ee56](../xterm-520/pairs/2026-11-18T041312Z-ee56.tar.zst) |
| u000065 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041247Z-899c](../xterm-520/pairs/2026-11-18T041247Z-899c.tar.zst) |
| u000064 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041151Z-63fb](../xterm-520/pairs/2026-11-18T041151Z-63fb.tar.zst) |
| u000063 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041124Z-dbda](../xterm-520/pairs/2026-11-18T041124Z-dbda.tar.zst) |
| u000062 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041030Z-cbd9](../xterm-520/pairs/2026-11-18T041030Z-cbd9.tar.zst) |
| u000061 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T041004Z-ec62](../xterm-520/pairs/2026-11-18T041004Z-ec62.tar.zst) |
| u000060 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040939Z-c687](../xterm-520/pairs/2026-11-18T040939Z-c687.tar.zst) |
| u00005f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040914Z-54b8](../xterm-520/pairs/2026-11-18T040914Z-54b8.tar.zst) |
| u00005e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040849Z-c779](../xterm-520/pairs/2026-11-18T040849Z-c779.tar.zst) |
| u00005d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040824Z-7dea](../xterm-520/pairs/2026-11-18T040824Z-7dea.tar.zst) |
| u00005c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040729Z-e2d1](../xterm-520/pairs/2026-11-18T040729Z-e2d1.tar.zst) |
| u00005b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040703Z-723b](../xterm-520/pairs/2026-11-18T040703Z-723b.tar.zst) |
| u00005a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040639Z-8c95](../xterm-520/pairs/2026-11-18T040639Z-8c95.tar.zst) |
| u000059 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040613Z-ccb7](../xterm-520/pairs/2026-11-18T040613Z-ccb7.tar.zst) |
| u000058 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040516Z-0abb](../xterm-520/pairs/2026-11-18T040516Z-0abb.tar.zst) |
| u000057 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040420Z-064f](../xterm-520/pairs/2026-11-18T040420Z-064f.tar.zst) |
| u000056 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040354Z-0472](../xterm-520/pairs/2026-11-18T040354Z-0472.tar.zst) |
| u000055 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040329Z-8557](../xterm-520/pairs/2026-11-18T040329Z-8557.tar.zst) |
| u000054 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040305Z-6c18](../xterm-520/pairs/2026-11-18T040305Z-6c18.tar.zst) |
| u000053 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040241Z-9251](../xterm-520/pairs/2026-11-18T040241Z-9251.tar.zst) |
| u000052 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040217Z-c737](../xterm-520/pairs/2026-11-18T040217Z-c737.tar.zst) |
| u000051 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040153Z-cfd5](../xterm-520/pairs/2026-11-18T040153Z-cfd5.tar.zst) |
| u000050 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040028Z-2d19](../xterm-520/pairs/2026-11-18T040028Z-2d19.tar.zst) |
| u00004f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T040002Z-3ebd](../xterm-520/pairs/2026-11-18T040002Z-3ebd.tar.zst) |
| u00004e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035937Z-5e68](../xterm-520/pairs/2026-11-18T035937Z-5e68.tar.zst) |
| u00004d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035912Z-1461](../xterm-520/pairs/2026-11-18T035912Z-1461.tar.zst) |
| u00004c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035748Z-aaf2](../xterm-520/pairs/2026-11-18T035748Z-aaf2.tar.zst) |
| u00004b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035722Z-2e3a](../xterm-520/pairs/2026-11-18T035722Z-2e3a.tar.zst) |
| u00004a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035657Z-da83](../xterm-520/pairs/2026-11-18T035657Z-da83.tar.zst) |
| u000049 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035631Z-a0d7](../xterm-520/pairs/2026-11-18T035631Z-a0d7.tar.zst) |
| u000048 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035606Z-3967](../xterm-520/pairs/2026-11-18T035606Z-3967.tar.zst) |
| u000047 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035542Z-21f8](../xterm-520/pairs/2026-11-18T035542Z-21f8.tar.zst) |
| u000046 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035519Z-74db](../xterm-520/pairs/2026-11-18T035519Z-74db.tar.zst) |
| u000045 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035455Z-c72c](../xterm-520/pairs/2026-11-18T035455Z-c72c.tar.zst) |
| u000044 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035431Z-3d21](../xterm-520/pairs/2026-11-18T035431Z-3d21.tar.zst) |
| u000043 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035407Z-f598](../xterm-520/pairs/2026-11-18T035407Z-f598.tar.zst) |
| u000042 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035343Z-209a](../xterm-520/pairs/2026-11-18T035343Z-209a.tar.zst) |
| u000041 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035319Z-edce](../xterm-520/pairs/2026-11-18T035319Z-edce.tar.zst) |
| u000040 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035255Z-e7e5](../xterm-520/pairs/2026-11-18T035255Z-e7e5.tar.zst) |
| u00003f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035231Z-4741](../xterm-520/pairs/2026-11-18T035231Z-4741.tar.zst) |
| u00003e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035207Z-47aa](../xterm-520/pairs/2026-11-18T035207Z-47aa.tar.zst) |
| u00003d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035143Z-532f](../xterm-520/pairs/2026-11-18T035143Z-532f.tar.zst) |
| u00003c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035119Z-ff84](../xterm-520/pairs/2026-11-18T035119Z-ff84.tar.zst) |
| u00003b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035054Z-1cb4](../xterm-520/pairs/2026-11-18T035054Z-1cb4.tar.zst) |
| u00003a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035030Z-972f](../xterm-520/pairs/2026-11-18T035030Z-972f.tar.zst) |
| u000039 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T035006Z-4e48](../xterm-520/pairs/2026-11-18T035006Z-4e48.tar.zst) |
| u000038 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034942Z-a27a](../xterm-520/pairs/2026-11-18T034942Z-a27a.tar.zst) |
| u000037 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034918Z-4eaf](../xterm-520/pairs/2026-11-18T034918Z-4eaf.tar.zst) |
| u000036 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034854Z-67ac](../xterm-520/pairs/2026-11-18T034854Z-67ac.tar.zst) |
| u000035 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034829Z-99b6](../xterm-520/pairs/2026-11-18T034829Z-99b6.tar.zst) |
| u000034 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034805Z-17d3](../xterm-520/pairs/2026-11-18T034805Z-17d3.tar.zst) |
| u000033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034641Z-7016](../xterm-520/pairs/2026-11-18T034641Z-7016.tar.zst) |
| u000032 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034616Z-ce89](../xterm-520/pairs/2026-11-18T034616Z-ce89.tar.zst) |
| u000031 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034451Z-d97c](../xterm-520/pairs/2026-11-18T034451Z-d97c.tar.zst) |
| u000030 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034424Z-6adc](../xterm-520/pairs/2026-11-18T034424Z-6adc.tar.zst) |
| u00002f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034359Z-be5f](../xterm-520/pairs/2026-11-18T034359Z-be5f.tar.zst) |
| u00002e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034333Z-85d5](../xterm-520/pairs/2026-11-18T034333Z-85d5.tar.zst) |
| u00002d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034309Z-9d0b](../xterm-520/pairs/2026-11-18T034309Z-9d0b.tar.zst) |
| u00002c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034245Z-29ae](../xterm-520/pairs/2026-11-18T034245Z-29ae.tar.zst) |
| u00002b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034221Z-0272](../xterm-520/pairs/2026-11-18T034221Z-0272.tar.zst) |
| u00002a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034158Z-64ca](../xterm-520/pairs/2026-11-18T034158Z-64ca.tar.zst) |
| u000029 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034135Z-1108](../xterm-520/pairs/2026-11-18T034135Z-1108.tar.zst) |
| u000028 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034111Z-bfc5](../xterm-520/pairs/2026-11-18T034111Z-bfc5.tar.zst) |
| u000027 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034047Z-a29c](../xterm-520/pairs/2026-11-18T034047Z-a29c.tar.zst) |
| u000026 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T034023Z-c37b](../xterm-520/pairs/2026-11-18T034023Z-c37b.tar.zst) |
| u000025 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T033959Z-fee7](../xterm-520/pairs/2026-11-18T033959Z-fee7.tar.zst) |
| u000024 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T033935Z-557f](../xterm-520/pairs/2026-11-18T033935Z-557f.tar.zst) |
| u000023 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T033912Z-a4b2](../xterm-520/pairs/2026-11-18T033912Z-a4b2.tar.zst) |
| u000022 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T033849Z-b7ff](../xterm-520/pairs/2026-11-18T033849Z-b7ff.tar.zst) |
| u000021 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T033825Z-1a5e](../xterm-520/pairs/2026-11-18T033825Z-1a5e.tar.zst) |
| u000020 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T033800Z-5de6](../xterm-520/pairs/2026-11-18T033800Z-5de6.tar.zst) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/1e/1eabd71bd7e35009ea168bd91c3b1fa8137837db76a801f9840302b0aebe4be4.png" alt="Captured terminal output" width="240"> | [2026-11-18T050130Z-ee90](../xterm-520/pairs/2026-11-18T050130Z-ee90.tar.zst) |
| u01f1ff <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050104Z-fdda](../xterm-520/pairs/2026-11-18T050104Z-fdda.tar.zst) |
| u01f1e6-01f1e7-01f1e8-01f1e9 <sub>draft</sub> | pass ×2 | Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-18T050038Z-d18c](../xterm-520/pairs/2026-11-18T050038Z-d18c.tar.zst) |
| u01f1e6-01f1e7-01f1e8 <sub>draft</sub> | fail ×2 | expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-18T050012Z-4c09](../xterm-520/pairs/2026-11-18T050012Z-4c09.tar.zst) |
| u01f1e6-01f1e7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T045947Z-3a13](../xterm-520/pairs/2026-11-18T045947Z-3a13.tar.zst) |
| u01f1e6 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T045920Z-4b8c](../xterm-520/pairs/2026-11-18T045920Z-4b8c.tar.zst) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 | <img src="../media/c5/c555bbef236958d936efaf7516d7874370e50d939e7e804a8ee074eb999581ba.png" alt="Captured terminal output" width="240"> | [2026-11-18T050736Z-9cca](../xterm-520/pairs/2026-11-18T050736Z-9cca.tar.zst) |
| u0119d1 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050710Z-114d](../xterm-520/pairs/2026-11-18T050710Z-114d.tar.zst) |
| u0116b6 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050644Z-b0d9](../xterm-520/pairs/2026-11-18T050644Z-b0d9.tar.zst) |
| u0110b7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050619Z-af0a](../xterm-520/pairs/2026-11-18T050619Z-af0a.tar.zst) |
| u011082 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050552Z-b071](../xterm-520/pairs/2026-11-18T050552Z-b071.tar.zst) |
| u011002 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050525Z-3b71](../xterm-520/pairs/2026-11-18T050525Z-3b71.tar.zst) |
| u00abe9 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050458Z-34c9](../xterm-520/pairs/2026-11-18T050458Z-34c9.tar.zst) |
| u00aaee <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050431Z-7e06](../xterm-520/pairs/2026-11-18T050431Z-7e06.tar.zst) |
| u00a952 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050406Z-1b82](../xterm-520/pairs/2026-11-18T050406Z-1b82.tar.zst) |
| u001ba7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050339Z-3610](../xterm-520/pairs/2026-11-18T050339Z-3610.tar.zst) |
| u00102c <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050314Z-4c3c](../xterm-520/pairs/2026-11-18T050314Z-4c3c.tar.zst) |
| u000d02 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050248Z-4df8](../xterm-520/pairs/2026-11-18T050248Z-4df8.tar.zst) |
| u000c44 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050223Z-5a81](../xterm-520/pairs/2026-11-18T050223Z-5a81.tar.zst) |
| u00093b <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050157Z-b954](../xterm-520/pairs/2026-11-18T050157Z-b954.tar.zst) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · u01f600-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051052Z-37f2](../xterm-520/pairs/2026-11-18T051052Z-37f2.tar.zst) |
| u002764-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T051027Z-8025](../xterm-520/pairs/2026-11-18T051027Z-8025.tar.zst) |
| u00263a-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050901Z-e396](../xterm-520/pairs/2026-11-18T050901Z-e396.tar.zst) |
| u00231a-00fe0e <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T050833Z-92d4](../xterm-520/pairs/2026-11-18T050833Z-92d4.tar.zst) |
| u000041-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T050805Z-42d8](../xterm-520/pairs/2026-11-18T050805Z-42d8.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 | <img src="../media/9b/9bac11ba6169ae69730ea9cdcc07bd5f42dc8442271366c0a5fce904a597debc.png" alt="Captured terminal output" width="240"> | [2026-11-16T202006Z-aceb](../xterm-520/pairs/2026-11-16T202006Z-aceb.tar.zst) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 | <img src="../media/04/043a25b3b0b3b483f502f84c8caa444459cbb094966f3ca06b649fe5c88e2cd8.png" alt="Captured terminal output" width="240"> | [2026-11-18T051421Z-19df](../xterm-520/pairs/2026-11-18T051421Z-19df.tar.zst) |
| u01f600-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051356Z-b902](../xterm-520/pairs/2026-11-18T051356Z-b902.tar.zst) |
| u002764-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T051332Z-3a84](../xterm-520/pairs/2026-11-18T051332Z-3a84.tar.zst) |
| u00263a-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T051307Z-05f5](../xterm-520/pairs/2026-11-18T051307Z-05f5.tar.zst) |
| u00231a-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051242Z-542f](../xterm-520/pairs/2026-11-18T051242Z-542f.tar.zst) |
| u000041-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T051216Z-033b](../xterm-520/pairs/2026-11-18T051216Z-033b.tar.zst) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/a7/a7d6bb830534396a182630bdbd13bc72ab0052eb5d658746eecbb6c516cb2fad.png" alt="Captured terminal output" width="240"> | [2026-11-18T053558Z-6e7d](../xterm-520/pairs/2026-11-18T053558Z-6e7d.tar.zst) |
| u01fafa <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T053532Z-b55e](../xterm-520/pairs/2026-11-18T053532Z-b55e.tar.zst) |
| u01faf9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T053506Z-b764](../xterm-520/pairs/2026-11-18T053506Z-b764.tar.zst) |
| u01faeb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T053440Z-8d98](../xterm-520/pairs/2026-11-18T053440Z-8d98.tar.zst) |
| u01fae8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T053414Z-aa6c](../xterm-520/pairs/2026-11-18T053414Z-aa6c.tar.zst) |
| u01fadd <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T053349Z-2004](../xterm-520/pairs/2026-11-18T053349Z-2004.tar.zst) |
| u01facc <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T053324Z-920f](../xterm-520/pairs/2026-11-18T053324Z-920f.tar.zst) |
| u01fa8d <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T053259Z-e8ed](../xterm-520/pairs/2026-11-18T053259Z-e8ed.tar.zst) |
| u01fa8c <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T053234Z-f504](../xterm-520/pairs/2026-11-18T053234Z-f504.tar.zst) |
| u01fa8b <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T053209Z-6a47](../xterm-520/pairs/2026-11-18T053209Z-6a47.tar.zst) |
| u01f9b9 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T053144Z-0e46](../xterm-520/pairs/2026-11-18T053144Z-0e46.tar.zst) |
| u01f945 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T053118Z-0689](../xterm-520/pairs/2026-11-18T053118Z-0689.tar.zst) |
| u01f939 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T053052Z-a45d](../xterm-520/pairs/2026-11-18T053052Z-a45d.tar.zst) |
| u01f919 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T053025Z-c96a](../xterm-520/pairs/2026-11-18T053025Z-c96a.tar.zst) |
| u01f6d9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T052958Z-c3e2](../xterm-520/pairs/2026-11-18T052958Z-c3e2.tar.zst) |
| u01f6d8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052932Z-0a90](../xterm-520/pairs/2026-11-18T052932Z-0a90.tar.zst) |
| u01f6b4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052905Z-6377](../xterm-520/pairs/2026-11-18T052905Z-6377.tar.zst) |
| u01f6a3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052839Z-ec70](../xterm-520/pairs/2026-11-18T052839Z-ec70.tar.zst) |
| u01f645 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052813Z-7692](../xterm-520/pairs/2026-11-18T052813Z-7692.tar.zst) |
| u01f595 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052746Z-e06a](../xterm-520/pairs/2026-11-18T052746Z-e06a.tar.zst) |
| u01f54b <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052720Z-fb79](../xterm-520/pairs/2026-11-18T052720Z-fb79.tar.zst) |
| u01f48f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052556Z-44f7](../xterm-520/pairs/2026-11-18T052556Z-44f7.tar.zst) |
| u01f3c7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052430Z-a7e6](../xterm-520/pairs/2026-11-18T052430Z-a7e6.tar.zst) |
| u01f3c4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052404Z-7cb8](../xterm-520/pairs/2026-11-18T052404Z-7cb8.tar.zst) |
| u01f248 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052339Z-3402](../xterm-520/pairs/2026-11-18T052339Z-3402.tar.zst) |
| u01d300 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052314Z-c770](../xterm-520/pairs/2026-11-18T052314Z-c770.tar.zst) |
| u01aff5 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052249Z-c36c](../xterm-520/pairs/2026-11-18T052249Z-c36c.tar.zst) |
| u01aff0 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052224Z-5d27](../xterm-520/pairs/2026-11-18T052224Z-5d27.tar.zst) |
| u018d80 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052158Z-fcb9](../xterm-520/pairs/2026-11-18T052158Z-fcb9.tar.zst) |
| u00ffe6 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052134Z-072e](../xterm-520/pairs/2026-11-18T052134Z-072e.tar.zst) |
| u00ffe3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052109Z-5265](../xterm-520/pairs/2026-11-18T052109Z-5265.tar.zst) |
| u00ffe2 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T052044Z-cc17](../xterm-520/pairs/2026-11-18T052044Z-cc17.tar.zst) |
| u00ff5d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051950Z-200c](../xterm-520/pairs/2026-11-18T051950Z-200c.tar.zst) |
| u00ff5c <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051925Z-077f](../xterm-520/pairs/2026-11-18T051925Z-077f.tar.zst) |
| u00ff5a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051859Z-e303](../xterm-520/pairs/2026-11-18T051859Z-e303.tar.zst) |
| u00ff41 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051834Z-fa0d](../xterm-520/pairs/2026-11-18T051834Z-fa0d.tar.zst) |
| u00ff3d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051808Z-55e1](../xterm-520/pairs/2026-11-18T051808Z-55e1.tar.zst) |
| u00ff21 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051742Z-6c82](../xterm-520/pairs/2026-11-18T051742Z-6c82.tar.zst) |
| u00ff1f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051718Z-f13e](../xterm-520/pairs/2026-11-18T051718Z-f13e.tar.zst) |
| u00ff0d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051652Z-e552](../xterm-520/pairs/2026-11-18T051652Z-e552.tar.zst) |
| u00ff05 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051627Z-dc19](../xterm-520/pairs/2026-11-18T051627Z-dc19.tar.zst) |
| u00a016 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051602Z-f6cd](../xterm-520/pairs/2026-11-18T051602Z-f6cd.tar.zst) |
| u0031ef <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051537Z-7ca5](../xterm-520/pairs/2026-11-18T051537Z-7ca5.tar.zst) |
| u003015 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051513Z-3774](../xterm-520/pairs/2026-11-18T051513Z-3774.tar.zst) |
| u00274e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T051447Z-ffbe](../xterm-520/pairs/2026-11-18T051447Z-ffbe.tar.zst) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <img src="../media/d5/d51dac6931a676864bc76f2f594adbec49fd193b1541d7b624e439a4def66951.png" alt="Captured terminal output" width="240"> | [2026-11-18T053652Z-711c](../xterm-520/pairs/2026-11-18T053652Z-711c.tar.zst) |
| u01f469-00200d-01f4bb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-18T053626Z-75ed](../xterm-520/pairs/2026-11-18T053626Z-75ed.tar.zst) |
