# xterm-420--wcwidth-spec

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
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 | <img src="../media/51/512e9df6646e8232836e9bc58d43c70a6ef22462ba6017cb00dd772166a66bae.png" alt="Captured terminal output" width="240"> | [2026-11-18T001444Z-8cd0](../xterm-420/pairs/2026-11-18T001444Z-8cd0.tar.zst) |
| u0000ad <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T001416Z-e536](../xterm-420/pairs/2026-11-18T001416Z-e536.tar.zst) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/76/760d25196dfee64d8b1767974ab19145b33867f92bd7c25f6d2112b809709cf0.png" alt="Captured terminal output" width="240"> | [2026-11-18T001751Z-a03b](../xterm-420/pairs/2026-11-18T001751Z-a03b.tar.zst) |
| u00d7b0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T001724Z-7330](../xterm-420/pairs/2026-11-18T001724Z-7330.tar.zst) |
| u0011ff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T001658Z-d18c](../xterm-420/pairs/2026-11-18T001658Z-d18c.tar.zst) |
| u001160 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T001632Z-bfa9](../xterm-420/pairs/2026-11-18T001632Z-bfa9.tar.zst) |
| u00115f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T001606Z-ce5b](../xterm-420/pairs/2026-11-18T001606Z-ce5b.tar.zst) |
| u001100-001161-0011a8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T001540Z-08b9](../xterm-420/pairs/2026-11-18T001540Z-08b9.tar.zst) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/c2/c214460a154ab85e8d8de1295003f4be5131a46033cab25d9e028478b42c4b24.png" alt="Captured terminal output" width="240"> | [2026-11-18T002243Z-2a63](../xterm-420/pairs/2026-11-18T002243Z-2a63.tar.zst) |
| u000d9a-000dca-000d9a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T002218Z-7bde](../xterm-420/pairs/2026-11-18T002218Z-7bde.tar.zst) |
| u000c95-000ccd-000c95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T002152Z-edc0](../xterm-420/pairs/2026-11-18T002152Z-edc0.tar.zst) |
| u000b95-000bcd-000b95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T002128Z-c57c](../xterm-420/pairs/2026-11-18T002128Z-c57c.tar.zst) |
| u000915-00094d-00200c-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T002102Z-f271](../xterm-420/pairs/2026-11-18T002102Z-f271.tar.zst) |
| u000915-00094d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T001938Z-438b](../xterm-420/pairs/2026-11-18T001938Z-438b.tar.zst) |
| u000915-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T001913Z-a946](../xterm-420/pairs/2026-11-18T001913Z-a946.tar.zst) |
| u000915-00093c-00094d-00200d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T001846Z-f450](../xterm-420/pairs/2026-11-18T001846Z-f450.tar.zst) |
| u000915-00093c-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T001820Z-ccdc](../xterm-420/pairs/2026-11-18T001820Z-ccdc.tar.zst) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 | <img src="../media/62/62528d48ad4ff71080733969e5a27a7c5252ba160249bbf6e4399d5ede06ac03.png" alt="Captured terminal output" width="240"> | [2026-11-18T004940Z-1169](../xterm-420/pairs/2026-11-18T004940Z-1169.tar.zst) |
| u01e08f <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004913Z-d3b6](../xterm-420/pairs/2026-11-18T004913Z-d3b6.tar.zst) |
| u01da3b <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004846Z-ef4b](../xterm-420/pairs/2026-11-18T004846Z-ef4b.tar.zst) |
| u011df0 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T004818Z-3792](../xterm-420/pairs/2026-11-18T004818Z-3792.tar.zst) |
| u011cb2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004753Z-b6cd](../xterm-420/pairs/2026-11-18T004753Z-b6cd.tar.zst) |
| u011839 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004727Z-8feb](../xterm-420/pairs/2026-11-18T004727Z-8feb.tar.zst) |
| u0114c2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004701Z-9e2b](../xterm-420/pairs/2026-11-18T004701Z-9e2b.tar.zst) |
| u011442 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004635Z-5c0e](../xterm-420/pairs/2026-11-18T004635Z-5c0e.tar.zst) |
| u011301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004609Z-9c50](../xterm-420/pairs/2026-11-18T004609Z-9c50.tar.zst) |
| u0110b9 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004442Z-99b2](../xterm-420/pairs/2026-11-18T004442Z-99b2.tar.zst) |
| u011046 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004345Z-1332](../xterm-420/pairs/2026-11-18T004345Z-1332.tar.zst) |
| u010a06 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004320Z-7eb4](../xterm-420/pairs/2026-11-18T004320Z-7eb4.tar.zst) |
| u00a8c4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004253Z-d080](../xterm-420/pairs/2026-11-18T004253Z-d080.tar.zst) |
| u00a672 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004158Z-83fc](../xterm-420/pairs/2026-11-18T004158Z-83fc.tar.zst) |
| u00a670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004100Z-0114](../xterm-420/pairs/2026-11-18T004100Z-0114.tar.zst) |
| u0020e4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T004034Z-11d9](../xterm-420/pairs/2026-11-18T004034Z-11d9.tar.zst) |
| u0020e2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003939Z-62eb](../xterm-420/pairs/2026-11-18T003939Z-62eb.tar.zst) |
| u0020e0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003844Z-4759](../xterm-420/pairs/2026-11-18T003844Z-4759.tar.zst) |
| u0020dd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003748Z-7f8e](../xterm-420/pairs/2026-11-18T003748Z-7f8e.tar.zst) |
| u001dff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003552Z-8784](../xterm-420/pairs/2026-11-18T003552Z-8784.tar.zst) |
| u001b73 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003526Z-36de](../xterm-420/pairs/2026-11-18T003526Z-36de.tar.zst) |
| u001aec <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T003402Z-a647](../xterm-420/pairs/2026-11-18T003402Z-a647.tar.zst) |
| u001ade <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T003336Z-d5b8](../xterm-420/pairs/2026-11-18T003336Z-d5b8.tar.zst) |
| u001abe <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003310Z-bc2f](../xterm-420/pairs/2026-11-18T003310Z-bc2f.tar.zst) |
| u001752 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003216Z-c058](../xterm-420/pairs/2026-11-18T003216Z-c058.tar.zst) |
| u001086 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003150Z-3fc3](../xterm-420/pairs/2026-11-18T003150Z-3fc3.tar.zst) |
| u001074 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003120Z-b716](../xterm-420/pairs/2026-11-18T003120Z-b716.tar.zst) |
| u000d4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003051Z-35b4](../xterm-420/pairs/2026-11-18T003051Z-35b4.tar.zst) |
| u000d41 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T003024Z-dda2](../xterm-420/pairs/2026-11-18T003024Z-dda2.tar.zst) |
| u000c4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T002957Z-effc](../xterm-420/pairs/2026-11-18T002957Z-effc.tar.zst) |
| u000bcd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T002931Z-393e](../xterm-420/pairs/2026-11-18T002931Z-393e.tar.zst) |
| u000b63 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T002836Z-e21e](../xterm-420/pairs/2026-11-18T002836Z-e21e.tar.zst) |
| u000acd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T002809Z-df66](../xterm-420/pairs/2026-11-18T002809Z-df66.tar.zst) |
| u0009cd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T002644Z-c907](../xterm-420/pairs/2026-11-18T002644Z-c907.tar.zst) |
| u000670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T002617Z-d6c1](../xterm-420/pairs/2026-11-18T002617Z-d6c1.tar.zst) |
| u000489 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T002552Z-28fb](../xterm-420/pairs/2026-11-18T002552Z-28fb.tar.zst) |
| u000488 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T002527Z-927c](../xterm-420/pairs/2026-11-18T002527Z-927c.tar.zst) |
| u000301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T002501Z-be0a](../xterm-420/pairs/2026-11-18T002501Z-be0a.tar.zst) |
| u000061-000301-000308 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T002407Z-056f](../xterm-420/pairs/2026-11-18T002407Z-056f.tar.zst) |
| latin-combining-acute <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T002311Z-1bc2](../xterm-420/pairs/2026-11-18T002311Z-1bc2.tar.zst) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <img src="../media/4b/4be05d7fb4ca82dbdf32dbcac44ebc7fd0d293129be5bdab7388dc99ede3fd6f.png" alt="Captured terminal output" width="240"> | [2026-11-18T005220Z-bc50](../xterm-420/pairs/2026-11-18T005220Z-bc50.tar.zst) |
| u01f44d-01f3fb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-18T005155Z-8436](../xterm-420/pairs/2026-11-18T005155Z-8436.tar.zst) |
| u01f3ff <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T005130Z-99e3](../xterm-420/pairs/2026-11-18T005130Z-99e3.tar.zst) |
| u01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T005104Z-b4d5](../xterm-420/pairs/2026-11-18T005104Z-b4d5.tar.zst) |
| u000041-01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-18T005039Z-c1ff](../xterm-420/pairs/2026-11-18T005039Z-c1ff.tar.zst) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 | <img src="../media/c9/c9aed09693df8935207e1795e4fb401bf310723d47669a734127f43c5611d3f0.png" alt="Captured terminal output" width="240"> | [2026-11-18T021404Z-e3a8](../xterm-420/pairs/2026-11-18T021404Z-e3a8.tar.zst) |
| u01f7ff <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021340Z-69f5](../xterm-420/pairs/2026-11-18T021340Z-69f5.tar.zst) |
| u01f7f1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021315Z-5825](../xterm-420/pairs/2026-11-18T021315Z-5825.tar.zst) |
| u01f67f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021249Z-1465](../xterm-420/pairs/2026-11-18T021249Z-1465.tar.zst) |
| u01f3cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021224Z-88cc](../xterm-420/pairs/2026-11-18T021224Z-88cc.tar.zst) |
| u01f18d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021200Z-6e0e](../xterm-420/pairs/2026-11-18T021200Z-6e0e.tar.zst) |
| u01f093 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021135Z-9f3a](../xterm-420/pairs/2026-11-18T021135Z-9f3a.tar.zst) |
| u01e12c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021109Z-fcff](../xterm-420/pairs/2026-11-18T021109Z-fcff.tar.zst) |
| u01d74e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021044Z-78c4](../xterm-420/pairs/2026-11-18T021044Z-78c4.tar.zst) |
| u01cec0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021020Z-775a](../xterm-420/pairs/2026-11-18T021020Z-775a.tar.zst) |
| u016800 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020954Z-20e1](../xterm-420/pairs/2026-11-18T020954Z-20e1.tar.zst) |
| u016100 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020930Z-85b8](../xterm-420/pairs/2026-11-18T020930Z-85b8.tar.zst) |
| u012550 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020804Z-ac30](../xterm-420/pairs/2026-11-18T020804Z-ac30.tar.zst) |
| u01247f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020738Z-d2a0](../xterm-420/pairs/2026-11-18T020738Z-d2a0.tar.zst) |
| u011a83 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020712Z-72e0](../xterm-420/pairs/2026-11-18T020712Z-72e0.tar.zst) |
| u011172 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020646Z-5ca6](../xterm-420/pairs/2026-11-18T020646Z-5ca6.tar.zst) |
| u010ec9 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020621Z-f0dc](../xterm-420/pairs/2026-11-18T020621Z-f0dc.tar.zst) |
| u00ffee <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020526Z-318d](../xterm-420/pairs/2026-11-18T020526Z-318d.tar.zst) |
| u00ffed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020500Z-0c0b](../xterm-420/pairs/2026-11-18T020500Z-0c0b.tar.zst) |
| u00ffe8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020434Z-9f59](../xterm-420/pairs/2026-11-18T020434Z-9f59.tar.zst) |
| u00ffda <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020409Z-6841](../xterm-420/pairs/2026-11-18T020409Z-6841.tar.zst) |
| u00ffd7 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020344Z-0cf2](../xterm-420/pairs/2026-11-18T020344Z-0cf2.tar.zst) |
| u00ffd2 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020250Z-e689](../xterm-420/pairs/2026-11-18T020250Z-e689.tar.zst) |
| u00ff9f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020224Z-d665](../xterm-420/pairs/2026-11-18T020224Z-d665.tar.zst) |
| u00ff71 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020158Z-88fe](../xterm-420/pairs/2026-11-18T020158Z-88fe.tar.zst) |
| u00ff6f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020133Z-9ea9](../xterm-420/pairs/2026-11-18T020133Z-9ea9.tar.zst) |
| u00ff66 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T020009Z-6e08](../xterm-420/pairs/2026-11-18T020009Z-6e08.tar.zst) |
| u00ff64 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015816Z-6375](../xterm-420/pairs/2026-11-18T015816Z-6375.tar.zst) |
| u00abd0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015721Z-06f4](../xterm-420/pairs/2026-11-18T015721Z-06f4.tar.zst) |
| u00ab6c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015654Z-23c4](../xterm-420/pairs/2026-11-18T015654Z-23c4.tar.zst) |
| u00a7dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015629Z-b6ba](../xterm-420/pairs/2026-11-18T015629Z-b6ba.tar.zst) |
| u002986 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015604Z-642d](../xterm-420/pairs/2026-11-18T015604Z-642d.tar.zst) |
| u0027ed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015439Z-e011](../xterm-420/pairs/2026-11-18T015439Z-e011.tar.zst) |
| u0027e8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015343Z-d5fc](../xterm-420/pairs/2026-11-18T015343Z-d5fc.tar.zst) |
| u00270d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015318Z-3cc7](../xterm-420/pairs/2026-11-18T015318Z-3cc7.tar.zst) |
| u002642 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015153Z-1528](../xterm-420/pairs/2026-11-18T015153Z-1528.tar.zst) |
| u0025cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015128Z-e5e6](../xterm-420/pairs/2026-11-18T015128Z-e5e6.tar.zst) |
| u0025c1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015102Z-da25](../xterm-420/pairs/2026-11-18T015102Z-da25.tar.zst) |
| u002596 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015038Z-d0da](../xterm-420/pairs/2026-11-18T015038Z-d0da.tar.zst) |
| u00249c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T015014Z-1115](../xterm-420/pairs/2026-11-18T015014Z-1115.tar.zst) |
| u002206 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014949Z-6d8b](../xterm-420/pairs/2026-11-18T014949Z-6d8b.tar.zst) |
| u002135 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014925Z-674e](../xterm-420/pairs/2026-11-18T014925Z-674e.tar.zst) |
| u0020c4 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014900Z-36e9](../xterm-420/pairs/2026-11-18T014900Z-36e9.tar.zst) |
| u002033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014835Z-288f](../xterm-420/pairs/2026-11-18T014835Z-288f.tar.zst) |
| u00201d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014811Z-81bc](../xterm-420/pairs/2026-11-18T014811Z-81bc.tar.zst) |
| u001b33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014747Z-8e5a](../xterm-420/pairs/2026-11-18T014747Z-8e5a.tar.zst) |
| u001a4c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014722Z-caa7](../xterm-420/pairs/2026-11-18T014722Z-caa7.tar.zst) |
| u00108e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014657Z-6462](../xterm-420/pairs/2026-11-18T014657Z-6462.tar.zst) |
| u000e45 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014632Z-2b72](../xterm-420/pairs/2026-11-18T014632Z-2b72.tar.zst) |
| u000db3 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014608Z-b88d](../xterm-420/pairs/2026-11-18T014608Z-b88d.tar.zst) |
| u000a36 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014543Z-2028](../xterm-420/pairs/2026-11-18T014543Z-2028.tar.zst) |
| u000a33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014517Z-d95a](../xterm-420/pairs/2026-11-18T014517Z-d95a.tar.zst) |
| u000a2a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014452Z-eb99](../xterm-420/pairs/2026-11-18T014452Z-eb99.tar.zst) |
| u0009dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014427Z-f8c6](../xterm-420/pairs/2026-11-18T014427Z-f8c6.tar.zst) |
| u00058c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014401Z-e18d](../xterm-420/pairs/2026-11-18T014401Z-e18d.tar.zst) |
| u0003b1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014336Z-56fe](../xterm-420/pairs/2026-11-18T014336Z-56fe.tar.zst) |
| u0001cd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014311Z-6f04](../xterm-420/pairs/2026-11-18T014311Z-6f04.tar.zst) |
| u000142 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014246Z-777b](../xterm-420/pairs/2026-11-18T014246Z-777b.tar.zst) |
| u0000b8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014222Z-0ead](../xterm-420/pairs/2026-11-18T014222Z-0ead.tar.zst) |
| u0000b0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014157Z-1e7a](../xterm-420/pairs/2026-11-18T014157Z-1e7a.tar.zst) |
| u0000aa <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014132Z-996e](../xterm-420/pairs/2026-11-18T014132Z-996e.tar.zst) |
| u0000a0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014108Z-b114](../xterm-420/pairs/2026-11-18T014108Z-b114.tar.zst) |
| u00007e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T014043Z-3958](../xterm-420/pairs/2026-11-18T014043Z-3958.tar.zst) |
| u00007d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013948Z-d733](../xterm-420/pairs/2026-11-18T013948Z-d733.tar.zst) |
| u00007c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013923Z-b0d9](../xterm-420/pairs/2026-11-18T013923Z-b0d9.tar.zst) |
| u00007b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013826Z-de15](../xterm-420/pairs/2026-11-18T013826Z-de15.tar.zst) |
| u00007a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013759Z-b435](../xterm-420/pairs/2026-11-18T013759Z-b435.tar.zst) |
| u000079 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013733Z-cb5b](../xterm-420/pairs/2026-11-18T013733Z-cb5b.tar.zst) |
| u000078 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013707Z-b76c](../xterm-420/pairs/2026-11-18T013707Z-b76c.tar.zst) |
| u000077 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013640Z-1f4d](../xterm-420/pairs/2026-11-18T013640Z-1f4d.tar.zst) |
| u000076 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013615Z-8fda](../xterm-420/pairs/2026-11-18T013615Z-8fda.tar.zst) |
| u000075 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013549Z-0ff6](../xterm-420/pairs/2026-11-18T013549Z-0ff6.tar.zst) |
| u000074 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013523Z-2293](../xterm-420/pairs/2026-11-18T013523Z-2293.tar.zst) |
| u000073 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013457Z-127c](../xterm-420/pairs/2026-11-18T013457Z-127c.tar.zst) |
| u000072 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013431Z-a139](../xterm-420/pairs/2026-11-18T013431Z-a139.tar.zst) |
| u000071 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013405Z-81ab](../xterm-420/pairs/2026-11-18T013405Z-81ab.tar.zst) |
| u000070 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013339Z-c76f](../xterm-420/pairs/2026-11-18T013339Z-c76f.tar.zst) |
| u00006f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013314Z-eaf8](../xterm-420/pairs/2026-11-18T013314Z-eaf8.tar.zst) |
| u00006e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013249Z-9efd](../xterm-420/pairs/2026-11-18T013249Z-9efd.tar.zst) |
| u00006d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013224Z-50a1](../xterm-420/pairs/2026-11-18T013224Z-50a1.tar.zst) |
| u00006c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013159Z-7217](../xterm-420/pairs/2026-11-18T013159Z-7217.tar.zst) |
| u00006b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013133Z-ac71](../xterm-420/pairs/2026-11-18T013133Z-ac71.tar.zst) |
| u00006a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013106Z-94f5](../xterm-420/pairs/2026-11-18T013106Z-94f5.tar.zst) |
| u000069 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013040Z-44e5](../xterm-420/pairs/2026-11-18T013040Z-44e5.tar.zst) |
| u000068 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T013014Z-83d4](../xterm-420/pairs/2026-11-18T013014Z-83d4.tar.zst) |
| u000067 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012949Z-335e](../xterm-420/pairs/2026-11-18T012949Z-335e.tar.zst) |
| u000066 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012922Z-83b5](../xterm-420/pairs/2026-11-18T012922Z-83b5.tar.zst) |
| u000065 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012856Z-4789](../xterm-420/pairs/2026-11-18T012856Z-4789.tar.zst) |
| u000064 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012829Z-90c3](../xterm-420/pairs/2026-11-18T012829Z-90c3.tar.zst) |
| u000063 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012803Z-2938](../xterm-420/pairs/2026-11-18T012803Z-2938.tar.zst) |
| u000062 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012736Z-d119](../xterm-420/pairs/2026-11-18T012736Z-d119.tar.zst) |
| u000061 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012710Z-bb4f](../xterm-420/pairs/2026-11-18T012710Z-bb4f.tar.zst) |
| u000060 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012645Z-f929](../xterm-420/pairs/2026-11-18T012645Z-f929.tar.zst) |
| u00005f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012621Z-7ab6](../xterm-420/pairs/2026-11-18T012621Z-7ab6.tar.zst) |
| u00005e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012556Z-f14f](../xterm-420/pairs/2026-11-18T012556Z-f14f.tar.zst) |
| u00005d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012501Z-2091](../xterm-420/pairs/2026-11-18T012501Z-2091.tar.zst) |
| u00005c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012404Z-b82d](../xterm-420/pairs/2026-11-18T012404Z-b82d.tar.zst) |
| u00005b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012337Z-5120](../xterm-420/pairs/2026-11-18T012337Z-5120.tar.zst) |
| u00005a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012312Z-ef46](../xterm-420/pairs/2026-11-18T012312Z-ef46.tar.zst) |
| u000059 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012247Z-bfa8](../xterm-420/pairs/2026-11-18T012247Z-bfa8.tar.zst) |
| u000058 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012222Z-12b7](../xterm-420/pairs/2026-11-18T012222Z-12b7.tar.zst) |
| u000057 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012157Z-d37f](../xterm-420/pairs/2026-11-18T012157Z-d37f.tar.zst) |
| u000056 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012132Z-3561](../xterm-420/pairs/2026-11-18T012132Z-3561.tar.zst) |
| u000055 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012106Z-6227](../xterm-420/pairs/2026-11-18T012106Z-6227.tar.zst) |
| u000054 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T012011Z-2b09](../xterm-420/pairs/2026-11-18T012011Z-2b09.tar.zst) |
| u000053 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011944Z-4f97](../xterm-420/pairs/2026-11-18T011944Z-4f97.tar.zst) |
| u000052 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011917Z-adb1](../xterm-420/pairs/2026-11-18T011917Z-adb1.tar.zst) |
| u000051 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011851Z-83cf](../xterm-420/pairs/2026-11-18T011851Z-83cf.tar.zst) |
| u000050 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011825Z-e4d0](../xterm-420/pairs/2026-11-18T011825Z-e4d0.tar.zst) |
| u00004f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011800Z-6848](../xterm-420/pairs/2026-11-18T011800Z-6848.tar.zst) |
| u00004e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011734Z-457e](../xterm-420/pairs/2026-11-18T011734Z-457e.tar.zst) |
| u00004d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011709Z-a0a3](../xterm-420/pairs/2026-11-18T011709Z-a0a3.tar.zst) |
| u00004c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011643Z-0ca2](../xterm-420/pairs/2026-11-18T011643Z-0ca2.tar.zst) |
| u00004b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011618Z-2a94](../xterm-420/pairs/2026-11-18T011618Z-2a94.tar.zst) |
| u00004a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011552Z-b335](../xterm-420/pairs/2026-11-18T011552Z-b335.tar.zst) |
| u000049 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011526Z-05b4](../xterm-420/pairs/2026-11-18T011526Z-05b4.tar.zst) |
| u000048 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011431Z-7151](../xterm-420/pairs/2026-11-18T011431Z-7151.tar.zst) |
| u000047 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011403Z-81ed](../xterm-420/pairs/2026-11-18T011403Z-81ed.tar.zst) |
| u000046 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011336Z-5588](../xterm-420/pairs/2026-11-18T011336Z-5588.tar.zst) |
| u000045 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011308Z-a804](../xterm-420/pairs/2026-11-18T011308Z-a804.tar.zst) |
| u000044 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011111Z-b072](../xterm-420/pairs/2026-11-18T011111Z-b072.tar.zst) |
| u000043 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011046Z-e516](../xterm-420/pairs/2026-11-18T011046Z-e516.tar.zst) |
| u000042 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T011020Z-98d2](../xterm-420/pairs/2026-11-18T011020Z-98d2.tar.zst) |
| u000041 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010955Z-ebeb](../xterm-420/pairs/2026-11-18T010955Z-ebeb.tar.zst) |
| u000040 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010929Z-6f32](../xterm-420/pairs/2026-11-18T010929Z-6f32.tar.zst) |
| u00003f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010903Z-98c6](../xterm-420/pairs/2026-11-18T010903Z-98c6.tar.zst) |
| u00003e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010838Z-5954](../xterm-420/pairs/2026-11-18T010838Z-5954.tar.zst) |
| u00003d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010714Z-1c47](../xterm-420/pairs/2026-11-18T010714Z-1c47.tar.zst) |
| u00003c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010648Z-24e2](../xterm-420/pairs/2026-11-18T010648Z-24e2.tar.zst) |
| u00003b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010623Z-3022](../xterm-420/pairs/2026-11-18T010623Z-3022.tar.zst) |
| u00003a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010559Z-0b3a](../xterm-420/pairs/2026-11-18T010559Z-0b3a.tar.zst) |
| u000039 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010533Z-37ab](../xterm-420/pairs/2026-11-18T010533Z-37ab.tar.zst) |
| u000038 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010508Z-a643](../xterm-420/pairs/2026-11-18T010508Z-a643.tar.zst) |
| u000037 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010443Z-eb2b](../xterm-420/pairs/2026-11-18T010443Z-eb2b.tar.zst) |
| u000036 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010418Z-90f6](../xterm-420/pairs/2026-11-18T010418Z-90f6.tar.zst) |
| u000035 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010354Z-10e7](../xterm-420/pairs/2026-11-18T010354Z-10e7.tar.zst) |
| u000034 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010329Z-7c43](../xterm-420/pairs/2026-11-18T010329Z-7c43.tar.zst) |
| u000033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010303Z-1956](../xterm-420/pairs/2026-11-18T010303Z-1956.tar.zst) |
| u000032 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010236Z-75a1](../xterm-420/pairs/2026-11-18T010236Z-75a1.tar.zst) |
| u000031 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010210Z-b991](../xterm-420/pairs/2026-11-18T010210Z-b991.tar.zst) |
| u000030 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T010044Z-47bd](../xterm-420/pairs/2026-11-18T010044Z-47bd.tar.zst) |
| u00002f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005948Z-7db1](../xterm-420/pairs/2026-11-18T005948Z-7db1.tar.zst) |
| u00002e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005852Z-b9b1](../xterm-420/pairs/2026-11-18T005852Z-b9b1.tar.zst) |
| u00002d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005825Z-8f89](../xterm-420/pairs/2026-11-18T005825Z-8f89.tar.zst) |
| u00002c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005758Z-7d3e](../xterm-420/pairs/2026-11-18T005758Z-7d3e.tar.zst) |
| u00002b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005732Z-0a26](../xterm-420/pairs/2026-11-18T005732Z-0a26.tar.zst) |
| u00002a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005706Z-f034](../xterm-420/pairs/2026-11-18T005706Z-f034.tar.zst) |
| u000029 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005640Z-fed8](../xterm-420/pairs/2026-11-18T005640Z-fed8.tar.zst) |
| u000028 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005612Z-0107](../xterm-420/pairs/2026-11-18T005612Z-0107.tar.zst) |
| u000027 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005547Z-c3be](../xterm-420/pairs/2026-11-18T005547Z-c3be.tar.zst) |
| u000026 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005521Z-0a48](../xterm-420/pairs/2026-11-18T005521Z-0a48.tar.zst) |
| u000025 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005455Z-eebf](../xterm-420/pairs/2026-11-18T005455Z-eebf.tar.zst) |
| u000024 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005430Z-5e4d](../xterm-420/pairs/2026-11-18T005430Z-5e4d.tar.zst) |
| u000023 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005404Z-2fb3](../xterm-420/pairs/2026-11-18T005404Z-2fb3.tar.zst) |
| u000022 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005338Z-bdc2](../xterm-420/pairs/2026-11-18T005338Z-bdc2.tar.zst) |
| u000021 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005313Z-becc](../xterm-420/pairs/2026-11-18T005313Z-becc.tar.zst) |
| u000020 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T005247Z-6a2a](../xterm-420/pairs/2026-11-18T005247Z-6a2a.tar.zst) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/1e/1eabd71bd7e35009ea168bd91c3b1fa8137837db76a801f9840302b0aebe4be4.png" alt="Captured terminal output" width="240"> | [2026-11-18T021708Z-14ae](../xterm-420/pairs/2026-11-18T021708Z-14ae.tar.zst) |
| u01f1ff <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021611Z-90b8](../xterm-420/pairs/2026-11-18T021611Z-90b8.tar.zst) |
| u01f1e6-01f1e7-01f1e8-01f1e9 <sub>draft</sub> | pass ×2 | Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-18T021544Z-56ca](../xterm-420/pairs/2026-11-18T021544Z-56ca.tar.zst) |
| u01f1e6-01f1e7-01f1e8 <sub>draft</sub> | fail ×2 | expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-18T021520Z-f611](../xterm-420/pairs/2026-11-18T021520Z-f611.tar.zst) |
| u01f1e6-01f1e7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T021455Z-4ee1](../xterm-420/pairs/2026-11-18T021455Z-4ee1.tar.zst) |
| u01f1e6 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021431Z-dcbe](../xterm-420/pairs/2026-11-18T021431Z-dcbe.tar.zst) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 | <img src="../media/c5/c555bbef236958d936efaf7516d7874370e50d939e7e804a8ee074eb999581ba.png" alt="Captured terminal output" width="240"> | [2026-11-18T022940Z-184a](../xterm-420/pairs/2026-11-18T022940Z-184a.tar.zst) |
| u0119d1 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T022912Z-686e](../xterm-420/pairs/2026-11-18T022912Z-686e.tar.zst) |
| u0116b6 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T022815Z-8bca](../xterm-420/pairs/2026-11-18T022815Z-8bca.tar.zst) |
| u0110b7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T022648Z-3240](../xterm-420/pairs/2026-11-18T022648Z-3240.tar.zst) |
| u011082 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T022623Z-be2b](../xterm-420/pairs/2026-11-18T022623Z-be2b.tar.zst) |
| u011002 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T022527Z-1339](../xterm-420/pairs/2026-11-18T022527Z-1339.tar.zst) |
| u00abe9 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T022504Z-329f](../xterm-420/pairs/2026-11-18T022504Z-329f.tar.zst) |
| u00aaee <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T022407Z-f959](../xterm-420/pairs/2026-11-18T022407Z-f959.tar.zst) |
| u00a952 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T022042Z-d3d2](../xterm-420/pairs/2026-11-18T022042Z-d3d2.tar.zst) |
| u001ba7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T022016Z-b824](../xterm-420/pairs/2026-11-18T022016Z-b824.tar.zst) |
| u00102c <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021950Z-c37c](../xterm-420/pairs/2026-11-18T021950Z-c37c.tar.zst) |
| u000d02 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021924Z-f45a](../xterm-420/pairs/2026-11-18T021924Z-f45a.tar.zst) |
| u000c44 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021858Z-b216](../xterm-420/pairs/2026-11-18T021858Z-b216.tar.zst) |
| u00093b <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T021832Z-60ee](../xterm-420/pairs/2026-11-18T021832Z-60ee.tar.zst) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · u01f600-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T023221Z-b9b6](../xterm-420/pairs/2026-11-18T023221Z-b9b6.tar.zst) |
| u002764-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T023156Z-a7a2](../xterm-420/pairs/2026-11-18T023156Z-a7a2.tar.zst) |
| u00263a-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T023130Z-5bdf](../xterm-420/pairs/2026-11-18T023130Z-5bdf.tar.zst) |
| u00231a-00fe0e <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T023104Z-507a](../xterm-420/pairs/2026-11-18T023104Z-507a.tar.zst) |
| u000041-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T023038Z-148b](../xterm-420/pairs/2026-11-18T023038Z-148b.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 | <img src="../media/9b/9bac11ba6169ae69730ea9cdcc07bd5f42dc8442271366c0a5fce904a597debc.png" alt="Captured terminal output" width="240"> | [2026-11-16T201829Z-a17d](../xterm-420/pairs/2026-11-16T201829Z-a17d.tar.zst) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 | <img src="../media/04/043a25b3b0b3b483f502f84c8caa444459cbb094966f3ca06b649fe5c88e2cd8.png" alt="Captured terminal output" width="240"> | [2026-11-18T023557Z-0d9c](../xterm-420/pairs/2026-11-18T023557Z-0d9c.tar.zst) |
| u01f600-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T023530Z-85db](../xterm-420/pairs/2026-11-18T023530Z-85db.tar.zst) |
| u002764-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T023504Z-cbd8](../xterm-420/pairs/2026-11-18T023504Z-cbd8.tar.zst) |
| u00263a-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T023338Z-09c1](../xterm-420/pairs/2026-11-18T023338Z-09c1.tar.zst) |
| u00231a-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T023312Z-6856](../xterm-420/pairs/2026-11-18T023312Z-6856.tar.zst) |
| u000041-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T023246Z-58da](../xterm-420/pairs/2026-11-18T023246Z-58da.tar.zst) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/a7/a7d6bb830534396a182630bdbd13bc72ab0052eb5d658746eecbb6c516cb2fad.png" alt="Captured terminal output" width="240"> | [2026-11-18T030128Z-ef2b](../xterm-420/pairs/2026-11-18T030128Z-ef2b.tar.zst) |
| u01fafa <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T030102Z-355a](../xterm-420/pairs/2026-11-18T030102Z-355a.tar.zst) |
| u01faf9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T030037Z-f78d](../xterm-420/pairs/2026-11-18T030037Z-f78d.tar.zst) |
| u01faeb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T030011Z-2625](../xterm-420/pairs/2026-11-18T030011Z-2625.tar.zst) |
| u01fae8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T025946Z-d790](../xterm-420/pairs/2026-11-18T025946Z-d790.tar.zst) |
| u01fadd <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T025921Z-44d8](../xterm-420/pairs/2026-11-18T025921Z-44d8.tar.zst) |
| u01facc <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T025857Z-259f](../xterm-420/pairs/2026-11-18T025857Z-259f.tar.zst) |
| u01fa8d <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T025833Z-0473](../xterm-420/pairs/2026-11-18T025833Z-0473.tar.zst) |
| u01fa8c <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T025809Z-2cc1](../xterm-420/pairs/2026-11-18T025809Z-2cc1.tar.zst) |
| u01fa8b <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T025644Z-27b7](../xterm-420/pairs/2026-11-18T025644Z-27b7.tar.zst) |
| u01f9b9 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T025546Z-2d70](../xterm-420/pairs/2026-11-18T025546Z-2d70.tar.zst) |
| u01f945 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T025421Z-0bc3](../xterm-420/pairs/2026-11-18T025421Z-0bc3.tar.zst) |
| u01f939 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T025326Z-3798](../xterm-420/pairs/2026-11-18T025326Z-3798.tar.zst) |
| u01f919 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T025230Z-95ed](../xterm-420/pairs/2026-11-18T025230Z-95ed.tar.zst) |
| u01f6d9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T025204Z-8c87](../xterm-420/pairs/2026-11-18T025204Z-8c87.tar.zst) |
| u01f6d8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T025138Z-fc60](../xterm-420/pairs/2026-11-18T025138Z-fc60.tar.zst) |
| u01f6b4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T025113Z-6e01](../xterm-420/pairs/2026-11-18T025113Z-6e01.tar.zst) |
| u01f6a3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T025047Z-aa8c](../xterm-420/pairs/2026-11-18T025047Z-aa8c.tar.zst) |
| u01f645 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T025022Z-3515](../xterm-420/pairs/2026-11-18T025022Z-3515.tar.zst) |
| u01f595 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024958Z-484d](../xterm-420/pairs/2026-11-18T024958Z-484d.tar.zst) |
| u01f54b <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024933Z-2941](../xterm-420/pairs/2026-11-18T024933Z-2941.tar.zst) |
| u01f48f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024909Z-c7c6](../xterm-420/pairs/2026-11-18T024909Z-c7c6.tar.zst) |
| u01f3c7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024844Z-3133](../xterm-420/pairs/2026-11-18T024844Z-3133.tar.zst) |
| u01f3c4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024820Z-b493](../xterm-420/pairs/2026-11-18T024820Z-b493.tar.zst) |
| u01f248 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024755Z-d5a0](../xterm-420/pairs/2026-11-18T024755Z-d5a0.tar.zst) |
| u01d300 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024731Z-3ed5](../xterm-420/pairs/2026-11-18T024731Z-3ed5.tar.zst) |
| u01aff5 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024706Z-6b86](../xterm-420/pairs/2026-11-18T024706Z-6b86.tar.zst) |
| u01aff0 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024641Z-28df](../xterm-420/pairs/2026-11-18T024641Z-28df.tar.zst) |
| u018d80 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024617Z-0955](../xterm-420/pairs/2026-11-18T024617Z-0955.tar.zst) |
| u00ffe6 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024552Z-1578](../xterm-420/pairs/2026-11-18T024552Z-1578.tar.zst) |
| u00ffe3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024429Z-f7be](../xterm-420/pairs/2026-11-18T024429Z-f7be.tar.zst) |
| u00ffe2 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024402Z-644b](../xterm-420/pairs/2026-11-18T024402Z-644b.tar.zst) |
| u00ff5d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024336Z-d57d](../xterm-420/pairs/2026-11-18T024336Z-d57d.tar.zst) |
| u00ff5c <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024311Z-8d99](../xterm-420/pairs/2026-11-18T024311Z-8d99.tar.zst) |
| u00ff5a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024245Z-af93](../xterm-420/pairs/2026-11-18T024245Z-af93.tar.zst) |
| u00ff41 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024220Z-dfde](../xterm-420/pairs/2026-11-18T024220Z-dfde.tar.zst) |
| u00ff3d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024155Z-79b8](../xterm-420/pairs/2026-11-18T024155Z-79b8.tar.zst) |
| u00ff21 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024131Z-6451](../xterm-420/pairs/2026-11-18T024131Z-6451.tar.zst) |
| u00ff1f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024034Z-18cd](../xterm-420/pairs/2026-11-18T024034Z-18cd.tar.zst) |
| u00ff0d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T024008Z-63cc](../xterm-420/pairs/2026-11-18T024008Z-63cc.tar.zst) |
| u00ff05 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T023942Z-5f7b](../xterm-420/pairs/2026-11-18T023942Z-5f7b.tar.zst) |
| u00a016 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T023816Z-3e14](../xterm-420/pairs/2026-11-18T023816Z-3e14.tar.zst) |
| u0031ef <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T023718Z-442f](../xterm-420/pairs/2026-11-18T023718Z-442f.tar.zst) |
| u003015 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T023651Z-cc42](../xterm-420/pairs/2026-11-18T023651Z-cc42.tar.zst) |
| u00274e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T023624Z-8f42](../xterm-420/pairs/2026-11-18T023624Z-8f42.tar.zst) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <img src="../media/d5/d51dac6931a676864bc76f2f594adbec49fd193b1541d7b624e439a4def66951.png" alt="Captured terminal output" width="240"> | [2026-11-18T030320Z-401a](../xterm-420/pairs/2026-11-18T030320Z-401a.tar.zst) |
| u01f469-00200d-01f4bb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-18T030255Z-cdc2](../xterm-420/pairs/2026-11-18T030255Z-cdc2.tar.zst) |
