# xterm-525--wcwidth-spec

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
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · u0000ad <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T054449Z-9c32](../xterm-525/pairs/2026-11-18T054449Z-9c32/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-525/pairs/2026-11-18T054615Z-da8f/run.lisp.evidence/2026-11-18T054615Z-da8f/1/1/captures/wcwidth-spec-width-exceptions--demo.png"><img src="../xterm-525/pairs/2026-11-18T054615Z-da8f/run.lisp.evidence/2026-11-18T054615Z-da8f/1/1/captures/wcwidth-spec-width-exceptions--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T054615Z-da8f](../xterm-525/pairs/2026-11-18T054615Z-da8f/run.lisp) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · u001100-001161-0011a8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T054644Z-7f76](../xterm-525/pairs/2026-11-18T054644Z-7f76/run.lisp) |
| u00115f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T054712Z-d5c0](../xterm-525/pairs/2026-11-18T054712Z-d5c0/run.lisp) |
| u001160 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T054739Z-d379](../xterm-525/pairs/2026-11-18T054739Z-d379/run.lisp) |
| u0011ff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T054806Z-5727](../xterm-525/pairs/2026-11-18T054806Z-5727/run.lisp) |
| u00d7b0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T054931Z-4fc6](../xterm-525/pairs/2026-11-18T054931Z-4fc6/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-525/pairs/2026-11-18T054957Z-ac19/run.lisp.evidence/2026-11-18T054957Z-ac19/1/1/captures/wcwidth-spec-width-hangul--demo.png"><img src="../xterm-525/pairs/2026-11-18T054957Z-ac19/run.lisp.evidence/2026-11-18T054957Z-ac19/1/1/captures/wcwidth-spec-width-hangul--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T054957Z-ac19](../xterm-525/pairs/2026-11-18T054957Z-ac19/run.lisp) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · u000915-00093c-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T055023Z-fa70](../xterm-525/pairs/2026-11-18T055023Z-fa70/run.lisp) |
| u000915-00093c-00094d-00200d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T055049Z-f130](../xterm-525/pairs/2026-11-18T055049Z-f130/run.lisp) |
| u000915-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T055114Z-1f9d](../xterm-525/pairs/2026-11-18T055114Z-1f9d/run.lisp) |
| u000915-00094d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T055140Z-c7c1](../xterm-525/pairs/2026-11-18T055140Z-c7c1/run.lisp) |
| u000915-00094d-00200c-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T055206Z-53ad](../xterm-525/pairs/2026-11-18T055206Z-53ad/run.lisp) |
| u000b95-000bcd-000b95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T055231Z-0d39](../xterm-525/pairs/2026-11-18T055231Z-0d39/run.lisp) |
| u000c95-000ccd-000c95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T055256Z-1aae](../xterm-525/pairs/2026-11-18T055256Z-1aae/run.lisp) |
| u000d9a-000dca-000d9a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T055322Z-c463](../xterm-525/pairs/2026-11-18T055322Z-c463/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-525/pairs/2026-11-18T055348Z-0c65/run.lisp.evidence/2026-11-18T055348Z-0c65/1/1/captures/wcwidth-spec-width-indic--demo.png"><img src="../xterm-525/pairs/2026-11-18T055348Z-0c65/run.lisp.evidence/2026-11-18T055348Z-0c65/1/1/captures/wcwidth-spec-width-indic--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T055348Z-0c65](../xterm-525/pairs/2026-11-18T055348Z-0c65/run.lisp) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · latin-combining-acute <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T055415Z-2f92](../xterm-525/pairs/2026-11-18T055415Z-2f92/run.lisp) |
| u000061-000301-000308 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T055442Z-578d](../xterm-525/pairs/2026-11-18T055442Z-578d/run.lisp) |
| u000301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055507Z-43d3](../xterm-525/pairs/2026-11-18T055507Z-43d3/run.lisp) |
| u000488 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055532Z-9487](../xterm-525/pairs/2026-11-18T055532Z-9487/run.lisp) |
| u000489 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055558Z-5178](../xterm-525/pairs/2026-11-18T055558Z-5178/run.lisp) |
| u000670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055623Z-a232](../xterm-525/pairs/2026-11-18T055623Z-a232/run.lisp) |
| u0009cd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055648Z-f18f](../xterm-525/pairs/2026-11-18T055648Z-f18f/run.lisp) |
| u000acd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055714Z-2e24](../xterm-525/pairs/2026-11-18T055714Z-2e24/run.lisp) |
| u000b63 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055739Z-fc43](../xterm-525/pairs/2026-11-18T055739Z-fc43/run.lisp) |
| u000bcd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055804Z-0d96](../xterm-525/pairs/2026-11-18T055804Z-0d96/run.lisp) |
| u000c4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055830Z-c71e](../xterm-525/pairs/2026-11-18T055830Z-c71e/run.lisp) |
| u000d41 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055855Z-9314](../xterm-525/pairs/2026-11-18T055855Z-9314/run.lisp) |
| u000d4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055921Z-2a38](../xterm-525/pairs/2026-11-18T055921Z-2a38/run.lisp) |
| u001074 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055946Z-73ce](../xterm-525/pairs/2026-11-18T055946Z-73ce/run.lisp) |
| u001086 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060012Z-a0b2](../xterm-525/pairs/2026-11-18T060012Z-a0b2/run.lisp) |
| u001752 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060038Z-1684](../xterm-525/pairs/2026-11-18T060038Z-1684/run.lisp) |
| u001abe <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060104Z-1439](../xterm-525/pairs/2026-11-18T060104Z-1439/run.lisp) |
| u001ade <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T060130Z-6948](../xterm-525/pairs/2026-11-18T060130Z-6948/run.lisp) |
| u001aec <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T060156Z-632a](../xterm-525/pairs/2026-11-18T060156Z-632a/run.lisp) |
| u001b73 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060223Z-e3c5](../xterm-525/pairs/2026-11-18T060223Z-e3c5/run.lisp) |
| u001dff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060250Z-8b31](../xterm-525/pairs/2026-11-18T060250Z-8b31/run.lisp) |
| u0020dd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060416Z-b3ba](../xterm-525/pairs/2026-11-18T060416Z-b3ba/run.lisp) |
| u0020e0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060442Z-7c19](../xterm-525/pairs/2026-11-18T060442Z-7c19/run.lisp) |
| u0020e2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060507Z-6993](../xterm-525/pairs/2026-11-18T060507Z-6993/run.lisp) |
| u0020e4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060534Z-5618](../xterm-525/pairs/2026-11-18T060534Z-5618/run.lisp) |
| u00a670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060559Z-f567](../xterm-525/pairs/2026-11-18T060559Z-f567/run.lisp) |
| u00a672 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060627Z-f7ef](../xterm-525/pairs/2026-11-18T060627Z-f7ef/run.lisp) |
| u00a8c4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060653Z-9b5b](../xterm-525/pairs/2026-11-18T060653Z-9b5b/run.lisp) |
| u010a06 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060749Z-6917](../xterm-525/pairs/2026-11-18T060749Z-6917/run.lisp) |
| u011046 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060815Z-6fc5](../xterm-525/pairs/2026-11-18T060815Z-6fc5/run.lisp) |
| u0110b9 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060840Z-c157](../xterm-525/pairs/2026-11-18T060840Z-c157/run.lisp) |
| u011301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060907Z-520d](../xterm-525/pairs/2026-11-18T060907Z-520d/run.lisp) |
| u011442 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060934Z-ab60](../xterm-525/pairs/2026-11-18T060934Z-ab60/run.lisp) |
| u0114c2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T061000Z-72d9](../xterm-525/pairs/2026-11-18T061000Z-72d9/run.lisp) |
| u011839 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T061125Z-988f](../xterm-525/pairs/2026-11-18T061125Z-988f/run.lisp) |
| u011cb2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T061150Z-e956](../xterm-525/pairs/2026-11-18T061150Z-e956/run.lisp) |
| u011df0 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T061217Z-885e](../xterm-525/pairs/2026-11-18T061217Z-885e/run.lisp) |
| u01da3b <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T061243Z-f24a](../xterm-525/pairs/2026-11-18T061243Z-f24a/run.lisp) |
| u01e08f <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T061309Z-aa48](../xterm-525/pairs/2026-11-18T061309Z-aa48/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-525/pairs/2026-11-18T061335Z-56ad/run.lisp.evidence/2026-11-18T061335Z-56ad/1/1/captures/wcwidth-spec-width-marks--demo.png"><img src="../xterm-525/pairs/2026-11-18T061335Z-56ad/run.lisp.evidence/2026-11-18T061335Z-56ad/1/1/captures/wcwidth-spec-width-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T061335Z-56ad](../xterm-525/pairs/2026-11-18T061335Z-56ad/run.lisp) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · u000041-01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-18T061402Z-8b55](../xterm-525/pairs/2026-11-18T061402Z-8b55/run.lisp) |
| u01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T061428Z-c023](../xterm-525/pairs/2026-11-18T061428Z-c023/run.lisp) |
| u01f3ff <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T061454Z-bc48](../xterm-525/pairs/2026-11-18T061454Z-bc48/run.lisp) |
| u01f44d-01f3fb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-18T061519Z-0fbf](../xterm-525/pairs/2026-11-18T061519Z-0fbf/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../xterm-525/pairs/2026-11-18T061546Z-dc6d/run.lisp.evidence/2026-11-18T061546Z-dc6d/1/1/captures/wcwidth-spec-width-modifiers--demo.png"><img src="../xterm-525/pairs/2026-11-18T061546Z-dc6d/run.lisp.evidence/2026-11-18T061546Z-dc6d/1/1/captures/wcwidth-spec-width-modifiers--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T061546Z-dc6d](../xterm-525/pairs/2026-11-18T061546Z-dc6d/run.lisp) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · u000020 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T061613Z-3331](../xterm-525/pairs/2026-11-18T061613Z-3331/run.lisp) |
| u000021 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T061640Z-a5a2](../xterm-525/pairs/2026-11-18T061640Z-a5a2/run.lisp) |
| u000022 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T061706Z-888a](../xterm-525/pairs/2026-11-18T061706Z-888a/run.lisp) |
| u000023 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T061734Z-0b73](../xterm-525/pairs/2026-11-18T061734Z-0b73/run.lisp) |
| u000024 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T061803Z-632f](../xterm-525/pairs/2026-11-18T061803Z-632f/run.lisp) |
| u000025 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T061858Z-df1e](../xterm-525/pairs/2026-11-18T061858Z-df1e/run.lisp) |
| u000026 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T061927Z-5d57](../xterm-525/pairs/2026-11-18T061927Z-5d57/run.lisp) |
| u000027 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062054Z-4c75](../xterm-525/pairs/2026-11-18T062054Z-4c75/run.lisp) |
| u000028 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062121Z-5148](../xterm-525/pairs/2026-11-18T062121Z-5148/run.lisp) |
| u000029 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062148Z-3af9](../xterm-525/pairs/2026-11-18T062148Z-3af9/run.lisp) |
| u00002a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062244Z-8c5e](../xterm-525/pairs/2026-11-18T062244Z-8c5e/run.lisp) |
| u00002b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062310Z-4a0c](../xterm-525/pairs/2026-11-18T062310Z-4a0c/run.lisp) |
| u00002c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062337Z-b86a](../xterm-525/pairs/2026-11-18T062337Z-b86a/run.lisp) |
| u00002d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062405Z-7d83](../xterm-525/pairs/2026-11-18T062405Z-7d83/run.lisp) |
| u00002e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062434Z-2b21](../xterm-525/pairs/2026-11-18T062434Z-2b21/run.lisp) |
| u00002f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062502Z-1734](../xterm-525/pairs/2026-11-18T062502Z-1734/run.lisp) |
| u000030 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062559Z-28a3](../xterm-525/pairs/2026-11-18T062559Z-28a3/run.lisp) |
| u000031 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062626Z-8ca6](../xterm-525/pairs/2026-11-18T062626Z-8ca6/run.lisp) |
| u000032 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062654Z-747b](../xterm-525/pairs/2026-11-18T062654Z-747b/run.lisp) |
| u000033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062722Z-7898](../xterm-525/pairs/2026-11-18T062722Z-7898/run.lisp) |
| u000034 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062849Z-ba62](../xterm-525/pairs/2026-11-18T062849Z-ba62/run.lisp) |
| u000035 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062917Z-4646](../xterm-525/pairs/2026-11-18T062917Z-4646/run.lisp) |
| u000036 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063015Z-7d98](../xterm-525/pairs/2026-11-18T063015Z-7d98/run.lisp) |
| u000037 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063045Z-f566](../xterm-525/pairs/2026-11-18T063045Z-f566/run.lisp) |
| u000038 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063114Z-2cc6](../xterm-525/pairs/2026-11-18T063114Z-2cc6/run.lisp) |
| u000039 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063143Z-481d](../xterm-525/pairs/2026-11-18T063143Z-481d/run.lisp) |
| u00003a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063240Z-ef89](../xterm-525/pairs/2026-11-18T063240Z-ef89/run.lisp) |
| u00003b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063305Z-960d](../xterm-525/pairs/2026-11-18T063305Z-960d/run.lisp) |
| u00003c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063331Z-32fc](../xterm-525/pairs/2026-11-18T063331Z-32fc/run.lisp) |
| u00003d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063357Z-284f](../xterm-525/pairs/2026-11-18T063357Z-284f/run.lisp) |
| u00003e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063422Z-f3ce](../xterm-525/pairs/2026-11-18T063422Z-f3ce/run.lisp) |
| u00003f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063448Z-9585](../xterm-525/pairs/2026-11-18T063448Z-9585/run.lisp) |
| u000040 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063514Z-dfa6](../xterm-525/pairs/2026-11-18T063514Z-dfa6/run.lisp) |
| u000041 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063541Z-e7c7](../xterm-525/pairs/2026-11-18T063541Z-e7c7/run.lisp) |
| u000042 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063608Z-7938](../xterm-525/pairs/2026-11-18T063608Z-7938/run.lisp) |
| u000043 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063635Z-032e](../xterm-525/pairs/2026-11-18T063635Z-032e/run.lisp) |
| u000044 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063702Z-4798](../xterm-525/pairs/2026-11-18T063702Z-4798/run.lisp) |
| u000045 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063729Z-8874](../xterm-525/pairs/2026-11-18T063729Z-8874/run.lisp) |
| u000046 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063755Z-bb0b](../xterm-525/pairs/2026-11-18T063755Z-bb0b/run.lisp) |
| u000047 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063822Z-321b](../xterm-525/pairs/2026-11-18T063822Z-321b/run.lisp) |
| u000048 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063850Z-41f4](../xterm-525/pairs/2026-11-18T063850Z-41f4/run.lisp) |
| u000049 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063918Z-4ddd](../xterm-525/pairs/2026-11-18T063918Z-4ddd/run.lisp) |
| u00004a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063947Z-395e](../xterm-525/pairs/2026-11-18T063947Z-395e/run.lisp) |
| u00004b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064115Z-1c28](../xterm-525/pairs/2026-11-18T064115Z-1c28/run.lisp) |
| u00004c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064140Z-10e5](../xterm-525/pairs/2026-11-18T064140Z-10e5/run.lisp) |
| u00004d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064206Z-753d](../xterm-525/pairs/2026-11-18T064206Z-753d/run.lisp) |
| u00004e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064231Z-9091](../xterm-525/pairs/2026-11-18T064231Z-9091/run.lisp) |
| u00004f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064256Z-a68e](../xterm-525/pairs/2026-11-18T064256Z-a68e/run.lisp) |
| u000050 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064322Z-f89d](../xterm-525/pairs/2026-11-18T064322Z-f89d/run.lisp) |
| u000051 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064347Z-41b9](../xterm-525/pairs/2026-11-18T064347Z-41b9/run.lisp) |
| u000052 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064413Z-b29f](../xterm-525/pairs/2026-11-18T064413Z-b29f/run.lisp) |
| u000053 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064438Z-906c](../xterm-525/pairs/2026-11-18T064438Z-906c/run.lisp) |
| u000054 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064503Z-64fe](../xterm-525/pairs/2026-11-18T064503Z-64fe/run.lisp) |
| u000055 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064528Z-47cf](../xterm-525/pairs/2026-11-18T064528Z-47cf/run.lisp) |
| u000056 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064555Z-eb5a](../xterm-525/pairs/2026-11-18T064555Z-eb5a/run.lisp) |
| u000057 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064622Z-3d6b](../xterm-525/pairs/2026-11-18T064622Z-3d6b/run.lisp) |
| u000058 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064648Z-3606](../xterm-525/pairs/2026-11-18T064648Z-3606/run.lisp) |
| u000059 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064715Z-a4d0](../xterm-525/pairs/2026-11-18T064715Z-a4d0/run.lisp) |
| u00005a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064742Z-2097](../xterm-525/pairs/2026-11-18T064742Z-2097/run.lisp) |
| u00005b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064810Z-a00c](../xterm-525/pairs/2026-11-18T064810Z-a00c/run.lisp) |
| u00005c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064906Z-5685](../xterm-525/pairs/2026-11-18T064906Z-5685/run.lisp) |
| u00005d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064932Z-53cd](../xterm-525/pairs/2026-11-18T064932Z-53cd/run.lisp) |
| u00005e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064958Z-a1af](../xterm-525/pairs/2026-11-18T064958Z-a1af/run.lisp) |
| u00005f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065023Z-410c](../xterm-525/pairs/2026-11-18T065023Z-410c/run.lisp) |
| u000060 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065049Z-7dea](../xterm-525/pairs/2026-11-18T065049Z-7dea/run.lisp) |
| u000061 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065114Z-55d6](../xterm-525/pairs/2026-11-18T065114Z-55d6/run.lisp) |
| u000062 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065139Z-0b6f](../xterm-525/pairs/2026-11-18T065139Z-0b6f/run.lisp) |
| u000063 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065204Z-32ff](../xterm-525/pairs/2026-11-18T065204Z-32ff/run.lisp) |
| u000064 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065230Z-acdb](../xterm-525/pairs/2026-11-18T065230Z-acdb/run.lisp) |
| u000065 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065257Z-c8be](../xterm-525/pairs/2026-11-18T065257Z-c8be/run.lisp) |
| u000066 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065323Z-6ff2](../xterm-525/pairs/2026-11-18T065323Z-6ff2/run.lisp) |
| u000067 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065348Z-b065](../xterm-525/pairs/2026-11-18T065348Z-b065/run.lisp) |
| u000068 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065414Z-0658](../xterm-525/pairs/2026-11-18T065414Z-0658/run.lisp) |
| u000069 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065439Z-850d](../xterm-525/pairs/2026-11-18T065439Z-850d/run.lisp) |
| u00006a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065505Z-dbd9](../xterm-525/pairs/2026-11-18T065505Z-dbd9/run.lisp) |
| u00006b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065531Z-57a1](../xterm-525/pairs/2026-11-18T065531Z-57a1/run.lisp) |
| u00006c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065557Z-27ec](../xterm-525/pairs/2026-11-18T065557Z-27ec/run.lisp) |
| u00006d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065623Z-d552](../xterm-525/pairs/2026-11-18T065623Z-d552/run.lisp) |
| u00006e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065649Z-c9e5](../xterm-525/pairs/2026-11-18T065649Z-c9e5/run.lisp) |
| u00006f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065714Z-d57a](../xterm-525/pairs/2026-11-18T065714Z-d57a/run.lisp) |
| u000070 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065740Z-ca75](../xterm-525/pairs/2026-11-18T065740Z-ca75/run.lisp) |
| u000071 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065805Z-239a](../xterm-525/pairs/2026-11-18T065805Z-239a/run.lisp) |
| u000072 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071020Z-7346](../xterm-525/pairs/2026-11-18T071020Z-7346/run.lisp) |
| u000073 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071043Z-ebf2](../xterm-525/pairs/2026-11-18T071043Z-ebf2/run.lisp) |
| u000074 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071108Z-b1ca](../xterm-525/pairs/2026-11-18T071108Z-b1ca/run.lisp) |
| u000075 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071133Z-a9ae](../xterm-525/pairs/2026-11-18T071133Z-a9ae/run.lisp) |
| u000076 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071157Z-5c42](../xterm-525/pairs/2026-11-18T071157Z-5c42/run.lisp) |
| u000077 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071222Z-67a9](../xterm-525/pairs/2026-11-18T071222Z-67a9/run.lisp) |
| u000078 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071246Z-5c65](../xterm-525/pairs/2026-11-18T071246Z-5c65/run.lisp) |
| u000079 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071310Z-4dd6](../xterm-525/pairs/2026-11-18T071310Z-4dd6/run.lisp) |
| u00007a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071334Z-e1ec](../xterm-525/pairs/2026-11-18T071334Z-e1ec/run.lisp) |
| u00007b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071400Z-6cd8](../xterm-525/pairs/2026-11-18T071400Z-6cd8/run.lisp) |
| u00007c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071428Z-5249](../xterm-525/pairs/2026-11-18T071428Z-5249/run.lisp) |
| u00007d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071453Z-93f4](../xterm-525/pairs/2026-11-18T071453Z-93f4/run.lisp) |
| u00007e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071519Z-1d21](../xterm-525/pairs/2026-11-18T071519Z-1d21/run.lisp) |
| u0000a0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071545Z-6d0e](../xterm-525/pairs/2026-11-18T071545Z-6d0e/run.lisp) |
| u0000aa <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071611Z-ffe6](../xterm-525/pairs/2026-11-18T071611Z-ffe6/run.lisp) |
| u0000b0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071636Z-6eac](../xterm-525/pairs/2026-11-18T071636Z-6eac/run.lisp) |
| u0000b8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071702Z-250e](../xterm-525/pairs/2026-11-18T071702Z-250e/run.lisp) |
| u000142 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071729Z-9438](../xterm-525/pairs/2026-11-18T071729Z-9438/run.lisp) |
| u0001cd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071755Z-18a9](../xterm-525/pairs/2026-11-18T071755Z-18a9/run.lisp) |
| u0003b1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071820Z-0130](../xterm-525/pairs/2026-11-18T071820Z-0130/run.lisp) |
| u00058c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071848Z-7d28](../xterm-525/pairs/2026-11-18T071848Z-7d28/run.lisp) |
| u0009dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071915Z-a2da](../xterm-525/pairs/2026-11-18T071915Z-a2da/run.lisp) |
| u000a2a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071942Z-55da](../xterm-525/pairs/2026-11-18T071942Z-55da/run.lisp) |
| u000a33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072109Z-6602](../xterm-525/pairs/2026-11-18T072109Z-6602/run.lisp) |
| u000a36 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072135Z-0bd0](../xterm-525/pairs/2026-11-18T072135Z-0bd0/run.lisp) |
| u000db3 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072201Z-14b1](../xterm-525/pairs/2026-11-18T072201Z-14b1/run.lisp) |
| u000e45 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072227Z-c65d](../xterm-525/pairs/2026-11-18T072227Z-c65d/run.lisp) |
| u00108e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072253Z-9c4e](../xterm-525/pairs/2026-11-18T072253Z-9c4e/run.lisp) |
| u001a4c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072321Z-0c18](../xterm-525/pairs/2026-11-18T072321Z-0c18/run.lisp) |
| u001b33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072348Z-a2a8](../xterm-525/pairs/2026-11-18T072348Z-a2a8/run.lisp) |
| u00201d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072516Z-5f09](../xterm-525/pairs/2026-11-18T072516Z-5f09/run.lisp) |
| u002033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072542Z-fa56](../xterm-525/pairs/2026-11-18T072542Z-fa56/run.lisp) |
| u0020c4 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072608Z-f919](../xterm-525/pairs/2026-11-18T072608Z-f919/run.lisp) |
| u002135 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072633Z-e9bb](../xterm-525/pairs/2026-11-18T072633Z-e9bb/run.lisp) |
| u002206 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072659Z-9a0e](../xterm-525/pairs/2026-11-18T072659Z-9a0e/run.lisp) |
| u00249c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072724Z-5750](../xterm-525/pairs/2026-11-18T072724Z-5750/run.lisp) |
| u002596 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072751Z-d223](../xterm-525/pairs/2026-11-18T072751Z-d223/run.lisp) |
| u0025c1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072819Z-1420](../xterm-525/pairs/2026-11-18T072819Z-1420/run.lisp) |
| u0025cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072847Z-d639](../xterm-525/pairs/2026-11-18T072847Z-d639/run.lisp) |
| u002642 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072914Z-f01a](../xterm-525/pairs/2026-11-18T072914Z-f01a/run.lisp) |
| u00270d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072942Z-1223](../xterm-525/pairs/2026-11-18T072942Z-1223/run.lisp) |
| u0027e8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073039Z-ff55](../xterm-525/pairs/2026-11-18T073039Z-ff55/run.lisp) |
| u0027ed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073106Z-3ee6](../xterm-525/pairs/2026-11-18T073106Z-3ee6/run.lisp) |
| u002986 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073133Z-d2ed](../xterm-525/pairs/2026-11-18T073133Z-d2ed/run.lisp) |
| u00a7dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073200Z-a23e](../xterm-525/pairs/2026-11-18T073200Z-a23e/run.lisp) |
| u00ab6c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073225Z-5bd8](../xterm-525/pairs/2026-11-18T073225Z-5bd8/run.lisp) |
| u00abd0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073251Z-fa02](../xterm-525/pairs/2026-11-18T073251Z-fa02/run.lisp) |
| u00ff64 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073316Z-e685](../xterm-525/pairs/2026-11-18T073316Z-e685/run.lisp) |
| u00ff66 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073342Z-29c3](../xterm-525/pairs/2026-11-18T073342Z-29c3/run.lisp) |
| u00ff6f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073408Z-0d7e](../xterm-525/pairs/2026-11-18T073408Z-0d7e/run.lisp) |
| u00ff71 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073433Z-43ec](../xterm-525/pairs/2026-11-18T073433Z-43ec/run.lisp) |
| u00ff9f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073459Z-166d](../xterm-525/pairs/2026-11-18T073459Z-166d/run.lisp) |
| u00ffd2 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073526Z-c471](../xterm-525/pairs/2026-11-18T073526Z-c471/run.lisp) |
| u00ffd7 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073552Z-6b07](../xterm-525/pairs/2026-11-18T073552Z-6b07/run.lisp) |
| u00ffda <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073620Z-503f](../xterm-525/pairs/2026-11-18T073620Z-503f/run.lisp) |
| u00ffe8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073647Z-d04b](../xterm-525/pairs/2026-11-18T073647Z-d04b/run.lisp) |
| u00ffed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073714Z-7237](../xterm-525/pairs/2026-11-18T073714Z-7237/run.lisp) |
| u00ffee <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073742Z-5649](../xterm-525/pairs/2026-11-18T073742Z-5649/run.lisp) |
| u010ec9 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073810Z-eb9d](../xterm-525/pairs/2026-11-18T073810Z-eb9d/run.lisp) |
| u011172 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073837Z-34a2](../xterm-525/pairs/2026-11-18T073837Z-34a2/run.lisp) |
| u011a83 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073904Z-6dae](../xterm-525/pairs/2026-11-18T073904Z-6dae/run.lisp) |
| u01247f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073931Z-9516](../xterm-525/pairs/2026-11-18T073931Z-9516/run.lisp) |
| u012550 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073957Z-d69c](../xterm-525/pairs/2026-11-18T073957Z-d69c/run.lisp) |
| u016100 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074023Z-8edc](../xterm-525/pairs/2026-11-18T074023Z-8edc/run.lisp) |
| u016800 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074049Z-e239](../xterm-525/pairs/2026-11-18T074049Z-e239/run.lisp) |
| u01cec0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074115Z-fec0](../xterm-525/pairs/2026-11-18T074115Z-fec0/run.lisp) |
| u01d74e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074140Z-cdfc](../xterm-525/pairs/2026-11-18T074140Z-cdfc/run.lisp) |
| u01e12c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074206Z-0131](../xterm-525/pairs/2026-11-18T074206Z-0131/run.lisp) |
| u01f093 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074233Z-56b1](../xterm-525/pairs/2026-11-18T074233Z-56b1/run.lisp) |
| u01f18d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074330Z-7830](../xterm-525/pairs/2026-11-18T074330Z-7830/run.lisp) |
| u01f3cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074526Z-e937](../xterm-525/pairs/2026-11-18T074526Z-e937/run.lisp) |
| u01f67f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074552Z-7daf](../xterm-525/pairs/2026-11-18T074552Z-7daf/run.lisp) |
| u01f7f1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074618Z-7673](../xterm-525/pairs/2026-11-18T074618Z-7673/run.lisp) |
| u01f7ff <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074644Z-c924](../xterm-525/pairs/2026-11-18T074644Z-c924/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-525/pairs/2026-11-18T074709Z-f240/run.lisp.evidence/2026-11-18T074709Z-f240/1/1/captures/wcwidth-spec-width-narrow--demo.png"><img src="../xterm-525/pairs/2026-11-18T074709Z-f240/run.lisp.evidence/2026-11-18T074709Z-f240/1/1/captures/wcwidth-spec-width-narrow--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T074709Z-f240](../xterm-525/pairs/2026-11-18T074709Z-f240/run.lisp) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · u01f1e6 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074738Z-1103](../xterm-525/pairs/2026-11-18T074738Z-1103/run.lisp) |
| u01f1e6-01f1e7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T074803Z-eb64](../xterm-525/pairs/2026-11-18T074803Z-eb64/run.lisp) |
| u01f1e6-01f1e7-01f1e8 <sub>draft</sub> | fail ×2 | expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-18T074829Z-c334](../xterm-525/pairs/2026-11-18T074829Z-c334/run.lisp) |
| u01f1e6-01f1e7-01f1e8-01f1e9 <sub>draft</sub> | pass ×2 | Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-18T074855Z-c757](../xterm-525/pairs/2026-11-18T074855Z-c757/run.lisp) |
| u01f1ff <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074921Z-8b85](../xterm-525/pairs/2026-11-18T074921Z-8b85/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-525/pairs/2026-11-18T074948Z-4d46/run.lisp.evidence/2026-11-18T074948Z-4d46/1/1/captures/wcwidth-spec-width-regional--demo.png"><img src="../xterm-525/pairs/2026-11-18T074948Z-4d46/run.lisp.evidence/2026-11-18T074948Z-4d46/1/1/captures/wcwidth-spec-width-regional--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T074948Z-4d46](../xterm-525/pairs/2026-11-18T074948Z-4d46/run.lisp) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · u00093b <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075015Z-2c95](../xterm-525/pairs/2026-11-18T075015Z-2c95/run.lisp) |
| u000c44 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075041Z-8dc3](../xterm-525/pairs/2026-11-18T075041Z-8dc3/run.lisp) |
| u000d02 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075138Z-3b10](../xterm-525/pairs/2026-11-18T075138Z-3b10/run.lisp) |
| u00102c <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075304Z-cce4](../xterm-525/pairs/2026-11-18T075304Z-cce4/run.lisp) |
| u001ba7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075329Z-04b3](../xterm-525/pairs/2026-11-18T075329Z-04b3/run.lisp) |
| u00a952 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075354Z-203e](../xterm-525/pairs/2026-11-18T075354Z-203e/run.lisp) |
| u00aaee <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075419Z-3c16](../xterm-525/pairs/2026-11-18T075419Z-3c16/run.lisp) |
| u00abe9 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075444Z-a527](../xterm-525/pairs/2026-11-18T075444Z-a527/run.lisp) |
| u011002 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075509Z-afa3](../xterm-525/pairs/2026-11-18T075509Z-afa3/run.lisp) |
| u011082 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075535Z-4b10](../xterm-525/pairs/2026-11-18T075535Z-4b10/run.lisp) |
| u0110b7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075600Z-4f19](../xterm-525/pairs/2026-11-18T075600Z-4f19/run.lisp) |
| u0116b6 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075625Z-e1f0](../xterm-525/pairs/2026-11-18T075625Z-e1f0/run.lisp) |
| u0119d1 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075651Z-dfd7](../xterm-525/pairs/2026-11-18T075651Z-dfd7/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-525/pairs/2026-11-18T075716Z-5c6b/run.lisp.evidence/2026-11-18T075716Z-5c6b/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png"><img src="../xterm-525/pairs/2026-11-18T075716Z-5c6b/run.lisp.evidence/2026-11-18T075716Z-5c6b/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T075716Z-5c6b](../xterm-525/pairs/2026-11-18T075716Z-5c6b/run.lisp) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-525/pairs/2026-11-16T202135Z-1a05/run.lisp.evidence/2026-11-16T202135Z-1a05/1/1/captures/wcwidth-spec-width-vs15--demo.png"><img src="../xterm-525/pairs/2026-11-16T202135Z-1a05/run.lisp.evidence/2026-11-16T202135Z-1a05/1/1/captures/wcwidth-spec-width-vs15--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T202135Z-1a05](../xterm-525/pairs/2026-11-16T202135Z-1a05/run.lisp) |
| u000041-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075743Z-d0e4](../xterm-525/pairs/2026-11-18T075743Z-d0e4/run.lisp) |
| u00231a-00fe0e <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T075809Z-8d39](../xterm-525/pairs/2026-11-18T075809Z-8d39/run.lisp) |
| u00263a-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075835Z-609e](../xterm-525/pairs/2026-11-18T075835Z-609e/run.lisp) |
| u002764-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075900Z-4dc1](../xterm-525/pairs/2026-11-18T075900Z-4dc1/run.lisp) |
| u01f600-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T075928Z-d94c](../xterm-525/pairs/2026-11-18T075928Z-d94c/run.lisp) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · u000041-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075955Z-8c0e](../xterm-525/pairs/2026-11-18T075955Z-8c0e/run.lisp) |
| u00231a-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080021Z-4745](../xterm-525/pairs/2026-11-18T080021Z-4745/run.lisp) |
| u00263a-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T080047Z-5728](../xterm-525/pairs/2026-11-18T080047Z-5728/run.lisp) |
| u002764-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T080113Z-fb7e](../xterm-525/pairs/2026-11-18T080113Z-fb7e/run.lisp) |
| u01f600-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080139Z-a2ab](../xterm-525/pairs/2026-11-18T080139Z-a2ab/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-525/pairs/2026-11-18T080205Z-216d/run.lisp.evidence/2026-11-18T080205Z-216d/1/1/captures/wcwidth-spec-width-vs16--demo.png"><img src="../xterm-525/pairs/2026-11-18T080205Z-216d/run.lisp.evidence/2026-11-18T080205Z-216d/1/1/captures/wcwidth-spec-width-vs16--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T080205Z-216d](../xterm-525/pairs/2026-11-18T080205Z-216d/run.lisp) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · u00274e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080233Z-d8b6](../xterm-525/pairs/2026-11-18T080233Z-d8b6/run.lisp) |
| u003015 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080259Z-449f](../xterm-525/pairs/2026-11-18T080259Z-449f/run.lisp) |
| u0031ef <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080324Z-62c7](../xterm-525/pairs/2026-11-18T080324Z-62c7/run.lisp) |
| u00a016 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080350Z-f4fa](../xterm-525/pairs/2026-11-18T080350Z-f4fa/run.lisp) |
| u00ff05 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080416Z-f96b](../xterm-525/pairs/2026-11-18T080416Z-f96b/run.lisp) |
| u00ff0d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080441Z-be83](../xterm-525/pairs/2026-11-18T080441Z-be83/run.lisp) |
| u00ff1f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080506Z-825b](../xterm-525/pairs/2026-11-18T080506Z-825b/run.lisp) |
| u00ff21 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080532Z-f8cc](../xterm-525/pairs/2026-11-18T080532Z-f8cc/run.lisp) |
| u00ff3d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080558Z-ce1a](../xterm-525/pairs/2026-11-18T080558Z-ce1a/run.lisp) |
| u00ff41 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080624Z-3673](../xterm-525/pairs/2026-11-18T080624Z-3673/run.lisp) |
| u00ff5a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080649Z-0666](../xterm-525/pairs/2026-11-18T080649Z-0666/run.lisp) |
| u00ff5c <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080717Z-4258](../xterm-525/pairs/2026-11-18T080717Z-4258/run.lisp) |
| u00ff5d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080759Z-4e41](../xterm-525/pairs/2026-11-18T080759Z-4e41/run.lisp) |
| u00ffe2 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080831Z-658a](../xterm-525/pairs/2026-11-18T080831Z-658a/run.lisp) |
| u00ffe3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080902Z-f938](../xterm-525/pairs/2026-11-18T080902Z-f938/run.lisp) |
| u00ffe6 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081030Z-8b5b](../xterm-525/pairs/2026-11-18T081030Z-8b5b/run.lisp) |
| u018d80 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081101Z-c766](../xterm-525/pairs/2026-11-18T081101Z-c766/run.lisp) |
| u01aff0 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081141Z-e038](../xterm-525/pairs/2026-11-18T081141Z-e038/run.lisp) |
| u01aff5 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081217Z-a3af](../xterm-525/pairs/2026-11-18T081217Z-a3af/run.lisp) |
| u01d300 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081253Z-381c](../xterm-525/pairs/2026-11-18T081253Z-381c/run.lisp) |
| u01f248 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081330Z-0b31](../xterm-525/pairs/2026-11-18T081330Z-0b31/run.lisp) |
| u01f3c4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081408Z-e41a](../xterm-525/pairs/2026-11-18T081408Z-e41a/run.lisp) |
| u01f3c7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081446Z-6a7b](../xterm-525/pairs/2026-11-18T081446Z-6a7b/run.lisp) |
| u01f48f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081525Z-6335](../xterm-525/pairs/2026-11-18T081525Z-6335/run.lisp) |
| u01f54b <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081603Z-18da](../xterm-525/pairs/2026-11-18T081603Z-18da/run.lisp) |
| u01f595 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081644Z-ccc1](../xterm-525/pairs/2026-11-18T081644Z-ccc1/run.lisp) |
| u01f645 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081724Z-1a47](../xterm-525/pairs/2026-11-18T081724Z-1a47/run.lisp) |
| u01f6a3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081802Z-073c](../xterm-525/pairs/2026-11-18T081802Z-073c/run.lisp) |
| u01f6b4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081840Z-9baa](../xterm-525/pairs/2026-11-18T081840Z-9baa/run.lisp) |
| u01f6d8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081922Z-aa23](../xterm-525/pairs/2026-11-18T081922Z-aa23/run.lisp) |
| u01f6d9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T082004Z-d9c3](../xterm-525/pairs/2026-11-18T082004Z-d9c3/run.lisp) |
| u01f919 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T082045Z-e37a](../xterm-525/pairs/2026-11-18T082045Z-e37a/run.lisp) |
| u01f939 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T082124Z-ec1b](../xterm-525/pairs/2026-11-18T082124Z-ec1b/run.lisp) |
| u01f945 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T082204Z-c308](../xterm-525/pairs/2026-11-18T082204Z-c308/run.lisp) |
| u01f9b9 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T082243Z-2bb1](../xterm-525/pairs/2026-11-18T082243Z-2bb1/run.lisp) |
| u01fa8b <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T082323Z-7c77](../xterm-525/pairs/2026-11-18T082323Z-7c77/run.lisp) |
| u01fa8c <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T082404Z-54b9](../xterm-525/pairs/2026-11-18T082404Z-54b9/run.lisp) |
| u01fa8d <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T082444Z-b377](../xterm-525/pairs/2026-11-18T082444Z-b377/run.lisp) |
| u01facc <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T082524Z-ba87](../xterm-525/pairs/2026-11-18T082524Z-ba87/run.lisp) |
| u01fadd <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T082608Z-06f8](../xterm-525/pairs/2026-11-18T082608Z-06f8/run.lisp) |
| u01fae8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T082659Z-fd76](../xterm-525/pairs/2026-11-18T082659Z-fd76/run.lisp) |
| u01faeb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T082850Z-f217](../xterm-525/pairs/2026-11-18T082850Z-f217/run.lisp) |
| u01faf9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T082930Z-0920](../xterm-525/pairs/2026-11-18T082930Z-0920/run.lisp) |
| u01fafa <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T083009Z-818d](../xterm-525/pairs/2026-11-18T083009Z-818d/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-525/pairs/2026-11-18T083124Z-0ad9/run.lisp.evidence/2026-11-18T083124Z-0ad9/1/1/captures/wcwidth-spec-width-wide--demo.png"><img src="../xterm-525/pairs/2026-11-18T083124Z-0ad9/run.lisp.evidence/2026-11-18T083124Z-0ad9/1/1/captures/wcwidth-spec-width-wide--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T083124Z-0ad9](../xterm-525/pairs/2026-11-18T083124Z-0ad9/run.lisp) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · u01f469-00200d-01f4bb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-18T083214Z-3400](../xterm-525/pairs/2026-11-18T083214Z-3400/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../xterm-525/pairs/2026-11-18T083259Z-2ee5/run.lisp.evidence/2026-11-18T083259Z-2ee5/1/1/captures/wcwidth-spec-width-zwj--demo.png"><img src="../xterm-525/pairs/2026-11-18T083259Z-2ee5/run.lisp.evidence/2026-11-18T083259Z-2ee5/1/1/captures/wcwidth-spec-width-zwj--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T083259Z-2ee5](../xterm-525/pairs/2026-11-18T083259Z-2ee5/run.lisp) |
