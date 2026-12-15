# xterm-525--wcwidth-spec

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
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 | <img src="../media/51/512e9df6646e8232836e9bc58d43c70a6ef22462ba6017cb00dd772166a66bae.png" alt="Captured terminal output" width="240"> | [2026-11-18T054615Z-da8f](../xterm-525/pairs/2026-11-18T054615Z-da8f.tar.zst) |
| u0000ad <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T054449Z-9c32](../xterm-525/pairs/2026-11-18T054449Z-9c32.tar.zst) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/76/760d25196dfee64d8b1767974ab19145b33867f92bd7c25f6d2112b809709cf0.png" alt="Captured terminal output" width="240"> | [2026-11-18T054957Z-ac19](../xterm-525/pairs/2026-11-18T054957Z-ac19.tar.zst) |
| u00d7b0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T054931Z-4fc6](../xterm-525/pairs/2026-11-18T054931Z-4fc6.tar.zst) |
| u0011ff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T054806Z-5727](../xterm-525/pairs/2026-11-18T054806Z-5727.tar.zst) |
| u001160 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T054739Z-d379](../xterm-525/pairs/2026-11-18T054739Z-d379.tar.zst) |
| u00115f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T054712Z-d5c0](../xterm-525/pairs/2026-11-18T054712Z-d5c0.tar.zst) |
| u001100-001161-0011a8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T054644Z-7f76](../xterm-525/pairs/2026-11-18T054644Z-7f76.tar.zst) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/c2/c214460a154ab85e8d8de1295003f4be5131a46033cab25d9e028478b42c4b24.png" alt="Captured terminal output" width="240"> | [2026-11-18T055348Z-0c65](../xterm-525/pairs/2026-11-18T055348Z-0c65.tar.zst) |
| u000d9a-000dca-000d9a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T055322Z-c463](../xterm-525/pairs/2026-11-18T055322Z-c463.tar.zst) |
| u000c95-000ccd-000c95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T055256Z-1aae](../xterm-525/pairs/2026-11-18T055256Z-1aae.tar.zst) |
| u000b95-000bcd-000b95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T055231Z-0d39](../xterm-525/pairs/2026-11-18T055231Z-0d39.tar.zst) |
| u000915-00094d-00200c-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T055206Z-53ad](../xterm-525/pairs/2026-11-18T055206Z-53ad.tar.zst) |
| u000915-00094d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T055140Z-c7c1](../xterm-525/pairs/2026-11-18T055140Z-c7c1.tar.zst) |
| u000915-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T055114Z-1f9d](../xterm-525/pairs/2026-11-18T055114Z-1f9d.tar.zst) |
| u000915-00093c-00094d-00200d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T055049Z-f130](../xterm-525/pairs/2026-11-18T055049Z-f130.tar.zst) |
| u000915-00093c-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T055023Z-fa70](../xterm-525/pairs/2026-11-18T055023Z-fa70.tar.zst) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 | <img src="../media/62/62528d48ad4ff71080733969e5a27a7c5252ba160249bbf6e4399d5ede06ac03.png" alt="Captured terminal output" width="240"> | [2026-11-18T061335Z-56ad](../xterm-525/pairs/2026-11-18T061335Z-56ad.tar.zst) |
| u01e08f <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T061309Z-aa48](../xterm-525/pairs/2026-11-18T061309Z-aa48.tar.zst) |
| u01da3b <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T061243Z-f24a](../xterm-525/pairs/2026-11-18T061243Z-f24a.tar.zst) |
| u011df0 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T061217Z-885e](../xterm-525/pairs/2026-11-18T061217Z-885e.tar.zst) |
| u011cb2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T061150Z-e956](../xterm-525/pairs/2026-11-18T061150Z-e956.tar.zst) |
| u011839 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T061125Z-988f](../xterm-525/pairs/2026-11-18T061125Z-988f.tar.zst) |
| u0114c2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T061000Z-72d9](../xterm-525/pairs/2026-11-18T061000Z-72d9.tar.zst) |
| u011442 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060934Z-ab60](../xterm-525/pairs/2026-11-18T060934Z-ab60.tar.zst) |
| u011301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060907Z-520d](../xterm-525/pairs/2026-11-18T060907Z-520d.tar.zst) |
| u0110b9 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060840Z-c157](../xterm-525/pairs/2026-11-18T060840Z-c157.tar.zst) |
| u011046 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060815Z-6fc5](../xterm-525/pairs/2026-11-18T060815Z-6fc5.tar.zst) |
| u010a06 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060749Z-6917](../xterm-525/pairs/2026-11-18T060749Z-6917.tar.zst) |
| u00a8c4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060653Z-9b5b](../xterm-525/pairs/2026-11-18T060653Z-9b5b.tar.zst) |
| u00a672 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060627Z-f7ef](../xterm-525/pairs/2026-11-18T060627Z-f7ef.tar.zst) |
| u00a670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060559Z-f567](../xterm-525/pairs/2026-11-18T060559Z-f567.tar.zst) |
| u0020e4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060534Z-5618](../xterm-525/pairs/2026-11-18T060534Z-5618.tar.zst) |
| u0020e2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060507Z-6993](../xterm-525/pairs/2026-11-18T060507Z-6993.tar.zst) |
| u0020e0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060442Z-7c19](../xterm-525/pairs/2026-11-18T060442Z-7c19.tar.zst) |
| u0020dd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060416Z-b3ba](../xterm-525/pairs/2026-11-18T060416Z-b3ba.tar.zst) |
| u001dff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060250Z-8b31](../xterm-525/pairs/2026-11-18T060250Z-8b31.tar.zst) |
| u001b73 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060223Z-e3c5](../xterm-525/pairs/2026-11-18T060223Z-e3c5.tar.zst) |
| u001aec <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T060156Z-632a](../xterm-525/pairs/2026-11-18T060156Z-632a.tar.zst) |
| u001ade <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T060130Z-6948](../xterm-525/pairs/2026-11-18T060130Z-6948.tar.zst) |
| u001abe <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060104Z-1439](../xterm-525/pairs/2026-11-18T060104Z-1439.tar.zst) |
| u001752 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060038Z-1684](../xterm-525/pairs/2026-11-18T060038Z-1684.tar.zst) |
| u001086 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T060012Z-a0b2](../xterm-525/pairs/2026-11-18T060012Z-a0b2.tar.zst) |
| u001074 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055946Z-73ce](../xterm-525/pairs/2026-11-18T055946Z-73ce.tar.zst) |
| u000d4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055921Z-2a38](../xterm-525/pairs/2026-11-18T055921Z-2a38.tar.zst) |
| u000d41 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055855Z-9314](../xterm-525/pairs/2026-11-18T055855Z-9314.tar.zst) |
| u000c4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055830Z-c71e](../xterm-525/pairs/2026-11-18T055830Z-c71e.tar.zst) |
| u000bcd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055804Z-0d96](../xterm-525/pairs/2026-11-18T055804Z-0d96.tar.zst) |
| u000b63 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055739Z-fc43](../xterm-525/pairs/2026-11-18T055739Z-fc43.tar.zst) |
| u000acd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055714Z-2e24](../xterm-525/pairs/2026-11-18T055714Z-2e24.tar.zst) |
| u0009cd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055648Z-f18f](../xterm-525/pairs/2026-11-18T055648Z-f18f.tar.zst) |
| u000670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055623Z-a232](../xterm-525/pairs/2026-11-18T055623Z-a232.tar.zst) |
| u000489 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055558Z-5178](../xterm-525/pairs/2026-11-18T055558Z-5178.tar.zst) |
| u000488 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055532Z-9487](../xterm-525/pairs/2026-11-18T055532Z-9487.tar.zst) |
| u000301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-18T055507Z-43d3](../xterm-525/pairs/2026-11-18T055507Z-43d3.tar.zst) |
| u000061-000301-000308 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T055442Z-578d](../xterm-525/pairs/2026-11-18T055442Z-578d.tar.zst) |
| latin-combining-acute <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T055415Z-2f92](../xterm-525/pairs/2026-11-18T055415Z-2f92.tar.zst) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <img src="../media/4b/4be05d7fb4ca82dbdf32dbcac44ebc7fd0d293129be5bdab7388dc99ede3fd6f.png" alt="Captured terminal output" width="240"> | [2026-11-18T061546Z-dc6d](../xterm-525/pairs/2026-11-18T061546Z-dc6d.tar.zst) |
| u01f44d-01f3fb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-18T061519Z-0fbf](../xterm-525/pairs/2026-11-18T061519Z-0fbf.tar.zst) |
| u01f3ff <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T061454Z-bc48](../xterm-525/pairs/2026-11-18T061454Z-bc48.tar.zst) |
| u01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T061428Z-c023](../xterm-525/pairs/2026-11-18T061428Z-c023.tar.zst) |
| u000041-01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-18T061402Z-8b55](../xterm-525/pairs/2026-11-18T061402Z-8b55.tar.zst) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 | <img src="../media/c9/c9aed09693df8935207e1795e4fb401bf310723d47669a734127f43c5611d3f0.png" alt="Captured terminal output" width="240"> | [2026-11-18T074709Z-f240](../xterm-525/pairs/2026-11-18T074709Z-f240.tar.zst) |
| u01f7ff <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074644Z-c924](../xterm-525/pairs/2026-11-18T074644Z-c924.tar.zst) |
| u01f7f1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074618Z-7673](../xterm-525/pairs/2026-11-18T074618Z-7673.tar.zst) |
| u01f67f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074552Z-7daf](../xterm-525/pairs/2026-11-18T074552Z-7daf.tar.zst) |
| u01f3cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074526Z-e937](../xterm-525/pairs/2026-11-18T074526Z-e937.tar.zst) |
| u01f18d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074330Z-7830](../xterm-525/pairs/2026-11-18T074330Z-7830.tar.zst) |
| u01f093 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074233Z-56b1](../xterm-525/pairs/2026-11-18T074233Z-56b1.tar.zst) |
| u01e12c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074206Z-0131](../xterm-525/pairs/2026-11-18T074206Z-0131.tar.zst) |
| u01d74e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074140Z-cdfc](../xterm-525/pairs/2026-11-18T074140Z-cdfc.tar.zst) |
| u01cec0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074115Z-fec0](../xterm-525/pairs/2026-11-18T074115Z-fec0.tar.zst) |
| u016800 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074049Z-e239](../xterm-525/pairs/2026-11-18T074049Z-e239.tar.zst) |
| u016100 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074023Z-8edc](../xterm-525/pairs/2026-11-18T074023Z-8edc.tar.zst) |
| u012550 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073957Z-d69c](../xterm-525/pairs/2026-11-18T073957Z-d69c.tar.zst) |
| u01247f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073931Z-9516](../xterm-525/pairs/2026-11-18T073931Z-9516.tar.zst) |
| u011a83 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073904Z-6dae](../xterm-525/pairs/2026-11-18T073904Z-6dae.tar.zst) |
| u011172 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073837Z-34a2](../xterm-525/pairs/2026-11-18T073837Z-34a2.tar.zst) |
| u010ec9 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073810Z-eb9d](../xterm-525/pairs/2026-11-18T073810Z-eb9d.tar.zst) |
| u00ffee <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073742Z-5649](../xterm-525/pairs/2026-11-18T073742Z-5649.tar.zst) |
| u00ffed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073714Z-7237](../xterm-525/pairs/2026-11-18T073714Z-7237.tar.zst) |
| u00ffe8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073647Z-d04b](../xterm-525/pairs/2026-11-18T073647Z-d04b.tar.zst) |
| u00ffda <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073620Z-503f](../xterm-525/pairs/2026-11-18T073620Z-503f.tar.zst) |
| u00ffd7 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073552Z-6b07](../xterm-525/pairs/2026-11-18T073552Z-6b07.tar.zst) |
| u00ffd2 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073526Z-c471](../xterm-525/pairs/2026-11-18T073526Z-c471.tar.zst) |
| u00ff9f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073459Z-166d](../xterm-525/pairs/2026-11-18T073459Z-166d.tar.zst) |
| u00ff71 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073433Z-43ec](../xterm-525/pairs/2026-11-18T073433Z-43ec.tar.zst) |
| u00ff6f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073408Z-0d7e](../xterm-525/pairs/2026-11-18T073408Z-0d7e.tar.zst) |
| u00ff66 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073342Z-29c3](../xterm-525/pairs/2026-11-18T073342Z-29c3.tar.zst) |
| u00ff64 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073316Z-e685](../xterm-525/pairs/2026-11-18T073316Z-e685.tar.zst) |
| u00abd0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073251Z-fa02](../xterm-525/pairs/2026-11-18T073251Z-fa02.tar.zst) |
| u00ab6c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073225Z-5bd8](../xterm-525/pairs/2026-11-18T073225Z-5bd8.tar.zst) |
| u00a7dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073200Z-a23e](../xterm-525/pairs/2026-11-18T073200Z-a23e.tar.zst) |
| u002986 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073133Z-d2ed](../xterm-525/pairs/2026-11-18T073133Z-d2ed.tar.zst) |
| u0027ed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073106Z-3ee6](../xterm-525/pairs/2026-11-18T073106Z-3ee6.tar.zst) |
| u0027e8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T073039Z-ff55](../xterm-525/pairs/2026-11-18T073039Z-ff55.tar.zst) |
| u00270d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072942Z-1223](../xterm-525/pairs/2026-11-18T072942Z-1223.tar.zst) |
| u002642 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072914Z-f01a](../xterm-525/pairs/2026-11-18T072914Z-f01a.tar.zst) |
| u0025cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072847Z-d639](../xterm-525/pairs/2026-11-18T072847Z-d639.tar.zst) |
| u0025c1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072819Z-1420](../xterm-525/pairs/2026-11-18T072819Z-1420.tar.zst) |
| u002596 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072751Z-d223](../xterm-525/pairs/2026-11-18T072751Z-d223.tar.zst) |
| u00249c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072724Z-5750](../xterm-525/pairs/2026-11-18T072724Z-5750.tar.zst) |
| u002206 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072659Z-9a0e](../xterm-525/pairs/2026-11-18T072659Z-9a0e.tar.zst) |
| u002135 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072633Z-e9bb](../xterm-525/pairs/2026-11-18T072633Z-e9bb.tar.zst) |
| u0020c4 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072608Z-f919](../xterm-525/pairs/2026-11-18T072608Z-f919.tar.zst) |
| u002033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072542Z-fa56](../xterm-525/pairs/2026-11-18T072542Z-fa56.tar.zst) |
| u00201d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072516Z-5f09](../xterm-525/pairs/2026-11-18T072516Z-5f09.tar.zst) |
| u001b33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072348Z-a2a8](../xterm-525/pairs/2026-11-18T072348Z-a2a8.tar.zst) |
| u001a4c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072321Z-0c18](../xterm-525/pairs/2026-11-18T072321Z-0c18.tar.zst) |
| u00108e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072253Z-9c4e](../xterm-525/pairs/2026-11-18T072253Z-9c4e.tar.zst) |
| u000e45 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072227Z-c65d](../xterm-525/pairs/2026-11-18T072227Z-c65d.tar.zst) |
| u000db3 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072201Z-14b1](../xterm-525/pairs/2026-11-18T072201Z-14b1.tar.zst) |
| u000a36 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072135Z-0bd0](../xterm-525/pairs/2026-11-18T072135Z-0bd0.tar.zst) |
| u000a33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T072109Z-6602](../xterm-525/pairs/2026-11-18T072109Z-6602.tar.zst) |
| u000a2a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071942Z-55da](../xterm-525/pairs/2026-11-18T071942Z-55da.tar.zst) |
| u0009dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071915Z-a2da](../xterm-525/pairs/2026-11-18T071915Z-a2da.tar.zst) |
| u00058c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071848Z-7d28](../xterm-525/pairs/2026-11-18T071848Z-7d28.tar.zst) |
| u0003b1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071820Z-0130](../xterm-525/pairs/2026-11-18T071820Z-0130.tar.zst) |
| u0001cd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071755Z-18a9](../xterm-525/pairs/2026-11-18T071755Z-18a9.tar.zst) |
| u000142 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071729Z-9438](../xterm-525/pairs/2026-11-18T071729Z-9438.tar.zst) |
| u0000b8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071702Z-250e](../xterm-525/pairs/2026-11-18T071702Z-250e.tar.zst) |
| u0000b0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071636Z-6eac](../xterm-525/pairs/2026-11-18T071636Z-6eac.tar.zst) |
| u0000aa <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071611Z-ffe6](../xterm-525/pairs/2026-11-18T071611Z-ffe6.tar.zst) |
| u0000a0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071545Z-6d0e](../xterm-525/pairs/2026-11-18T071545Z-6d0e.tar.zst) |
| u00007e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071519Z-1d21](../xterm-525/pairs/2026-11-18T071519Z-1d21.tar.zst) |
| u00007d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071453Z-93f4](../xterm-525/pairs/2026-11-18T071453Z-93f4.tar.zst) |
| u00007c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071428Z-5249](../xterm-525/pairs/2026-11-18T071428Z-5249.tar.zst) |
| u00007b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071400Z-6cd8](../xterm-525/pairs/2026-11-18T071400Z-6cd8.tar.zst) |
| u00007a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071334Z-e1ec](../xterm-525/pairs/2026-11-18T071334Z-e1ec.tar.zst) |
| u000079 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071310Z-4dd6](../xterm-525/pairs/2026-11-18T071310Z-4dd6.tar.zst) |
| u000078 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071246Z-5c65](../xterm-525/pairs/2026-11-18T071246Z-5c65.tar.zst) |
| u000077 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071222Z-67a9](../xterm-525/pairs/2026-11-18T071222Z-67a9.tar.zst) |
| u000076 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071157Z-5c42](../xterm-525/pairs/2026-11-18T071157Z-5c42.tar.zst) |
| u000075 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071133Z-a9ae](../xterm-525/pairs/2026-11-18T071133Z-a9ae.tar.zst) |
| u000074 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071108Z-b1ca](../xterm-525/pairs/2026-11-18T071108Z-b1ca.tar.zst) |
| u000073 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071043Z-ebf2](../xterm-525/pairs/2026-11-18T071043Z-ebf2.tar.zst) |
| u000072 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T071020Z-7346](../xterm-525/pairs/2026-11-18T071020Z-7346.tar.zst) |
| u000071 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065805Z-239a](../xterm-525/pairs/2026-11-18T065805Z-239a.tar.zst) |
| u000070 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065740Z-ca75](../xterm-525/pairs/2026-11-18T065740Z-ca75.tar.zst) |
| u00006f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065714Z-d57a](../xterm-525/pairs/2026-11-18T065714Z-d57a.tar.zst) |
| u00006e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065649Z-c9e5](../xterm-525/pairs/2026-11-18T065649Z-c9e5.tar.zst) |
| u00006d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065623Z-d552](../xterm-525/pairs/2026-11-18T065623Z-d552.tar.zst) |
| u00006c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065557Z-27ec](../xterm-525/pairs/2026-11-18T065557Z-27ec.tar.zst) |
| u00006b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065531Z-57a1](../xterm-525/pairs/2026-11-18T065531Z-57a1.tar.zst) |
| u00006a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065505Z-dbd9](../xterm-525/pairs/2026-11-18T065505Z-dbd9.tar.zst) |
| u000069 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065439Z-850d](../xterm-525/pairs/2026-11-18T065439Z-850d.tar.zst) |
| u000068 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065414Z-0658](../xterm-525/pairs/2026-11-18T065414Z-0658.tar.zst) |
| u000067 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065348Z-b065](../xterm-525/pairs/2026-11-18T065348Z-b065.tar.zst) |
| u000066 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065323Z-6ff2](../xterm-525/pairs/2026-11-18T065323Z-6ff2.tar.zst) |
| u000065 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065257Z-c8be](../xterm-525/pairs/2026-11-18T065257Z-c8be.tar.zst) |
| u000064 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065230Z-acdb](../xterm-525/pairs/2026-11-18T065230Z-acdb.tar.zst) |
| u000063 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065204Z-32ff](../xterm-525/pairs/2026-11-18T065204Z-32ff.tar.zst) |
| u000062 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065139Z-0b6f](../xterm-525/pairs/2026-11-18T065139Z-0b6f.tar.zst) |
| u000061 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065114Z-55d6](../xterm-525/pairs/2026-11-18T065114Z-55d6.tar.zst) |
| u000060 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065049Z-7dea](../xterm-525/pairs/2026-11-18T065049Z-7dea.tar.zst) |
| u00005f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T065023Z-410c](../xterm-525/pairs/2026-11-18T065023Z-410c.tar.zst) |
| u00005e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064958Z-a1af](../xterm-525/pairs/2026-11-18T064958Z-a1af.tar.zst) |
| u00005d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064932Z-53cd](../xterm-525/pairs/2026-11-18T064932Z-53cd.tar.zst) |
| u00005c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064906Z-5685](../xterm-525/pairs/2026-11-18T064906Z-5685.tar.zst) |
| u00005b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064810Z-a00c](../xterm-525/pairs/2026-11-18T064810Z-a00c.tar.zst) |
| u00005a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064742Z-2097](../xterm-525/pairs/2026-11-18T064742Z-2097.tar.zst) |
| u000059 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064715Z-a4d0](../xterm-525/pairs/2026-11-18T064715Z-a4d0.tar.zst) |
| u000058 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064648Z-3606](../xterm-525/pairs/2026-11-18T064648Z-3606.tar.zst) |
| u000057 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064622Z-3d6b](../xterm-525/pairs/2026-11-18T064622Z-3d6b.tar.zst) |
| u000056 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064555Z-eb5a](../xterm-525/pairs/2026-11-18T064555Z-eb5a.tar.zst) |
| u000055 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064528Z-47cf](../xterm-525/pairs/2026-11-18T064528Z-47cf.tar.zst) |
| u000054 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064503Z-64fe](../xterm-525/pairs/2026-11-18T064503Z-64fe.tar.zst) |
| u000053 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064438Z-906c](../xterm-525/pairs/2026-11-18T064438Z-906c.tar.zst) |
| u000052 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064413Z-b29f](../xterm-525/pairs/2026-11-18T064413Z-b29f.tar.zst) |
| u000051 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064347Z-41b9](../xterm-525/pairs/2026-11-18T064347Z-41b9.tar.zst) |
| u000050 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064322Z-f89d](../xterm-525/pairs/2026-11-18T064322Z-f89d.tar.zst) |
| u00004f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064256Z-a68e](../xterm-525/pairs/2026-11-18T064256Z-a68e.tar.zst) |
| u00004e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064231Z-9091](../xterm-525/pairs/2026-11-18T064231Z-9091.tar.zst) |
| u00004d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064206Z-753d](../xterm-525/pairs/2026-11-18T064206Z-753d.tar.zst) |
| u00004c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064140Z-10e5](../xterm-525/pairs/2026-11-18T064140Z-10e5.tar.zst) |
| u00004b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T064115Z-1c28](../xterm-525/pairs/2026-11-18T064115Z-1c28.tar.zst) |
| u00004a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063947Z-395e](../xterm-525/pairs/2026-11-18T063947Z-395e.tar.zst) |
| u000049 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063918Z-4ddd](../xterm-525/pairs/2026-11-18T063918Z-4ddd.tar.zst) |
| u000048 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063850Z-41f4](../xterm-525/pairs/2026-11-18T063850Z-41f4.tar.zst) |
| u000047 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063822Z-321b](../xterm-525/pairs/2026-11-18T063822Z-321b.tar.zst) |
| u000046 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063755Z-bb0b](../xterm-525/pairs/2026-11-18T063755Z-bb0b.tar.zst) |
| u000045 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063729Z-8874](../xterm-525/pairs/2026-11-18T063729Z-8874.tar.zst) |
| u000044 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063702Z-4798](../xterm-525/pairs/2026-11-18T063702Z-4798.tar.zst) |
| u000043 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063635Z-032e](../xterm-525/pairs/2026-11-18T063635Z-032e.tar.zst) |
| u000042 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063608Z-7938](../xterm-525/pairs/2026-11-18T063608Z-7938.tar.zst) |
| u000041 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063541Z-e7c7](../xterm-525/pairs/2026-11-18T063541Z-e7c7.tar.zst) |
| u000040 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063514Z-dfa6](../xterm-525/pairs/2026-11-18T063514Z-dfa6.tar.zst) |
| u00003f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063448Z-9585](../xterm-525/pairs/2026-11-18T063448Z-9585.tar.zst) |
| u00003e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063422Z-f3ce](../xterm-525/pairs/2026-11-18T063422Z-f3ce.tar.zst) |
| u00003d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063357Z-284f](../xterm-525/pairs/2026-11-18T063357Z-284f.tar.zst) |
| u00003c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063331Z-32fc](../xterm-525/pairs/2026-11-18T063331Z-32fc.tar.zst) |
| u00003b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063305Z-960d](../xterm-525/pairs/2026-11-18T063305Z-960d.tar.zst) |
| u00003a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063240Z-ef89](../xterm-525/pairs/2026-11-18T063240Z-ef89.tar.zst) |
| u000039 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063143Z-481d](../xterm-525/pairs/2026-11-18T063143Z-481d.tar.zst) |
| u000038 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063114Z-2cc6](../xterm-525/pairs/2026-11-18T063114Z-2cc6.tar.zst) |
| u000037 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063045Z-f566](../xterm-525/pairs/2026-11-18T063045Z-f566.tar.zst) |
| u000036 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T063015Z-7d98](../xterm-525/pairs/2026-11-18T063015Z-7d98.tar.zst) |
| u000035 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062917Z-4646](../xterm-525/pairs/2026-11-18T062917Z-4646.tar.zst) |
| u000034 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062849Z-ba62](../xterm-525/pairs/2026-11-18T062849Z-ba62.tar.zst) |
| u000033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062722Z-7898](../xterm-525/pairs/2026-11-18T062722Z-7898.tar.zst) |
| u000032 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062654Z-747b](../xterm-525/pairs/2026-11-18T062654Z-747b.tar.zst) |
| u000031 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062626Z-8ca6](../xterm-525/pairs/2026-11-18T062626Z-8ca6.tar.zst) |
| u000030 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062559Z-28a3](../xterm-525/pairs/2026-11-18T062559Z-28a3.tar.zst) |
| u00002f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062502Z-1734](../xterm-525/pairs/2026-11-18T062502Z-1734.tar.zst) |
| u00002e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062434Z-2b21](../xterm-525/pairs/2026-11-18T062434Z-2b21.tar.zst) |
| u00002d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062405Z-7d83](../xterm-525/pairs/2026-11-18T062405Z-7d83.tar.zst) |
| u00002c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062337Z-b86a](../xterm-525/pairs/2026-11-18T062337Z-b86a.tar.zst) |
| u00002b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062310Z-4a0c](../xterm-525/pairs/2026-11-18T062310Z-4a0c.tar.zst) |
| u00002a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062244Z-8c5e](../xterm-525/pairs/2026-11-18T062244Z-8c5e.tar.zst) |
| u000029 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062148Z-3af9](../xterm-525/pairs/2026-11-18T062148Z-3af9.tar.zst) |
| u000028 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062121Z-5148](../xterm-525/pairs/2026-11-18T062121Z-5148.tar.zst) |
| u000027 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T062054Z-4c75](../xterm-525/pairs/2026-11-18T062054Z-4c75.tar.zst) |
| u000026 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T061927Z-5d57](../xterm-525/pairs/2026-11-18T061927Z-5d57.tar.zst) |
| u000025 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T061858Z-df1e](../xterm-525/pairs/2026-11-18T061858Z-df1e.tar.zst) |
| u000024 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T061803Z-632f](../xterm-525/pairs/2026-11-18T061803Z-632f.tar.zst) |
| u000023 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T061734Z-0b73](../xterm-525/pairs/2026-11-18T061734Z-0b73.tar.zst) |
| u000022 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T061706Z-888a](../xterm-525/pairs/2026-11-18T061706Z-888a.tar.zst) |
| u000021 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T061640Z-a5a2](../xterm-525/pairs/2026-11-18T061640Z-a5a2.tar.zst) |
| u000020 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T061613Z-3331](../xterm-525/pairs/2026-11-18T061613Z-3331.tar.zst) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/1e/1eabd71bd7e35009ea168bd91c3b1fa8137837db76a801f9840302b0aebe4be4.png" alt="Captured terminal output" width="240"> | [2026-11-18T074948Z-4d46](../xterm-525/pairs/2026-11-18T074948Z-4d46.tar.zst) |
| u01f1ff <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074921Z-8b85](../xterm-525/pairs/2026-11-18T074921Z-8b85.tar.zst) |
| u01f1e6-01f1e7-01f1e8-01f1e9 <sub>draft</sub> | pass ×2 | Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-18T074855Z-c757](../xterm-525/pairs/2026-11-18T074855Z-c757.tar.zst) |
| u01f1e6-01f1e7-01f1e8 <sub>draft</sub> | fail ×2 | expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-18T074829Z-c334](../xterm-525/pairs/2026-11-18T074829Z-c334.tar.zst) |
| u01f1e6-01f1e7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T074803Z-eb64](../xterm-525/pairs/2026-11-18T074803Z-eb64.tar.zst) |
| u01f1e6 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T074738Z-1103](../xterm-525/pairs/2026-11-18T074738Z-1103.tar.zst) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 | <img src="../media/c5/c555bbef236958d936efaf7516d7874370e50d939e7e804a8ee074eb999581ba.png" alt="Captured terminal output" width="240"> | [2026-11-18T075716Z-5c6b](../xterm-525/pairs/2026-11-18T075716Z-5c6b.tar.zst) |
| u0119d1 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075651Z-dfd7](../xterm-525/pairs/2026-11-18T075651Z-dfd7.tar.zst) |
| u0116b6 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075625Z-e1f0](../xterm-525/pairs/2026-11-18T075625Z-e1f0.tar.zst) |
| u0110b7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075600Z-4f19](../xterm-525/pairs/2026-11-18T075600Z-4f19.tar.zst) |
| u011082 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075535Z-4b10](../xterm-525/pairs/2026-11-18T075535Z-4b10.tar.zst) |
| u011002 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075509Z-afa3](../xterm-525/pairs/2026-11-18T075509Z-afa3.tar.zst) |
| u00abe9 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075444Z-a527](../xterm-525/pairs/2026-11-18T075444Z-a527.tar.zst) |
| u00aaee <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075419Z-3c16](../xterm-525/pairs/2026-11-18T075419Z-3c16.tar.zst) |
| u00a952 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075354Z-203e](../xterm-525/pairs/2026-11-18T075354Z-203e.tar.zst) |
| u001ba7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075329Z-04b3](../xterm-525/pairs/2026-11-18T075329Z-04b3.tar.zst) |
| u00102c <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075304Z-cce4](../xterm-525/pairs/2026-11-18T075304Z-cce4.tar.zst) |
| u000d02 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075138Z-3b10](../xterm-525/pairs/2026-11-18T075138Z-3b10.tar.zst) |
| u000c44 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075041Z-8dc3](../xterm-525/pairs/2026-11-18T075041Z-8dc3.tar.zst) |
| u00093b <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075015Z-2c95](../xterm-525/pairs/2026-11-18T075015Z-2c95.tar.zst) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · u01f600-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T075928Z-d94c](../xterm-525/pairs/2026-11-18T075928Z-d94c.tar.zst) |
| u002764-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075900Z-4dc1](../xterm-525/pairs/2026-11-18T075900Z-4dc1.tar.zst) |
| u00263a-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075835Z-609e](../xterm-525/pairs/2026-11-18T075835Z-609e.tar.zst) |
| u00231a-00fe0e <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T075809Z-8d39](../xterm-525/pairs/2026-11-18T075809Z-8d39.tar.zst) |
| u000041-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075743Z-d0e4](../xterm-525/pairs/2026-11-18T075743Z-d0e4.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 | <img src="../media/9b/9bac11ba6169ae69730ea9cdcc07bd5f42dc8442271366c0a5fce904a597debc.png" alt="Captured terminal output" width="240"> | [2026-11-16T202135Z-1a05](../xterm-525/pairs/2026-11-16T202135Z-1a05.tar.zst) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 | <img src="../media/04/043a25b3b0b3b483f502f84c8caa444459cbb094966f3ca06b649fe5c88e2cd8.png" alt="Captured terminal output" width="240"> | [2026-11-18T080205Z-216d](../xterm-525/pairs/2026-11-18T080205Z-216d.tar.zst) |
| u01f600-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080139Z-a2ab](../xterm-525/pairs/2026-11-18T080139Z-a2ab.tar.zst) |
| u002764-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T080113Z-fb7e](../xterm-525/pairs/2026-11-18T080113Z-fb7e.tar.zst) |
| u00263a-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T080047Z-5728](../xterm-525/pairs/2026-11-18T080047Z-5728.tar.zst) |
| u00231a-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080021Z-4745](../xterm-525/pairs/2026-11-18T080021Z-4745.tar.zst) |
| u000041-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T075955Z-8c0e](../xterm-525/pairs/2026-11-18T075955Z-8c0e.tar.zst) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/a7/a7d6bb830534396a182630bdbd13bc72ab0052eb5d658746eecbb6c516cb2fad.png" alt="Captured terminal output" width="240"> | [2026-11-18T083124Z-0ad9](../xterm-525/pairs/2026-11-18T083124Z-0ad9.tar.zst) |
| u01fafa <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T083009Z-818d](../xterm-525/pairs/2026-11-18T083009Z-818d.tar.zst) |
| u01faf9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T082930Z-0920](../xterm-525/pairs/2026-11-18T082930Z-0920.tar.zst) |
| u01faeb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T082850Z-f217](../xterm-525/pairs/2026-11-18T082850Z-f217.tar.zst) |
| u01fae8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T082659Z-fd76](../xterm-525/pairs/2026-11-18T082659Z-fd76.tar.zst) |
| u01fadd <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T082608Z-06f8](../xterm-525/pairs/2026-11-18T082608Z-06f8.tar.zst) |
| u01facc <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T082524Z-ba87](../xterm-525/pairs/2026-11-18T082524Z-ba87.tar.zst) |
| u01fa8d <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T082444Z-b377](../xterm-525/pairs/2026-11-18T082444Z-b377.tar.zst) |
| u01fa8c <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T082404Z-54b9](../xterm-525/pairs/2026-11-18T082404Z-54b9.tar.zst) |
| u01fa8b <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T082323Z-7c77](../xterm-525/pairs/2026-11-18T082323Z-7c77.tar.zst) |
| u01f9b9 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T082243Z-2bb1](../xterm-525/pairs/2026-11-18T082243Z-2bb1.tar.zst) |
| u01f945 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T082204Z-c308](../xterm-525/pairs/2026-11-18T082204Z-c308.tar.zst) |
| u01f939 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T082124Z-ec1b](../xterm-525/pairs/2026-11-18T082124Z-ec1b.tar.zst) |
| u01f919 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T082045Z-e37a](../xterm-525/pairs/2026-11-18T082045Z-e37a.tar.zst) |
| u01f6d9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T082004Z-d9c3](../xterm-525/pairs/2026-11-18T082004Z-d9c3.tar.zst) |
| u01f6d8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081922Z-aa23](../xterm-525/pairs/2026-11-18T081922Z-aa23.tar.zst) |
| u01f6b4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081840Z-9baa](../xterm-525/pairs/2026-11-18T081840Z-9baa.tar.zst) |
| u01f6a3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081802Z-073c](../xterm-525/pairs/2026-11-18T081802Z-073c.tar.zst) |
| u01f645 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081724Z-1a47](../xterm-525/pairs/2026-11-18T081724Z-1a47.tar.zst) |
| u01f595 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081644Z-ccc1](../xterm-525/pairs/2026-11-18T081644Z-ccc1.tar.zst) |
| u01f54b <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081603Z-18da](../xterm-525/pairs/2026-11-18T081603Z-18da.tar.zst) |
| u01f48f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081525Z-6335](../xterm-525/pairs/2026-11-18T081525Z-6335.tar.zst) |
| u01f3c7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081446Z-6a7b](../xterm-525/pairs/2026-11-18T081446Z-6a7b.tar.zst) |
| u01f3c4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081408Z-e41a](../xterm-525/pairs/2026-11-18T081408Z-e41a.tar.zst) |
| u01f248 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081330Z-0b31](../xterm-525/pairs/2026-11-18T081330Z-0b31.tar.zst) |
| u01d300 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081253Z-381c](../xterm-525/pairs/2026-11-18T081253Z-381c.tar.zst) |
| u01aff5 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081217Z-a3af](../xterm-525/pairs/2026-11-18T081217Z-a3af.tar.zst) |
| u01aff0 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081141Z-e038](../xterm-525/pairs/2026-11-18T081141Z-e038.tar.zst) |
| u018d80 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081101Z-c766](../xterm-525/pairs/2026-11-18T081101Z-c766.tar.zst) |
| u00ffe6 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T081030Z-8b5b](../xterm-525/pairs/2026-11-18T081030Z-8b5b.tar.zst) |
| u00ffe3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080902Z-f938](../xterm-525/pairs/2026-11-18T080902Z-f938.tar.zst) |
| u00ffe2 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080831Z-658a](../xterm-525/pairs/2026-11-18T080831Z-658a.tar.zst) |
| u00ff5d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080759Z-4e41](../xterm-525/pairs/2026-11-18T080759Z-4e41.tar.zst) |
| u00ff5c <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080717Z-4258](../xterm-525/pairs/2026-11-18T080717Z-4258.tar.zst) |
| u00ff5a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080649Z-0666](../xterm-525/pairs/2026-11-18T080649Z-0666.tar.zst) |
| u00ff41 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080624Z-3673](../xterm-525/pairs/2026-11-18T080624Z-3673.tar.zst) |
| u00ff3d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080558Z-ce1a](../xterm-525/pairs/2026-11-18T080558Z-ce1a.tar.zst) |
| u00ff21 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080532Z-f8cc](../xterm-525/pairs/2026-11-18T080532Z-f8cc.tar.zst) |
| u00ff1f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080506Z-825b](../xterm-525/pairs/2026-11-18T080506Z-825b.tar.zst) |
| u00ff0d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080441Z-be83](../xterm-525/pairs/2026-11-18T080441Z-be83.tar.zst) |
| u00ff05 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080416Z-f96b](../xterm-525/pairs/2026-11-18T080416Z-f96b.tar.zst) |
| u00a016 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080350Z-f4fa](../xterm-525/pairs/2026-11-18T080350Z-f4fa.tar.zst) |
| u0031ef <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080324Z-62c7](../xterm-525/pairs/2026-11-18T080324Z-62c7.tar.zst) |
| u003015 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080259Z-449f](../xterm-525/pairs/2026-11-18T080259Z-449f.tar.zst) |
| u00274e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T080233Z-d8b6](../xterm-525/pairs/2026-11-18T080233Z-d8b6.tar.zst) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <img src="../media/d5/d51dac6931a676864bc76f2f594adbec49fd193b1541d7b624e439a4def66951.png" alt="Captured terminal output" width="240"> | [2026-11-18T083259Z-2ee5](../xterm-525/pairs/2026-11-18T083259Z-2ee5.tar.zst) |
| u01f469-00200d-01f4bb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-18T083214Z-3400](../xterm-525/pairs/2026-11-18T083214Z-3400.tar.zst) |
