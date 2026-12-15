# xterm-320--wcwidth-spec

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
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 | <img src="../media/51/512e9df6646e8232836e9bc58d43c70a6ef22462ba6017cb00dd772166a66bae.png" alt="Captured terminal output" width="240"> | [2026-11-17T213413Z-13bc](../xterm-320/pairs/2026-11-17T213413Z-13bc.tar.zst) |
| u0000ad <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T213349Z-5dc9](../xterm-320/pairs/2026-11-17T213349Z-5dc9.tar.zst) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/76/760d25196dfee64d8b1767974ab19145b33867f92bd7c25f6d2112b809709cf0.png" alt="Captured terminal output" width="240"> | [2026-11-17T213645Z-a127](../xterm-320/pairs/2026-11-17T213645Z-a127.tar.zst) |
| u00d7b0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T213620Z-18f8](../xterm-320/pairs/2026-11-17T213620Z-18f8.tar.zst) |
| u0011ff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T213555Z-05e2](../xterm-320/pairs/2026-11-17T213555Z-05e2.tar.zst) |
| u001160 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T213530Z-c5e9](../xterm-320/pairs/2026-11-17T213530Z-c5e9.tar.zst) |
| u00115f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T213505Z-ace7](../xterm-320/pairs/2026-11-17T213505Z-ace7.tar.zst) |
| u001100-001161-0011a8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T213440Z-9781](../xterm-320/pairs/2026-11-17T213440Z-9781.tar.zst) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/c2/c214460a154ab85e8d8de1295003f4be5131a46033cab25d9e028478b42c4b24.png" alt="Captured terminal output" width="240"> | [2026-11-17T214024Z-62da](../xterm-320/pairs/2026-11-17T214024Z-62da.tar.zst) |
| u000d9a-000dca-000d9a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T214001Z-3011](../xterm-320/pairs/2026-11-17T214001Z-3011.tar.zst) |
| u000c95-000ccd-000c95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T213937Z-3e5b](../xterm-320/pairs/2026-11-17T213937Z-3e5b.tar.zst) |
| u000b95-000bcd-000b95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T213913Z-22fe](../xterm-320/pairs/2026-11-17T213913Z-22fe.tar.zst) |
| u000915-00094d-00200c-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T213849Z-c017](../xterm-320/pairs/2026-11-17T213849Z-c017.tar.zst) |
| u000915-00094d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T213826Z-526a](../xterm-320/pairs/2026-11-17T213826Z-526a.tar.zst) |
| u000915-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T213801Z-441f](../xterm-320/pairs/2026-11-17T213801Z-441f.tar.zst) |
| u000915-00093c-00094d-00200d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T213736Z-cea0](../xterm-320/pairs/2026-11-17T213736Z-cea0.tar.zst) |
| u000915-00093c-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T213711Z-54e2](../xterm-320/pairs/2026-11-17T213711Z-54e2.tar.zst) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 | <img src="../media/62/62528d48ad4ff71080733969e5a27a7c5252ba160249bbf6e4399d5ede06ac03.png" alt="Captured terminal output" width="240"> | [2026-11-17T215709Z-5c06](../xterm-320/pairs/2026-11-17T215709Z-5c06.tar.zst) |
| u01e08f <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215645Z-ff55](../xterm-320/pairs/2026-11-17T215645Z-ff55.tar.zst) |
| u01da3b <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215621Z-aab9](../xterm-320/pairs/2026-11-17T215621Z-aab9.tar.zst) |
| u011df0 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T215557Z-64a5](../xterm-320/pairs/2026-11-17T215557Z-64a5.tar.zst) |
| u011cb2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215533Z-3fbd](../xterm-320/pairs/2026-11-17T215533Z-3fbd.tar.zst) |
| u011839 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215509Z-c3b6](../xterm-320/pairs/2026-11-17T215509Z-c3b6.tar.zst) |
| u0114c2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215445Z-cfac](../xterm-320/pairs/2026-11-17T215445Z-cfac.tar.zst) |
| u011442 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215421Z-6b22](../xterm-320/pairs/2026-11-17T215421Z-6b22.tar.zst) |
| u011301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215357Z-b14c](../xterm-320/pairs/2026-11-17T215357Z-b14c.tar.zst) |
| u0110b9 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215334Z-fbe8](../xterm-320/pairs/2026-11-17T215334Z-fbe8.tar.zst) |
| u011046 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215310Z-2647](../xterm-320/pairs/2026-11-17T215310Z-2647.tar.zst) |
| u010a06 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215247Z-98c2](../xterm-320/pairs/2026-11-17T215247Z-98c2.tar.zst) |
| u00a8c4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215223Z-7074](../xterm-320/pairs/2026-11-17T215223Z-7074.tar.zst) |
| u00a672 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215200Z-832b](../xterm-320/pairs/2026-11-17T215200Z-832b.tar.zst) |
| u00a670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215136Z-1ad1](../xterm-320/pairs/2026-11-17T215136Z-1ad1.tar.zst) |
| u0020e4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215113Z-b263](../xterm-320/pairs/2026-11-17T215113Z-b263.tar.zst) |
| u0020e2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215049Z-93b9](../xterm-320/pairs/2026-11-17T215049Z-93b9.tar.zst) |
| u0020e0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215026Z-1655](../xterm-320/pairs/2026-11-17T215026Z-1655.tar.zst) |
| u0020dd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T215003Z-fc73](../xterm-320/pairs/2026-11-17T215003Z-fc73.tar.zst) |
| u001dff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214909Z-98b9](../xterm-320/pairs/2026-11-17T214909Z-98b9.tar.zst) |
| u001b73 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214845Z-4877](../xterm-320/pairs/2026-11-17T214845Z-4877.tar.zst) |
| u001aec <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T214750Z-2f86](../xterm-320/pairs/2026-11-17T214750Z-2f86.tar.zst) |
| u001ade <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T214726Z-b068](../xterm-320/pairs/2026-11-17T214726Z-b068.tar.zst) |
| u001abe <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214703Z-2535](../xterm-320/pairs/2026-11-17T214703Z-2535.tar.zst) |
| u001752 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214639Z-2b00](../xterm-320/pairs/2026-11-17T214639Z-2b00.tar.zst) |
| u001086 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214616Z-dd93](../xterm-320/pairs/2026-11-17T214616Z-dd93.tar.zst) |
| u001074 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214553Z-5586](../xterm-320/pairs/2026-11-17T214553Z-5586.tar.zst) |
| u000d4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214529Z-b2be](../xterm-320/pairs/2026-11-17T214529Z-b2be.tar.zst) |
| u000d41 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214506Z-9d08](../xterm-320/pairs/2026-11-17T214506Z-9d08.tar.zst) |
| u000c4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214443Z-ad37](../xterm-320/pairs/2026-11-17T214443Z-ad37.tar.zst) |
| u000bcd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214419Z-3857](../xterm-320/pairs/2026-11-17T214419Z-3857.tar.zst) |
| u000b63 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214356Z-8e0c](../xterm-320/pairs/2026-11-17T214356Z-8e0c.tar.zst) |
| u000acd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214332Z-57a0](../xterm-320/pairs/2026-11-17T214332Z-57a0.tar.zst) |
| u0009cd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214309Z-e8ac](../xterm-320/pairs/2026-11-17T214309Z-e8ac.tar.zst) |
| u000670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214246Z-1540](../xterm-320/pairs/2026-11-17T214246Z-1540.tar.zst) |
| u000489 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214222Z-7590](../xterm-320/pairs/2026-11-17T214222Z-7590.tar.zst) |
| u000488 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214159Z-4713](../xterm-320/pairs/2026-11-17T214159Z-4713.tar.zst) |
| u000301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T214136Z-febe](../xterm-320/pairs/2026-11-17T214136Z-febe.tar.zst) |
| u000061-000301-000308 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T214113Z-2755](../xterm-320/pairs/2026-11-17T214113Z-2755.tar.zst) |
| latin-combining-acute <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T214049Z-bb66](../xterm-320/pairs/2026-11-17T214049Z-bb66.tar.zst) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <img src="../media/4b/4be05d7fb4ca82dbdf32dbcac44ebc7fd0d293129be5bdab7388dc99ede3fd6f.png" alt="Captured terminal output" width="240"> | [2026-11-17T215941Z-de75](../xterm-320/pairs/2026-11-17T215941Z-de75.tar.zst) |
| u01f44d-01f3fb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T215846Z-1e11](../xterm-320/pairs/2026-11-17T215846Z-1e11.tar.zst) |
| u01f3ff <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T215822Z-2cbf](../xterm-320/pairs/2026-11-17T215822Z-2cbf.tar.zst) |
| u01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T215758Z-8f40](../xterm-320/pairs/2026-11-17T215758Z-8f40.tar.zst) |
| u000041-01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-17T215734Z-7544](../xterm-320/pairs/2026-11-17T215734Z-7544.tar.zst) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 | <img src="../media/c9/c9aed09693df8935207e1795e4fb401bf310723d47669a734127f43c5611d3f0.png" alt="Captured terminal output" width="240"> | [2026-11-17T231759Z-ecf9](../xterm-320/pairs/2026-11-17T231759Z-ecf9.tar.zst) |
| u01f7ff <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231733Z-dea5](../xterm-320/pairs/2026-11-17T231733Z-dea5.tar.zst) |
| u01f7f1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231708Z-95bf](../xterm-320/pairs/2026-11-17T231708Z-95bf.tar.zst) |
| u01f67f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231643Z-2a40](../xterm-320/pairs/2026-11-17T231643Z-2a40.tar.zst) |
| u01f3cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231617Z-e9c1](../xterm-320/pairs/2026-11-17T231617Z-e9c1.tar.zst) |
| u01f18d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231552Z-b62a](../xterm-320/pairs/2026-11-17T231552Z-b62a.tar.zst) |
| u01f093 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231426Z-9a69](../xterm-320/pairs/2026-11-17T231426Z-9a69.tar.zst) |
| u01e12c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231400Z-651b](../xterm-320/pairs/2026-11-17T231400Z-651b.tar.zst) |
| u01d74e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231333Z-496a](../xterm-320/pairs/2026-11-17T231333Z-496a.tar.zst) |
| u01cec0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231305Z-f0d4](../xterm-320/pairs/2026-11-17T231305Z-f0d4.tar.zst) |
| u016800 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231240Z-bed4](../xterm-320/pairs/2026-11-17T231240Z-bed4.tar.zst) |
| u016100 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231215Z-bfba](../xterm-320/pairs/2026-11-17T231215Z-bfba.tar.zst) |
| u012550 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231149Z-df88](../xterm-320/pairs/2026-11-17T231149Z-df88.tar.zst) |
| u01247f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231124Z-f7c5](../xterm-320/pairs/2026-11-17T231124Z-f7c5.tar.zst) |
| u011a83 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231059Z-2736](../xterm-320/pairs/2026-11-17T231059Z-2736.tar.zst) |
| u011172 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231033Z-2bc9](../xterm-320/pairs/2026-11-17T231033Z-2bc9.tar.zst) |
| u010ec9 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231008Z-9685](../xterm-320/pairs/2026-11-17T231008Z-9685.tar.zst) |
| u00ffee <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230942Z-f1f9](../xterm-320/pairs/2026-11-17T230942Z-f1f9.tar.zst) |
| u00ffed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230917Z-a068](../xterm-320/pairs/2026-11-17T230917Z-a068.tar.zst) |
| u00ffe8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230852Z-17f1](../xterm-320/pairs/2026-11-17T230852Z-17f1.tar.zst) |
| u00ffda <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230756Z-4dc0](../xterm-320/pairs/2026-11-17T230756Z-4dc0.tar.zst) |
| u00ffd7 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230730Z-58b0](../xterm-320/pairs/2026-11-17T230730Z-58b0.tar.zst) |
| u00ffd2 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230634Z-7666](../xterm-320/pairs/2026-11-17T230634Z-7666.tar.zst) |
| u00ff9f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230609Z-73bb](../xterm-320/pairs/2026-11-17T230609Z-73bb.tar.zst) |
| u00ff71 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230544Z-77ea](../xterm-320/pairs/2026-11-17T230544Z-77ea.tar.zst) |
| u00ff6f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230519Z-8058](../xterm-320/pairs/2026-11-17T230519Z-8058.tar.zst) |
| u00ff66 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230355Z-0f0e](../xterm-320/pairs/2026-11-17T230355Z-0f0e.tar.zst) |
| u00ff64 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230330Z-fc7a](../xterm-320/pairs/2026-11-17T230330Z-fc7a.tar.zst) |
| u00abd0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230205Z-bb8d](../xterm-320/pairs/2026-11-17T230205Z-bb8d.tar.zst) |
| u00ab6c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230139Z-7831](../xterm-320/pairs/2026-11-17T230139Z-7831.tar.zst) |
| u00a7dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230111Z-e3bf](../xterm-320/pairs/2026-11-17T230111Z-e3bf.tar.zst) |
| u002986 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230045Z-599d](../xterm-320/pairs/2026-11-17T230045Z-599d.tar.zst) |
| u0027ed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T230019Z-c572](../xterm-320/pairs/2026-11-17T230019Z-c572.tar.zst) |
| u0027e8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225954Z-95c4](../xterm-320/pairs/2026-11-17T225954Z-95c4.tar.zst) |
| u00270d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225928Z-090d](../xterm-320/pairs/2026-11-17T225928Z-090d.tar.zst) |
| u002642 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225903Z-e321](../xterm-320/pairs/2026-11-17T225903Z-e321.tar.zst) |
| u0025cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225836Z-51df](../xterm-320/pairs/2026-11-17T225836Z-51df.tar.zst) |
| u0025c1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225811Z-18ec](../xterm-320/pairs/2026-11-17T225811Z-18ec.tar.zst) |
| u002596 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225745Z-d449](../xterm-320/pairs/2026-11-17T225745Z-d449.tar.zst) |
| u00249c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225719Z-0a37](../xterm-320/pairs/2026-11-17T225719Z-0a37.tar.zst) |
| u002206 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225654Z-4e82](../xterm-320/pairs/2026-11-17T225654Z-4e82.tar.zst) |
| u002135 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225628Z-3999](../xterm-320/pairs/2026-11-17T225628Z-3999.tar.zst) |
| u0020c4 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225603Z-0776](../xterm-320/pairs/2026-11-17T225603Z-0776.tar.zst) |
| u002033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225538Z-f590](../xterm-320/pairs/2026-11-17T225538Z-f590.tar.zst) |
| u00201d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225512Z-07a3](../xterm-320/pairs/2026-11-17T225512Z-07a3.tar.zst) |
| u001b33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225419Z-2c50](../xterm-320/pairs/2026-11-17T225419Z-2c50.tar.zst) |
| u001a4c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225352Z-4b2c](../xterm-320/pairs/2026-11-17T225352Z-4b2c.tar.zst) |
| u00108e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225326Z-9097](../xterm-320/pairs/2026-11-17T225326Z-9097.tar.zst) |
| u000e45 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225300Z-3b85](../xterm-320/pairs/2026-11-17T225300Z-3b85.tar.zst) |
| u000db3 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225233Z-a733](../xterm-320/pairs/2026-11-17T225233Z-a733.tar.zst) |
| u000a36 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225208Z-9b22](../xterm-320/pairs/2026-11-17T225208Z-9b22.tar.zst) |
| u000a33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225143Z-1962](../xterm-320/pairs/2026-11-17T225143Z-1962.tar.zst) |
| u000a2a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225118Z-dff3](../xterm-320/pairs/2026-11-17T225118Z-dff3.tar.zst) |
| u0009dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225052Z-1481](../xterm-320/pairs/2026-11-17T225052Z-1481.tar.zst) |
| u00058c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225027Z-3619](../xterm-320/pairs/2026-11-17T225027Z-3619.tar.zst) |
| u0003b1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T225001Z-bd0d](../xterm-320/pairs/2026-11-17T225001Z-bd0d.tar.zst) |
| u0001cd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224936Z-dae3](../xterm-320/pairs/2026-11-17T224936Z-dae3.tar.zst) |
| u000142 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224911Z-f989](../xterm-320/pairs/2026-11-17T224911Z-f989.tar.zst) |
| u0000b8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224847Z-57a2](../xterm-320/pairs/2026-11-17T224847Z-57a2.tar.zst) |
| u0000b0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224822Z-00e3](../xterm-320/pairs/2026-11-17T224822Z-00e3.tar.zst) |
| u0000aa <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224757Z-4315](../xterm-320/pairs/2026-11-17T224757Z-4315.tar.zst) |
| u0000a0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224732Z-e86d](../xterm-320/pairs/2026-11-17T224732Z-e86d.tar.zst) |
| u00007e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224706Z-768f](../xterm-320/pairs/2026-11-17T224706Z-768f.tar.zst) |
| u00007d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224641Z-60b4](../xterm-320/pairs/2026-11-17T224641Z-60b4.tar.zst) |
| u00007c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224617Z-f428](../xterm-320/pairs/2026-11-17T224617Z-f428.tar.zst) |
| u00007b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224552Z-527b](../xterm-320/pairs/2026-11-17T224552Z-527b.tar.zst) |
| u00007a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224527Z-d52b](../xterm-320/pairs/2026-11-17T224527Z-d52b.tar.zst) |
| u000079 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224501Z-c3b0](../xterm-320/pairs/2026-11-17T224501Z-c3b0.tar.zst) |
| u000078 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224435Z-46f2](../xterm-320/pairs/2026-11-17T224435Z-46f2.tar.zst) |
| u000077 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224309Z-6020](../xterm-320/pairs/2026-11-17T224309Z-6020.tar.zst) |
| u000076 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224242Z-ac48](../xterm-320/pairs/2026-11-17T224242Z-ac48.tar.zst) |
| u000075 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224216Z-f2b1](../xterm-320/pairs/2026-11-17T224216Z-f2b1.tar.zst) |
| u000074 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224149Z-692a](../xterm-320/pairs/2026-11-17T224149Z-692a.tar.zst) |
| u000073 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224124Z-d15d](../xterm-320/pairs/2026-11-17T224124Z-d15d.tar.zst) |
| u000072 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224028Z-7c60](../xterm-320/pairs/2026-11-17T224028Z-7c60.tar.zst) |
| u000071 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T224000Z-8443](../xterm-320/pairs/2026-11-17T224000Z-8443.tar.zst) |
| u000070 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223932Z-233f](../xterm-320/pairs/2026-11-17T223932Z-233f.tar.zst) |
| u00006f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223904Z-e22d](../xterm-320/pairs/2026-11-17T223904Z-e22d.tar.zst) |
| u00006e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223837Z-8dc6](../xterm-320/pairs/2026-11-17T223837Z-8dc6.tar.zst) |
| u00006d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223809Z-9e2b](../xterm-320/pairs/2026-11-17T223809Z-9e2b.tar.zst) |
| u00006c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223742Z-d1bf](../xterm-320/pairs/2026-11-17T223742Z-d1bf.tar.zst) |
| u00006b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223715Z-2579](../xterm-320/pairs/2026-11-17T223715Z-2579.tar.zst) |
| u00006a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223649Z-3ef0](../xterm-320/pairs/2026-11-17T223649Z-3ef0.tar.zst) |
| u000069 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223552Z-b14a](../xterm-320/pairs/2026-11-17T223552Z-b14a.tar.zst) |
| u000068 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223452Z-beda](../xterm-320/pairs/2026-11-17T223452Z-beda.tar.zst) |
| u000067 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223425Z-65ca](../xterm-320/pairs/2026-11-17T223425Z-65ca.tar.zst) |
| u000066 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223357Z-ead3](../xterm-320/pairs/2026-11-17T223357Z-ead3.tar.zst) |
| u000065 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223302Z-ec30](../xterm-320/pairs/2026-11-17T223302Z-ec30.tar.zst) |
| u000064 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223237Z-8273](../xterm-320/pairs/2026-11-17T223237Z-8273.tar.zst) |
| u000063 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223111Z-e617](../xterm-320/pairs/2026-11-17T223111Z-e617.tar.zst) |
| u000062 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223043Z-227e](../xterm-320/pairs/2026-11-17T223043Z-227e.tar.zst) |
| u000061 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T223016Z-4c49](../xterm-320/pairs/2026-11-17T223016Z-4c49.tar.zst) |
| u000060 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222948Z-57de](../xterm-320/pairs/2026-11-17T222948Z-57de.tar.zst) |
| u00005f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222921Z-03b1](../xterm-320/pairs/2026-11-17T222921Z-03b1.tar.zst) |
| u00005e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222855Z-0249](../xterm-320/pairs/2026-11-17T222855Z-0249.tar.zst) |
| u00005d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222831Z-c4d9](../xterm-320/pairs/2026-11-17T222831Z-c4d9.tar.zst) |
| u00005c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222806Z-cfbd](../xterm-320/pairs/2026-11-17T222806Z-cfbd.tar.zst) |
| u00005b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222741Z-a3ec](../xterm-320/pairs/2026-11-17T222741Z-a3ec.tar.zst) |
| u00005a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222716Z-7a89](../xterm-320/pairs/2026-11-17T222716Z-7a89.tar.zst) |
| u000059 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222652Z-7e45](../xterm-320/pairs/2026-11-17T222652Z-7e45.tar.zst) |
| u000058 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222628Z-3df0](../xterm-320/pairs/2026-11-17T222628Z-3df0.tar.zst) |
| u000057 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222605Z-3eea](../xterm-320/pairs/2026-11-17T222605Z-3eea.tar.zst) |
| u000056 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222541Z-4896](../xterm-320/pairs/2026-11-17T222541Z-4896.tar.zst) |
| u000055 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222517Z-217b](../xterm-320/pairs/2026-11-17T222517Z-217b.tar.zst) |
| u000054 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222453Z-32fb](../xterm-320/pairs/2026-11-17T222453Z-32fb.tar.zst) |
| u000053 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222330Z-7a9f](../xterm-320/pairs/2026-11-17T222330Z-7a9f.tar.zst) |
| u000052 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222234Z-1819](../xterm-320/pairs/2026-11-17T222234Z-1819.tar.zst) |
| u000051 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222208Z-62c3](../xterm-320/pairs/2026-11-17T222208Z-62c3.tar.zst) |
| u000050 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222144Z-d5c7](../xterm-320/pairs/2026-11-17T222144Z-d5c7.tar.zst) |
| u00004f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222120Z-baa8](../xterm-320/pairs/2026-11-17T222120Z-baa8.tar.zst) |
| u00004e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222055Z-1390](../xterm-320/pairs/2026-11-17T222055Z-1390.tar.zst) |
| u00004d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222030Z-e37f](../xterm-320/pairs/2026-11-17T222030Z-e37f.tar.zst) |
| u00004c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T222006Z-22c4](../xterm-320/pairs/2026-11-17T222006Z-22c4.tar.zst) |
| u00004b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221943Z-9394](../xterm-320/pairs/2026-11-17T221943Z-9394.tar.zst) |
| u00004a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221920Z-cea3](../xterm-320/pairs/2026-11-17T221920Z-cea3.tar.zst) |
| u000049 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221856Z-b9d4](../xterm-320/pairs/2026-11-17T221856Z-b9d4.tar.zst) |
| u000048 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221833Z-7187](../xterm-320/pairs/2026-11-17T221833Z-7187.tar.zst) |
| u000047 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221809Z-0d29](../xterm-320/pairs/2026-11-17T221809Z-0d29.tar.zst) |
| u000046 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221746Z-d118](../xterm-320/pairs/2026-11-17T221746Z-d118.tar.zst) |
| u000045 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221722Z-eab2](../xterm-320/pairs/2026-11-17T221722Z-eab2.tar.zst) |
| u000044 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221658Z-97b4](../xterm-320/pairs/2026-11-17T221658Z-97b4.tar.zst) |
| u000043 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221634Z-da42](../xterm-320/pairs/2026-11-17T221634Z-da42.tar.zst) |
| u000042 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221610Z-f1e6](../xterm-320/pairs/2026-11-17T221610Z-f1e6.tar.zst) |
| u000041 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221546Z-8889](../xterm-320/pairs/2026-11-17T221546Z-8889.tar.zst) |
| u000040 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221523Z-0a1b](../xterm-320/pairs/2026-11-17T221523Z-0a1b.tar.zst) |
| u00003f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221459Z-a863](../xterm-320/pairs/2026-11-17T221459Z-a863.tar.zst) |
| u00003e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221436Z-c309](../xterm-320/pairs/2026-11-17T221436Z-c309.tar.zst) |
| u00003d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221412Z-d0fc](../xterm-320/pairs/2026-11-17T221412Z-d0fc.tar.zst) |
| u00003c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221349Z-6666](../xterm-320/pairs/2026-11-17T221349Z-6666.tar.zst) |
| u00003b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221226Z-4484](../xterm-320/pairs/2026-11-17T221226Z-4484.tar.zst) |
| u00003a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221131Z-6f48](../xterm-320/pairs/2026-11-17T221131Z-6f48.tar.zst) |
| u000039 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221108Z-da86](../xterm-320/pairs/2026-11-17T221108Z-da86.tar.zst) |
| u000038 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221044Z-ae76](../xterm-320/pairs/2026-11-17T221044Z-ae76.tar.zst) |
| u000037 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T221020Z-5b76](../xterm-320/pairs/2026-11-17T221020Z-5b76.tar.zst) |
| u000036 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220956Z-3548](../xterm-320/pairs/2026-11-17T220956Z-3548.tar.zst) |
| u000035 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220932Z-f42f](../xterm-320/pairs/2026-11-17T220932Z-f42f.tar.zst) |
| u000034 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220908Z-f59a](../xterm-320/pairs/2026-11-17T220908Z-f59a.tar.zst) |
| u000033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220843Z-8f6f](../xterm-320/pairs/2026-11-17T220843Z-8f6f.tar.zst) |
| u000032 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220820Z-26db](../xterm-320/pairs/2026-11-17T220820Z-26db.tar.zst) |
| u000031 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220755Z-3092](../xterm-320/pairs/2026-11-17T220755Z-3092.tar.zst) |
| u000030 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220731Z-224a](../xterm-320/pairs/2026-11-17T220731Z-224a.tar.zst) |
| u00002f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220708Z-d872](../xterm-320/pairs/2026-11-17T220708Z-d872.tar.zst) |
| u00002e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220644Z-cfd2](../xterm-320/pairs/2026-11-17T220644Z-cfd2.tar.zst) |
| u00002d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220620Z-3f2b](../xterm-320/pairs/2026-11-17T220620Z-3f2b.tar.zst) |
| u00002c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220556Z-b891](../xterm-320/pairs/2026-11-17T220556Z-b891.tar.zst) |
| u00002b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220531Z-18f3](../xterm-320/pairs/2026-11-17T220531Z-18f3.tar.zst) |
| u00002a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220507Z-582f](../xterm-320/pairs/2026-11-17T220507Z-582f.tar.zst) |
| u000029 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220443Z-1a80](../xterm-320/pairs/2026-11-17T220443Z-1a80.tar.zst) |
| u000028 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220419Z-263c](../xterm-320/pairs/2026-11-17T220419Z-263c.tar.zst) |
| u000027 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220355Z-a916](../xterm-320/pairs/2026-11-17T220355Z-a916.tar.zst) |
| u000026 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220331Z-cc02](../xterm-320/pairs/2026-11-17T220331Z-cc02.tar.zst) |
| u000025 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220307Z-1f81](../xterm-320/pairs/2026-11-17T220307Z-1f81.tar.zst) |
| u000024 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220243Z-776e](../xterm-320/pairs/2026-11-17T220243Z-776e.tar.zst) |
| u000023 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220219Z-05ff](../xterm-320/pairs/2026-11-17T220219Z-05ff.tar.zst) |
| u000022 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220155Z-35fe](../xterm-320/pairs/2026-11-17T220155Z-35fe.tar.zst) |
| u000021 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220131Z-2868](../xterm-320/pairs/2026-11-17T220131Z-2868.tar.zst) |
| u000020 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T220107Z-f85e](../xterm-320/pairs/2026-11-17T220107Z-f85e.tar.zst) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/1e/1eabd71bd7e35009ea168bd91c3b1fa8137837db76a801f9840302b0aebe4be4.png" alt="Captured terminal output" width="240"> | [2026-11-17T232032Z-fd33](../xterm-320/pairs/2026-11-17T232032Z-fd33.tar.zst) |
| u01f1ff <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T232005Z-280d](../xterm-320/pairs/2026-11-17T232005Z-280d.tar.zst) |
| u01f1e6-01f1e7-01f1e8-01f1e9 <sub>draft</sub> | pass ×2 | Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T231940Z-fda7](../xterm-320/pairs/2026-11-17T231940Z-fda7.tar.zst) |
| u01f1e6-01f1e7-01f1e8 <sub>draft</sub> | fail ×2 | expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-17T231914Z-319f](../xterm-320/pairs/2026-11-17T231914Z-319f.tar.zst) |
| u01f1e6-01f1e7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T231850Z-a427](../xterm-320/pairs/2026-11-17T231850Z-a427.tar.zst) |
| u01f1e6 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T231825Z-9ca0](../xterm-320/pairs/2026-11-17T231825Z-9ca0.tar.zst) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 | <img src="../media/c5/c555bbef236958d936efaf7516d7874370e50d939e7e804a8ee074eb999581ba.png" alt="Captured terminal output" width="240"> | [2026-11-17T233048Z-7129](../xterm-320/pairs/2026-11-17T233048Z-7129.tar.zst) |
| u0119d1 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T233020Z-fba9](../xterm-320/pairs/2026-11-17T233020Z-fba9.tar.zst) |
| u0116b6 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T232951Z-dafd](../xterm-320/pairs/2026-11-17T232951Z-dafd.tar.zst) |
| u0110b7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T232923Z-aa1f](../xterm-320/pairs/2026-11-17T232923Z-aa1f.tar.zst) |
| u011082 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T232725Z-34a8](../xterm-320/pairs/2026-11-17T232725Z-34a8.tar.zst) |
| u011002 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T232629Z-5bbc](../xterm-320/pairs/2026-11-17T232629Z-5bbc.tar.zst) |
| u00abe9 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T232603Z-b54b](../xterm-320/pairs/2026-11-17T232603Z-b54b.tar.zst) |
| u00aaee <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T232538Z-78e4](../xterm-320/pairs/2026-11-17T232538Z-78e4.tar.zst) |
| u00a952 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T232412Z-7852](../xterm-320/pairs/2026-11-17T232412Z-7852.tar.zst) |
| u001ba7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T232315Z-ead1](../xterm-320/pairs/2026-11-17T232315Z-ead1.tar.zst) |
| u00102c <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T232248Z-fddb](../xterm-320/pairs/2026-11-17T232248Z-fddb.tar.zst) |
| u000d02 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T232153Z-663f](../xterm-320/pairs/2026-11-17T232153Z-663f.tar.zst) |
| u000c44 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T232126Z-f8de](../xterm-320/pairs/2026-11-17T232126Z-f8de.tar.zst) |
| u00093b <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T232100Z-851f](../xterm-320/pairs/2026-11-17T232100Z-851f.tar.zst) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · u01f600-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T233332Z-ff31](../xterm-320/pairs/2026-11-17T233332Z-ff31.tar.zst) |
| u002764-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T233307Z-2d5a](../xterm-320/pairs/2026-11-17T233307Z-2d5a.tar.zst) |
| u00263a-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T233241Z-808d](../xterm-320/pairs/2026-11-17T233241Z-808d.tar.zst) |
| u00231a-00fe0e <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T233215Z-cbb0](../xterm-320/pairs/2026-11-17T233215Z-cbb0.tar.zst) |
| u000041-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T233118Z-c5fb](../xterm-320/pairs/2026-11-17T233118Z-c5fb.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 | <img src="../media/9b/9bac11ba6169ae69730ea9cdcc07bd5f42dc8442271366c0a5fce904a597debc.png" alt="Captured terminal output" width="240"> | [2026-11-16T201649Z-f1e8](../xterm-320/pairs/2026-11-16T201649Z-f1e8.tar.zst) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 | <img src="../media/04/043a25b3b0b3b483f502f84c8caa444459cbb094966f3ca06b649fe5c88e2cd8.png" alt="Captured terminal output" width="240"> | [2026-11-17T233743Z-e903](../xterm-320/pairs/2026-11-17T233743Z-e903.tar.zst) |
| u01f600-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T233616Z-1a77](../xterm-320/pairs/2026-11-17T233616Z-1a77.tar.zst) |
| u002764-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T233518Z-8011](../xterm-320/pairs/2026-11-17T233518Z-8011.tar.zst) |
| u00263a-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T233449Z-2c2c](../xterm-320/pairs/2026-11-17T233449Z-2c2c.tar.zst) |
| u00231a-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T233423Z-ab4c](../xterm-320/pairs/2026-11-17T233423Z-ab4c.tar.zst) |
| u000041-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T233358Z-2ff0](../xterm-320/pairs/2026-11-17T233358Z-2ff0.tar.zst) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/a7/a7d6bb830534396a182630bdbd13bc72ab0052eb5d658746eecbb6c516cb2fad.png" alt="Captured terminal output" width="240"> | [2026-11-18T000418Z-a77c](../xterm-320/pairs/2026-11-18T000418Z-a77c.tar.zst) |
| u01fafa <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T000354Z-6b09](../xterm-320/pairs/2026-11-18T000354Z-6b09.tar.zst) |
| u01faf9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T000329Z-af34](../xterm-320/pairs/2026-11-18T000329Z-af34.tar.zst) |
| u01faeb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T000304Z-e88d](../xterm-320/pairs/2026-11-18T000304Z-e88d.tar.zst) |
| u01fae8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T000239Z-56ce](../xterm-320/pairs/2026-11-18T000239Z-56ce.tar.zst) |
| u01fadd <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T000214Z-3a16](../xterm-320/pairs/2026-11-18T000214Z-3a16.tar.zst) |
| u01facc <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T000149Z-7925](../xterm-320/pairs/2026-11-18T000149Z-7925.tar.zst) |
| u01fa8d <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T000125Z-fd68](../xterm-320/pairs/2026-11-18T000125Z-fd68.tar.zst) |
| u01fa8c <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T000100Z-6797](../xterm-320/pairs/2026-11-18T000100Z-6797.tar.zst) |
| u01fa8b <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-18T000036Z-b07f](../xterm-320/pairs/2026-11-18T000036Z-b07f.tar.zst) |
| u01f9b9 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-18T000011Z-f35c](../xterm-320/pairs/2026-11-18T000011Z-f35c.tar.zst) |
| u01f945 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235947Z-5c4f](../xterm-320/pairs/2026-11-17T235947Z-5c4f.tar.zst) |
| u01f939 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235922Z-7c95](../xterm-320/pairs/2026-11-17T235922Z-7c95.tar.zst) |
| u01f919 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235857Z-54b1](../xterm-320/pairs/2026-11-17T235857Z-54b1.tar.zst) |
| u01f6d9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T235831Z-4c68](../xterm-320/pairs/2026-11-17T235831Z-4c68.tar.zst) |
| u01f6d8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235805Z-1c16](../xterm-320/pairs/2026-11-17T235805Z-1c16.tar.zst) |
| u01f6b4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235740Z-673c](../xterm-320/pairs/2026-11-17T235740Z-673c.tar.zst) |
| u01f6a3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235714Z-680c](../xterm-320/pairs/2026-11-17T235714Z-680c.tar.zst) |
| u01f645 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235648Z-eb4d](../xterm-320/pairs/2026-11-17T235648Z-eb4d.tar.zst) |
| u01f595 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235622Z-7b42](../xterm-320/pairs/2026-11-17T235622Z-7b42.tar.zst) |
| u01f54b <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235556Z-5bb1](../xterm-320/pairs/2026-11-17T235556Z-5bb1.tar.zst) |
| u01f48f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235500Z-3208](../xterm-320/pairs/2026-11-17T235500Z-3208.tar.zst) |
| u01f3c7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235305Z-c836](../xterm-320/pairs/2026-11-17T235305Z-c836.tar.zst) |
| u01f3c4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235139Z-4720](../xterm-320/pairs/2026-11-17T235139Z-4720.tar.zst) |
| u01f248 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235041Z-4fcd](../xterm-320/pairs/2026-11-17T235041Z-4fcd.tar.zst) |
| u01d300 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T235014Z-dc18](../xterm-320/pairs/2026-11-17T235014Z-dc18.tar.zst) |
| u01aff5 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234947Z-b3b6](../xterm-320/pairs/2026-11-17T234947Z-b3b6.tar.zst) |
| u01aff0 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234820Z-5453](../xterm-320/pairs/2026-11-17T234820Z-5453.tar.zst) |
| u018d80 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234751Z-44c5](../xterm-320/pairs/2026-11-17T234751Z-44c5.tar.zst) |
| u00ffe6 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234723Z-07fd](../xterm-320/pairs/2026-11-17T234723Z-07fd.tar.zst) |
| u00ffe3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234655Z-bd31](../xterm-320/pairs/2026-11-17T234655Z-bd31.tar.zst) |
| u00ffe2 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234630Z-3237](../xterm-320/pairs/2026-11-17T234630Z-3237.tar.zst) |
| u00ff5d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234605Z-bd2e](../xterm-320/pairs/2026-11-17T234605Z-bd2e.tar.zst) |
| u00ff5c <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234539Z-c191](../xterm-320/pairs/2026-11-17T234539Z-c191.tar.zst) |
| u00ff5a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234413Z-c542](../xterm-320/pairs/2026-11-17T234413Z-c542.tar.zst) |
| u00ff41 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234345Z-ce0f](../xterm-320/pairs/2026-11-17T234345Z-ce0f.tar.zst) |
| u00ff3d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234317Z-0957](../xterm-320/pairs/2026-11-17T234317Z-0957.tar.zst) |
| u00ff21 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234150Z-341f](../xterm-320/pairs/2026-11-17T234150Z-341f.tar.zst) |
| u00ff1f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234124Z-fff8](../xterm-320/pairs/2026-11-17T234124Z-fff8.tar.zst) |
| u00ff0d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234057Z-4ef1](../xterm-320/pairs/2026-11-17T234057Z-4ef1.tar.zst) |
| u00ff05 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234030Z-4dd7](../xterm-320/pairs/2026-11-17T234030Z-4dd7.tar.zst) |
| u00a016 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T234005Z-3ec7](../xterm-320/pairs/2026-11-17T234005Z-3ec7.tar.zst) |
| u0031ef <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T233939Z-fe13](../xterm-320/pairs/2026-11-17T233939Z-fe13.tar.zst) |
| u003015 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T233842Z-d0d7](../xterm-320/pairs/2026-11-17T233842Z-d0d7.tar.zst) |
| u00274e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T233814Z-9da6](../xterm-320/pairs/2026-11-17T233814Z-9da6.tar.zst) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <img src="../media/d5/d51dac6931a676864bc76f2f594adbec49fd193b1541d7b624e439a4def66951.png" alt="Captured terminal output" width="240"> | [2026-11-18T000513Z-92ba](../xterm-320/pairs/2026-11-18T000513Z-92ba.tar.zst) |
| u01f469-00200d-01f4bb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-18T000444Z-bf37](../xterm-320/pairs/2026-11-18T000444Z-bf37.tar.zst) |
