# xterm-220--wcwidth-spec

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
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 | <img src="../media/51/512e9df6646e8232836e9bc58d43c70a6ef22462ba6017cb00dd772166a66bae.png" alt="Captured terminal output" width="240"> | [2026-11-17T170900Z-7077](../xterm-220/pairs/2026-11-17T170900Z-7077.tar.zst) |
| u0000ad <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T170837Z-c1c6](../xterm-220/pairs/2026-11-17T170837Z-c1c6.tar.zst) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/76/760d25196dfee64d8b1767974ab19145b33867f92bd7c25f6d2112b809709cf0.png" alt="Captured terminal output" width="240"> | [2026-11-17T171125Z-35a2](../xterm-220/pairs/2026-11-17T171125Z-35a2.tar.zst) |
| u00d7b0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T171101Z-c01a](../xterm-220/pairs/2026-11-17T171101Z-c01a.tar.zst) |
| u0011ff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T171037Z-c640](../xterm-220/pairs/2026-11-17T171037Z-c640.tar.zst) |
| u001160 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T171013Z-2487](../xterm-220/pairs/2026-11-17T171013Z-2487.tar.zst) |
| u00115f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T170949Z-b2ba](../xterm-220/pairs/2026-11-17T170949Z-b2ba.tar.zst) |
| u001100-001161-0011a8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T170925Z-302a](../xterm-220/pairs/2026-11-17T170925Z-302a.tar.zst) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/c2/c214460a154ab85e8d8de1295003f4be5131a46033cab25d9e028478b42c4b24.png" alt="Captured terminal output" width="240"> | [2026-11-17T171458Z-1f84](../xterm-220/pairs/2026-11-17T171458Z-1f84.tar.zst) |
| u000d9a-000dca-000d9a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T171434Z-a81e](../xterm-220/pairs/2026-11-17T171434Z-a81e.tar.zst) |
| u000c95-000ccd-000c95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T171411Z-3ea3](../xterm-220/pairs/2026-11-17T171411Z-3ea3.tar.zst) |
| u000b95-000bcd-000b95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T171347Z-5978](../xterm-220/pairs/2026-11-17T171347Z-5978.tar.zst) |
| u000915-00094d-00200c-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T171324Z-4446](../xterm-220/pairs/2026-11-17T171324Z-4446.tar.zst) |
| u000915-00094d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T171300Z-a430](../xterm-220/pairs/2026-11-17T171300Z-a430.tar.zst) |
| u000915-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T171237Z-8983](../xterm-220/pairs/2026-11-17T171237Z-8983.tar.zst) |
| u000915-00093c-00094d-00200d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T171213Z-6495](../xterm-220/pairs/2026-11-17T171213Z-6495.tar.zst) |
| u000915-00093c-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T171150Z-9c7a](../xterm-220/pairs/2026-11-17T171150Z-9c7a.tar.zst) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 | <img src="../media/62/62528d48ad4ff71080733969e5a27a7c5252ba160249bbf6e4399d5ede06ac03.png" alt="Captured terminal output" width="240"> | [2026-11-17T173058Z-53d8](../xterm-220/pairs/2026-11-17T173058Z-53d8.tar.zst) |
| u01e08f <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T173033Z-f03c](../xterm-220/pairs/2026-11-17T173033Z-f03c.tar.zst) |
| u01da3b <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T173008Z-8875](../xterm-220/pairs/2026-11-17T173008Z-8875.tar.zst) |
| u011df0 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T172943Z-d435](../xterm-220/pairs/2026-11-17T172943Z-d435.tar.zst) |
| u011cb2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172918Z-dacf](../xterm-220/pairs/2026-11-17T172918Z-dacf.tar.zst) |
| u011839 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172853Z-ec47](../xterm-220/pairs/2026-11-17T172853Z-ec47.tar.zst) |
| u0114c2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172828Z-1d8f](../xterm-220/pairs/2026-11-17T172828Z-1d8f.tar.zst) |
| u011442 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172803Z-03be](../xterm-220/pairs/2026-11-17T172803Z-03be.tar.zst) |
| u011301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172738Z-f949](../xterm-220/pairs/2026-11-17T172738Z-f949.tar.zst) |
| u0110b9 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172712Z-35f7](../xterm-220/pairs/2026-11-17T172712Z-35f7.tar.zst) |
| u011046 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172648Z-0520](../xterm-220/pairs/2026-11-17T172648Z-0520.tar.zst) |
| u010a06 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172624Z-832c](../xterm-220/pairs/2026-11-17T172624Z-832c.tar.zst) |
| u00a8c4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172559Z-64c7](../xterm-220/pairs/2026-11-17T172559Z-64c7.tar.zst) |
| u00a672 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172536Z-e532](../xterm-220/pairs/2026-11-17T172536Z-e532.tar.zst) |
| u00a670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172512Z-d635](../xterm-220/pairs/2026-11-17T172512Z-d635.tar.zst) |
| u0020e4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172448Z-849d](../xterm-220/pairs/2026-11-17T172448Z-849d.tar.zst) |
| u0020e2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172425Z-1818](../xterm-220/pairs/2026-11-17T172425Z-1818.tar.zst) |
| u0020e0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172401Z-9f89](../xterm-220/pairs/2026-11-17T172401Z-9f89.tar.zst) |
| u0020dd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172337Z-3bf6](../xterm-220/pairs/2026-11-17T172337Z-3bf6.tar.zst) |
| u001dff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172314Z-e082](../xterm-220/pairs/2026-11-17T172314Z-e082.tar.zst) |
| u001b73 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172250Z-e5df](../xterm-220/pairs/2026-11-17T172250Z-e5df.tar.zst) |
| u001aec <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T172226Z-7a93](../xterm-220/pairs/2026-11-17T172226Z-7a93.tar.zst) |
| u001ade <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T172203Z-0867](../xterm-220/pairs/2026-11-17T172203Z-0867.tar.zst) |
| u001abe <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172139Z-3a7d](../xterm-220/pairs/2026-11-17T172139Z-3a7d.tar.zst) |
| u001752 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172116Z-ba84](../xterm-220/pairs/2026-11-17T172116Z-ba84.tar.zst) |
| u001086 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172052Z-db8a](../xterm-220/pairs/2026-11-17T172052Z-db8a.tar.zst) |
| u001074 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172028Z-72e4](../xterm-220/pairs/2026-11-17T172028Z-72e4.tar.zst) |
| u000d4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172004Z-9a6f](../xterm-220/pairs/2026-11-17T172004Z-9a6f.tar.zst) |
| u000d41 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T171941Z-55b8](../xterm-220/pairs/2026-11-17T171941Z-55b8.tar.zst) |
| u000c4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T171918Z-79ab](../xterm-220/pairs/2026-11-17T171918Z-79ab.tar.zst) |
| u000bcd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T171854Z-2699](../xterm-220/pairs/2026-11-17T171854Z-2699.tar.zst) |
| u000b63 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T171831Z-3922](../xterm-220/pairs/2026-11-17T171831Z-3922.tar.zst) |
| u000acd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T171808Z-87fb](../xterm-220/pairs/2026-11-17T171808Z-87fb.tar.zst) |
| u0009cd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T171744Z-1a21](../xterm-220/pairs/2026-11-17T171744Z-1a21.tar.zst) |
| u000670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T171721Z-ebbf](../xterm-220/pairs/2026-11-17T171721Z-ebbf.tar.zst) |
| u000489 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T171657Z-1f41](../xterm-220/pairs/2026-11-17T171657Z-1f41.tar.zst) |
| u000488 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T171634Z-ff42](../xterm-220/pairs/2026-11-17T171634Z-ff42.tar.zst) |
| u000301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T171610Z-24ed](../xterm-220/pairs/2026-11-17T171610Z-24ed.tar.zst) |
| u000061-000301-000308 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T171547Z-cf6c](../xterm-220/pairs/2026-11-17T171547Z-cf6c.tar.zst) |
| latin-combining-acute <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T171523Z-a5f3](../xterm-220/pairs/2026-11-17T171523Z-a5f3.tar.zst) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <img src="../media/4b/4be05d7fb4ca82dbdf32dbcac44ebc7fd0d293129be5bdab7388dc99ede3fd6f.png" alt="Captured terminal output" width="240"> | [2026-11-17T173300Z-555f](../xterm-220/pairs/2026-11-17T173300Z-555f.tar.zst) |
| u01f44d-01f3fb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T173236Z-bc81](../xterm-220/pairs/2026-11-17T173236Z-bc81.tar.zst) |
| u01f3ff <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T173212Z-7e5e](../xterm-220/pairs/2026-11-17T173212Z-7e5e.tar.zst) |
| u01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T173148Z-a7aa](../xterm-220/pairs/2026-11-17T173148Z-a7aa.tar.zst) |
| u000041-01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-17T173124Z-f5f1](../xterm-220/pairs/2026-11-17T173124Z-f5f1.tar.zst) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 | <img src="../media/c9/c9aed09693df8935207e1795e4fb401bf310723d47669a734127f43c5611d3f0.png" alt="Captured terminal output" width="240"> | [2026-11-17T183727Z-2db4](../xterm-220/pairs/2026-11-17T183727Z-2db4.tar.zst) |
| u01f7ff <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183701Z-5eb3](../xterm-220/pairs/2026-11-17T183701Z-5eb3.tar.zst) |
| u01f7f1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183636Z-1441](../xterm-220/pairs/2026-11-17T183636Z-1441.tar.zst) |
| u01f67f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183611Z-912a](../xterm-220/pairs/2026-11-17T183611Z-912a.tar.zst) |
| u01f3cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183546Z-111d](../xterm-220/pairs/2026-11-17T183546Z-111d.tar.zst) |
| u01f18d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183521Z-5244](../xterm-220/pairs/2026-11-17T183521Z-5244.tar.zst) |
| u01f093 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183455Z-6e80](../xterm-220/pairs/2026-11-17T183455Z-6e80.tar.zst) |
| u01e12c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183430Z-cffc](../xterm-220/pairs/2026-11-17T183430Z-cffc.tar.zst) |
| u01d74e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183406Z-ca9a](../xterm-220/pairs/2026-11-17T183406Z-ca9a.tar.zst) |
| u01cec0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183341Z-1529](../xterm-220/pairs/2026-11-17T183341Z-1529.tar.zst) |
| u016800 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183317Z-d9c5](../xterm-220/pairs/2026-11-17T183317Z-d9c5.tar.zst) |
| u016100 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183254Z-a793](../xterm-220/pairs/2026-11-17T183254Z-a793.tar.zst) |
| u012550 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183230Z-c321](../xterm-220/pairs/2026-11-17T183230Z-c321.tar.zst) |
| u01247f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183206Z-0819](../xterm-220/pairs/2026-11-17T183206Z-0819.tar.zst) |
| u011a83 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183142Z-99a7](../xterm-220/pairs/2026-11-17T183142Z-99a7.tar.zst) |
| u011172 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183117Z-d02d](../xterm-220/pairs/2026-11-17T183117Z-d02d.tar.zst) |
| u010ec9 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183052Z-ff02](../xterm-220/pairs/2026-11-17T183052Z-ff02.tar.zst) |
| u00ffee <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183026Z-92f3](../xterm-220/pairs/2026-11-17T183026Z-92f3.tar.zst) |
| u00ffed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183001Z-3ad9](../xterm-220/pairs/2026-11-17T183001Z-3ad9.tar.zst) |
| u00ffe8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182935Z-12b9](../xterm-220/pairs/2026-11-17T182935Z-12b9.tar.zst) |
| u00ffda <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182910Z-b402](../xterm-220/pairs/2026-11-17T182910Z-b402.tar.zst) |
| u00ffd7 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182844Z-7b0d](../xterm-220/pairs/2026-11-17T182844Z-7b0d.tar.zst) |
| u00ffd2 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182819Z-d0bf](../xterm-220/pairs/2026-11-17T182819Z-d0bf.tar.zst) |
| u00ff9f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182754Z-c0cd](../xterm-220/pairs/2026-11-17T182754Z-c0cd.tar.zst) |
| u00ff71 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182729Z-cbe7](../xterm-220/pairs/2026-11-17T182729Z-cbe7.tar.zst) |
| u00ff6f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182704Z-005b](../xterm-220/pairs/2026-11-17T182704Z-005b.tar.zst) |
| u00ff66 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182641Z-dc53](../xterm-220/pairs/2026-11-17T182641Z-dc53.tar.zst) |
| u00ff64 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182617Z-bacc](../xterm-220/pairs/2026-11-17T182617Z-bacc.tar.zst) |
| u00abd0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182553Z-2dc6](../xterm-220/pairs/2026-11-17T182553Z-2dc6.tar.zst) |
| u00ab6c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182529Z-5132](../xterm-220/pairs/2026-11-17T182529Z-5132.tar.zst) |
| u00a7dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182505Z-8f31](../xterm-220/pairs/2026-11-17T182505Z-8f31.tar.zst) |
| u002986 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182441Z-8d7f](../xterm-220/pairs/2026-11-17T182441Z-8d7f.tar.zst) |
| u0027ed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182417Z-9e70](../xterm-220/pairs/2026-11-17T182417Z-9e70.tar.zst) |
| u0027e8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182353Z-df35](../xterm-220/pairs/2026-11-17T182353Z-df35.tar.zst) |
| u00270d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182330Z-c4b4](../xterm-220/pairs/2026-11-17T182330Z-c4b4.tar.zst) |
| u002642 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182306Z-44c7](../xterm-220/pairs/2026-11-17T182306Z-44c7.tar.zst) |
| u0025cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182242Z-595c](../xterm-220/pairs/2026-11-17T182242Z-595c.tar.zst) |
| u0025c1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182218Z-70e5](../xterm-220/pairs/2026-11-17T182218Z-70e5.tar.zst) |
| u002596 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182154Z-14b9](../xterm-220/pairs/2026-11-17T182154Z-14b9.tar.zst) |
| u00249c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182131Z-c713](../xterm-220/pairs/2026-11-17T182131Z-c713.tar.zst) |
| u002206 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182107Z-e625](../xterm-220/pairs/2026-11-17T182107Z-e625.tar.zst) |
| u002135 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182043Z-7bec](../xterm-220/pairs/2026-11-17T182043Z-7bec.tar.zst) |
| u0020c4 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182019Z-67a3](../xterm-220/pairs/2026-11-17T182019Z-67a3.tar.zst) |
| u002033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181956Z-5052](../xterm-220/pairs/2026-11-17T181956Z-5052.tar.zst) |
| u00201d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181932Z-39d4](../xterm-220/pairs/2026-11-17T181932Z-39d4.tar.zst) |
| u001b33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181908Z-af23](../xterm-220/pairs/2026-11-17T181908Z-af23.tar.zst) |
| u001a4c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181844Z-97cd](../xterm-220/pairs/2026-11-17T181844Z-97cd.tar.zst) |
| u00108e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181821Z-54d4](../xterm-220/pairs/2026-11-17T181821Z-54d4.tar.zst) |
| u000e45 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181757Z-898a](../xterm-220/pairs/2026-11-17T181757Z-898a.tar.zst) |
| u000db3 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181733Z-fb08](../xterm-220/pairs/2026-11-17T181733Z-fb08.tar.zst) |
| u000a36 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181709Z-a3eb](../xterm-220/pairs/2026-11-17T181709Z-a3eb.tar.zst) |
| u000a33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181645Z-c2af](../xterm-220/pairs/2026-11-17T181645Z-c2af.tar.zst) |
| u000a2a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181622Z-a12f](../xterm-220/pairs/2026-11-17T181622Z-a12f.tar.zst) |
| u0009dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181558Z-30c9](../xterm-220/pairs/2026-11-17T181558Z-30c9.tar.zst) |
| u00058c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181534Z-2b81](../xterm-220/pairs/2026-11-17T181534Z-2b81.tar.zst) |
| u0003b1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181510Z-567c](../xterm-220/pairs/2026-11-17T181510Z-567c.tar.zst) |
| u0001cd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181446Z-db9b](../xterm-220/pairs/2026-11-17T181446Z-db9b.tar.zst) |
| u000142 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181422Z-2fdd](../xterm-220/pairs/2026-11-17T181422Z-2fdd.tar.zst) |
| u0000b8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181358Z-6564](../xterm-220/pairs/2026-11-17T181358Z-6564.tar.zst) |
| u0000b0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181334Z-5744](../xterm-220/pairs/2026-11-17T181334Z-5744.tar.zst) |
| u0000aa <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181311Z-797e](../xterm-220/pairs/2026-11-17T181311Z-797e.tar.zst) |
| u0000a0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181247Z-c216](../xterm-220/pairs/2026-11-17T181247Z-c216.tar.zst) |
| u00007e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181223Z-77f4](../xterm-220/pairs/2026-11-17T181223Z-77f4.tar.zst) |
| u00007d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181200Z-ae63](../xterm-220/pairs/2026-11-17T181200Z-ae63.tar.zst) |
| u00007c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181136Z-38d8](../xterm-220/pairs/2026-11-17T181136Z-38d8.tar.zst) |
| u00007b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181112Z-9a60](../xterm-220/pairs/2026-11-17T181112Z-9a60.tar.zst) |
| u00007a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181049Z-26f8](../xterm-220/pairs/2026-11-17T181049Z-26f8.tar.zst) |
| u000079 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181025Z-b692](../xterm-220/pairs/2026-11-17T181025Z-b692.tar.zst) |
| u000078 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181001Z-005f](../xterm-220/pairs/2026-11-17T181001Z-005f.tar.zst) |
| u000077 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180938Z-2dc8](../xterm-220/pairs/2026-11-17T180938Z-2dc8.tar.zst) |
| u000076 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180914Z-7ab9](../xterm-220/pairs/2026-11-17T180914Z-7ab9.tar.zst) |
| u000075 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180851Z-05bb](../xterm-220/pairs/2026-11-17T180851Z-05bb.tar.zst) |
| u000074 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180827Z-5c98](../xterm-220/pairs/2026-11-17T180827Z-5c98.tar.zst) |
| u000073 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180803Z-44ad](../xterm-220/pairs/2026-11-17T180803Z-44ad.tar.zst) |
| u000072 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180739Z-0d67](../xterm-220/pairs/2026-11-17T180739Z-0d67.tar.zst) |
| u000071 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180716Z-1216](../xterm-220/pairs/2026-11-17T180716Z-1216.tar.zst) |
| u000070 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180551Z-e727](../xterm-220/pairs/2026-11-17T180551Z-e727.tar.zst) |
| u00006f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180455Z-a787](../xterm-220/pairs/2026-11-17T180455Z-a787.tar.zst) |
| u00006e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180431Z-313d](../xterm-220/pairs/2026-11-17T180431Z-313d.tar.zst) |
| u00006d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180407Z-fd27](../xterm-220/pairs/2026-11-17T180407Z-fd27.tar.zst) |
| u00006c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180344Z-1486](../xterm-220/pairs/2026-11-17T180344Z-1486.tar.zst) |
| u00006b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180320Z-f824](../xterm-220/pairs/2026-11-17T180320Z-f824.tar.zst) |
| u00006a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180256Z-d752](../xterm-220/pairs/2026-11-17T180256Z-d752.tar.zst) |
| u000069 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180232Z-5ae7](../xterm-220/pairs/2026-11-17T180232Z-5ae7.tar.zst) |
| u000068 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180208Z-7a0d](../xterm-220/pairs/2026-11-17T180208Z-7a0d.tar.zst) |
| u000067 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180145Z-cc26](../xterm-220/pairs/2026-11-17T180145Z-cc26.tar.zst) |
| u000066 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180121Z-7d78](../xterm-220/pairs/2026-11-17T180121Z-7d78.tar.zst) |
| u000065 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180058Z-e9ba](../xterm-220/pairs/2026-11-17T180058Z-e9ba.tar.zst) |
| u000064 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180034Z-9f34](../xterm-220/pairs/2026-11-17T180034Z-9f34.tar.zst) |
| u000063 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180011Z-58f7](../xterm-220/pairs/2026-11-17T180011Z-58f7.tar.zst) |
| u000062 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175947Z-fab7](../xterm-220/pairs/2026-11-17T175947Z-fab7.tar.zst) |
| u000061 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175924Z-a9d1](../xterm-220/pairs/2026-11-17T175924Z-a9d1.tar.zst) |
| u000060 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175900Z-3a6d](../xterm-220/pairs/2026-11-17T175900Z-3a6d.tar.zst) |
| u00005f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175837Z-4c9f](../xterm-220/pairs/2026-11-17T175837Z-4c9f.tar.zst) |
| u00005e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175813Z-f0f9](../xterm-220/pairs/2026-11-17T175813Z-f0f9.tar.zst) |
| u00005d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175750Z-d1db](../xterm-220/pairs/2026-11-17T175750Z-d1db.tar.zst) |
| u00005c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175726Z-5654](../xterm-220/pairs/2026-11-17T175726Z-5654.tar.zst) |
| u00005b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175702Z-11b9](../xterm-220/pairs/2026-11-17T175702Z-11b9.tar.zst) |
| u00005a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175638Z-3580](../xterm-220/pairs/2026-11-17T175638Z-3580.tar.zst) |
| u000059 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175615Z-ec76](../xterm-220/pairs/2026-11-17T175615Z-ec76.tar.zst) |
| u000058 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175551Z-55d1](../xterm-220/pairs/2026-11-17T175551Z-55d1.tar.zst) |
| u000057 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175528Z-fe68](../xterm-220/pairs/2026-11-17T175528Z-fe68.tar.zst) |
| u000056 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175504Z-bf8d](../xterm-220/pairs/2026-11-17T175504Z-bf8d.tar.zst) |
| u000055 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175440Z-6a68](../xterm-220/pairs/2026-11-17T175440Z-6a68.tar.zst) |
| u000054 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175416Z-e458](../xterm-220/pairs/2026-11-17T175416Z-e458.tar.zst) |
| u000053 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175352Z-b77e](../xterm-220/pairs/2026-11-17T175352Z-b77e.tar.zst) |
| u000052 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175329Z-b084](../xterm-220/pairs/2026-11-17T175329Z-b084.tar.zst) |
| u000051 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175305Z-42de](../xterm-220/pairs/2026-11-17T175305Z-42de.tar.zst) |
| u000050 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175241Z-cfa1](../xterm-220/pairs/2026-11-17T175241Z-cfa1.tar.zst) |
| u00004f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175218Z-91e2](../xterm-220/pairs/2026-11-17T175218Z-91e2.tar.zst) |
| u00004e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175154Z-c4c0](../xterm-220/pairs/2026-11-17T175154Z-c4c0.tar.zst) |
| u00004d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175131Z-79e9](../xterm-220/pairs/2026-11-17T175131Z-79e9.tar.zst) |
| u00004c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175107Z-38a3](../xterm-220/pairs/2026-11-17T175107Z-38a3.tar.zst) |
| u00004b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175043Z-903d](../xterm-220/pairs/2026-11-17T175043Z-903d.tar.zst) |
| u00004a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175020Z-aed0](../xterm-220/pairs/2026-11-17T175020Z-aed0.tar.zst) |
| u000049 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174956Z-b8c1](../xterm-220/pairs/2026-11-17T174956Z-b8c1.tar.zst) |
| u000048 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174933Z-cf58](../xterm-220/pairs/2026-11-17T174933Z-cf58.tar.zst) |
| u000047 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174909Z-083b](../xterm-220/pairs/2026-11-17T174909Z-083b.tar.zst) |
| u000046 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174845Z-9f72](../xterm-220/pairs/2026-11-17T174845Z-9f72.tar.zst) |
| u000045 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174822Z-3ff8](../xterm-220/pairs/2026-11-17T174822Z-3ff8.tar.zst) |
| u000044 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174757Z-2be1](../xterm-220/pairs/2026-11-17T174757Z-2be1.tar.zst) |
| u000043 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174733Z-65ef](../xterm-220/pairs/2026-11-17T174733Z-65ef.tar.zst) |
| u000042 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174710Z-ab89](../xterm-220/pairs/2026-11-17T174710Z-ab89.tar.zst) |
| u000041 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174646Z-2f7a](../xterm-220/pairs/2026-11-17T174646Z-2f7a.tar.zst) |
| u000040 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174623Z-6323](../xterm-220/pairs/2026-11-17T174623Z-6323.tar.zst) |
| u00003f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174559Z-8322](../xterm-220/pairs/2026-11-17T174559Z-8322.tar.zst) |
| u00003e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174536Z-ee3e](../xterm-220/pairs/2026-11-17T174536Z-ee3e.tar.zst) |
| u00003d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174512Z-15d9](../xterm-220/pairs/2026-11-17T174512Z-15d9.tar.zst) |
| u00003c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174448Z-3146](../xterm-220/pairs/2026-11-17T174448Z-3146.tar.zst) |
| u00003b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174424Z-2fdb](../xterm-220/pairs/2026-11-17T174424Z-2fdb.tar.zst) |
| u00003a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174401Z-a0a6](../xterm-220/pairs/2026-11-17T174401Z-a0a6.tar.zst) |
| u000039 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174337Z-5137](../xterm-220/pairs/2026-11-17T174337Z-5137.tar.zst) |
| u000038 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174313Z-2366](../xterm-220/pairs/2026-11-17T174313Z-2366.tar.zst) |
| u000037 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174249Z-cc83](../xterm-220/pairs/2026-11-17T174249Z-cc83.tar.zst) |
| u000036 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174225Z-6aa0](../xterm-220/pairs/2026-11-17T174225Z-6aa0.tar.zst) |
| u000035 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174202Z-6158](../xterm-220/pairs/2026-11-17T174202Z-6158.tar.zst) |
| u000034 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174138Z-55f1](../xterm-220/pairs/2026-11-17T174138Z-55f1.tar.zst) |
| u000033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174113Z-3b7c](../xterm-220/pairs/2026-11-17T174113Z-3b7c.tar.zst) |
| u000032 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174048Z-3a14](../xterm-220/pairs/2026-11-17T174048Z-3a14.tar.zst) |
| u000031 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174024Z-64e9](../xterm-220/pairs/2026-11-17T174024Z-64e9.tar.zst) |
| u000030 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174000Z-3f2b](../xterm-220/pairs/2026-11-17T174000Z-3f2b.tar.zst) |
| u00002f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173936Z-723e](../xterm-220/pairs/2026-11-17T173936Z-723e.tar.zst) |
| u00002e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173913Z-d013](../xterm-220/pairs/2026-11-17T173913Z-d013.tar.zst) |
| u00002d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173849Z-e10f](../xterm-220/pairs/2026-11-17T173849Z-e10f.tar.zst) |
| u00002c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173825Z-5df2](../xterm-220/pairs/2026-11-17T173825Z-5df2.tar.zst) |
| u00002b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173800Z-37c0](../xterm-220/pairs/2026-11-17T173800Z-37c0.tar.zst) |
| u00002a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173734Z-8b22](../xterm-220/pairs/2026-11-17T173734Z-8b22.tar.zst) |
| u000029 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173709Z-06a6](../xterm-220/pairs/2026-11-17T173709Z-06a6.tar.zst) |
| u000028 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173645Z-52a1](../xterm-220/pairs/2026-11-17T173645Z-52a1.tar.zst) |
| u000027 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173620Z-8c6d](../xterm-220/pairs/2026-11-17T173620Z-8c6d.tar.zst) |
| u000026 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173554Z-6fbf](../xterm-220/pairs/2026-11-17T173554Z-6fbf.tar.zst) |
| u000025 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173529Z-bc46](../xterm-220/pairs/2026-11-17T173529Z-bc46.tar.zst) |
| u000024 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173504Z-b894](../xterm-220/pairs/2026-11-17T173504Z-b894.tar.zst) |
| u000023 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173438Z-fb26](../xterm-220/pairs/2026-11-17T173438Z-fb26.tar.zst) |
| u000022 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173414Z-e085](../xterm-220/pairs/2026-11-17T173414Z-e085.tar.zst) |
| u000021 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173349Z-d04f](../xterm-220/pairs/2026-11-17T173349Z-d04f.tar.zst) |
| u000020 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173325Z-00e8](../xterm-220/pairs/2026-11-17T173325Z-00e8.tar.zst) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/1e/1eabd71bd7e35009ea168bd91c3b1fa8137837db76a801f9840302b0aebe4be4.png" alt="Captured terminal output" width="240"> | [2026-11-17T183957Z-8728](../xterm-220/pairs/2026-11-17T183957Z-8728.tar.zst) |
| u01f1ff <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183932Z-2389](../xterm-220/pairs/2026-11-17T183932Z-2389.tar.zst) |
| u01f1e6-01f1e7-01f1e8-01f1e9 <sub>draft</sub> | pass ×2 | Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T183908Z-43a8](../xterm-220/pairs/2026-11-17T183908Z-43a8.tar.zst) |
| u01f1e6-01f1e7-01f1e8 <sub>draft</sub> | fail ×2 | expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-17T183844Z-4095](../xterm-220/pairs/2026-11-17T183844Z-4095.tar.zst) |
| u01f1e6-01f1e7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T183820Z-b004](../xterm-220/pairs/2026-11-17T183820Z-b004.tar.zst) |
| u01f1e6 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183754Z-5e80](../xterm-220/pairs/2026-11-17T183754Z-5e80.tar.zst) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 | <img src="../media/c5/c555bbef236958d936efaf7516d7874370e50d939e7e804a8ee074eb999581ba.png" alt="Captured terminal output" width="240"> | [2026-11-17T184531Z-2176](../xterm-220/pairs/2026-11-17T184531Z-2176.tar.zst) |
| u0119d1 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184508Z-3dd1](../xterm-220/pairs/2026-11-17T184508Z-3dd1.tar.zst) |
| u0116b6 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184444Z-cb70](../xterm-220/pairs/2026-11-17T184444Z-cb70.tar.zst) |
| u0110b7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184420Z-2329](../xterm-220/pairs/2026-11-17T184420Z-2329.tar.zst) |
| u011082 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184356Z-bca8](../xterm-220/pairs/2026-11-17T184356Z-bca8.tar.zst) |
| u011002 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184332Z-c687](../xterm-220/pairs/2026-11-17T184332Z-c687.tar.zst) |
| u00abe9 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184309Z-d213](../xterm-220/pairs/2026-11-17T184309Z-d213.tar.zst) |
| u00aaee <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184245Z-fcf6](../xterm-220/pairs/2026-11-17T184245Z-fcf6.tar.zst) |
| u00a952 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184221Z-af88](../xterm-220/pairs/2026-11-17T184221Z-af88.tar.zst) |
| u001ba7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184157Z-ad6e](../xterm-220/pairs/2026-11-17T184157Z-ad6e.tar.zst) |
| u00102c <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184133Z-9d3c](../xterm-220/pairs/2026-11-17T184133Z-9d3c.tar.zst) |
| u000d02 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184110Z-7816](../xterm-220/pairs/2026-11-17T184110Z-7816.tar.zst) |
| u000c44 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184046Z-0460](../xterm-220/pairs/2026-11-17T184046Z-0460.tar.zst) |
| u00093b <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184022Z-6c5e](../xterm-220/pairs/2026-11-17T184022Z-6c5e.tar.zst) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · u01f600-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T184732Z-4661](../xterm-220/pairs/2026-11-17T184732Z-4661.tar.zst) |
| u002764-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184708Z-3e78](../xterm-220/pairs/2026-11-17T184708Z-3e78.tar.zst) |
| u00263a-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184645Z-4be1](../xterm-220/pairs/2026-11-17T184645Z-4be1.tar.zst) |
| u00231a-00fe0e <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T184621Z-86bd](../xterm-220/pairs/2026-11-17T184621Z-86bd.tar.zst) |
| u000041-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184557Z-6f7c](../xterm-220/pairs/2026-11-17T184557Z-6f7c.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 | <img src="../media/9b/9bac11ba6169ae69730ea9cdcc07bd5f42dc8442271366c0a5fce904a597debc.png" alt="Captured terminal output" width="240"> | [2026-11-16T201016Z-d752](../xterm-220/pairs/2026-11-16T201016Z-d752.tar.zst) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 | <img src="../media/04/043a25b3b0b3b483f502f84c8caa444459cbb094966f3ca06b649fe5c88e2cd8.png" alt="Captured terminal output" width="240"> | [2026-11-17T184956Z-9a5a](../xterm-220/pairs/2026-11-17T184956Z-9a5a.tar.zst) |
| u01f600-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T184932Z-be52](../xterm-220/pairs/2026-11-17T184932Z-be52.tar.zst) |
| u002764-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184908Z-7980](../xterm-220/pairs/2026-11-17T184908Z-7980.tar.zst) |
| u00263a-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184844Z-d2ee](../xterm-220/pairs/2026-11-17T184844Z-d2ee.tar.zst) |
| u00231a-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T184820Z-fac8](../xterm-220/pairs/2026-11-17T184820Z-fac8.tar.zst) |
| u000041-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184756Z-e979](../xterm-220/pairs/2026-11-17T184756Z-e979.tar.zst) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/a7/a7d6bb830534396a182630bdbd13bc72ab0052eb5d658746eecbb6c516cb2fad.png" alt="Captured terminal output" width="240"> | [2026-11-17T190747Z-ddce](../xterm-220/pairs/2026-11-17T190747Z-ddce.tar.zst) |
| u01fafa <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T190724Z-b7b0](../xterm-220/pairs/2026-11-17T190724Z-b7b0.tar.zst) |
| u01faf9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T190700Z-5467](../xterm-220/pairs/2026-11-17T190700Z-5467.tar.zst) |
| u01faeb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T190636Z-2645](../xterm-220/pairs/2026-11-17T190636Z-2645.tar.zst) |
| u01fae8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T190613Z-99df](../xterm-220/pairs/2026-11-17T190613Z-99df.tar.zst) |
| u01fadd <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T190549Z-719a](../xterm-220/pairs/2026-11-17T190549Z-719a.tar.zst) |
| u01facc <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T190525Z-67a1](../xterm-220/pairs/2026-11-17T190525Z-67a1.tar.zst) |
| u01fa8d <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T190501Z-540b](../xterm-220/pairs/2026-11-17T190501Z-540b.tar.zst) |
| u01fa8c <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T190437Z-fe5f](../xterm-220/pairs/2026-11-17T190437Z-fe5f.tar.zst) |
| u01fa8b <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T190413Z-bae8](../xterm-220/pairs/2026-11-17T190413Z-bae8.tar.zst) |
| u01f9b9 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T190349Z-d652](../xterm-220/pairs/2026-11-17T190349Z-d652.tar.zst) |
| u01f945 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T190326Z-9823](../xterm-220/pairs/2026-11-17T190326Z-9823.tar.zst) |
| u01f939 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T190302Z-14d1](../xterm-220/pairs/2026-11-17T190302Z-14d1.tar.zst) |
| u01f919 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T190239Z-8d03](../xterm-220/pairs/2026-11-17T190239Z-8d03.tar.zst) |
| u01f6d9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T190215Z-298b](../xterm-220/pairs/2026-11-17T190215Z-298b.tar.zst) |
| u01f6d8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T190151Z-720e](../xterm-220/pairs/2026-11-17T190151Z-720e.tar.zst) |
| u01f6b4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T190128Z-35ba](../xterm-220/pairs/2026-11-17T190128Z-35ba.tar.zst) |
| u01f6a3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T190104Z-7a2e](../xterm-220/pairs/2026-11-17T190104Z-7a2e.tar.zst) |
| u01f645 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T190040Z-b163](../xterm-220/pairs/2026-11-17T190040Z-b163.tar.zst) |
| u01f595 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T190017Z-0899](../xterm-220/pairs/2026-11-17T190017Z-0899.tar.zst) |
| u01f54b <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185953Z-d48a](../xterm-220/pairs/2026-11-17T185953Z-d48a.tar.zst) |
| u01f48f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185929Z-910a](../xterm-220/pairs/2026-11-17T185929Z-910a.tar.zst) |
| u01f3c7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185906Z-9ea1](../xterm-220/pairs/2026-11-17T185906Z-9ea1.tar.zst) |
| u01f3c4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185842Z-a06f](../xterm-220/pairs/2026-11-17T185842Z-a06f.tar.zst) |
| u01f248 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185818Z-4cdc](../xterm-220/pairs/2026-11-17T185818Z-4cdc.tar.zst) |
| u01d300 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185755Z-a36b](../xterm-220/pairs/2026-11-17T185755Z-a36b.tar.zst) |
| u01aff5 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185731Z-f09e](../xterm-220/pairs/2026-11-17T185731Z-f09e.tar.zst) |
| u01aff0 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185708Z-10b1](../xterm-220/pairs/2026-11-17T185708Z-10b1.tar.zst) |
| u018d80 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185644Z-5305](../xterm-220/pairs/2026-11-17T185644Z-5305.tar.zst) |
| u00ffe6 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185620Z-4858](../xterm-220/pairs/2026-11-17T185620Z-4858.tar.zst) |
| u00ffe3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185556Z-67e7](../xterm-220/pairs/2026-11-17T185556Z-67e7.tar.zst) |
| u00ffe2 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185532Z-fb9c](../xterm-220/pairs/2026-11-17T185532Z-fb9c.tar.zst) |
| u00ff5d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185508Z-c71b](../xterm-220/pairs/2026-11-17T185508Z-c71b.tar.zst) |
| u00ff5c <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185445Z-dd8b](../xterm-220/pairs/2026-11-17T185445Z-dd8b.tar.zst) |
| u00ff5a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185421Z-4332](../xterm-220/pairs/2026-11-17T185421Z-4332.tar.zst) |
| u00ff41 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185357Z-d023](../xterm-220/pairs/2026-11-17T185357Z-d023.tar.zst) |
| u00ff3d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185333Z-80c7](../xterm-220/pairs/2026-11-17T185333Z-80c7.tar.zst) |
| u00ff21 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185309Z-84da](../xterm-220/pairs/2026-11-17T185309Z-84da.tar.zst) |
| u00ff1f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185245Z-b70c](../xterm-220/pairs/2026-11-17T185245Z-b70c.tar.zst) |
| u00ff0d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185221Z-6d23](../xterm-220/pairs/2026-11-17T185221Z-6d23.tar.zst) |
| u00ff05 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185157Z-8ed6](../xterm-220/pairs/2026-11-17T185157Z-8ed6.tar.zst) |
| u00a016 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185133Z-3da3](../xterm-220/pairs/2026-11-17T185133Z-3da3.tar.zst) |
| u0031ef <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185109Z-482d](../xterm-220/pairs/2026-11-17T185109Z-482d.tar.zst) |
| u003015 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185045Z-7007](../xterm-220/pairs/2026-11-17T185045Z-7007.tar.zst) |
| u00274e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185021Z-03fc](../xterm-220/pairs/2026-11-17T185021Z-03fc.tar.zst) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <img src="../media/d5/d51dac6931a676864bc76f2f594adbec49fd193b1541d7b624e439a4def66951.png" alt="Captured terminal output" width="240"> | [2026-11-17T190839Z-2acd](../xterm-220/pairs/2026-11-17T190839Z-2acd.tar.zst) |
| u01f469-00200d-01f4bb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T190813Z-a062](../xterm-220/pairs/2026-11-17T190813Z-a062.tar.zst) |
