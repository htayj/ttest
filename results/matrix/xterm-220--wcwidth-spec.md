# xterm-220--wcwidth-spec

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
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · u0000ad <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T170837Z-c1c6](../xterm-220/pairs/2026-11-17T170837Z-c1c6/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-220/pairs/2026-11-17T170900Z-7077/run.lisp.evidence/2026-11-17T170900Z-7077/1/1/captures/wcwidth-spec-width-exceptions--demo.png"><img src="../xterm-220/pairs/2026-11-17T170900Z-7077/run.lisp.evidence/2026-11-17T170900Z-7077/1/1/captures/wcwidth-spec-width-exceptions--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T170900Z-7077](../xterm-220/pairs/2026-11-17T170900Z-7077/run.lisp) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · u001100-001161-0011a8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T170925Z-302a](../xterm-220/pairs/2026-11-17T170925Z-302a/run.lisp) |
| u00115f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T170949Z-b2ba](../xterm-220/pairs/2026-11-17T170949Z-b2ba/run.lisp) |
| u001160 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T171013Z-2487](../xterm-220/pairs/2026-11-17T171013Z-2487/run.lisp) |
| u0011ff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T171037Z-c640](../xterm-220/pairs/2026-11-17T171037Z-c640/run.lisp) |
| u00d7b0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T171101Z-c01a](../xterm-220/pairs/2026-11-17T171101Z-c01a/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-220/pairs/2026-11-17T171125Z-35a2/run.lisp.evidence/2026-11-17T171125Z-35a2/1/1/captures/wcwidth-spec-width-hangul--demo.png"><img src="../xterm-220/pairs/2026-11-17T171125Z-35a2/run.lisp.evidence/2026-11-17T171125Z-35a2/1/1/captures/wcwidth-spec-width-hangul--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T171125Z-35a2](../xterm-220/pairs/2026-11-17T171125Z-35a2/run.lisp) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · u000915-00093c-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T171150Z-9c7a](../xterm-220/pairs/2026-11-17T171150Z-9c7a/run.lisp) |
| u000915-00093c-00094d-00200d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T171213Z-6495](../xterm-220/pairs/2026-11-17T171213Z-6495/run.lisp) |
| u000915-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T171237Z-8983](../xterm-220/pairs/2026-11-17T171237Z-8983/run.lisp) |
| u000915-00094d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T171300Z-a430](../xterm-220/pairs/2026-11-17T171300Z-a430/run.lisp) |
| u000915-00094d-00200c-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T171324Z-4446](../xterm-220/pairs/2026-11-17T171324Z-4446/run.lisp) |
| u000b95-000bcd-000b95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T171347Z-5978](../xterm-220/pairs/2026-11-17T171347Z-5978/run.lisp) |
| u000c95-000ccd-000c95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T171411Z-3ea3](../xterm-220/pairs/2026-11-17T171411Z-3ea3/run.lisp) |
| u000d9a-000dca-000d9a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T171434Z-a81e](../xterm-220/pairs/2026-11-17T171434Z-a81e/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-220/pairs/2026-11-17T171458Z-1f84/run.lisp.evidence/2026-11-17T171458Z-1f84/1/1/captures/wcwidth-spec-width-indic--demo.png"><img src="../xterm-220/pairs/2026-11-17T171458Z-1f84/run.lisp.evidence/2026-11-17T171458Z-1f84/1/1/captures/wcwidth-spec-width-indic--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T171458Z-1f84](../xterm-220/pairs/2026-11-17T171458Z-1f84/run.lisp) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · latin-combining-acute <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T171523Z-a5f3](../xterm-220/pairs/2026-11-17T171523Z-a5f3/run.lisp) |
| u000061-000301-000308 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T171547Z-cf6c](../xterm-220/pairs/2026-11-17T171547Z-cf6c/run.lisp) |
| u000301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T171610Z-24ed](../xterm-220/pairs/2026-11-17T171610Z-24ed/run.lisp) |
| u000488 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T171634Z-ff42](../xterm-220/pairs/2026-11-17T171634Z-ff42/run.lisp) |
| u000489 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T171657Z-1f41](../xterm-220/pairs/2026-11-17T171657Z-1f41/run.lisp) |
| u000670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T171721Z-ebbf](../xterm-220/pairs/2026-11-17T171721Z-ebbf/run.lisp) |
| u0009cd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T171744Z-1a21](../xterm-220/pairs/2026-11-17T171744Z-1a21/run.lisp) |
| u000acd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T171808Z-87fb](../xterm-220/pairs/2026-11-17T171808Z-87fb/run.lisp) |
| u000b63 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T171831Z-3922](../xterm-220/pairs/2026-11-17T171831Z-3922/run.lisp) |
| u000bcd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T171854Z-2699](../xterm-220/pairs/2026-11-17T171854Z-2699/run.lisp) |
| u000c4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T171918Z-79ab](../xterm-220/pairs/2026-11-17T171918Z-79ab/run.lisp) |
| u000d41 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T171941Z-55b8](../xterm-220/pairs/2026-11-17T171941Z-55b8/run.lisp) |
| u000d4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172004Z-9a6f](../xterm-220/pairs/2026-11-17T172004Z-9a6f/run.lisp) |
| u001074 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172028Z-72e4](../xterm-220/pairs/2026-11-17T172028Z-72e4/run.lisp) |
| u001086 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172052Z-db8a](../xterm-220/pairs/2026-11-17T172052Z-db8a/run.lisp) |
| u001752 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172116Z-ba84](../xterm-220/pairs/2026-11-17T172116Z-ba84/run.lisp) |
| u001abe <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172139Z-3a7d](../xterm-220/pairs/2026-11-17T172139Z-3a7d/run.lisp) |
| u001ade <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T172203Z-0867](../xterm-220/pairs/2026-11-17T172203Z-0867/run.lisp) |
| u001aec <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T172226Z-7a93](../xterm-220/pairs/2026-11-17T172226Z-7a93/run.lisp) |
| u001b73 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172250Z-e5df](../xterm-220/pairs/2026-11-17T172250Z-e5df/run.lisp) |
| u001dff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172314Z-e082](../xterm-220/pairs/2026-11-17T172314Z-e082/run.lisp) |
| u0020dd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172337Z-3bf6](../xterm-220/pairs/2026-11-17T172337Z-3bf6/run.lisp) |
| u0020e0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172401Z-9f89](../xterm-220/pairs/2026-11-17T172401Z-9f89/run.lisp) |
| u0020e2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172425Z-1818](../xterm-220/pairs/2026-11-17T172425Z-1818/run.lisp) |
| u0020e4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172448Z-849d](../xterm-220/pairs/2026-11-17T172448Z-849d/run.lisp) |
| u00a670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172512Z-d635](../xterm-220/pairs/2026-11-17T172512Z-d635/run.lisp) |
| u00a672 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172536Z-e532](../xterm-220/pairs/2026-11-17T172536Z-e532/run.lisp) |
| u00a8c4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172559Z-64c7](../xterm-220/pairs/2026-11-17T172559Z-64c7/run.lisp) |
| u010a06 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172624Z-832c](../xterm-220/pairs/2026-11-17T172624Z-832c/run.lisp) |
| u011046 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172648Z-0520](../xterm-220/pairs/2026-11-17T172648Z-0520/run.lisp) |
| u0110b9 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172712Z-35f7](../xterm-220/pairs/2026-11-17T172712Z-35f7/run.lisp) |
| u011301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172738Z-f949](../xterm-220/pairs/2026-11-17T172738Z-f949/run.lisp) |
| u011442 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172803Z-03be](../xterm-220/pairs/2026-11-17T172803Z-03be/run.lisp) |
| u0114c2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172828Z-1d8f](../xterm-220/pairs/2026-11-17T172828Z-1d8f/run.lisp) |
| u011839 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172853Z-ec47](../xterm-220/pairs/2026-11-17T172853Z-ec47/run.lisp) |
| u011cb2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T172918Z-dacf](../xterm-220/pairs/2026-11-17T172918Z-dacf/run.lisp) |
| u011df0 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T172943Z-d435](../xterm-220/pairs/2026-11-17T172943Z-d435/run.lisp) |
| u01da3b <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T173008Z-8875](../xterm-220/pairs/2026-11-17T173008Z-8875/run.lisp) |
| u01e08f <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T173033Z-f03c](../xterm-220/pairs/2026-11-17T173033Z-f03c/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-220/pairs/2026-11-17T173058Z-53d8/run.lisp.evidence/2026-11-17T173058Z-53d8/1/1/captures/wcwidth-spec-width-marks--demo.png"><img src="../xterm-220/pairs/2026-11-17T173058Z-53d8/run.lisp.evidence/2026-11-17T173058Z-53d8/1/1/captures/wcwidth-spec-width-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T173058Z-53d8](../xterm-220/pairs/2026-11-17T173058Z-53d8/run.lisp) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · u000041-01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-17T173124Z-f5f1](../xterm-220/pairs/2026-11-17T173124Z-f5f1/run.lisp) |
| u01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T173148Z-a7aa](../xterm-220/pairs/2026-11-17T173148Z-a7aa/run.lisp) |
| u01f3ff <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T173212Z-7e5e](../xterm-220/pairs/2026-11-17T173212Z-7e5e/run.lisp) |
| u01f44d-01f3fb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T173236Z-bc81](../xterm-220/pairs/2026-11-17T173236Z-bc81/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../xterm-220/pairs/2026-11-17T173300Z-555f/run.lisp.evidence/2026-11-17T173300Z-555f/1/1/captures/wcwidth-spec-width-modifiers--demo.png"><img src="../xterm-220/pairs/2026-11-17T173300Z-555f/run.lisp.evidence/2026-11-17T173300Z-555f/1/1/captures/wcwidth-spec-width-modifiers--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T173300Z-555f](../xterm-220/pairs/2026-11-17T173300Z-555f/run.lisp) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · u000020 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173325Z-00e8](../xterm-220/pairs/2026-11-17T173325Z-00e8/run.lisp) |
| u000021 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173349Z-d04f](../xterm-220/pairs/2026-11-17T173349Z-d04f/run.lisp) |
| u000022 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173414Z-e085](../xterm-220/pairs/2026-11-17T173414Z-e085/run.lisp) |
| u000023 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173438Z-fb26](../xterm-220/pairs/2026-11-17T173438Z-fb26/run.lisp) |
| u000024 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173504Z-b894](../xterm-220/pairs/2026-11-17T173504Z-b894/run.lisp) |
| u000025 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173529Z-bc46](../xterm-220/pairs/2026-11-17T173529Z-bc46/run.lisp) |
| u000026 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173554Z-6fbf](../xterm-220/pairs/2026-11-17T173554Z-6fbf/run.lisp) |
| u000027 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173620Z-8c6d](../xterm-220/pairs/2026-11-17T173620Z-8c6d/run.lisp) |
| u000028 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173645Z-52a1](../xterm-220/pairs/2026-11-17T173645Z-52a1/run.lisp) |
| u000029 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173709Z-06a6](../xterm-220/pairs/2026-11-17T173709Z-06a6/run.lisp) |
| u00002a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173734Z-8b22](../xterm-220/pairs/2026-11-17T173734Z-8b22/run.lisp) |
| u00002b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173800Z-37c0](../xterm-220/pairs/2026-11-17T173800Z-37c0/run.lisp) |
| u00002c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173825Z-5df2](../xterm-220/pairs/2026-11-17T173825Z-5df2/run.lisp) |
| u00002d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173849Z-e10f](../xterm-220/pairs/2026-11-17T173849Z-e10f/run.lisp) |
| u00002e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173913Z-d013](../xterm-220/pairs/2026-11-17T173913Z-d013/run.lisp) |
| u00002f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T173936Z-723e](../xterm-220/pairs/2026-11-17T173936Z-723e/run.lisp) |
| u000030 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174000Z-3f2b](../xterm-220/pairs/2026-11-17T174000Z-3f2b/run.lisp) |
| u000031 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174024Z-64e9](../xterm-220/pairs/2026-11-17T174024Z-64e9/run.lisp) |
| u000032 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174048Z-3a14](../xterm-220/pairs/2026-11-17T174048Z-3a14/run.lisp) |
| u000033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174113Z-3b7c](../xterm-220/pairs/2026-11-17T174113Z-3b7c/run.lisp) |
| u000034 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174138Z-55f1](../xterm-220/pairs/2026-11-17T174138Z-55f1/run.lisp) |
| u000035 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174202Z-6158](../xterm-220/pairs/2026-11-17T174202Z-6158/run.lisp) |
| u000036 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174225Z-6aa0](../xterm-220/pairs/2026-11-17T174225Z-6aa0/run.lisp) |
| u000037 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174249Z-cc83](../xterm-220/pairs/2026-11-17T174249Z-cc83/run.lisp) |
| u000038 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174313Z-2366](../xterm-220/pairs/2026-11-17T174313Z-2366/run.lisp) |
| u000039 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174337Z-5137](../xterm-220/pairs/2026-11-17T174337Z-5137/run.lisp) |
| u00003a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174401Z-a0a6](../xterm-220/pairs/2026-11-17T174401Z-a0a6/run.lisp) |
| u00003b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174424Z-2fdb](../xterm-220/pairs/2026-11-17T174424Z-2fdb/run.lisp) |
| u00003c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174448Z-3146](../xterm-220/pairs/2026-11-17T174448Z-3146/run.lisp) |
| u00003d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174512Z-15d9](../xterm-220/pairs/2026-11-17T174512Z-15d9/run.lisp) |
| u00003e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174536Z-ee3e](../xterm-220/pairs/2026-11-17T174536Z-ee3e/run.lisp) |
| u00003f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174559Z-8322](../xterm-220/pairs/2026-11-17T174559Z-8322/run.lisp) |
| u000040 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174623Z-6323](../xterm-220/pairs/2026-11-17T174623Z-6323/run.lisp) |
| u000041 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174646Z-2f7a](../xterm-220/pairs/2026-11-17T174646Z-2f7a/run.lisp) |
| u000042 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174710Z-ab89](../xterm-220/pairs/2026-11-17T174710Z-ab89/run.lisp) |
| u000043 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174733Z-65ef](../xterm-220/pairs/2026-11-17T174733Z-65ef/run.lisp) |
| u000044 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174757Z-2be1](../xterm-220/pairs/2026-11-17T174757Z-2be1/run.lisp) |
| u000045 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174822Z-3ff8](../xterm-220/pairs/2026-11-17T174822Z-3ff8/run.lisp) |
| u000046 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174845Z-9f72](../xterm-220/pairs/2026-11-17T174845Z-9f72/run.lisp) |
| u000047 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174909Z-083b](../xterm-220/pairs/2026-11-17T174909Z-083b/run.lisp) |
| u000048 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174933Z-cf58](../xterm-220/pairs/2026-11-17T174933Z-cf58/run.lisp) |
| u000049 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T174956Z-b8c1](../xterm-220/pairs/2026-11-17T174956Z-b8c1/run.lisp) |
| u00004a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175020Z-aed0](../xterm-220/pairs/2026-11-17T175020Z-aed0/run.lisp) |
| u00004b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175043Z-903d](../xterm-220/pairs/2026-11-17T175043Z-903d/run.lisp) |
| u00004c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175107Z-38a3](../xterm-220/pairs/2026-11-17T175107Z-38a3/run.lisp) |
| u00004d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175131Z-79e9](../xterm-220/pairs/2026-11-17T175131Z-79e9/run.lisp) |
| u00004e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175154Z-c4c0](../xterm-220/pairs/2026-11-17T175154Z-c4c0/run.lisp) |
| u00004f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175218Z-91e2](../xterm-220/pairs/2026-11-17T175218Z-91e2/run.lisp) |
| u000050 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175241Z-cfa1](../xterm-220/pairs/2026-11-17T175241Z-cfa1/run.lisp) |
| u000051 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175305Z-42de](../xterm-220/pairs/2026-11-17T175305Z-42de/run.lisp) |
| u000052 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175329Z-b084](../xterm-220/pairs/2026-11-17T175329Z-b084/run.lisp) |
| u000053 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175352Z-b77e](../xterm-220/pairs/2026-11-17T175352Z-b77e/run.lisp) |
| u000054 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175416Z-e458](../xterm-220/pairs/2026-11-17T175416Z-e458/run.lisp) |
| u000055 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175440Z-6a68](../xterm-220/pairs/2026-11-17T175440Z-6a68/run.lisp) |
| u000056 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175504Z-bf8d](../xterm-220/pairs/2026-11-17T175504Z-bf8d/run.lisp) |
| u000057 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175528Z-fe68](../xterm-220/pairs/2026-11-17T175528Z-fe68/run.lisp) |
| u000058 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175551Z-55d1](../xterm-220/pairs/2026-11-17T175551Z-55d1/run.lisp) |
| u000059 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175615Z-ec76](../xterm-220/pairs/2026-11-17T175615Z-ec76/run.lisp) |
| u00005a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175638Z-3580](../xterm-220/pairs/2026-11-17T175638Z-3580/run.lisp) |
| u00005b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175702Z-11b9](../xterm-220/pairs/2026-11-17T175702Z-11b9/run.lisp) |
| u00005c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175726Z-5654](../xterm-220/pairs/2026-11-17T175726Z-5654/run.lisp) |
| u00005d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175750Z-d1db](../xterm-220/pairs/2026-11-17T175750Z-d1db/run.lisp) |
| u00005e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175813Z-f0f9](../xterm-220/pairs/2026-11-17T175813Z-f0f9/run.lisp) |
| u00005f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175837Z-4c9f](../xterm-220/pairs/2026-11-17T175837Z-4c9f/run.lisp) |
| u000060 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175900Z-3a6d](../xterm-220/pairs/2026-11-17T175900Z-3a6d/run.lisp) |
| u000061 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175924Z-a9d1](../xterm-220/pairs/2026-11-17T175924Z-a9d1/run.lisp) |
| u000062 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T175947Z-fab7](../xterm-220/pairs/2026-11-17T175947Z-fab7/run.lisp) |
| u000063 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180011Z-58f7](../xterm-220/pairs/2026-11-17T180011Z-58f7/run.lisp) |
| u000064 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180034Z-9f34](../xterm-220/pairs/2026-11-17T180034Z-9f34/run.lisp) |
| u000065 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180058Z-e9ba](../xterm-220/pairs/2026-11-17T180058Z-e9ba/run.lisp) |
| u000066 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180121Z-7d78](../xterm-220/pairs/2026-11-17T180121Z-7d78/run.lisp) |
| u000067 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180145Z-cc26](../xterm-220/pairs/2026-11-17T180145Z-cc26/run.lisp) |
| u000068 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180208Z-7a0d](../xterm-220/pairs/2026-11-17T180208Z-7a0d/run.lisp) |
| u000069 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180232Z-5ae7](../xterm-220/pairs/2026-11-17T180232Z-5ae7/run.lisp) |
| u00006a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180256Z-d752](../xterm-220/pairs/2026-11-17T180256Z-d752/run.lisp) |
| u00006b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180320Z-f824](../xterm-220/pairs/2026-11-17T180320Z-f824/run.lisp) |
| u00006c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180344Z-1486](../xterm-220/pairs/2026-11-17T180344Z-1486/run.lisp) |
| u00006d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180407Z-fd27](../xterm-220/pairs/2026-11-17T180407Z-fd27/run.lisp) |
| u00006e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180431Z-313d](../xterm-220/pairs/2026-11-17T180431Z-313d/run.lisp) |
| u00006f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180455Z-a787](../xterm-220/pairs/2026-11-17T180455Z-a787/run.lisp) |
| u000070 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180551Z-e727](../xterm-220/pairs/2026-11-17T180551Z-e727/run.lisp) |
| u000071 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180716Z-1216](../xterm-220/pairs/2026-11-17T180716Z-1216/run.lisp) |
| u000072 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180739Z-0d67](../xterm-220/pairs/2026-11-17T180739Z-0d67/run.lisp) |
| u000073 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180803Z-44ad](../xterm-220/pairs/2026-11-17T180803Z-44ad/run.lisp) |
| u000074 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180827Z-5c98](../xterm-220/pairs/2026-11-17T180827Z-5c98/run.lisp) |
| u000075 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180851Z-05bb](../xterm-220/pairs/2026-11-17T180851Z-05bb/run.lisp) |
| u000076 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180914Z-7ab9](../xterm-220/pairs/2026-11-17T180914Z-7ab9/run.lisp) |
| u000077 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T180938Z-2dc8](../xterm-220/pairs/2026-11-17T180938Z-2dc8/run.lisp) |
| u000078 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181001Z-005f](../xterm-220/pairs/2026-11-17T181001Z-005f/run.lisp) |
| u000079 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181025Z-b692](../xterm-220/pairs/2026-11-17T181025Z-b692/run.lisp) |
| u00007a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181049Z-26f8](../xterm-220/pairs/2026-11-17T181049Z-26f8/run.lisp) |
| u00007b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181112Z-9a60](../xterm-220/pairs/2026-11-17T181112Z-9a60/run.lisp) |
| u00007c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181136Z-38d8](../xterm-220/pairs/2026-11-17T181136Z-38d8/run.lisp) |
| u00007d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181200Z-ae63](../xterm-220/pairs/2026-11-17T181200Z-ae63/run.lisp) |
| u00007e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181223Z-77f4](../xterm-220/pairs/2026-11-17T181223Z-77f4/run.lisp) |
| u0000a0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181247Z-c216](../xterm-220/pairs/2026-11-17T181247Z-c216/run.lisp) |
| u0000aa <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181311Z-797e](../xterm-220/pairs/2026-11-17T181311Z-797e/run.lisp) |
| u0000b0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181334Z-5744](../xterm-220/pairs/2026-11-17T181334Z-5744/run.lisp) |
| u0000b8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181358Z-6564](../xterm-220/pairs/2026-11-17T181358Z-6564/run.lisp) |
| u000142 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181422Z-2fdd](../xterm-220/pairs/2026-11-17T181422Z-2fdd/run.lisp) |
| u0001cd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181446Z-db9b](../xterm-220/pairs/2026-11-17T181446Z-db9b/run.lisp) |
| u0003b1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181510Z-567c](../xterm-220/pairs/2026-11-17T181510Z-567c/run.lisp) |
| u00058c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181534Z-2b81](../xterm-220/pairs/2026-11-17T181534Z-2b81/run.lisp) |
| u0009dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181558Z-30c9](../xterm-220/pairs/2026-11-17T181558Z-30c9/run.lisp) |
| u000a2a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181622Z-a12f](../xterm-220/pairs/2026-11-17T181622Z-a12f/run.lisp) |
| u000a33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181645Z-c2af](../xterm-220/pairs/2026-11-17T181645Z-c2af/run.lisp) |
| u000a36 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181709Z-a3eb](../xterm-220/pairs/2026-11-17T181709Z-a3eb/run.lisp) |
| u000db3 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181733Z-fb08](../xterm-220/pairs/2026-11-17T181733Z-fb08/run.lisp) |
| u000e45 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181757Z-898a](../xterm-220/pairs/2026-11-17T181757Z-898a/run.lisp) |
| u00108e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181821Z-54d4](../xterm-220/pairs/2026-11-17T181821Z-54d4/run.lisp) |
| u001a4c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181844Z-97cd](../xterm-220/pairs/2026-11-17T181844Z-97cd/run.lisp) |
| u001b33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181908Z-af23](../xterm-220/pairs/2026-11-17T181908Z-af23/run.lisp) |
| u00201d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181932Z-39d4](../xterm-220/pairs/2026-11-17T181932Z-39d4/run.lisp) |
| u002033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T181956Z-5052](../xterm-220/pairs/2026-11-17T181956Z-5052/run.lisp) |
| u0020c4 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182019Z-67a3](../xterm-220/pairs/2026-11-17T182019Z-67a3/run.lisp) |
| u002135 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182043Z-7bec](../xterm-220/pairs/2026-11-17T182043Z-7bec/run.lisp) |
| u002206 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182107Z-e625](../xterm-220/pairs/2026-11-17T182107Z-e625/run.lisp) |
| u00249c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182131Z-c713](../xterm-220/pairs/2026-11-17T182131Z-c713/run.lisp) |
| u002596 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182154Z-14b9](../xterm-220/pairs/2026-11-17T182154Z-14b9/run.lisp) |
| u0025c1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182218Z-70e5](../xterm-220/pairs/2026-11-17T182218Z-70e5/run.lisp) |
| u0025cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182242Z-595c](../xterm-220/pairs/2026-11-17T182242Z-595c/run.lisp) |
| u002642 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182306Z-44c7](../xterm-220/pairs/2026-11-17T182306Z-44c7/run.lisp) |
| u00270d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182330Z-c4b4](../xterm-220/pairs/2026-11-17T182330Z-c4b4/run.lisp) |
| u0027e8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182353Z-df35](../xterm-220/pairs/2026-11-17T182353Z-df35/run.lisp) |
| u0027ed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182417Z-9e70](../xterm-220/pairs/2026-11-17T182417Z-9e70/run.lisp) |
| u002986 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182441Z-8d7f](../xterm-220/pairs/2026-11-17T182441Z-8d7f/run.lisp) |
| u00a7dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182505Z-8f31](../xterm-220/pairs/2026-11-17T182505Z-8f31/run.lisp) |
| u00ab6c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182529Z-5132](../xterm-220/pairs/2026-11-17T182529Z-5132/run.lisp) |
| u00abd0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182553Z-2dc6](../xterm-220/pairs/2026-11-17T182553Z-2dc6/run.lisp) |
| u00ff64 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182617Z-bacc](../xterm-220/pairs/2026-11-17T182617Z-bacc/run.lisp) |
| u00ff66 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182641Z-dc53](../xterm-220/pairs/2026-11-17T182641Z-dc53/run.lisp) |
| u00ff6f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182704Z-005b](../xterm-220/pairs/2026-11-17T182704Z-005b/run.lisp) |
| u00ff71 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182729Z-cbe7](../xterm-220/pairs/2026-11-17T182729Z-cbe7/run.lisp) |
| u00ff9f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182754Z-c0cd](../xterm-220/pairs/2026-11-17T182754Z-c0cd/run.lisp) |
| u00ffd2 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182819Z-d0bf](../xterm-220/pairs/2026-11-17T182819Z-d0bf/run.lisp) |
| u00ffd7 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182844Z-7b0d](../xterm-220/pairs/2026-11-17T182844Z-7b0d/run.lisp) |
| u00ffda <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182910Z-b402](../xterm-220/pairs/2026-11-17T182910Z-b402/run.lisp) |
| u00ffe8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T182935Z-12b9](../xterm-220/pairs/2026-11-17T182935Z-12b9/run.lisp) |
| u00ffed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183001Z-3ad9](../xterm-220/pairs/2026-11-17T183001Z-3ad9/run.lisp) |
| u00ffee <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183026Z-92f3](../xterm-220/pairs/2026-11-17T183026Z-92f3/run.lisp) |
| u010ec9 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183052Z-ff02](../xterm-220/pairs/2026-11-17T183052Z-ff02/run.lisp) |
| u011172 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183117Z-d02d](../xterm-220/pairs/2026-11-17T183117Z-d02d/run.lisp) |
| u011a83 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183142Z-99a7](../xterm-220/pairs/2026-11-17T183142Z-99a7/run.lisp) |
| u01247f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183206Z-0819](../xterm-220/pairs/2026-11-17T183206Z-0819/run.lisp) |
| u012550 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183230Z-c321](../xterm-220/pairs/2026-11-17T183230Z-c321/run.lisp) |
| u016100 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183254Z-a793](../xterm-220/pairs/2026-11-17T183254Z-a793/run.lisp) |
| u016800 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183317Z-d9c5](../xterm-220/pairs/2026-11-17T183317Z-d9c5/run.lisp) |
| u01cec0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183341Z-1529](../xterm-220/pairs/2026-11-17T183341Z-1529/run.lisp) |
| u01d74e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183406Z-ca9a](../xterm-220/pairs/2026-11-17T183406Z-ca9a/run.lisp) |
| u01e12c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183430Z-cffc](../xterm-220/pairs/2026-11-17T183430Z-cffc/run.lisp) |
| u01f093 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183455Z-6e80](../xterm-220/pairs/2026-11-17T183455Z-6e80/run.lisp) |
| u01f18d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183521Z-5244](../xterm-220/pairs/2026-11-17T183521Z-5244/run.lisp) |
| u01f3cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183546Z-111d](../xterm-220/pairs/2026-11-17T183546Z-111d/run.lisp) |
| u01f67f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183611Z-912a](../xterm-220/pairs/2026-11-17T183611Z-912a/run.lisp) |
| u01f7f1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183636Z-1441](../xterm-220/pairs/2026-11-17T183636Z-1441/run.lisp) |
| u01f7ff <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183701Z-5eb3](../xterm-220/pairs/2026-11-17T183701Z-5eb3/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-220/pairs/2026-11-17T183727Z-2db4/run.lisp.evidence/2026-11-17T183727Z-2db4/1/1/captures/wcwidth-spec-width-narrow--demo.png"><img src="../xterm-220/pairs/2026-11-17T183727Z-2db4/run.lisp.evidence/2026-11-17T183727Z-2db4/1/1/captures/wcwidth-spec-width-narrow--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T183727Z-2db4](../xterm-220/pairs/2026-11-17T183727Z-2db4/run.lisp) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · u01f1e6 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183754Z-5e80](../xterm-220/pairs/2026-11-17T183754Z-5e80/run.lisp) |
| u01f1e6-01f1e7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T183820Z-b004](../xterm-220/pairs/2026-11-17T183820Z-b004/run.lisp) |
| u01f1e6-01f1e7-01f1e8 <sub>draft</sub> | fail ×2 | expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-17T183844Z-4095](../xterm-220/pairs/2026-11-17T183844Z-4095/run.lisp) |
| u01f1e6-01f1e7-01f1e8-01f1e9 <sub>draft</sub> | pass ×2 | Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T183908Z-43a8](../xterm-220/pairs/2026-11-17T183908Z-43a8/run.lisp) |
| u01f1ff <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T183932Z-2389](../xterm-220/pairs/2026-11-17T183932Z-2389/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-220/pairs/2026-11-17T183957Z-8728/run.lisp.evidence/2026-11-17T183957Z-8728/1/1/captures/wcwidth-spec-width-regional--demo.png"><img src="../xterm-220/pairs/2026-11-17T183957Z-8728/run.lisp.evidence/2026-11-17T183957Z-8728/1/1/captures/wcwidth-spec-width-regional--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T183957Z-8728](../xterm-220/pairs/2026-11-17T183957Z-8728/run.lisp) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · u00093b <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184022Z-6c5e](../xterm-220/pairs/2026-11-17T184022Z-6c5e/run.lisp) |
| u000c44 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184046Z-0460](../xterm-220/pairs/2026-11-17T184046Z-0460/run.lisp) |
| u000d02 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184110Z-7816](../xterm-220/pairs/2026-11-17T184110Z-7816/run.lisp) |
| u00102c <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184133Z-9d3c](../xterm-220/pairs/2026-11-17T184133Z-9d3c/run.lisp) |
| u001ba7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184157Z-ad6e](../xterm-220/pairs/2026-11-17T184157Z-ad6e/run.lisp) |
| u00a952 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184221Z-af88](../xterm-220/pairs/2026-11-17T184221Z-af88/run.lisp) |
| u00aaee <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184245Z-fcf6](../xterm-220/pairs/2026-11-17T184245Z-fcf6/run.lisp) |
| u00abe9 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184309Z-d213](../xterm-220/pairs/2026-11-17T184309Z-d213/run.lisp) |
| u011002 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184332Z-c687](../xterm-220/pairs/2026-11-17T184332Z-c687/run.lisp) |
| u011082 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184356Z-bca8](../xterm-220/pairs/2026-11-17T184356Z-bca8/run.lisp) |
| u0110b7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184420Z-2329](../xterm-220/pairs/2026-11-17T184420Z-2329/run.lisp) |
| u0116b6 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184444Z-cb70](../xterm-220/pairs/2026-11-17T184444Z-cb70/run.lisp) |
| u0119d1 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184508Z-3dd1](../xterm-220/pairs/2026-11-17T184508Z-3dd1/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-220/pairs/2026-11-17T184531Z-2176/run.lisp.evidence/2026-11-17T184531Z-2176/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png"><img src="../xterm-220/pairs/2026-11-17T184531Z-2176/run.lisp.evidence/2026-11-17T184531Z-2176/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T184531Z-2176](../xterm-220/pairs/2026-11-17T184531Z-2176/run.lisp) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-220/pairs/2026-11-16T201016Z-d752/run.lisp.evidence/2026-11-16T201016Z-d752/1/1/captures/wcwidth-spec-width-vs15--demo.png"><img src="../xterm-220/pairs/2026-11-16T201016Z-d752/run.lisp.evidence/2026-11-16T201016Z-d752/1/1/captures/wcwidth-spec-width-vs15--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T201016Z-d752](../xterm-220/pairs/2026-11-16T201016Z-d752/run.lisp) |
| u000041-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184557Z-6f7c](../xterm-220/pairs/2026-11-17T184557Z-6f7c/run.lisp) |
| u00231a-00fe0e <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T184621Z-86bd](../xterm-220/pairs/2026-11-17T184621Z-86bd/run.lisp) |
| u00263a-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184645Z-4be1](../xterm-220/pairs/2026-11-17T184645Z-4be1/run.lisp) |
| u002764-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184708Z-3e78](../xterm-220/pairs/2026-11-17T184708Z-3e78/run.lisp) |
| u01f600-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T184732Z-4661](../xterm-220/pairs/2026-11-17T184732Z-4661/run.lisp) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · u000041-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184756Z-e979](../xterm-220/pairs/2026-11-17T184756Z-e979/run.lisp) |
| u00231a-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T184820Z-fac8](../xterm-220/pairs/2026-11-17T184820Z-fac8/run.lisp) |
| u00263a-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184844Z-d2ee](../xterm-220/pairs/2026-11-17T184844Z-d2ee/run.lisp) |
| u002764-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T184908Z-7980](../xterm-220/pairs/2026-11-17T184908Z-7980/run.lisp) |
| u01f600-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T184932Z-be52](../xterm-220/pairs/2026-11-17T184932Z-be52/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-220/pairs/2026-11-17T184956Z-9a5a/run.lisp.evidence/2026-11-17T184956Z-9a5a/1/1/captures/wcwidth-spec-width-vs16--demo.png"><img src="../xterm-220/pairs/2026-11-17T184956Z-9a5a/run.lisp.evidence/2026-11-17T184956Z-9a5a/1/1/captures/wcwidth-spec-width-vs16--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T184956Z-9a5a](../xterm-220/pairs/2026-11-17T184956Z-9a5a/run.lisp) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · u00274e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185021Z-03fc](../xterm-220/pairs/2026-11-17T185021Z-03fc/run.lisp) |
| u003015 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185045Z-7007](../xterm-220/pairs/2026-11-17T185045Z-7007/run.lisp) |
| u0031ef <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185109Z-482d](../xterm-220/pairs/2026-11-17T185109Z-482d/run.lisp) |
| u00a016 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185133Z-3da3](../xterm-220/pairs/2026-11-17T185133Z-3da3/run.lisp) |
| u00ff05 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185157Z-8ed6](../xterm-220/pairs/2026-11-17T185157Z-8ed6/run.lisp) |
| u00ff0d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185221Z-6d23](../xterm-220/pairs/2026-11-17T185221Z-6d23/run.lisp) |
| u00ff1f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185245Z-b70c](../xterm-220/pairs/2026-11-17T185245Z-b70c/run.lisp) |
| u00ff21 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185309Z-84da](../xterm-220/pairs/2026-11-17T185309Z-84da/run.lisp) |
| u00ff3d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185333Z-80c7](../xterm-220/pairs/2026-11-17T185333Z-80c7/run.lisp) |
| u00ff41 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185357Z-d023](../xterm-220/pairs/2026-11-17T185357Z-d023/run.lisp) |
| u00ff5a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185421Z-4332](../xterm-220/pairs/2026-11-17T185421Z-4332/run.lisp) |
| u00ff5c <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185445Z-dd8b](../xterm-220/pairs/2026-11-17T185445Z-dd8b/run.lisp) |
| u00ff5d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185508Z-c71b](../xterm-220/pairs/2026-11-17T185508Z-c71b/run.lisp) |
| u00ffe2 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185532Z-fb9c](../xterm-220/pairs/2026-11-17T185532Z-fb9c/run.lisp) |
| u00ffe3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185556Z-67e7](../xterm-220/pairs/2026-11-17T185556Z-67e7/run.lisp) |
| u00ffe6 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185620Z-4858](../xterm-220/pairs/2026-11-17T185620Z-4858/run.lisp) |
| u018d80 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185644Z-5305](../xterm-220/pairs/2026-11-17T185644Z-5305/run.lisp) |
| u01aff0 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185708Z-10b1](../xterm-220/pairs/2026-11-17T185708Z-10b1/run.lisp) |
| u01aff5 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185731Z-f09e](../xterm-220/pairs/2026-11-17T185731Z-f09e/run.lisp) |
| u01d300 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185755Z-a36b](../xterm-220/pairs/2026-11-17T185755Z-a36b/run.lisp) |
| u01f248 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185818Z-4cdc](../xterm-220/pairs/2026-11-17T185818Z-4cdc/run.lisp) |
| u01f3c4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185842Z-a06f](../xterm-220/pairs/2026-11-17T185842Z-a06f/run.lisp) |
| u01f3c7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185906Z-9ea1](../xterm-220/pairs/2026-11-17T185906Z-9ea1/run.lisp) |
| u01f48f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185929Z-910a](../xterm-220/pairs/2026-11-17T185929Z-910a/run.lisp) |
| u01f54b <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T185953Z-d48a](../xterm-220/pairs/2026-11-17T185953Z-d48a/run.lisp) |
| u01f595 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T190017Z-0899](../xterm-220/pairs/2026-11-17T190017Z-0899/run.lisp) |
| u01f645 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T190040Z-b163](../xterm-220/pairs/2026-11-17T190040Z-b163/run.lisp) |
| u01f6a3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T190104Z-7a2e](../xterm-220/pairs/2026-11-17T190104Z-7a2e/run.lisp) |
| u01f6b4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T190128Z-35ba](../xterm-220/pairs/2026-11-17T190128Z-35ba/run.lisp) |
| u01f6d8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T190151Z-720e](../xterm-220/pairs/2026-11-17T190151Z-720e/run.lisp) |
| u01f6d9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T190215Z-298b](../xterm-220/pairs/2026-11-17T190215Z-298b/run.lisp) |
| u01f919 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T190239Z-8d03](../xterm-220/pairs/2026-11-17T190239Z-8d03/run.lisp) |
| u01f939 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T190302Z-14d1](../xterm-220/pairs/2026-11-17T190302Z-14d1/run.lisp) |
| u01f945 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T190326Z-9823](../xterm-220/pairs/2026-11-17T190326Z-9823/run.lisp) |
| u01f9b9 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T190349Z-d652](../xterm-220/pairs/2026-11-17T190349Z-d652/run.lisp) |
| u01fa8b <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T190413Z-bae8](../xterm-220/pairs/2026-11-17T190413Z-bae8/run.lisp) |
| u01fa8c <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T190437Z-fe5f](../xterm-220/pairs/2026-11-17T190437Z-fe5f/run.lisp) |
| u01fa8d <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T190501Z-540b](../xterm-220/pairs/2026-11-17T190501Z-540b/run.lisp) |
| u01facc <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T190525Z-67a1](../xterm-220/pairs/2026-11-17T190525Z-67a1/run.lisp) |
| u01fadd <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T190549Z-719a](../xterm-220/pairs/2026-11-17T190549Z-719a/run.lisp) |
| u01fae8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T190613Z-99df](../xterm-220/pairs/2026-11-17T190613Z-99df/run.lisp) |
| u01faeb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T190636Z-2645](../xterm-220/pairs/2026-11-17T190636Z-2645/run.lisp) |
| u01faf9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T190700Z-5467](../xterm-220/pairs/2026-11-17T190700Z-5467/run.lisp) |
| u01fafa <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T190724Z-b7b0](../xterm-220/pairs/2026-11-17T190724Z-b7b0/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-220/pairs/2026-11-17T190747Z-ddce/run.lisp.evidence/2026-11-17T190747Z-ddce/1/1/captures/wcwidth-spec-width-wide--demo.png"><img src="../xterm-220/pairs/2026-11-17T190747Z-ddce/run.lisp.evidence/2026-11-17T190747Z-ddce/1/1/captures/wcwidth-spec-width-wide--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T190747Z-ddce](../xterm-220/pairs/2026-11-17T190747Z-ddce/run.lisp) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · u01f469-00200d-01f4bb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T190813Z-a062](../xterm-220/pairs/2026-11-17T190813Z-a062/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../xterm-220/pairs/2026-11-17T190839Z-2acd/run.lisp.evidence/2026-11-17T190839Z-2acd/1/1/captures/wcwidth-spec-width-zwj--demo.png"><img src="../xterm-220/pairs/2026-11-17T190839Z-2acd/run.lisp.evidence/2026-11-17T190839Z-2acd/1/1/captures/wcwidth-spec-width-zwj--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T190839Z-2acd](../xterm-220/pairs/2026-11-17T190839Z-2acd/run.lisp) |
