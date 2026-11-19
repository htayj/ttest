# xterm-525--wcwidth-spec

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
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · u0000ad | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T054449Z-9c32](../xterm-525/pairs/2026-11-18T054449Z-9c32/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-525/pairs/2026-11-18T054615Z-da8f/run.lisp.evidence/2026-11-18T054615Z-da8f/1/1/captures/wcwidth-spec-width-exceptions--demo.png"><img src="../xterm-525/pairs/2026-11-18T054615Z-da8f/run.lisp.evidence/2026-11-18T054615Z-da8f/1/1/captures/wcwidth-spec-width-exceptions--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T054615Z-da8f](../xterm-525/pairs/2026-11-18T054615Z-da8f/run.lisp.card.txt) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · u001100-001161-0011a8 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T054644Z-7f76](../xterm-525/pairs/2026-11-18T054644Z-7f76/run.lisp.card.txt) |
| u00115f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T054712Z-d5c0](../xterm-525/pairs/2026-11-18T054712Z-d5c0/run.lisp.card.txt) |
| u001160 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T054739Z-d379](../xterm-525/pairs/2026-11-18T054739Z-d379/run.lisp.card.txt) |
| u0011ff | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T054806Z-5727](../xterm-525/pairs/2026-11-18T054806Z-5727/run.lisp.card.txt) |
| u00d7b0 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T054931Z-4fc6](../xterm-525/pairs/2026-11-18T054931Z-4fc6/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-525/pairs/2026-11-18T054957Z-ac19/run.lisp.evidence/2026-11-18T054957Z-ac19/1/1/captures/wcwidth-spec-width-hangul--demo.png"><img src="../xterm-525/pairs/2026-11-18T054957Z-ac19/run.lisp.evidence/2026-11-18T054957Z-ac19/1/1/captures/wcwidth-spec-width-hangul--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T054957Z-ac19](../xterm-525/pairs/2026-11-18T054957Z-ac19/run.lisp.card.txt) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · u000915-00093c-00093e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T055023Z-fa70](../xterm-525/pairs/2026-11-18T055023Z-fa70/run.lisp.card.txt) |
| u000915-00093c-00094d-00200d-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T055049Z-f130](../xterm-525/pairs/2026-11-18T055049Z-f130/run.lisp.card.txt) |
| u000915-00093e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T055114Z-1f9d](../xterm-525/pairs/2026-11-18T055114Z-1f9d/run.lisp.card.txt) |
| u000915-00094d-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T055140Z-c7c1](../xterm-525/pairs/2026-11-18T055140Z-c7c1/run.lisp.card.txt) |
| u000915-00094d-00200c-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T055206Z-53ad](../xterm-525/pairs/2026-11-18T055206Z-53ad/run.lisp.card.txt) |
| u000b95-000bcd-000b95 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T055231Z-0d39](../xterm-525/pairs/2026-11-18T055231Z-0d39/run.lisp.card.txt) |
| u000c95-000ccd-000c95 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T055256Z-1aae](../xterm-525/pairs/2026-11-18T055256Z-1aae/run.lisp.card.txt) |
| u000d9a-000dca-000d9a | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T055322Z-c463](../xterm-525/pairs/2026-11-18T055322Z-c463/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-525/pairs/2026-11-18T055348Z-0c65/run.lisp.evidence/2026-11-18T055348Z-0c65/1/1/captures/wcwidth-spec-width-indic--demo.png"><img src="../xterm-525/pairs/2026-11-18T055348Z-0c65/run.lisp.evidence/2026-11-18T055348Z-0c65/1/1/captures/wcwidth-spec-width-indic--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T055348Z-0c65](../xterm-525/pairs/2026-11-18T055348Z-0c65/run.lisp.card.txt) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · latin-combining-acute | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T055415Z-2f92](../xterm-525/pairs/2026-11-18T055415Z-2f92/run.lisp.card.txt) |
| u000061-000301-000308 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T055442Z-578d](../xterm-525/pairs/2026-11-18T055442Z-578d/run.lisp.card.txt) |
| u000301 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055507Z-43d3](../xterm-525/pairs/2026-11-18T055507Z-43d3/run.lisp.card.txt) |
| u000488 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055532Z-9487](../xterm-525/pairs/2026-11-18T055532Z-9487/run.lisp.card.txt) |
| u000489 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055558Z-5178](../xterm-525/pairs/2026-11-18T055558Z-5178/run.lisp.card.txt) |
| u000670 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055623Z-a232](../xterm-525/pairs/2026-11-18T055623Z-a232/run.lisp.card.txt) |
| u0009cd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055648Z-f18f](../xterm-525/pairs/2026-11-18T055648Z-f18f/run.lisp.card.txt) |
| u000acd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055714Z-2e24](../xterm-525/pairs/2026-11-18T055714Z-2e24/run.lisp.card.txt) |
| u000b63 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055739Z-fc43](../xterm-525/pairs/2026-11-18T055739Z-fc43/run.lisp.card.txt) |
| u000bcd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055804Z-0d96](../xterm-525/pairs/2026-11-18T055804Z-0d96/run.lisp.card.txt) |
| u000c4d | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055830Z-c71e](../xterm-525/pairs/2026-11-18T055830Z-c71e/run.lisp.card.txt) |
| u000d41 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055855Z-9314](../xterm-525/pairs/2026-11-18T055855Z-9314/run.lisp.card.txt) |
| u000d4d | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055921Z-2a38](../xterm-525/pairs/2026-11-18T055921Z-2a38/run.lisp.card.txt) |
| u001074 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055946Z-73ce](../xterm-525/pairs/2026-11-18T055946Z-73ce/run.lisp.card.txt) |
| u001086 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060012Z-a0b2](../xterm-525/pairs/2026-11-18T060012Z-a0b2/run.lisp.card.txt) |
| u001752 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060038Z-1684](../xterm-525/pairs/2026-11-18T060038Z-1684/run.lisp.card.txt) |
| u001abe | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060104Z-1439](../xterm-525/pairs/2026-11-18T060104Z-1439/run.lisp.card.txt) |
| u001ade | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T060130Z-6948](../xterm-525/pairs/2026-11-18T060130Z-6948/run.lisp.card.txt) |
| u001aec | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T060156Z-632a](../xterm-525/pairs/2026-11-18T060156Z-632a/run.lisp.card.txt) |
| u001b73 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060223Z-e3c5](../xterm-525/pairs/2026-11-18T060223Z-e3c5/run.lisp.card.txt) |
| u001dff | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060250Z-8b31](../xterm-525/pairs/2026-11-18T060250Z-8b31/run.lisp.card.txt) |
| u0020dd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060416Z-b3ba](../xterm-525/pairs/2026-11-18T060416Z-b3ba/run.lisp.card.txt) |
| u0020e0 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060442Z-7c19](../xterm-525/pairs/2026-11-18T060442Z-7c19/run.lisp.card.txt) |
| u0020e2 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060507Z-6993](../xterm-525/pairs/2026-11-18T060507Z-6993/run.lisp.card.txt) |
| u0020e4 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060534Z-5618](../xterm-525/pairs/2026-11-18T060534Z-5618/run.lisp.card.txt) |
| u00a670 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060559Z-f567](../xterm-525/pairs/2026-11-18T060559Z-f567/run.lisp.card.txt) |
| u00a672 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060627Z-f7ef](../xterm-525/pairs/2026-11-18T060627Z-f7ef/run.lisp.card.txt) |
| u00a8c4 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060653Z-9b5b](../xterm-525/pairs/2026-11-18T060653Z-9b5b/run.lisp.card.txt) |
| u010a06 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060749Z-6917](../xterm-525/pairs/2026-11-18T060749Z-6917/run.lisp.card.txt) |
| u011046 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060815Z-6fc5](../xterm-525/pairs/2026-11-18T060815Z-6fc5/run.lisp.card.txt) |
| u0110b9 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060840Z-c157](../xterm-525/pairs/2026-11-18T060840Z-c157/run.lisp.card.txt) |
| u011301 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060907Z-520d](../xterm-525/pairs/2026-11-18T060907Z-520d/run.lisp.card.txt) |
| u011442 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060934Z-ab60](../xterm-525/pairs/2026-11-18T060934Z-ab60/run.lisp.card.txt) |
| u0114c2 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T061000Z-72d9](../xterm-525/pairs/2026-11-18T061000Z-72d9/run.lisp.card.txt) |
| u011839 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T061125Z-988f](../xterm-525/pairs/2026-11-18T061125Z-988f/run.lisp.card.txt) |
| u011cb2 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T061150Z-e956](../xterm-525/pairs/2026-11-18T061150Z-e956/run.lisp.card.txt) |
| u011df0 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T061217Z-885e](../xterm-525/pairs/2026-11-18T061217Z-885e/run.lisp.card.txt) |
| u01da3b | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T061243Z-f24a](../xterm-525/pairs/2026-11-18T061243Z-f24a/run.lisp.card.txt) |
| u01e08f | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T061309Z-aa48](../xterm-525/pairs/2026-11-18T061309Z-aa48/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-525/pairs/2026-11-18T061335Z-56ad/run.lisp.evidence/2026-11-18T061335Z-56ad/1/1/captures/wcwidth-spec-width-marks--demo.png"><img src="../xterm-525/pairs/2026-11-18T061335Z-56ad/run.lisp.evidence/2026-11-18T061335Z-56ad/1/1/captures/wcwidth-spec-width-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T061335Z-56ad](../xterm-525/pairs/2026-11-18T061335Z-56ad/run.lisp.card.txt) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · u000041-01f3fb | pass ×2 | Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-18T061402Z-8b55](../xterm-525/pairs/2026-11-18T061402Z-8b55/run.lisp.card.txt) |
| u01f3fb | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T061428Z-c023](../xterm-525/pairs/2026-11-18T061428Z-c023/run.lisp.card.txt) |
| u01f3ff | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T061454Z-bc48](../xterm-525/pairs/2026-11-18T061454Z-bc48/run.lisp.card.txt) |
| u01f44d-01f3fb | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-18T061519Z-0fbf](../xterm-525/pairs/2026-11-18T061519Z-0fbf/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../xterm-525/pairs/2026-11-18T061546Z-dc6d/run.lisp.evidence/2026-11-18T061546Z-dc6d/1/1/captures/wcwidth-spec-width-modifiers--demo.png"><img src="../xterm-525/pairs/2026-11-18T061546Z-dc6d/run.lisp.evidence/2026-11-18T061546Z-dc6d/1/1/captures/wcwidth-spec-width-modifiers--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T061546Z-dc6d](../xterm-525/pairs/2026-11-18T061546Z-dc6d/run.lisp.card.txt) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · u000020 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T061613Z-3331](../xterm-525/pairs/2026-11-18T061613Z-3331/run.lisp.card.txt) |
| u000021 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T061640Z-a5a2](../xterm-525/pairs/2026-11-18T061640Z-a5a2/run.lisp.card.txt) |
| u000022 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T061706Z-888a](../xterm-525/pairs/2026-11-18T061706Z-888a/run.lisp.card.txt) |
| u000023 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T061734Z-0b73](../xterm-525/pairs/2026-11-18T061734Z-0b73/run.lisp.card.txt) |
| u000024 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T061803Z-632f](../xterm-525/pairs/2026-11-18T061803Z-632f/run.lisp.card.txt) |
| u000025 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T061858Z-df1e](../xterm-525/pairs/2026-11-18T061858Z-df1e/run.lisp.card.txt) |
| u000026 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T061927Z-5d57](../xterm-525/pairs/2026-11-18T061927Z-5d57/run.lisp.card.txt) |
| u000027 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062054Z-4c75](../xterm-525/pairs/2026-11-18T062054Z-4c75/run.lisp.card.txt) |
| u000028 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062121Z-5148](../xterm-525/pairs/2026-11-18T062121Z-5148/run.lisp.card.txt) |
| u000029 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062148Z-3af9](../xterm-525/pairs/2026-11-18T062148Z-3af9/run.lisp.card.txt) |
| u00002a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062244Z-8c5e](../xterm-525/pairs/2026-11-18T062244Z-8c5e/run.lisp.card.txt) |
| u00002b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062310Z-4a0c](../xterm-525/pairs/2026-11-18T062310Z-4a0c/run.lisp.card.txt) |
| u00002c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062337Z-b86a](../xterm-525/pairs/2026-11-18T062337Z-b86a/run.lisp.card.txt) |
| u00002d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062405Z-7d83](../xterm-525/pairs/2026-11-18T062405Z-7d83/run.lisp.card.txt) |
| u00002e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062434Z-2b21](../xterm-525/pairs/2026-11-18T062434Z-2b21/run.lisp.card.txt) |
| u00002f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062502Z-1734](../xterm-525/pairs/2026-11-18T062502Z-1734/run.lisp.card.txt) |
| u000030 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062559Z-28a3](../xterm-525/pairs/2026-11-18T062559Z-28a3/run.lisp.card.txt) |
| u000031 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062626Z-8ca6](../xterm-525/pairs/2026-11-18T062626Z-8ca6/run.lisp.card.txt) |
| u000032 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062654Z-747b](../xterm-525/pairs/2026-11-18T062654Z-747b/run.lisp.card.txt) |
| u000033 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062722Z-7898](../xterm-525/pairs/2026-11-18T062722Z-7898/run.lisp.card.txt) |
| u000034 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062849Z-ba62](../xterm-525/pairs/2026-11-18T062849Z-ba62/run.lisp.card.txt) |
| u000035 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062917Z-4646](../xterm-525/pairs/2026-11-18T062917Z-4646/run.lisp.card.txt) |
| u000036 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063015Z-7d98](../xterm-525/pairs/2026-11-18T063015Z-7d98/run.lisp.card.txt) |
| u000037 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063045Z-f566](../xterm-525/pairs/2026-11-18T063045Z-f566/run.lisp.card.txt) |
| u000038 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063114Z-2cc6](../xterm-525/pairs/2026-11-18T063114Z-2cc6/run.lisp.card.txt) |
| u000039 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063143Z-481d](../xterm-525/pairs/2026-11-18T063143Z-481d/run.lisp.card.txt) |
| u00003a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063240Z-ef89](../xterm-525/pairs/2026-11-18T063240Z-ef89/run.lisp.card.txt) |
| u00003b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063305Z-960d](../xterm-525/pairs/2026-11-18T063305Z-960d/run.lisp.card.txt) |
| u00003c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063331Z-32fc](../xterm-525/pairs/2026-11-18T063331Z-32fc/run.lisp.card.txt) |
| u00003d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063357Z-284f](../xterm-525/pairs/2026-11-18T063357Z-284f/run.lisp.card.txt) |
| u00003e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063422Z-f3ce](../xterm-525/pairs/2026-11-18T063422Z-f3ce/run.lisp.card.txt) |
| u00003f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063448Z-9585](../xterm-525/pairs/2026-11-18T063448Z-9585/run.lisp.card.txt) |
| u000040 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063514Z-dfa6](../xterm-525/pairs/2026-11-18T063514Z-dfa6/run.lisp.card.txt) |
| u000041 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063541Z-e7c7](../xterm-525/pairs/2026-11-18T063541Z-e7c7/run.lisp.card.txt) |
| u000042 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063608Z-7938](../xterm-525/pairs/2026-11-18T063608Z-7938/run.lisp.card.txt) |
| u000043 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063635Z-032e](../xterm-525/pairs/2026-11-18T063635Z-032e/run.lisp.card.txt) |
| u000044 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063702Z-4798](../xterm-525/pairs/2026-11-18T063702Z-4798/run.lisp.card.txt) |
| u000045 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063729Z-8874](../xterm-525/pairs/2026-11-18T063729Z-8874/run.lisp.card.txt) |
| u000046 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063755Z-bb0b](../xterm-525/pairs/2026-11-18T063755Z-bb0b/run.lisp.card.txt) |
| u000047 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063822Z-321b](../xterm-525/pairs/2026-11-18T063822Z-321b/run.lisp.card.txt) |
| u000048 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063850Z-41f4](../xterm-525/pairs/2026-11-18T063850Z-41f4/run.lisp.card.txt) |
| u000049 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063918Z-4ddd](../xterm-525/pairs/2026-11-18T063918Z-4ddd/run.lisp.card.txt) |
| u00004a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063947Z-395e](../xterm-525/pairs/2026-11-18T063947Z-395e/run.lisp.card.txt) |
| u00004b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064115Z-1c28](../xterm-525/pairs/2026-11-18T064115Z-1c28/run.lisp.card.txt) |
| u00004c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064140Z-10e5](../xterm-525/pairs/2026-11-18T064140Z-10e5/run.lisp.card.txt) |
| u00004d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064206Z-753d](../xterm-525/pairs/2026-11-18T064206Z-753d/run.lisp.card.txt) |
| u00004e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064231Z-9091](../xterm-525/pairs/2026-11-18T064231Z-9091/run.lisp.card.txt) |
| u00004f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064256Z-a68e](../xterm-525/pairs/2026-11-18T064256Z-a68e/run.lisp.card.txt) |
| u000050 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064322Z-f89d](../xterm-525/pairs/2026-11-18T064322Z-f89d/run.lisp.card.txt) |
| u000051 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064347Z-41b9](../xterm-525/pairs/2026-11-18T064347Z-41b9/run.lisp.card.txt) |
| u000052 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064413Z-b29f](../xterm-525/pairs/2026-11-18T064413Z-b29f/run.lisp.card.txt) |
| u000053 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064438Z-906c](../xterm-525/pairs/2026-11-18T064438Z-906c/run.lisp.card.txt) |
| u000054 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064503Z-64fe](../xterm-525/pairs/2026-11-18T064503Z-64fe/run.lisp.card.txt) |
| u000055 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064528Z-47cf](../xterm-525/pairs/2026-11-18T064528Z-47cf/run.lisp.card.txt) |
| u000056 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064555Z-eb5a](../xterm-525/pairs/2026-11-18T064555Z-eb5a/run.lisp.card.txt) |
| u000057 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064622Z-3d6b](../xterm-525/pairs/2026-11-18T064622Z-3d6b/run.lisp.card.txt) |
| u000058 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064648Z-3606](../xterm-525/pairs/2026-11-18T064648Z-3606/run.lisp.card.txt) |
| u000059 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064715Z-a4d0](../xterm-525/pairs/2026-11-18T064715Z-a4d0/run.lisp.card.txt) |
| u00005a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064742Z-2097](../xterm-525/pairs/2026-11-18T064742Z-2097/run.lisp.card.txt) |
| u00005b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064810Z-a00c](../xterm-525/pairs/2026-11-18T064810Z-a00c/run.lisp.card.txt) |
| u00005c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064906Z-5685](../xterm-525/pairs/2026-11-18T064906Z-5685/run.lisp.card.txt) |
| u00005d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064932Z-53cd](../xterm-525/pairs/2026-11-18T064932Z-53cd/run.lisp.card.txt) |
| u00005e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064958Z-a1af](../xterm-525/pairs/2026-11-18T064958Z-a1af/run.lisp.card.txt) |
| u00005f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065023Z-410c](../xterm-525/pairs/2026-11-18T065023Z-410c/run.lisp.card.txt) |
| u000060 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065049Z-7dea](../xterm-525/pairs/2026-11-18T065049Z-7dea/run.lisp.card.txt) |
| u000061 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065114Z-55d6](../xterm-525/pairs/2026-11-18T065114Z-55d6/run.lisp.card.txt) |
| u000062 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065139Z-0b6f](../xterm-525/pairs/2026-11-18T065139Z-0b6f/run.lisp.card.txt) |
| u000063 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065204Z-32ff](../xterm-525/pairs/2026-11-18T065204Z-32ff/run.lisp.card.txt) |
| u000064 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065230Z-acdb](../xterm-525/pairs/2026-11-18T065230Z-acdb/run.lisp.card.txt) |
| u000065 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065257Z-c8be](../xterm-525/pairs/2026-11-18T065257Z-c8be/run.lisp.card.txt) |
| u000066 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065323Z-6ff2](../xterm-525/pairs/2026-11-18T065323Z-6ff2/run.lisp.card.txt) |
| u000067 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065348Z-b065](../xterm-525/pairs/2026-11-18T065348Z-b065/run.lisp.card.txt) |
| u000068 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065414Z-0658](../xterm-525/pairs/2026-11-18T065414Z-0658/run.lisp.card.txt) |
| u000069 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065439Z-850d](../xterm-525/pairs/2026-11-18T065439Z-850d/run.lisp.card.txt) |
| u00006a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065505Z-dbd9](../xterm-525/pairs/2026-11-18T065505Z-dbd9/run.lisp.card.txt) |
| u00006b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065531Z-57a1](../xterm-525/pairs/2026-11-18T065531Z-57a1/run.lisp.card.txt) |
| u00006c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065557Z-27ec](../xterm-525/pairs/2026-11-18T065557Z-27ec/run.lisp.card.txt) |
| u00006d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065623Z-d552](../xterm-525/pairs/2026-11-18T065623Z-d552/run.lisp.card.txt) |
| u00006e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065649Z-c9e5](../xterm-525/pairs/2026-11-18T065649Z-c9e5/run.lisp.card.txt) |
| u00006f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065714Z-d57a](../xterm-525/pairs/2026-11-18T065714Z-d57a/run.lisp.card.txt) |
| u000070 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065740Z-ca75](../xterm-525/pairs/2026-11-18T065740Z-ca75/run.lisp.card.txt) |
| u000071 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065805Z-239a](../xterm-525/pairs/2026-11-18T065805Z-239a/run.lisp.card.txt) |
| u000072 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071020Z-7346](../xterm-525/pairs/2026-11-18T071020Z-7346/run.lisp.card.txt) |
| u000073 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071043Z-ebf2](../xterm-525/pairs/2026-11-18T071043Z-ebf2/run.lisp.card.txt) |
| u000074 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071108Z-b1ca](../xterm-525/pairs/2026-11-18T071108Z-b1ca/run.lisp.card.txt) |
| u000075 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071133Z-a9ae](../xterm-525/pairs/2026-11-18T071133Z-a9ae/run.lisp.card.txt) |
| u000076 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071157Z-5c42](../xterm-525/pairs/2026-11-18T071157Z-5c42/run.lisp.card.txt) |
| u000077 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071222Z-67a9](../xterm-525/pairs/2026-11-18T071222Z-67a9/run.lisp.card.txt) |
| u000078 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071246Z-5c65](../xterm-525/pairs/2026-11-18T071246Z-5c65/run.lisp.card.txt) |
| u000079 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071310Z-4dd6](../xterm-525/pairs/2026-11-18T071310Z-4dd6/run.lisp.card.txt) |
| u00007a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071334Z-e1ec](../xterm-525/pairs/2026-11-18T071334Z-e1ec/run.lisp.card.txt) |
| u00007b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071400Z-6cd8](../xterm-525/pairs/2026-11-18T071400Z-6cd8/run.lisp.card.txt) |
| u00007c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071428Z-5249](../xterm-525/pairs/2026-11-18T071428Z-5249/run.lisp.card.txt) |
| u00007d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071453Z-93f4](../xterm-525/pairs/2026-11-18T071453Z-93f4/run.lisp.card.txt) |
| u00007e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071519Z-1d21](../xterm-525/pairs/2026-11-18T071519Z-1d21/run.lisp.card.txt) |
| u0000a0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071545Z-6d0e](../xterm-525/pairs/2026-11-18T071545Z-6d0e/run.lisp.card.txt) |
| u0000aa | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071611Z-ffe6](../xterm-525/pairs/2026-11-18T071611Z-ffe6/run.lisp.card.txt) |
| u0000b0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071636Z-6eac](../xterm-525/pairs/2026-11-18T071636Z-6eac/run.lisp.card.txt) |
| u0000b8 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071702Z-250e](../xterm-525/pairs/2026-11-18T071702Z-250e/run.lisp.card.txt) |
| u000142 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071729Z-9438](../xterm-525/pairs/2026-11-18T071729Z-9438/run.lisp.card.txt) |
| u0001cd | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071755Z-18a9](../xterm-525/pairs/2026-11-18T071755Z-18a9/run.lisp.card.txt) |
| u0003b1 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071820Z-0130](../xterm-525/pairs/2026-11-18T071820Z-0130/run.lisp.card.txt) |
| u00058c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071848Z-7d28](../xterm-525/pairs/2026-11-18T071848Z-7d28/run.lisp.card.txt) |
| u0009dd | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071915Z-a2da](../xterm-525/pairs/2026-11-18T071915Z-a2da/run.lisp.card.txt) |
| u000a2a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071942Z-55da](../xterm-525/pairs/2026-11-18T071942Z-55da/run.lisp.card.txt) |
| u000a33 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072109Z-6602](../xterm-525/pairs/2026-11-18T072109Z-6602/run.lisp.card.txt) |
| u000a36 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072135Z-0bd0](../xterm-525/pairs/2026-11-18T072135Z-0bd0/run.lisp.card.txt) |
| u000db3 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072201Z-14b1](../xterm-525/pairs/2026-11-18T072201Z-14b1/run.lisp.card.txt) |
| u000e45 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072227Z-c65d](../xterm-525/pairs/2026-11-18T072227Z-c65d/run.lisp.card.txt) |
| u00108e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072253Z-9c4e](../xterm-525/pairs/2026-11-18T072253Z-9c4e/run.lisp.card.txt) |
| u001a4c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072321Z-0c18](../xterm-525/pairs/2026-11-18T072321Z-0c18/run.lisp.card.txt) |
| u001b33 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072348Z-a2a8](../xterm-525/pairs/2026-11-18T072348Z-a2a8/run.lisp.card.txt) |
| u00201d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072516Z-5f09](../xterm-525/pairs/2026-11-18T072516Z-5f09/run.lisp.card.txt) |
| u002033 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072542Z-fa56](../xterm-525/pairs/2026-11-18T072542Z-fa56/run.lisp.card.txt) |
| u0020c4 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072608Z-f919](../xterm-525/pairs/2026-11-18T072608Z-f919/run.lisp.card.txt) |
| u002135 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072633Z-e9bb](../xterm-525/pairs/2026-11-18T072633Z-e9bb/run.lisp.card.txt) |
| u002206 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072659Z-9a0e](../xterm-525/pairs/2026-11-18T072659Z-9a0e/run.lisp.card.txt) |
| u00249c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072724Z-5750](../xterm-525/pairs/2026-11-18T072724Z-5750/run.lisp.card.txt) |
| u002596 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072751Z-d223](../xterm-525/pairs/2026-11-18T072751Z-d223/run.lisp.card.txt) |
| u0025c1 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072819Z-1420](../xterm-525/pairs/2026-11-18T072819Z-1420/run.lisp.card.txt) |
| u0025cb | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072847Z-d639](../xterm-525/pairs/2026-11-18T072847Z-d639/run.lisp.card.txt) |
| u002642 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072914Z-f01a](../xterm-525/pairs/2026-11-18T072914Z-f01a/run.lisp.card.txt) |
| u00270d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072942Z-1223](../xterm-525/pairs/2026-11-18T072942Z-1223/run.lisp.card.txt) |
| u0027e8 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073039Z-ff55](../xterm-525/pairs/2026-11-18T073039Z-ff55/run.lisp.card.txt) |
| u0027ed | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073106Z-3ee6](../xterm-525/pairs/2026-11-18T073106Z-3ee6/run.lisp.card.txt) |
| u002986 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073133Z-d2ed](../xterm-525/pairs/2026-11-18T073133Z-d2ed/run.lisp.card.txt) |
| u00a7dd | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073200Z-a23e](../xterm-525/pairs/2026-11-18T073200Z-a23e/run.lisp.card.txt) |
| u00ab6c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073225Z-5bd8](../xterm-525/pairs/2026-11-18T073225Z-5bd8/run.lisp.card.txt) |
| u00abd0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073251Z-fa02](../xterm-525/pairs/2026-11-18T073251Z-fa02/run.lisp.card.txt) |
| u00ff64 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073316Z-e685](../xterm-525/pairs/2026-11-18T073316Z-e685/run.lisp.card.txt) |
| u00ff66 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073342Z-29c3](../xterm-525/pairs/2026-11-18T073342Z-29c3/run.lisp.card.txt) |
| u00ff6f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073408Z-0d7e](../xterm-525/pairs/2026-11-18T073408Z-0d7e/run.lisp.card.txt) |
| u00ff71 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073433Z-43ec](../xterm-525/pairs/2026-11-18T073433Z-43ec/run.lisp.card.txt) |
| u00ff9f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073459Z-166d](../xterm-525/pairs/2026-11-18T073459Z-166d/run.lisp.card.txt) |
| u00ffd2 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073526Z-c471](../xterm-525/pairs/2026-11-18T073526Z-c471/run.lisp.card.txt) |
| u00ffd7 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073552Z-6b07](../xterm-525/pairs/2026-11-18T073552Z-6b07/run.lisp.card.txt) |
| u00ffda | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073620Z-503f](../xterm-525/pairs/2026-11-18T073620Z-503f/run.lisp.card.txt) |
| u00ffe8 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073647Z-d04b](../xterm-525/pairs/2026-11-18T073647Z-d04b/run.lisp.card.txt) |
| u00ffed | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073714Z-7237](../xterm-525/pairs/2026-11-18T073714Z-7237/run.lisp.card.txt) |
| u00ffee | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073742Z-5649](../xterm-525/pairs/2026-11-18T073742Z-5649/run.lisp.card.txt) |
| u010ec9 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073810Z-eb9d](../xterm-525/pairs/2026-11-18T073810Z-eb9d/run.lisp.card.txt) |
| u011172 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073837Z-34a2](../xterm-525/pairs/2026-11-18T073837Z-34a2/run.lisp.card.txt) |
| u011a83 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073904Z-6dae](../xterm-525/pairs/2026-11-18T073904Z-6dae/run.lisp.card.txt) |
| u01247f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073931Z-9516](../xterm-525/pairs/2026-11-18T073931Z-9516/run.lisp.card.txt) |
| u012550 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073957Z-d69c](../xterm-525/pairs/2026-11-18T073957Z-d69c/run.lisp.card.txt) |
| u016100 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074023Z-8edc](../xterm-525/pairs/2026-11-18T074023Z-8edc/run.lisp.card.txt) |
| u016800 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074049Z-e239](../xterm-525/pairs/2026-11-18T074049Z-e239/run.lisp.card.txt) |
| u01cec0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074115Z-fec0](../xterm-525/pairs/2026-11-18T074115Z-fec0/run.lisp.card.txt) |
| u01d74e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074140Z-cdfc](../xterm-525/pairs/2026-11-18T074140Z-cdfc/run.lisp.card.txt) |
| u01e12c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074206Z-0131](../xterm-525/pairs/2026-11-18T074206Z-0131/run.lisp.card.txt) |
| u01f093 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074233Z-56b1](../xterm-525/pairs/2026-11-18T074233Z-56b1/run.lisp.card.txt) |
| u01f18d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074330Z-7830](../xterm-525/pairs/2026-11-18T074330Z-7830/run.lisp.card.txt) |
| u01f3cb | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074526Z-e937](../xterm-525/pairs/2026-11-18T074526Z-e937/run.lisp.card.txt) |
| u01f67f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074552Z-7daf](../xterm-525/pairs/2026-11-18T074552Z-7daf/run.lisp.card.txt) |
| u01f7f1 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074618Z-7673](../xterm-525/pairs/2026-11-18T074618Z-7673/run.lisp.card.txt) |
| u01f7ff | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074644Z-c924](../xterm-525/pairs/2026-11-18T074644Z-c924/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-525/pairs/2026-11-18T074709Z-f240/run.lisp.evidence/2026-11-18T074709Z-f240/1/1/captures/wcwidth-spec-width-narrow--demo.png"><img src="../xterm-525/pairs/2026-11-18T074709Z-f240/run.lisp.evidence/2026-11-18T074709Z-f240/1/1/captures/wcwidth-spec-width-narrow--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T074709Z-f240](../xterm-525/pairs/2026-11-18T074709Z-f240/run.lisp.card.txt) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · u01f1e6 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074738Z-1103](../xterm-525/pairs/2026-11-18T074738Z-1103/run.lisp.card.txt) |
| u01f1e6-01f1e7 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T074803Z-eb64](../xterm-525/pairs/2026-11-18T074803Z-eb64/run.lisp.card.txt) |
| u01f1e6-01f1e7-01f1e8 | fail ×2 | expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-18T074829Z-c334](../xterm-525/pairs/2026-11-18T074829Z-c334/run.lisp.card.txt) |
| u01f1e6-01f1e7-01f1e8-01f1e9 | pass ×2 | Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-18T074855Z-c757](../xterm-525/pairs/2026-11-18T074855Z-c757/run.lisp.card.txt) |
| u01f1ff | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074921Z-8b85](../xterm-525/pairs/2026-11-18T074921Z-8b85/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-525/pairs/2026-11-18T074948Z-4d46/run.lisp.evidence/2026-11-18T074948Z-4d46/1/1/captures/wcwidth-spec-width-regional--demo.png"><img src="../xterm-525/pairs/2026-11-18T074948Z-4d46/run.lisp.evidence/2026-11-18T074948Z-4d46/1/1/captures/wcwidth-spec-width-regional--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T074948Z-4d46](../xterm-525/pairs/2026-11-18T074948Z-4d46/run.lisp.card.txt) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · u00093b | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075015Z-2c95](../xterm-525/pairs/2026-11-18T075015Z-2c95/run.lisp.card.txt) |
| u000c44 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075041Z-8dc3](../xterm-525/pairs/2026-11-18T075041Z-8dc3/run.lisp.card.txt) |
| u000d02 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075138Z-3b10](../xterm-525/pairs/2026-11-18T075138Z-3b10/run.lisp.card.txt) |
| u00102c | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075304Z-cce4](../xterm-525/pairs/2026-11-18T075304Z-cce4/run.lisp.card.txt) |
| u001ba7 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075329Z-04b3](../xterm-525/pairs/2026-11-18T075329Z-04b3/run.lisp.card.txt) |
| u00a952 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075354Z-203e](../xterm-525/pairs/2026-11-18T075354Z-203e/run.lisp.card.txt) |
| u00aaee | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075419Z-3c16](../xterm-525/pairs/2026-11-18T075419Z-3c16/run.lisp.card.txt) |
| u00abe9 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075444Z-a527](../xterm-525/pairs/2026-11-18T075444Z-a527/run.lisp.card.txt) |
| u011002 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075509Z-afa3](../xterm-525/pairs/2026-11-18T075509Z-afa3/run.lisp.card.txt) |
| u011082 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075535Z-4b10](../xterm-525/pairs/2026-11-18T075535Z-4b10/run.lisp.card.txt) |
| u0110b7 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075600Z-4f19](../xterm-525/pairs/2026-11-18T075600Z-4f19/run.lisp.card.txt) |
| u0116b6 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075625Z-e1f0](../xterm-525/pairs/2026-11-18T075625Z-e1f0/run.lisp.card.txt) |
| u0119d1 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075651Z-dfd7](../xterm-525/pairs/2026-11-18T075651Z-dfd7/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-525/pairs/2026-11-18T075716Z-5c6b/run.lisp.evidence/2026-11-18T075716Z-5c6b/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png"><img src="../xterm-525/pairs/2026-11-18T075716Z-5c6b/run.lisp.evidence/2026-11-18T075716Z-5c6b/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T075716Z-5c6b](../xterm-525/pairs/2026-11-18T075716Z-5c6b/run.lisp.card.txt) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · demo | fail · visual-unconfirmed ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-525/pairs/2026-11-16T202135Z-1a05/run.lisp.evidence/2026-11-16T202135Z-1a05/1/1/captures/wcwidth-spec-width-vs15--demo.png"><img src="../xterm-525/pairs/2026-11-16T202135Z-1a05/run.lisp.evidence/2026-11-16T202135Z-1a05/1/1/captures/wcwidth-spec-width-vs15--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T202135Z-1a05](../xterm-525/pairs/2026-11-16T202135Z-1a05/run.lisp.card.txt) |
| u000041-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075743Z-d0e4](../xterm-525/pairs/2026-11-18T075743Z-d0e4/run.lisp.card.txt) |
| u00231a-00fe0e | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T075809Z-8d39](../xterm-525/pairs/2026-11-18T075809Z-8d39/run.lisp.card.txt) |
| u00263a-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075835Z-609e](../xterm-525/pairs/2026-11-18T075835Z-609e/run.lisp.card.txt) |
| u002764-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075900Z-4dc1](../xterm-525/pairs/2026-11-18T075900Z-4dc1/run.lisp.card.txt) |
| u01f600-00fe0e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T075928Z-d94c](../xterm-525/pairs/2026-11-18T075928Z-d94c/run.lisp.card.txt) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · u000041-00fe0f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075955Z-8c0e](../xterm-525/pairs/2026-11-18T075955Z-8c0e/run.lisp.card.txt) |
| u00231a-00fe0f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080021Z-4745](../xterm-525/pairs/2026-11-18T080021Z-4745/run.lisp.card.txt) |
| u00263a-00fe0f | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T080047Z-5728](../xterm-525/pairs/2026-11-18T080047Z-5728/run.lisp.card.txt) |
| u002764-00fe0f | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T080113Z-fb7e](../xterm-525/pairs/2026-11-18T080113Z-fb7e/run.lisp.card.txt) |
| u01f600-00fe0f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080139Z-a2ab](../xterm-525/pairs/2026-11-18T080139Z-a2ab/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-525/pairs/2026-11-18T080205Z-216d/run.lisp.evidence/2026-11-18T080205Z-216d/1/1/captures/wcwidth-spec-width-vs16--demo.png"><img src="../xterm-525/pairs/2026-11-18T080205Z-216d/run.lisp.evidence/2026-11-18T080205Z-216d/1/1/captures/wcwidth-spec-width-vs16--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T080205Z-216d](../xterm-525/pairs/2026-11-18T080205Z-216d/run.lisp.card.txt) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · u00274e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080233Z-d8b6](../xterm-525/pairs/2026-11-18T080233Z-d8b6/run.lisp.card.txt) |
| u003015 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080259Z-449f](../xterm-525/pairs/2026-11-18T080259Z-449f/run.lisp.card.txt) |
| u0031ef | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080324Z-62c7](../xterm-525/pairs/2026-11-18T080324Z-62c7/run.lisp.card.txt) |
| u00a016 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080350Z-f4fa](../xterm-525/pairs/2026-11-18T080350Z-f4fa/run.lisp.card.txt) |
| u00ff05 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080416Z-f96b](../xterm-525/pairs/2026-11-18T080416Z-f96b/run.lisp.card.txt) |
| u00ff0d | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080441Z-be83](../xterm-525/pairs/2026-11-18T080441Z-be83/run.lisp.card.txt) |
| u00ff1f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080506Z-825b](../xterm-525/pairs/2026-11-18T080506Z-825b/run.lisp.card.txt) |
| u00ff21 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080532Z-f8cc](../xterm-525/pairs/2026-11-18T080532Z-f8cc/run.lisp.card.txt) |
| u00ff3d | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080558Z-ce1a](../xterm-525/pairs/2026-11-18T080558Z-ce1a/run.lisp.card.txt) |
| u00ff41 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080624Z-3673](../xterm-525/pairs/2026-11-18T080624Z-3673/run.lisp.card.txt) |
| u00ff5a | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080649Z-0666](../xterm-525/pairs/2026-11-18T080649Z-0666/run.lisp.card.txt) |
| u00ff5c | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080717Z-4258](../xterm-525/pairs/2026-11-18T080717Z-4258/run.lisp.card.txt) |
| u00ff5d | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080759Z-4e41](../xterm-525/pairs/2026-11-18T080759Z-4e41/run.lisp.card.txt) |
| u00ffe2 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080831Z-658a](../xterm-525/pairs/2026-11-18T080831Z-658a/run.lisp.card.txt) |
| u00ffe3 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080902Z-f938](../xterm-525/pairs/2026-11-18T080902Z-f938/run.lisp.card.txt) |
| u00ffe6 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081030Z-8b5b](../xterm-525/pairs/2026-11-18T081030Z-8b5b/run.lisp.card.txt) |
| u018d80 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081101Z-c766](../xterm-525/pairs/2026-11-18T081101Z-c766/run.lisp.card.txt) |
| u01aff0 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081141Z-e038](../xterm-525/pairs/2026-11-18T081141Z-e038/run.lisp.card.txt) |
| u01aff5 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081217Z-a3af](../xterm-525/pairs/2026-11-18T081217Z-a3af/run.lisp.card.txt) |
| u01d300 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081253Z-381c](../xterm-525/pairs/2026-11-18T081253Z-381c/run.lisp.card.txt) |
| u01f248 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081330Z-0b31](../xterm-525/pairs/2026-11-18T081330Z-0b31/run.lisp.card.txt) |
| u01f3c4 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081408Z-e41a](../xterm-525/pairs/2026-11-18T081408Z-e41a/run.lisp.card.txt) |
| u01f3c7 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081446Z-6a7b](../xterm-525/pairs/2026-11-18T081446Z-6a7b/run.lisp.card.txt) |
| u01f48f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081525Z-6335](../xterm-525/pairs/2026-11-18T081525Z-6335/run.lisp.card.txt) |
| u01f54b | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081603Z-18da](../xterm-525/pairs/2026-11-18T081603Z-18da/run.lisp.card.txt) |
| u01f595 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081644Z-ccc1](../xterm-525/pairs/2026-11-18T081644Z-ccc1/run.lisp.card.txt) |
| u01f645 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081724Z-1a47](../xterm-525/pairs/2026-11-18T081724Z-1a47/run.lisp.card.txt) |
| u01f6a3 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081802Z-073c](../xterm-525/pairs/2026-11-18T081802Z-073c/run.lisp.card.txt) |
| u01f6b4 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081840Z-9baa](../xterm-525/pairs/2026-11-18T081840Z-9baa/run.lisp.card.txt) |
| u01f6d8 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081922Z-aa23](../xterm-525/pairs/2026-11-18T081922Z-aa23/run.lisp.card.txt) |
| u01f6d9 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T082004Z-d9c3](../xterm-525/pairs/2026-11-18T082004Z-d9c3/run.lisp.card.txt) |
| u01f919 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T082045Z-e37a](../xterm-525/pairs/2026-11-18T082045Z-e37a/run.lisp.card.txt) |
| u01f939 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T082124Z-ec1b](../xterm-525/pairs/2026-11-18T082124Z-ec1b/run.lisp.card.txt) |
| u01f945 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T082204Z-c308](../xterm-525/pairs/2026-11-18T082204Z-c308/run.lisp.card.txt) |
| u01f9b9 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T082243Z-2bb1](../xterm-525/pairs/2026-11-18T082243Z-2bb1/run.lisp.card.txt) |
| u01fa8b | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T082323Z-7c77](../xterm-525/pairs/2026-11-18T082323Z-7c77/run.lisp.card.txt) |
| u01fa8c | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T082404Z-54b9](../xterm-525/pairs/2026-11-18T082404Z-54b9/run.lisp.card.txt) |
| u01fa8d | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T082444Z-b377](../xterm-525/pairs/2026-11-18T082444Z-b377/run.lisp.card.txt) |
| u01facc | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T082524Z-ba87](../xterm-525/pairs/2026-11-18T082524Z-ba87/run.lisp.card.txt) |
| u01fadd | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T082608Z-06f8](../xterm-525/pairs/2026-11-18T082608Z-06f8/run.lisp.card.txt) |
| u01fae8 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T082659Z-fd76](../xterm-525/pairs/2026-11-18T082659Z-fd76/run.lisp.card.txt) |
| u01faeb | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T082850Z-f217](../xterm-525/pairs/2026-11-18T082850Z-f217/run.lisp.card.txt) |
| u01faf9 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T082930Z-0920](../xterm-525/pairs/2026-11-18T082930Z-0920/run.lisp.card.txt) |
| u01fafa | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T083009Z-818d](../xterm-525/pairs/2026-11-18T083009Z-818d/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-525/pairs/2026-11-18T083124Z-0ad9/run.lisp.evidence/2026-11-18T083124Z-0ad9/1/1/captures/wcwidth-spec-width-wide--demo.png"><img src="../xterm-525/pairs/2026-11-18T083124Z-0ad9/run.lisp.evidence/2026-11-18T083124Z-0ad9/1/1/captures/wcwidth-spec-width-wide--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T083124Z-0ad9](../xterm-525/pairs/2026-11-18T083124Z-0ad9/run.lisp.card.txt) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · u01f469-00200d-01f4bb | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-18T083214Z-3400](../xterm-525/pairs/2026-11-18T083214Z-3400/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../xterm-525/pairs/2026-11-18T083259Z-2ee5/run.lisp.evidence/2026-11-18T083259Z-2ee5/1/1/captures/wcwidth-spec-width-zwj--demo.png"><img src="../xterm-525/pairs/2026-11-18T083259Z-2ee5/run.lisp.evidence/2026-11-18T083259Z-2ee5/1/1/captures/wcwidth-spec-width-zwj--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-18T083259Z-2ee5](../xterm-525/pairs/2026-11-18T083259Z-2ee5/run.lisp.card.txt) |
