# xterm-220-udk--wcwidth-spec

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
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 | <img src="../media/51/512e9df6646e8232836e9bc58d43c70a6ef22462ba6017cb00dd772166a66bae.png" alt="Captured terminal output" width="240"> | [2026-11-17T191609Z-d092](../xterm-220-udk/pairs/2026-11-17T191609Z-d092.tar.zst) |
| u0000ad <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T191546Z-5ae2](../xterm-220-udk/pairs/2026-11-17T191546Z-5ae2.tar.zst) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/76/760d25196dfee64d8b1767974ab19145b33867f92bd7c25f6d2112b809709cf0.png" alt="Captured terminal output" width="240"> | [2026-11-17T191833Z-d184](../xterm-220-udk/pairs/2026-11-17T191833Z-d184.tar.zst) |
| u00d7b0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T191808Z-915c](../xterm-220-udk/pairs/2026-11-17T191808Z-915c.tar.zst) |
| u0011ff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T191745Z-cb82](../xterm-220-udk/pairs/2026-11-17T191745Z-cb82.tar.zst) |
| u001160 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T191722Z-99b5](../xterm-220-udk/pairs/2026-11-17T191722Z-99b5.tar.zst) |
| u00115f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T191658Z-60fa](../xterm-220-udk/pairs/2026-11-17T191658Z-60fa.tar.zst) |
| u001100-001161-0011a8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T191635Z-3da3](../xterm-220-udk/pairs/2026-11-17T191635Z-3da3.tar.zst) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/c2/c214460a154ab85e8d8de1295003f4be5131a46033cab25d9e028478b42c4b24.png" alt="Captured terminal output" width="240"> | [2026-11-17T192207Z-ac18](../xterm-220-udk/pairs/2026-11-17T192207Z-ac18.tar.zst) |
| u000d9a-000dca-000d9a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T192143Z-fdfd](../xterm-220-udk/pairs/2026-11-17T192143Z-fdfd.tar.zst) |
| u000c95-000ccd-000c95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T192119Z-5e68](../xterm-220-udk/pairs/2026-11-17T192119Z-5e68.tar.zst) |
| u000b95-000bcd-000b95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T192056Z-3565](../xterm-220-udk/pairs/2026-11-17T192056Z-3565.tar.zst) |
| u000915-00094d-00200c-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T192032Z-7ded](../xterm-220-udk/pairs/2026-11-17T192032Z-7ded.tar.zst) |
| u000915-00094d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T192009Z-4050](../xterm-220-udk/pairs/2026-11-17T192009Z-4050.tar.zst) |
| u000915-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T191945Z-ab41](../xterm-220-udk/pairs/2026-11-17T191945Z-ab41.tar.zst) |
| u000915-00093c-00094d-00200d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T191921Z-f808](../xterm-220-udk/pairs/2026-11-17T191921Z-f808.tar.zst) |
| u000915-00093c-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T191858Z-6fc0](../xterm-220-udk/pairs/2026-11-17T191858Z-6fc0.tar.zst) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 | <img src="../media/62/62528d48ad4ff71080733969e5a27a7c5252ba160249bbf6e4399d5ede06ac03.png" alt="Captured terminal output" width="240"> | [2026-11-17T193820Z-9f85](../xterm-220-udk/pairs/2026-11-17T193820Z-9f85.tar.zst) |
| u01e08f <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193755Z-3ffd](../xterm-220-udk/pairs/2026-11-17T193755Z-3ffd.tar.zst) |
| u01da3b <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193730Z-64bf](../xterm-220-udk/pairs/2026-11-17T193730Z-64bf.tar.zst) |
| u011df0 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T193705Z-4e1e](../xterm-220-udk/pairs/2026-11-17T193705Z-4e1e.tar.zst) |
| u011cb2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193640Z-15db](../xterm-220-udk/pairs/2026-11-17T193640Z-15db.tar.zst) |
| u011839 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193616Z-45bb](../xterm-220-udk/pairs/2026-11-17T193616Z-45bb.tar.zst) |
| u0114c2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193551Z-3565](../xterm-220-udk/pairs/2026-11-17T193551Z-3565.tar.zst) |
| u011442 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193526Z-3133](../xterm-220-udk/pairs/2026-11-17T193526Z-3133.tar.zst) |
| u011301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193502Z-16ea](../xterm-220-udk/pairs/2026-11-17T193502Z-16ea.tar.zst) |
| u0110b9 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193438Z-8a34](../xterm-220-udk/pairs/2026-11-17T193438Z-8a34.tar.zst) |
| u011046 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193414Z-1f5b](../xterm-220-udk/pairs/2026-11-17T193414Z-1f5b.tar.zst) |
| u010a06 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193350Z-4eec](../xterm-220-udk/pairs/2026-11-17T193350Z-4eec.tar.zst) |
| u00a8c4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193327Z-5e4e](../xterm-220-udk/pairs/2026-11-17T193327Z-5e4e.tar.zst) |
| u00a672 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193302Z-2858](../xterm-220-udk/pairs/2026-11-17T193302Z-2858.tar.zst) |
| u00a670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193239Z-fc09](../xterm-220-udk/pairs/2026-11-17T193239Z-fc09.tar.zst) |
| u0020e4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193215Z-0c8c](../xterm-220-udk/pairs/2026-11-17T193215Z-0c8c.tar.zst) |
| u0020e2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193152Z-a11d](../xterm-220-udk/pairs/2026-11-17T193152Z-a11d.tar.zst) |
| u0020e0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193128Z-6914](../xterm-220-udk/pairs/2026-11-17T193128Z-6914.tar.zst) |
| u0020dd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193103Z-1caf](../xterm-220-udk/pairs/2026-11-17T193103Z-1caf.tar.zst) |
| u001dff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193038Z-1c02](../xterm-220-udk/pairs/2026-11-17T193038Z-1c02.tar.zst) |
| u001b73 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T193013Z-b9d2](../xterm-220-udk/pairs/2026-11-17T193013Z-b9d2.tar.zst) |
| u001aec <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T192948Z-9749](../xterm-220-udk/pairs/2026-11-17T192948Z-9749.tar.zst) |
| u001ade <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T192923Z-4dd2](../xterm-220-udk/pairs/2026-11-17T192923Z-4dd2.tar.zst) |
| u001abe <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192858Z-7b70](../xterm-220-udk/pairs/2026-11-17T192858Z-7b70.tar.zst) |
| u001752 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192833Z-d109](../xterm-220-udk/pairs/2026-11-17T192833Z-d109.tar.zst) |
| u001086 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192808Z-a774](../xterm-220-udk/pairs/2026-11-17T192808Z-a774.tar.zst) |
| u001074 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192743Z-cfee](../xterm-220-udk/pairs/2026-11-17T192743Z-cfee.tar.zst) |
| u000d4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192718Z-219e](../xterm-220-udk/pairs/2026-11-17T192718Z-219e.tar.zst) |
| u000d41 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192654Z-4b91](../xterm-220-udk/pairs/2026-11-17T192654Z-4b91.tar.zst) |
| u000c4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192630Z-f79b](../xterm-220-udk/pairs/2026-11-17T192630Z-f79b.tar.zst) |
| u000bcd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192607Z-c87f](../xterm-220-udk/pairs/2026-11-17T192607Z-c87f.tar.zst) |
| u000b63 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192542Z-d181](../xterm-220-udk/pairs/2026-11-17T192542Z-d181.tar.zst) |
| u000acd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192519Z-f6ac](../xterm-220-udk/pairs/2026-11-17T192519Z-f6ac.tar.zst) |
| u0009cd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192455Z-eba8](../xterm-220-udk/pairs/2026-11-17T192455Z-eba8.tar.zst) |
| u000670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192431Z-8865](../xterm-220-udk/pairs/2026-11-17T192431Z-8865.tar.zst) |
| u000489 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192407Z-cb51](../xterm-220-udk/pairs/2026-11-17T192407Z-cb51.tar.zst) |
| u000488 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192343Z-bb05](../xterm-220-udk/pairs/2026-11-17T192343Z-bb05.tar.zst) |
| u000301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T192320Z-94e0](../xterm-220-udk/pairs/2026-11-17T192320Z-94e0.tar.zst) |
| u000061-000301-000308 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T192256Z-d9a3](../xterm-220-udk/pairs/2026-11-17T192256Z-d9a3.tar.zst) |
| latin-combining-acute <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T192232Z-e449](../xterm-220-udk/pairs/2026-11-17T192232Z-e449.tar.zst) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <img src="../media/4b/4be05d7fb4ca82dbdf32dbcac44ebc7fd0d293129be5bdab7388dc99ede3fd6f.png" alt="Captured terminal output" width="240"> | [2026-11-17T194024Z-42c1](../xterm-220-udk/pairs/2026-11-17T194024Z-42c1.tar.zst) |
| u01f44d-01f3fb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T194000Z-bf87](../xterm-220-udk/pairs/2026-11-17T194000Z-bf87.tar.zst) |
| u01f3ff <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T193936Z-3ea6](../xterm-220-udk/pairs/2026-11-17T193936Z-3ea6.tar.zst) |
| u01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T193912Z-9113](../xterm-220-udk/pairs/2026-11-17T193912Z-9113.tar.zst) |
| u000041-01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-17T193846Z-32cf](../xterm-220-udk/pairs/2026-11-17T193846Z-32cf.tar.zst) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 | <img src="../media/c9/c9aed09693df8935207e1795e4fb401bf310723d47669a734127f43c5611d3f0.png" alt="Captured terminal output" width="240"> | [2026-11-17T205318Z-b01b](../xterm-220-udk/pairs/2026-11-17T205318Z-b01b.tar.zst) |
| u01f7ff <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205253Z-95a5](../xterm-220-udk/pairs/2026-11-17T205253Z-95a5.tar.zst) |
| u01f7f1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205229Z-37ee](../xterm-220-udk/pairs/2026-11-17T205229Z-37ee.tar.zst) |
| u01f67f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205204Z-494f](../xterm-220-udk/pairs/2026-11-17T205204Z-494f.tar.zst) |
| u01f3cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205140Z-791c](../xterm-220-udk/pairs/2026-11-17T205140Z-791c.tar.zst) |
| u01f18d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205115Z-80cc](../xterm-220-udk/pairs/2026-11-17T205115Z-80cc.tar.zst) |
| u01f093 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205050Z-bd57](../xterm-220-udk/pairs/2026-11-17T205050Z-bd57.tar.zst) |
| u01e12c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205025Z-f28a](../xterm-220-udk/pairs/2026-11-17T205025Z-f28a.tar.zst) |
| u01d74e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205001Z-e471](../xterm-220-udk/pairs/2026-11-17T205001Z-e471.tar.zst) |
| u01cec0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204936Z-1d63](../xterm-220-udk/pairs/2026-11-17T204936Z-1d63.tar.zst) |
| u016800 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204911Z-28a6](../xterm-220-udk/pairs/2026-11-17T204911Z-28a6.tar.zst) |
| u016100 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204846Z-dcd2](../xterm-220-udk/pairs/2026-11-17T204846Z-dcd2.tar.zst) |
| u012550 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204821Z-833c](../xterm-220-udk/pairs/2026-11-17T204821Z-833c.tar.zst) |
| u01247f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204756Z-3e67](../xterm-220-udk/pairs/2026-11-17T204756Z-3e67.tar.zst) |
| u011a83 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204731Z-0797](../xterm-220-udk/pairs/2026-11-17T204731Z-0797.tar.zst) |
| u011172 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204707Z-ee7b](../xterm-220-udk/pairs/2026-11-17T204707Z-ee7b.tar.zst) |
| u010ec9 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204643Z-3413](../xterm-220-udk/pairs/2026-11-17T204643Z-3413.tar.zst) |
| u00ffee <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204619Z-38cd](../xterm-220-udk/pairs/2026-11-17T204619Z-38cd.tar.zst) |
| u00ffed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204554Z-efed](../xterm-220-udk/pairs/2026-11-17T204554Z-efed.tar.zst) |
| u00ffe8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204530Z-a3a4](../xterm-220-udk/pairs/2026-11-17T204530Z-a3a4.tar.zst) |
| u00ffda <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204506Z-c177](../xterm-220-udk/pairs/2026-11-17T204506Z-c177.tar.zst) |
| u00ffd7 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204443Z-e460](../xterm-220-udk/pairs/2026-11-17T204443Z-e460.tar.zst) |
| u00ffd2 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204419Z-1c68](../xterm-220-udk/pairs/2026-11-17T204419Z-1c68.tar.zst) |
| u00ff9f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204354Z-0fbd](../xterm-220-udk/pairs/2026-11-17T204354Z-0fbd.tar.zst) |
| u00ff71 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204330Z-dba2](../xterm-220-udk/pairs/2026-11-17T204330Z-dba2.tar.zst) |
| u00ff6f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204306Z-0018](../xterm-220-udk/pairs/2026-11-17T204306Z-0018.tar.zst) |
| u00ff66 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204243Z-ea8e](../xterm-220-udk/pairs/2026-11-17T204243Z-ea8e.tar.zst) |
| u00ff64 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204148Z-ed65](../xterm-220-udk/pairs/2026-11-17T204148Z-ed65.tar.zst) |
| u00abd0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204120Z-cd93](../xterm-220-udk/pairs/2026-11-17T204120Z-cd93.tar.zst) |
| u00ab6c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204052Z-24af](../xterm-220-udk/pairs/2026-11-17T204052Z-24af.tar.zst) |
| u00a7dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T204025Z-98c2](../xterm-220-udk/pairs/2026-11-17T204025Z-98c2.tar.zst) |
| u002986 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203959Z-5522](../xterm-220-udk/pairs/2026-11-17T203959Z-5522.tar.zst) |
| u0027ed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203934Z-1d60](../xterm-220-udk/pairs/2026-11-17T203934Z-1d60.tar.zst) |
| u0027e8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203909Z-7608](../xterm-220-udk/pairs/2026-11-17T203909Z-7608.tar.zst) |
| u00270d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203843Z-130f](../xterm-220-udk/pairs/2026-11-17T203843Z-130f.tar.zst) |
| u002642 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203818Z-f9c0](../xterm-220-udk/pairs/2026-11-17T203818Z-f9c0.tar.zst) |
| u0025cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203752Z-4407](../xterm-220-udk/pairs/2026-11-17T203752Z-4407.tar.zst) |
| u0025c1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203728Z-8289](../xterm-220-udk/pairs/2026-11-17T203728Z-8289.tar.zst) |
| u002596 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203633Z-7050](../xterm-220-udk/pairs/2026-11-17T203633Z-7050.tar.zst) |
| u00249c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203607Z-1ade](../xterm-220-udk/pairs/2026-11-17T203607Z-1ade.tar.zst) |
| u002206 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203511Z-8b61](../xterm-220-udk/pairs/2026-11-17T203511Z-8b61.tar.zst) |
| u002135 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203446Z-35b3](../xterm-220-udk/pairs/2026-11-17T203446Z-35b3.tar.zst) |
| u0020c4 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203421Z-40e2](../xterm-220-udk/pairs/2026-11-17T203421Z-40e2.tar.zst) |
| u002033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203356Z-f8a1](../xterm-220-udk/pairs/2026-11-17T203356Z-f8a1.tar.zst) |
| u00201d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203332Z-2f21](../xterm-220-udk/pairs/2026-11-17T203332Z-2f21.tar.zst) |
| u001b33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203309Z-8cc2](../xterm-220-udk/pairs/2026-11-17T203309Z-8cc2.tar.zst) |
| u001a4c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203245Z-52c2](../xterm-220-udk/pairs/2026-11-17T203245Z-52c2.tar.zst) |
| u00108e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203221Z-8962](../xterm-220-udk/pairs/2026-11-17T203221Z-8962.tar.zst) |
| u000e45 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203157Z-7bac](../xterm-220-udk/pairs/2026-11-17T203157Z-7bac.tar.zst) |
| u000db3 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203133Z-0c59](../xterm-220-udk/pairs/2026-11-17T203133Z-0c59.tar.zst) |
| u000a36 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203109Z-7a49](../xterm-220-udk/pairs/2026-11-17T203109Z-7a49.tar.zst) |
| u000a33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203043Z-d8bc](../xterm-220-udk/pairs/2026-11-17T203043Z-d8bc.tar.zst) |
| u000a2a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T203018Z-a46c](../xterm-220-udk/pairs/2026-11-17T203018Z-a46c.tar.zst) |
| u0009dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202953Z-639f](../xterm-220-udk/pairs/2026-11-17T202953Z-639f.tar.zst) |
| u00058c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202928Z-4608](../xterm-220-udk/pairs/2026-11-17T202928Z-4608.tar.zst) |
| u0003b1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202903Z-4f64](../xterm-220-udk/pairs/2026-11-17T202903Z-4f64.tar.zst) |
| u0001cd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202838Z-c1ce](../xterm-220-udk/pairs/2026-11-17T202838Z-c1ce.tar.zst) |
| u000142 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202812Z-467a](../xterm-220-udk/pairs/2026-11-17T202812Z-467a.tar.zst) |
| u0000b8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202747Z-bad7](../xterm-220-udk/pairs/2026-11-17T202747Z-bad7.tar.zst) |
| u0000b0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202722Z-87ab](../xterm-220-udk/pairs/2026-11-17T202722Z-87ab.tar.zst) |
| u0000aa <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202658Z-efdd](../xterm-220-udk/pairs/2026-11-17T202658Z-efdd.tar.zst) |
| u0000a0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202634Z-a81d](../xterm-220-udk/pairs/2026-11-17T202634Z-a81d.tar.zst) |
| u00007e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202610Z-a349](../xterm-220-udk/pairs/2026-11-17T202610Z-a349.tar.zst) |
| u00007d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202547Z-3d6d](../xterm-220-udk/pairs/2026-11-17T202547Z-3d6d.tar.zst) |
| u00007c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202522Z-121c](../xterm-220-udk/pairs/2026-11-17T202522Z-121c.tar.zst) |
| u00007b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202458Z-120f](../xterm-220-udk/pairs/2026-11-17T202458Z-120f.tar.zst) |
| u00007a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202433Z-9c33](../xterm-220-udk/pairs/2026-11-17T202433Z-9c33.tar.zst) |
| u000079 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202409Z-3b7e](../xterm-220-udk/pairs/2026-11-17T202409Z-3b7e.tar.zst) |
| u000078 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202345Z-96ce](../xterm-220-udk/pairs/2026-11-17T202345Z-96ce.tar.zst) |
| u000077 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202321Z-b585](../xterm-220-udk/pairs/2026-11-17T202321Z-b585.tar.zst) |
| u000076 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202258Z-0e55](../xterm-220-udk/pairs/2026-11-17T202258Z-0e55.tar.zst) |
| u000075 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202234Z-4d21](../xterm-220-udk/pairs/2026-11-17T202234Z-4d21.tar.zst) |
| u000074 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202210Z-1398](../xterm-220-udk/pairs/2026-11-17T202210Z-1398.tar.zst) |
| u000073 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202145Z-1688](../xterm-220-udk/pairs/2026-11-17T202145Z-1688.tar.zst) |
| u000072 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202121Z-0db4](../xterm-220-udk/pairs/2026-11-17T202121Z-0db4.tar.zst) |
| u000071 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202056Z-e2ee](../xterm-220-udk/pairs/2026-11-17T202056Z-e2ee.tar.zst) |
| u000070 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202032Z-bde3](../xterm-220-udk/pairs/2026-11-17T202032Z-bde3.tar.zst) |
| u00006f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T202009Z-5b10](../xterm-220-udk/pairs/2026-11-17T202009Z-5b10.tar.zst) |
| u00006e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201945Z-d249](../xterm-220-udk/pairs/2026-11-17T201945Z-d249.tar.zst) |
| u00006d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201921Z-65b2](../xterm-220-udk/pairs/2026-11-17T201921Z-65b2.tar.zst) |
| u00006c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201857Z-0603](../xterm-220-udk/pairs/2026-11-17T201857Z-0603.tar.zst) |
| u00006b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201834Z-2ccb](../xterm-220-udk/pairs/2026-11-17T201834Z-2ccb.tar.zst) |
| u00006a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201810Z-806d](../xterm-220-udk/pairs/2026-11-17T201810Z-806d.tar.zst) |
| u000069 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201746Z-3f0b](../xterm-220-udk/pairs/2026-11-17T201746Z-3f0b.tar.zst) |
| u000068 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201722Z-5ec0](../xterm-220-udk/pairs/2026-11-17T201722Z-5ec0.tar.zst) |
| u000067 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201658Z-9f13](../xterm-220-udk/pairs/2026-11-17T201658Z-9f13.tar.zst) |
| u000066 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201634Z-0f49](../xterm-220-udk/pairs/2026-11-17T201634Z-0f49.tar.zst) |
| u000065 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201610Z-4bb0](../xterm-220-udk/pairs/2026-11-17T201610Z-4bb0.tar.zst) |
| u000064 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201447Z-0ddd](../xterm-220-udk/pairs/2026-11-17T201447Z-0ddd.tar.zst) |
| u000063 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201353Z-1099](../xterm-220-udk/pairs/2026-11-17T201353Z-1099.tar.zst) |
| u000062 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201329Z-e1c8](../xterm-220-udk/pairs/2026-11-17T201329Z-e1c8.tar.zst) |
| u000061 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201305Z-5054](../xterm-220-udk/pairs/2026-11-17T201305Z-5054.tar.zst) |
| u000060 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201241Z-0fd9](../xterm-220-udk/pairs/2026-11-17T201241Z-0fd9.tar.zst) |
| u00005f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201217Z-5fe8](../xterm-220-udk/pairs/2026-11-17T201217Z-5fe8.tar.zst) |
| u00005e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201154Z-a512](../xterm-220-udk/pairs/2026-11-17T201154Z-a512.tar.zst) |
| u00005d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201130Z-ce7a](../xterm-220-udk/pairs/2026-11-17T201130Z-ce7a.tar.zst) |
| u00005c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201106Z-537f](../xterm-220-udk/pairs/2026-11-17T201106Z-537f.tar.zst) |
| u00005b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201042Z-fc20](../xterm-220-udk/pairs/2026-11-17T201042Z-fc20.tar.zst) |
| u00005a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T201018Z-e4ed](../xterm-220-udk/pairs/2026-11-17T201018Z-e4ed.tar.zst) |
| u000059 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200955Z-b7e1](../xterm-220-udk/pairs/2026-11-17T200955Z-b7e1.tar.zst) |
| u000058 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200931Z-7472](../xterm-220-udk/pairs/2026-11-17T200931Z-7472.tar.zst) |
| u000057 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200907Z-cea0](../xterm-220-udk/pairs/2026-11-17T200907Z-cea0.tar.zst) |
| u000056 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200843Z-5678](../xterm-220-udk/pairs/2026-11-17T200843Z-5678.tar.zst) |
| u000055 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200819Z-9d8f](../xterm-220-udk/pairs/2026-11-17T200819Z-9d8f.tar.zst) |
| u000054 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200756Z-9220](../xterm-220-udk/pairs/2026-11-17T200756Z-9220.tar.zst) |
| u000053 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200732Z-7753](../xterm-220-udk/pairs/2026-11-17T200732Z-7753.tar.zst) |
| u000052 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200708Z-f9bd](../xterm-220-udk/pairs/2026-11-17T200708Z-f9bd.tar.zst) |
| u000051 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200644Z-460a](../xterm-220-udk/pairs/2026-11-17T200644Z-460a.tar.zst) |
| u000050 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200621Z-eb9c](../xterm-220-udk/pairs/2026-11-17T200621Z-eb9c.tar.zst) |
| u00004f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200557Z-07d8](../xterm-220-udk/pairs/2026-11-17T200557Z-07d8.tar.zst) |
| u00004e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200533Z-8331](../xterm-220-udk/pairs/2026-11-17T200533Z-8331.tar.zst) |
| u00004d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200509Z-1384](../xterm-220-udk/pairs/2026-11-17T200509Z-1384.tar.zst) |
| u00004c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200445Z-8711](../xterm-220-udk/pairs/2026-11-17T200445Z-8711.tar.zst) |
| u00004b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200422Z-2721](../xterm-220-udk/pairs/2026-11-17T200422Z-2721.tar.zst) |
| u00004a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200358Z-c2bd](../xterm-220-udk/pairs/2026-11-17T200358Z-c2bd.tar.zst) |
| u000049 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200334Z-6168](../xterm-220-udk/pairs/2026-11-17T200334Z-6168.tar.zst) |
| u000048 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200310Z-261b](../xterm-220-udk/pairs/2026-11-17T200310Z-261b.tar.zst) |
| u000047 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200246Z-1816](../xterm-220-udk/pairs/2026-11-17T200246Z-1816.tar.zst) |
| u000046 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200223Z-2241](../xterm-220-udk/pairs/2026-11-17T200223Z-2241.tar.zst) |
| u000045 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200159Z-17a5](../xterm-220-udk/pairs/2026-11-17T200159Z-17a5.tar.zst) |
| u000044 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200135Z-13cd](../xterm-220-udk/pairs/2026-11-17T200135Z-13cd.tar.zst) |
| u000043 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200112Z-8cd3](../xterm-220-udk/pairs/2026-11-17T200112Z-8cd3.tar.zst) |
| u000042 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200048Z-eaba](../xterm-220-udk/pairs/2026-11-17T200048Z-eaba.tar.zst) |
| u000041 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200024Z-a4b5](../xterm-220-udk/pairs/2026-11-17T200024Z-a4b5.tar.zst) |
| u000040 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T200000Z-931f](../xterm-220-udk/pairs/2026-11-17T200000Z-931f.tar.zst) |
| u00003f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195937Z-6d3e](../xterm-220-udk/pairs/2026-11-17T195937Z-6d3e.tar.zst) |
| u00003e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195913Z-a183](../xterm-220-udk/pairs/2026-11-17T195913Z-a183.tar.zst) |
| u00003d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195849Z-7ac4](../xterm-220-udk/pairs/2026-11-17T195849Z-7ac4.tar.zst) |
| u00003c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195825Z-9d45](../xterm-220-udk/pairs/2026-11-17T195825Z-9d45.tar.zst) |
| u00003b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195802Z-760d](../xterm-220-udk/pairs/2026-11-17T195802Z-760d.tar.zst) |
| u00003a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195738Z-482b](../xterm-220-udk/pairs/2026-11-17T195738Z-482b.tar.zst) |
| u000039 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195714Z-a4ea](../xterm-220-udk/pairs/2026-11-17T195714Z-a4ea.tar.zst) |
| u000038 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195651Z-3258](../xterm-220-udk/pairs/2026-11-17T195651Z-3258.tar.zst) |
| u000037 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195627Z-58fe](../xterm-220-udk/pairs/2026-11-17T195627Z-58fe.tar.zst) |
| u000036 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195603Z-c903](../xterm-220-udk/pairs/2026-11-17T195603Z-c903.tar.zst) |
| u000035 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195540Z-7312](../xterm-220-udk/pairs/2026-11-17T195540Z-7312.tar.zst) |
| u000034 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195516Z-7dde](../xterm-220-udk/pairs/2026-11-17T195516Z-7dde.tar.zst) |
| u000033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195452Z-1609](../xterm-220-udk/pairs/2026-11-17T195452Z-1609.tar.zst) |
| u000032 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195400Z-732b](../xterm-220-udk/pairs/2026-11-17T195400Z-732b.tar.zst) |
| u000031 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195336Z-6144](../xterm-220-udk/pairs/2026-11-17T195336Z-6144.tar.zst) |
| u000030 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195242Z-592d](../xterm-220-udk/pairs/2026-11-17T195242Z-592d.tar.zst) |
| u00002f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195218Z-a174](../xterm-220-udk/pairs/2026-11-17T195218Z-a174.tar.zst) |
| u00002e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195154Z-d06d](../xterm-220-udk/pairs/2026-11-17T195154Z-d06d.tar.zst) |
| u00002d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195131Z-287c](../xterm-220-udk/pairs/2026-11-17T195131Z-287c.tar.zst) |
| u00002c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195107Z-676b](../xterm-220-udk/pairs/2026-11-17T195107Z-676b.tar.zst) |
| u00002b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T195015Z-5b4f](../xterm-220-udk/pairs/2026-11-17T195015Z-5b4f.tar.zst) |
| u00002a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194919Z-58d2](../xterm-220-udk/pairs/2026-11-17T194919Z-58d2.tar.zst) |
| u000029 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194854Z-2eb8](../xterm-220-udk/pairs/2026-11-17T194854Z-2eb8.tar.zst) |
| u000028 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194831Z-42e8](../xterm-220-udk/pairs/2026-11-17T194831Z-42e8.tar.zst) |
| u000027 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194808Z-c9d1](../xterm-220-udk/pairs/2026-11-17T194808Z-c9d1.tar.zst) |
| u000026 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194645Z-bb4c](../xterm-220-udk/pairs/2026-11-17T194645Z-bb4c.tar.zst) |
| u000025 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194621Z-8fd9](../xterm-220-udk/pairs/2026-11-17T194621Z-8fd9.tar.zst) |
| u000024 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194427Z-917a](../xterm-220-udk/pairs/2026-11-17T194427Z-917a.tar.zst) |
| u000023 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194233Z-baff](../xterm-220-udk/pairs/2026-11-17T194233Z-baff.tar.zst) |
| u000022 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194138Z-2727](../xterm-220-udk/pairs/2026-11-17T194138Z-2727.tar.zst) |
| u000021 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194113Z-73ef](../xterm-220-udk/pairs/2026-11-17T194113Z-73ef.tar.zst) |
| u000020 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T194049Z-39b0](../xterm-220-udk/pairs/2026-11-17T194049Z-39b0.tar.zst) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/1e/1eabd71bd7e35009ea168bd91c3b1fa8137837db76a801f9840302b0aebe4be4.png" alt="Captured terminal output" width="240"> | [2026-11-17T205544Z-d246](../xterm-220-udk/pairs/2026-11-17T205544Z-d246.tar.zst) |
| u01f1ff <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205520Z-54c5](../xterm-220-udk/pairs/2026-11-17T205520Z-54c5.tar.zst) |
| u01f1e6-01f1e7-01f1e8-01f1e9 <sub>draft</sub> | pass ×2 | Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T205457Z-2fe3](../xterm-220-udk/pairs/2026-11-17T205457Z-2fe3.tar.zst) |
| u01f1e6-01f1e7-01f1e8 <sub>draft</sub> | fail ×2 | expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-17T205433Z-e7cc](../xterm-220-udk/pairs/2026-11-17T205433Z-e7cc.tar.zst) |
| u01f1e6-01f1e7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T205408Z-aea5](../xterm-220-udk/pairs/2026-11-17T205408Z-aea5.tar.zst) |
| u01f1e6 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205344Z-93d8](../xterm-220-udk/pairs/2026-11-17T205344Z-93d8.tar.zst) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 | <img src="../media/c5/c555bbef236958d936efaf7516d7874370e50d939e7e804a8ee074eb999581ba.png" alt="Captured terminal output" width="240"> | [2026-11-17T210125Z-815b](../xterm-220-udk/pairs/2026-11-17T210125Z-815b.tar.zst) |
| u0119d1 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T210101Z-7289](../xterm-220-udk/pairs/2026-11-17T210101Z-7289.tar.zst) |
| u0116b6 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T210037Z-4fef](../xterm-220-udk/pairs/2026-11-17T210037Z-4fef.tar.zst) |
| u0110b7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T210012Z-ba29](../xterm-220-udk/pairs/2026-11-17T210012Z-ba29.tar.zst) |
| u011082 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205947Z-8251](../xterm-220-udk/pairs/2026-11-17T205947Z-8251.tar.zst) |
| u011002 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205923Z-799b](../xterm-220-udk/pairs/2026-11-17T205923Z-799b.tar.zst) |
| u00abe9 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205859Z-8ab2](../xterm-220-udk/pairs/2026-11-17T205859Z-8ab2.tar.zst) |
| u00aaee <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205835Z-4a02](../xterm-220-udk/pairs/2026-11-17T205835Z-4a02.tar.zst) |
| u00a952 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205810Z-1985](../xterm-220-udk/pairs/2026-11-17T205810Z-1985.tar.zst) |
| u001ba7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205746Z-378a](../xterm-220-udk/pairs/2026-11-17T205746Z-378a.tar.zst) |
| u00102c <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205722Z-c96d](../xterm-220-udk/pairs/2026-11-17T205722Z-c96d.tar.zst) |
| u000d02 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205658Z-6ee1](../xterm-220-udk/pairs/2026-11-17T205658Z-6ee1.tar.zst) |
| u000c44 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205634Z-606f](../xterm-220-udk/pairs/2026-11-17T205634Z-606f.tar.zst) |
| u00093b <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T205610Z-44b5](../xterm-220-udk/pairs/2026-11-17T205610Z-44b5.tar.zst) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · u01f600-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210327Z-40e9](../xterm-220-udk/pairs/2026-11-17T210327Z-40e9.tar.zst) |
| u002764-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T210303Z-1edd](../xterm-220-udk/pairs/2026-11-17T210303Z-1edd.tar.zst) |
| u00263a-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T210239Z-6db0](../xterm-220-udk/pairs/2026-11-17T210239Z-6db0.tar.zst) |
| u00231a-00fe0e <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210215Z-8b31](../xterm-220-udk/pairs/2026-11-17T210215Z-8b31.tar.zst) |
| u000041-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T210151Z-e769](../xterm-220-udk/pairs/2026-11-17T210151Z-e769.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 | <img src="../media/9b/9bac11ba6169ae69730ea9cdcc07bd5f42dc8442271366c0a5fce904a597debc.png" alt="Captured terminal output" width="240"> | [2026-11-16T201513Z-c622](../xterm-220-udk/pairs/2026-11-16T201513Z-c622.tar.zst) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 | <img src="../media/04/043a25b3b0b3b483f502f84c8caa444459cbb094966f3ca06b649fe5c88e2cd8.png" alt="Captured terminal output" width="240"> | [2026-11-17T210550Z-78f4](../xterm-220-udk/pairs/2026-11-17T210550Z-78f4.tar.zst) |
| u01f600-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210526Z-facc](../xterm-220-udk/pairs/2026-11-17T210526Z-facc.tar.zst) |
| u002764-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T210502Z-96a3](../xterm-220-udk/pairs/2026-11-17T210502Z-96a3.tar.zst) |
| u00263a-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T210438Z-4159](../xterm-220-udk/pairs/2026-11-17T210438Z-4159.tar.zst) |
| u00231a-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210415Z-0fa4](../xterm-220-udk/pairs/2026-11-17T210415Z-0fa4.tar.zst) |
| u000041-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T210351Z-2026](../xterm-220-udk/pairs/2026-11-17T210351Z-2026.tar.zst) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/a7/a7d6bb830534396a182630bdbd13bc72ab0052eb5d658746eecbb6c516cb2fad.png" alt="Captured terminal output" width="240"> | [2026-11-17T212654Z-5a12](../xterm-220-udk/pairs/2026-11-17T212654Z-5a12.tar.zst) |
| u01fafa <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T212630Z-824e](../xterm-220-udk/pairs/2026-11-17T212630Z-824e.tar.zst) |
| u01faf9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T212607Z-0003](../xterm-220-udk/pairs/2026-11-17T212607Z-0003.tar.zst) |
| u01faeb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T212543Z-8ff4](../xterm-220-udk/pairs/2026-11-17T212543Z-8ff4.tar.zst) |
| u01fae8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T212519Z-9a93](../xterm-220-udk/pairs/2026-11-17T212519Z-9a93.tar.zst) |
| u01fadd <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T212455Z-2da9](../xterm-220-udk/pairs/2026-11-17T212455Z-2da9.tar.zst) |
| u01facc <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T212431Z-c984](../xterm-220-udk/pairs/2026-11-17T212431Z-c984.tar.zst) |
| u01fa8d <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T212407Z-fdd1](../xterm-220-udk/pairs/2026-11-17T212407Z-fdd1.tar.zst) |
| u01fa8c <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T212344Z-4fca](../xterm-220-udk/pairs/2026-11-17T212344Z-4fca.tar.zst) |
| u01fa8b <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T212320Z-49b5](../xterm-220-udk/pairs/2026-11-17T212320Z-49b5.tar.zst) |
| u01f9b9 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T212256Z-59d6](../xterm-220-udk/pairs/2026-11-17T212256Z-59d6.tar.zst) |
| u01f945 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T212231Z-336a](../xterm-220-udk/pairs/2026-11-17T212231Z-336a.tar.zst) |
| u01f939 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T212207Z-e27a](../xterm-220-udk/pairs/2026-11-17T212207Z-e27a.tar.zst) |
| u01f919 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T212143Z-b059](../xterm-220-udk/pairs/2026-11-17T212143Z-b059.tar.zst) |
| u01f6d9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T212119Z-219d](../xterm-220-udk/pairs/2026-11-17T212119Z-219d.tar.zst) |
| u01f6d8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T212055Z-d6e4](../xterm-220-udk/pairs/2026-11-17T212055Z-d6e4.tar.zst) |
| u01f6b4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T212031Z-31c1](../xterm-220-udk/pairs/2026-11-17T212031Z-31c1.tar.zst) |
| u01f6a3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T212007Z-2b6f](../xterm-220-udk/pairs/2026-11-17T212007Z-2b6f.tar.zst) |
| u01f645 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211943Z-0cfd](../xterm-220-udk/pairs/2026-11-17T211943Z-0cfd.tar.zst) |
| u01f595 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211919Z-b329](../xterm-220-udk/pairs/2026-11-17T211919Z-b329.tar.zst) |
| u01f54b <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211855Z-94e6](../xterm-220-udk/pairs/2026-11-17T211855Z-94e6.tar.zst) |
| u01f48f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211831Z-12f2](../xterm-220-udk/pairs/2026-11-17T211831Z-12f2.tar.zst) |
| u01f3c7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211707Z-64d4](../xterm-220-udk/pairs/2026-11-17T211707Z-64d4.tar.zst) |
| u01f3c4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211643Z-1d25](../xterm-220-udk/pairs/2026-11-17T211643Z-1d25.tar.zst) |
| u01f248 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211447Z-57ff](../xterm-220-udk/pairs/2026-11-17T211447Z-57ff.tar.zst) |
| u01d300 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211351Z-0d7f](../xterm-220-udk/pairs/2026-11-17T211351Z-0d7f.tar.zst) |
| u01aff5 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211325Z-8c7b](../xterm-220-udk/pairs/2026-11-17T211325Z-8c7b.tar.zst) |
| u01aff0 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211301Z-cc21](../xterm-220-udk/pairs/2026-11-17T211301Z-cc21.tar.zst) |
| u018d80 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211237Z-05c7](../xterm-220-udk/pairs/2026-11-17T211237Z-05c7.tar.zst) |
| u00ffe6 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211212Z-3dda](../xterm-220-udk/pairs/2026-11-17T211212Z-3dda.tar.zst) |
| u00ffe3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211149Z-8e59](../xterm-220-udk/pairs/2026-11-17T211149Z-8e59.tar.zst) |
| u00ffe2 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211125Z-e2d7](../xterm-220-udk/pairs/2026-11-17T211125Z-e2d7.tar.zst) |
| u00ff5d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211101Z-de4e](../xterm-220-udk/pairs/2026-11-17T211101Z-de4e.tar.zst) |
| u00ff5c <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211038Z-b1d6](../xterm-220-udk/pairs/2026-11-17T211038Z-b1d6.tar.zst) |
| u00ff5a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T211014Z-41f8](../xterm-220-udk/pairs/2026-11-17T211014Z-41f8.tar.zst) |
| u00ff41 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210950Z-a975](../xterm-220-udk/pairs/2026-11-17T210950Z-a975.tar.zst) |
| u00ff3d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210927Z-c601](../xterm-220-udk/pairs/2026-11-17T210927Z-c601.tar.zst) |
| u00ff21 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210903Z-b8f4](../xterm-220-udk/pairs/2026-11-17T210903Z-b8f4.tar.zst) |
| u00ff1f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210839Z-165a](../xterm-220-udk/pairs/2026-11-17T210839Z-165a.tar.zst) |
| u00ff0d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210815Z-f5c0](../xterm-220-udk/pairs/2026-11-17T210815Z-f5c0.tar.zst) |
| u00ff05 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210751Z-3286](../xterm-220-udk/pairs/2026-11-17T210751Z-3286.tar.zst) |
| u00a016 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210727Z-6cf7](../xterm-220-udk/pairs/2026-11-17T210727Z-6cf7.tar.zst) |
| u0031ef <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210703Z-4feb](../xterm-220-udk/pairs/2026-11-17T210703Z-4feb.tar.zst) |
| u003015 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210639Z-6cc1](../xterm-220-udk/pairs/2026-11-17T210639Z-6cc1.tar.zst) |
| u00274e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T210615Z-3575](../xterm-220-udk/pairs/2026-11-17T210615Z-3575.tar.zst) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <img src="../media/d5/d51dac6931a676864bc76f2f594adbec49fd193b1541d7b624e439a4def66951.png" alt="Captured terminal output" width="240"> | [2026-11-17T212746Z-2ff2](../xterm-220-udk/pairs/2026-11-17T212746Z-2ff2.tar.zst) |
| u01f469-00200d-01f4bb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T212720Z-a32f](../xterm-220-udk/pairs/2026-11-17T212720Z-a32f.tar.zst) |
