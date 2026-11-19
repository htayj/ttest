# xterm-102--wcwidth-spec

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
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · u0000ad <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T145203Z-9897](../xterm-102/pairs/2026-11-17T145203Z-9897/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-102/pairs/2026-11-17T145227Z-41f4/run.lisp.evidence/2026-11-17T145227Z-41f4/1/1/captures/wcwidth-spec-width-exceptions--demo.png"><img src="../xterm-102/pairs/2026-11-17T145227Z-41f4/run.lisp.evidence/2026-11-17T145227Z-41f4/1/1/captures/wcwidth-spec-width-exceptions--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T145227Z-41f4](../xterm-102/pairs/2026-11-17T145227Z-41f4/run.lisp) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · u001100-001161-0011a8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T145252Z-905a](../xterm-102/pairs/2026-11-17T145252Z-905a/run.lisp) |
| u00115f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T145316Z-151f](../xterm-102/pairs/2026-11-17T145316Z-151f/run.lisp) |
| u001160 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T145340Z-5aac](../xterm-102/pairs/2026-11-17T145340Z-5aac/run.lisp) |
| u0011ff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T145404Z-587a](../xterm-102/pairs/2026-11-17T145404Z-587a/run.lisp) |
| u00d7b0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T145428Z-2346](../xterm-102/pairs/2026-11-17T145428Z-2346/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-102/pairs/2026-11-17T145452Z-0701/run.lisp.evidence/2026-11-17T145452Z-0701/1/1/captures/wcwidth-spec-width-hangul--demo.png"><img src="../xterm-102/pairs/2026-11-17T145452Z-0701/run.lisp.evidence/2026-11-17T145452Z-0701/1/1/captures/wcwidth-spec-width-hangul--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T145452Z-0701](../xterm-102/pairs/2026-11-17T145452Z-0701/run.lisp) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · u000915-00093c-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T145517Z-6d49](../xterm-102/pairs/2026-11-17T145517Z-6d49/run.lisp) |
| u000915-00093c-00094d-00200d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T145541Z-259a](../xterm-102/pairs/2026-11-17T145541Z-259a/run.lisp) |
| u000915-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T145605Z-d18a](../xterm-102/pairs/2026-11-17T145605Z-d18a/run.lisp) |
| u000915-00094d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T145629Z-27d0](../xterm-102/pairs/2026-11-17T145629Z-27d0/run.lisp) |
| u000915-00094d-00200c-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T145653Z-1520](../xterm-102/pairs/2026-11-17T145653Z-1520/run.lisp) |
| u000b95-000bcd-000b95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T145717Z-98d5](../xterm-102/pairs/2026-11-17T145717Z-98d5/run.lisp) |
| u000c95-000ccd-000c95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T145741Z-cbd4](../xterm-102/pairs/2026-11-17T145741Z-cbd4/run.lisp) |
| u000d9a-000dca-000d9a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T145805Z-87e1](../xterm-102/pairs/2026-11-17T145805Z-87e1/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-102/pairs/2026-11-17T145829Z-05cc/run.lisp.evidence/2026-11-17T145829Z-05cc/1/1/captures/wcwidth-spec-width-indic--demo.png"><img src="../xterm-102/pairs/2026-11-17T145829Z-05cc/run.lisp.evidence/2026-11-17T145829Z-05cc/1/1/captures/wcwidth-spec-width-indic--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T145829Z-05cc](../xterm-102/pairs/2026-11-17T145829Z-05cc/run.lisp) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · latin-combining-acute <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T145854Z-d351](../xterm-102/pairs/2026-11-17T145854Z-d351/run.lisp) |
| u000061-000301-000308 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T145919Z-322b](../xterm-102/pairs/2026-11-17T145919Z-322b/run.lisp) |
| u000301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T145943Z-bd99](../xterm-102/pairs/2026-11-17T145943Z-bd99/run.lisp) |
| u000488 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T150006Z-25d9](../xterm-102/pairs/2026-11-17T150006Z-25d9/run.lisp) |
| u000489 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T150030Z-cd85](../xterm-102/pairs/2026-11-17T150030Z-cd85/run.lisp) |
| u000670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T150054Z-6474](../xterm-102/pairs/2026-11-17T150054Z-6474/run.lisp) |
| u0009cd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T150118Z-dcf7](../xterm-102/pairs/2026-11-17T150118Z-dcf7/run.lisp) |
| u000acd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T150141Z-6d8c](../xterm-102/pairs/2026-11-17T150141Z-6d8c/run.lisp) |
| u000b63 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T150205Z-514a](../xterm-102/pairs/2026-11-17T150205Z-514a/run.lisp) |
| u000bcd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T150229Z-7c95](../xterm-102/pairs/2026-11-17T150229Z-7c95/run.lisp) |
| u000c4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T150253Z-275a](../xterm-102/pairs/2026-11-17T150253Z-275a/run.lisp) |
| u000d41 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T150317Z-e190](../xterm-102/pairs/2026-11-17T150317Z-e190/run.lisp) |
| u000d4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T150341Z-d1dd](../xterm-102/pairs/2026-11-17T150341Z-d1dd/run.lisp) |
| u001074 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T150405Z-1588](../xterm-102/pairs/2026-11-17T150405Z-1588/run.lisp) |
| u001086 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T150429Z-e15f](../xterm-102/pairs/2026-11-17T150429Z-e15f/run.lisp) |
| u001752 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T150453Z-8b3b](../xterm-102/pairs/2026-11-17T150453Z-8b3b/run.lisp) |
| u001abe <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T150517Z-33e5](../xterm-102/pairs/2026-11-17T150517Z-33e5/run.lisp) |
| u001ade <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T150643Z-c7a5](../xterm-102/pairs/2026-11-17T150643Z-c7a5/run.lisp) |
| u001aec <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T150708Z-f9a0](../xterm-102/pairs/2026-11-17T150708Z-f9a0/run.lisp) |
| u001b73 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T150802Z-ff73](../xterm-102/pairs/2026-11-17T150802Z-ff73/run.lisp) |
| u001dff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T150827Z-e190](../xterm-102/pairs/2026-11-17T150827Z-e190/run.lisp) |
| u0020dd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T150851Z-8292](../xterm-102/pairs/2026-11-17T150851Z-8292/run.lisp) |
| u0020e0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T150916Z-5b60](../xterm-102/pairs/2026-11-17T150916Z-5b60/run.lisp) |
| u0020e2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T150940Z-8b64](../xterm-102/pairs/2026-11-17T150940Z-8b64/run.lisp) |
| u0020e4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T151004Z-3c11](../xterm-102/pairs/2026-11-17T151004Z-3c11/run.lisp) |
| u00a670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T151029Z-8a0d](../xterm-102/pairs/2026-11-17T151029Z-8a0d/run.lisp) |
| u00a672 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T151053Z-f9c0](../xterm-102/pairs/2026-11-17T151053Z-f9c0/run.lisp) |
| u00a8c4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T151117Z-3665](../xterm-102/pairs/2026-11-17T151117Z-3665/run.lisp) |
| u010a06 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T151141Z-7923](../xterm-102/pairs/2026-11-17T151141Z-7923/run.lisp) |
| u011046 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T151206Z-6d48](../xterm-102/pairs/2026-11-17T151206Z-6d48/run.lisp) |
| u0110b9 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T151230Z-cf83](../xterm-102/pairs/2026-11-17T151230Z-cf83/run.lisp) |
| u011301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T151254Z-1096](../xterm-102/pairs/2026-11-17T151254Z-1096/run.lisp) |
| u011442 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T151318Z-6ec7](../xterm-102/pairs/2026-11-17T151318Z-6ec7/run.lisp) |
| u0114c2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T151342Z-d4fd](../xterm-102/pairs/2026-11-17T151342Z-d4fd/run.lisp) |
| u011839 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T151406Z-e388](../xterm-102/pairs/2026-11-17T151406Z-e388/run.lisp) |
| u011cb2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T151430Z-cbee](../xterm-102/pairs/2026-11-17T151430Z-cbee/run.lisp) |
| u011df0 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T151454Z-7068](../xterm-102/pairs/2026-11-17T151454Z-7068/run.lisp) |
| u01da3b <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T151518Z-8227](../xterm-102/pairs/2026-11-17T151518Z-8227/run.lisp) |
| u01e08f <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T151542Z-010f](../xterm-102/pairs/2026-11-17T151542Z-010f/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-102/pairs/2026-11-17T151606Z-ed05/run.lisp.evidence/2026-11-17T151606Z-ed05/1/1/captures/wcwidth-spec-width-marks--demo.png"><img src="../xterm-102/pairs/2026-11-17T151606Z-ed05/run.lisp.evidence/2026-11-17T151606Z-ed05/1/1/captures/wcwidth-spec-width-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T151606Z-ed05](../xterm-102/pairs/2026-11-17T151606Z-ed05/run.lisp) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · u000041-01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-17T151632Z-38f0](../xterm-102/pairs/2026-11-17T151632Z-38f0/run.lisp) |
| u01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T151656Z-7ee0](../xterm-102/pairs/2026-11-17T151656Z-7ee0/run.lisp) |
| u01f3ff <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T151720Z-fcf2](../xterm-102/pairs/2026-11-17T151720Z-fcf2/run.lisp) |
| u01f44d-01f3fb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T151744Z-6f6f](../xterm-102/pairs/2026-11-17T151744Z-6f6f/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../xterm-102/pairs/2026-11-17T151809Z-2014/run.lisp.evidence/2026-11-17T151809Z-2014/1/1/captures/wcwidth-spec-width-modifiers--demo.png"><img src="../xterm-102/pairs/2026-11-17T151809Z-2014/run.lisp.evidence/2026-11-17T151809Z-2014/1/1/captures/wcwidth-spec-width-modifiers--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T151809Z-2014](../xterm-102/pairs/2026-11-17T151809Z-2014/run.lisp) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · u000020 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T151835Z-e94a](../xterm-102/pairs/2026-11-17T151835Z-e94a/run.lisp) |
| u000021 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T151859Z-9204](../xterm-102/pairs/2026-11-17T151859Z-9204/run.lisp) |
| u000022 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T151923Z-b20a](../xterm-102/pairs/2026-11-17T151923Z-b20a/run.lisp) |
| u000023 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T151947Z-2e07](../xterm-102/pairs/2026-11-17T151947Z-2e07/run.lisp) |
| u000024 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T152011Z-7f19](../xterm-102/pairs/2026-11-17T152011Z-7f19/run.lisp) |
| u000025 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T152036Z-99ac](../xterm-102/pairs/2026-11-17T152036Z-99ac/run.lisp) |
| u000026 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T152131Z-cc38](../xterm-102/pairs/2026-11-17T152131Z-cc38/run.lisp) |
| u000027 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T152156Z-3f7c](../xterm-102/pairs/2026-11-17T152156Z-3f7c/run.lisp) |
| u000028 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T152319Z-8a2d](../xterm-102/pairs/2026-11-17T152319Z-8a2d/run.lisp) |
| u000029 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T152344Z-4f58](../xterm-102/pairs/2026-11-17T152344Z-4f58/run.lisp) |
| u00002a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T152408Z-e18a](../xterm-102/pairs/2026-11-17T152408Z-e18a/run.lisp) |
| u00002b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T152433Z-c338](../xterm-102/pairs/2026-11-17T152433Z-c338/run.lisp) |
| u00002c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T152457Z-9fdf](../xterm-102/pairs/2026-11-17T152457Z-9fdf/run.lisp) |
| u00002d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T152521Z-ed44](../xterm-102/pairs/2026-11-17T152521Z-ed44/run.lisp) |
| u00002e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T152546Z-cd06](../xterm-102/pairs/2026-11-17T152546Z-cd06/run.lisp) |
| u00002f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T152610Z-c162](../xterm-102/pairs/2026-11-17T152610Z-c162/run.lisp) |
| u000030 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T152634Z-3d9a](../xterm-102/pairs/2026-11-17T152634Z-3d9a/run.lisp) |
| u000031 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T152659Z-5fac](../xterm-102/pairs/2026-11-17T152659Z-5fac/run.lisp) |
| u000032 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T152723Z-4594](../xterm-102/pairs/2026-11-17T152723Z-4594/run.lisp) |
| u000033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T152749Z-8183](../xterm-102/pairs/2026-11-17T152749Z-8183/run.lisp) |
| u000034 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T152815Z-1d5d](../xterm-102/pairs/2026-11-17T152815Z-1d5d/run.lisp) |
| u000035 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T152840Z-c52c](../xterm-102/pairs/2026-11-17T152840Z-c52c/run.lisp) |
| u000036 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T152905Z-c59f](../xterm-102/pairs/2026-11-17T152905Z-c59f/run.lisp) |
| u000037 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T152931Z-812c](../xterm-102/pairs/2026-11-17T152931Z-812c/run.lisp) |
| u000038 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T152958Z-d2b6](../xterm-102/pairs/2026-11-17T152958Z-d2b6/run.lisp) |
| u000039 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T153056Z-43a6](../xterm-102/pairs/2026-11-17T153056Z-43a6/run.lisp) |
| u00003a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T153222Z-2866](../xterm-102/pairs/2026-11-17T153222Z-2866/run.lisp) |
| u00003b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T153246Z-87fa](../xterm-102/pairs/2026-11-17T153246Z-87fa/run.lisp) |
| u00003c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T153311Z-89f1](../xterm-102/pairs/2026-11-17T153311Z-89f1/run.lisp) |
| u00003d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T153337Z-07a3](../xterm-102/pairs/2026-11-17T153337Z-07a3/run.lisp) |
| u00003e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T153402Z-ef4d](../xterm-102/pairs/2026-11-17T153402Z-ef4d/run.lisp) |
| u00003f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T153527Z-3827](../xterm-102/pairs/2026-11-17T153527Z-3827/run.lisp) |
| u000040 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T153553Z-1af6](../xterm-102/pairs/2026-11-17T153553Z-1af6/run.lisp) |
| u000041 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T153618Z-1203](../xterm-102/pairs/2026-11-17T153618Z-1203/run.lisp) |
| u000042 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T153644Z-1a61](../xterm-102/pairs/2026-11-17T153644Z-1a61/run.lisp) |
| u000043 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T153935Z-bba0](../xterm-102/pairs/2026-11-17T153935Z-bba0/run.lisp) |
| u000044 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T153959Z-978f](../xterm-102/pairs/2026-11-17T153959Z-978f/run.lisp) |
| u000045 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T154023Z-7f30](../xterm-102/pairs/2026-11-17T154023Z-7f30/run.lisp) |
| u000046 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T154048Z-0735](../xterm-102/pairs/2026-11-17T154048Z-0735/run.lisp) |
| u000047 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T154112Z-d392](../xterm-102/pairs/2026-11-17T154112Z-d392/run.lisp) |
| u000048 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T154136Z-a221](../xterm-102/pairs/2026-11-17T154136Z-a221/run.lisp) |
| u000049 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T154200Z-7758](../xterm-102/pairs/2026-11-17T154200Z-7758/run.lisp) |
| u00004a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T154224Z-8269](../xterm-102/pairs/2026-11-17T154224Z-8269/run.lisp) |
| u00004b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T154248Z-503e](../xterm-102/pairs/2026-11-17T154248Z-503e/run.lisp) |
| u00004c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T154313Z-2d9b](../xterm-102/pairs/2026-11-17T154313Z-2d9b/run.lisp) |
| u00004d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T154337Z-0e8a](../xterm-102/pairs/2026-11-17T154337Z-0e8a/run.lisp) |
| u00004e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T154401Z-cd16](../xterm-102/pairs/2026-11-17T154401Z-cd16/run.lisp) |
| u00004f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T154425Z-22c5](../xterm-102/pairs/2026-11-17T154425Z-22c5/run.lisp) |
| u000050 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T154450Z-49f2](../xterm-102/pairs/2026-11-17T154450Z-49f2/run.lisp) |
| u000051 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T154514Z-1ee4](../xterm-102/pairs/2026-11-17T154514Z-1ee4/run.lisp) |
| u000052 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T154538Z-caac](../xterm-102/pairs/2026-11-17T154538Z-caac/run.lisp) |
| u000053 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T154602Z-2abe](../xterm-102/pairs/2026-11-17T154602Z-2abe/run.lisp) |
| u000054 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T154626Z-f9cf](../xterm-102/pairs/2026-11-17T154626Z-f9cf/run.lisp) |
| u000055 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T154650Z-3336](../xterm-102/pairs/2026-11-17T154650Z-3336/run.lisp) |
| u000056 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T154714Z-6a9b](../xterm-102/pairs/2026-11-17T154714Z-6a9b/run.lisp) |
| u000057 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T154739Z-b594](../xterm-102/pairs/2026-11-17T154739Z-b594/run.lisp) |
| u000058 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T154803Z-f968](../xterm-102/pairs/2026-11-17T154803Z-f968/run.lisp) |
| u000059 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T154827Z-4c44](../xterm-102/pairs/2026-11-17T154827Z-4c44/run.lisp) |
| u00005a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T154852Z-6ffd](../xterm-102/pairs/2026-11-17T154852Z-6ffd/run.lisp) |
| u00005b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T154916Z-f364](../xterm-102/pairs/2026-11-17T154916Z-f364/run.lisp) |
| u00005c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T154940Z-35af](../xterm-102/pairs/2026-11-17T154940Z-35af/run.lisp) |
| u00005d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T155004Z-c9ed](../xterm-102/pairs/2026-11-17T155004Z-c9ed/run.lisp) |
| u00005e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T155029Z-a70a](../xterm-102/pairs/2026-11-17T155029Z-a70a/run.lisp) |
| u00005f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T155053Z-ec60](../xterm-102/pairs/2026-11-17T155053Z-ec60/run.lisp) |
| u000060 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T155117Z-358f](../xterm-102/pairs/2026-11-17T155117Z-358f/run.lisp) |
| u000061 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T155141Z-60fd](../xterm-102/pairs/2026-11-17T155141Z-60fd/run.lisp) |
| u000062 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T155206Z-fd07](../xterm-102/pairs/2026-11-17T155206Z-fd07/run.lisp) |
| u000063 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T155230Z-540c](../xterm-102/pairs/2026-11-17T155230Z-540c/run.lisp) |
| u000064 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T155254Z-3928](../xterm-102/pairs/2026-11-17T155254Z-3928/run.lisp) |
| u000065 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T155318Z-064b](../xterm-102/pairs/2026-11-17T155318Z-064b/run.lisp) |
| u000066 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T155343Z-f93d](../xterm-102/pairs/2026-11-17T155343Z-f93d/run.lisp) |
| u000067 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T155407Z-35fe](../xterm-102/pairs/2026-11-17T155407Z-35fe/run.lisp) |
| u000068 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T155432Z-056b](../xterm-102/pairs/2026-11-17T155432Z-056b/run.lisp) |
| u000069 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T155456Z-aa2d](../xterm-102/pairs/2026-11-17T155456Z-aa2d/run.lisp) |
| u00006a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T155520Z-ce2f](../xterm-102/pairs/2026-11-17T155520Z-ce2f/run.lisp) |
| u00006b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T155544Z-2fae](../xterm-102/pairs/2026-11-17T155544Z-2fae/run.lisp) |
| u00006c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T155608Z-b548](../xterm-102/pairs/2026-11-17T155608Z-b548/run.lisp) |
| u00006d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T155632Z-ba3b](../xterm-102/pairs/2026-11-17T155632Z-ba3b/run.lisp) |
| u00006e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T155657Z-2127](../xterm-102/pairs/2026-11-17T155657Z-2127/run.lisp) |
| u00006f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T155722Z-8219](../xterm-102/pairs/2026-11-17T155722Z-8219/run.lisp) |
| u000070 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T155746Z-82d2](../xterm-102/pairs/2026-11-17T155746Z-82d2/run.lisp) |
| u000071 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T155811Z-aaa5](../xterm-102/pairs/2026-11-17T155811Z-aaa5/run.lisp) |
| u000072 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T155835Z-631b](../xterm-102/pairs/2026-11-17T155835Z-631b/run.lisp) |
| u000073 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T155900Z-5926](../xterm-102/pairs/2026-11-17T155900Z-5926/run.lisp) |
| u000074 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T155925Z-98ed](../xterm-102/pairs/2026-11-17T155925Z-98ed/run.lisp) |
| u000075 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T155950Z-7604](../xterm-102/pairs/2026-11-17T155950Z-7604/run.lisp) |
| u000076 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T160014Z-43b9](../xterm-102/pairs/2026-11-17T160014Z-43b9/run.lisp) |
| u000077 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T160039Z-48ce](../xterm-102/pairs/2026-11-17T160039Z-48ce/run.lisp) |
| u000078 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T160103Z-96a3](../xterm-102/pairs/2026-11-17T160103Z-96a3/run.lisp) |
| u000079 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T160128Z-a6a6](../xterm-102/pairs/2026-11-17T160128Z-a6a6/run.lisp) |
| u00007a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T160153Z-9416](../xterm-102/pairs/2026-11-17T160153Z-9416/run.lisp) |
| u00007b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T160217Z-cee4](../xterm-102/pairs/2026-11-17T160217Z-cee4/run.lisp) |
| u00007c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T160241Z-fa94](../xterm-102/pairs/2026-11-17T160241Z-fa94/run.lisp) |
| u00007d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T160305Z-17ee](../xterm-102/pairs/2026-11-17T160305Z-17ee/run.lisp) |
| u00007e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T160329Z-e6f9](../xterm-102/pairs/2026-11-17T160329Z-e6f9/run.lisp) |
| u0000a0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T160353Z-45c2](../xterm-102/pairs/2026-11-17T160353Z-45c2/run.lisp) |
| u0000aa <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T160417Z-8dd0](../xterm-102/pairs/2026-11-17T160417Z-8dd0/run.lisp) |
| u0000b0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T160441Z-8269](../xterm-102/pairs/2026-11-17T160441Z-8269/run.lisp) |
| u0000b8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T160506Z-1371](../xterm-102/pairs/2026-11-17T160506Z-1371/run.lisp) |
| u000142 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T160531Z-0e50](../xterm-102/pairs/2026-11-17T160531Z-0e50/run.lisp) |
| u0001cd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T160555Z-678a](../xterm-102/pairs/2026-11-17T160555Z-678a/run.lisp) |
| u0003b1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T160619Z-f6a2](../xterm-102/pairs/2026-11-17T160619Z-f6a2/run.lisp) |
| u00058c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T160643Z-23bd](../xterm-102/pairs/2026-11-17T160643Z-23bd/run.lisp) |
| u0009dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T160708Z-f124](../xterm-102/pairs/2026-11-17T160708Z-f124/run.lisp) |
| u000a2a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T160732Z-9d3b](../xterm-102/pairs/2026-11-17T160732Z-9d3b/run.lisp) |
| u000a33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T160756Z-a73f](../xterm-102/pairs/2026-11-17T160756Z-a73f/run.lisp) |
| u000a36 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T160820Z-ddf3](../xterm-102/pairs/2026-11-17T160820Z-ddf3/run.lisp) |
| u000db3 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T160844Z-6b2e](../xterm-102/pairs/2026-11-17T160844Z-6b2e/run.lisp) |
| u000e45 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T160908Z-339a](../xterm-102/pairs/2026-11-17T160908Z-339a/run.lisp) |
| u00108e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T160932Z-0eae](../xterm-102/pairs/2026-11-17T160932Z-0eae/run.lisp) |
| u001a4c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T160957Z-0606](../xterm-102/pairs/2026-11-17T160957Z-0606/run.lisp) |
| u001b33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T161021Z-f39b](../xterm-102/pairs/2026-11-17T161021Z-f39b/run.lisp) |
| u00201d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T161045Z-17ad](../xterm-102/pairs/2026-11-17T161045Z-17ad/run.lisp) |
| u002033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T161109Z-b122](../xterm-102/pairs/2026-11-17T161109Z-b122/run.lisp) |
| u0020c4 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T161133Z-35ff](../xterm-102/pairs/2026-11-17T161133Z-35ff/run.lisp) |
| u002135 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T161157Z-cec0](../xterm-102/pairs/2026-11-17T161157Z-cec0/run.lisp) |
| u002206 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T161221Z-ba42](../xterm-102/pairs/2026-11-17T161221Z-ba42/run.lisp) |
| u00249c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T161245Z-89ae](../xterm-102/pairs/2026-11-17T161245Z-89ae/run.lisp) |
| u002596 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T161310Z-6d3c](../xterm-102/pairs/2026-11-17T161310Z-6d3c/run.lisp) |
| u0025c1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T161334Z-8b75](../xterm-102/pairs/2026-11-17T161334Z-8b75/run.lisp) |
| u0025cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T161358Z-fada](../xterm-102/pairs/2026-11-17T161358Z-fada/run.lisp) |
| u002642 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T161423Z-f8c4](../xterm-102/pairs/2026-11-17T161423Z-f8c4/run.lisp) |
| u00270d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T161446Z-03ab](../xterm-102/pairs/2026-11-17T161446Z-03ab/run.lisp) |
| u0027e8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T161510Z-d38b](../xterm-102/pairs/2026-11-17T161510Z-d38b/run.lisp) |
| u0027ed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T161534Z-ad4e](../xterm-102/pairs/2026-11-17T161534Z-ad4e/run.lisp) |
| u002986 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T161559Z-08e4](../xterm-102/pairs/2026-11-17T161559Z-08e4/run.lisp) |
| u00a7dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T161623Z-6581](../xterm-102/pairs/2026-11-17T161623Z-6581/run.lisp) |
| u00ab6c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T161647Z-47ce](../xterm-102/pairs/2026-11-17T161647Z-47ce/run.lisp) |
| u00abd0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T161711Z-236d](../xterm-102/pairs/2026-11-17T161711Z-236d/run.lisp) |
| u00ff64 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T161735Z-9835](../xterm-102/pairs/2026-11-17T161735Z-9835/run.lisp) |
| u00ff66 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T161759Z-31ef](../xterm-102/pairs/2026-11-17T161759Z-31ef/run.lisp) |
| u00ff6f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T161822Z-dbf6](../xterm-102/pairs/2026-11-17T161822Z-dbf6/run.lisp) |
| u00ff71 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T161847Z-74be](../xterm-102/pairs/2026-11-17T161847Z-74be/run.lisp) |
| u00ff9f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T161910Z-7cf5](../xterm-102/pairs/2026-11-17T161910Z-7cf5/run.lisp) |
| u00ffd2 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T161934Z-e953](../xterm-102/pairs/2026-11-17T161934Z-e953/run.lisp) |
| u00ffd7 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T161958Z-fd31](../xterm-102/pairs/2026-11-17T161958Z-fd31/run.lisp) |
| u00ffda <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T162022Z-85c8](../xterm-102/pairs/2026-11-17T162022Z-85c8/run.lisp) |
| u00ffe8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T162046Z-0ab4](../xterm-102/pairs/2026-11-17T162046Z-0ab4/run.lisp) |
| u00ffed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T162110Z-9948](../xterm-102/pairs/2026-11-17T162110Z-9948/run.lisp) |
| u00ffee <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T162134Z-2ba4](../xterm-102/pairs/2026-11-17T162134Z-2ba4/run.lisp) |
| u010ec9 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T162158Z-5790](../xterm-102/pairs/2026-11-17T162158Z-5790/run.lisp) |
| u011172 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T162222Z-7c72](../xterm-102/pairs/2026-11-17T162222Z-7c72/run.lisp) |
| u011a83 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T162247Z-f00b](../xterm-102/pairs/2026-11-17T162247Z-f00b/run.lisp) |
| u01247f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T162311Z-7844](../xterm-102/pairs/2026-11-17T162311Z-7844/run.lisp) |
| u012550 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T162335Z-f8d9](../xterm-102/pairs/2026-11-17T162335Z-f8d9/run.lisp) |
| u016100 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T162400Z-4cac](../xterm-102/pairs/2026-11-17T162400Z-4cac/run.lisp) |
| u016800 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T162423Z-8229](../xterm-102/pairs/2026-11-17T162423Z-8229/run.lisp) |
| u01cec0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T162447Z-8de4](../xterm-102/pairs/2026-11-17T162447Z-8de4/run.lisp) |
| u01d74e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T162511Z-baf3](../xterm-102/pairs/2026-11-17T162511Z-baf3/run.lisp) |
| u01e12c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T162535Z-2dbb](../xterm-102/pairs/2026-11-17T162535Z-2dbb/run.lisp) |
| u01f093 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T162559Z-107f](../xterm-102/pairs/2026-11-17T162559Z-107f/run.lisp) |
| u01f18d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T162623Z-4513](../xterm-102/pairs/2026-11-17T162623Z-4513/run.lisp) |
| u01f3cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T162646Z-80ef](../xterm-102/pairs/2026-11-17T162646Z-80ef/run.lisp) |
| u01f67f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T162710Z-dd69](../xterm-102/pairs/2026-11-17T162710Z-dd69/run.lisp) |
| u01f7f1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T162735Z-4be6](../xterm-102/pairs/2026-11-17T162735Z-4be6/run.lisp) |
| u01f7ff <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T162800Z-2e97](../xterm-102/pairs/2026-11-17T162800Z-2e97/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-102/pairs/2026-11-17T162826Z-0522/run.lisp.evidence/2026-11-17T162826Z-0522/1/1/captures/wcwidth-spec-width-narrow--demo.png"><img src="../xterm-102/pairs/2026-11-17T162826Z-0522/run.lisp.evidence/2026-11-17T162826Z-0522/1/1/captures/wcwidth-spec-width-narrow--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T162826Z-0522](../xterm-102/pairs/2026-11-17T162826Z-0522/run.lisp) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · u01f1e6 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T162852Z-5814](../xterm-102/pairs/2026-11-17T162852Z-5814/run.lisp) |
| u01f1e6-01f1e7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T162918Z-1db1](../xterm-102/pairs/2026-11-17T162918Z-1db1/run.lisp) |
| u01f1e6-01f1e7-01f1e8 <sub>draft</sub> | fail ×2 | expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-17T162943Z-7a12](../xterm-102/pairs/2026-11-17T162943Z-7a12/run.lisp) |
| u01f1e6-01f1e7-01f1e8-01f1e9 <sub>draft</sub> | pass ×2 | Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T163008Z-b2ae](../xterm-102/pairs/2026-11-17T163008Z-b2ae/run.lisp) |
| u01f1ff <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T163033Z-5f9f](../xterm-102/pairs/2026-11-17T163033Z-5f9f/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-102/pairs/2026-11-17T163058Z-86e3/run.lisp.evidence/2026-11-17T163058Z-86e3/1/1/captures/wcwidth-spec-width-regional--demo.png"><img src="../xterm-102/pairs/2026-11-17T163058Z-86e3/run.lisp.evidence/2026-11-17T163058Z-86e3/1/1/captures/wcwidth-spec-width-regional--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T163058Z-86e3](../xterm-102/pairs/2026-11-17T163058Z-86e3/run.lisp) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · u00093b <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T163125Z-d33e](../xterm-102/pairs/2026-11-17T163125Z-d33e/run.lisp) |
| u000c44 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T163149Z-80f0](../xterm-102/pairs/2026-11-17T163149Z-80f0/run.lisp) |
| u000d02 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T163212Z-b966](../xterm-102/pairs/2026-11-17T163212Z-b966/run.lisp) |
| u00102c <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T163236Z-bd83](../xterm-102/pairs/2026-11-17T163236Z-bd83/run.lisp) |
| u001ba7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T163300Z-9fc9](../xterm-102/pairs/2026-11-17T163300Z-9fc9/run.lisp) |
| u00a952 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T163324Z-838f](../xterm-102/pairs/2026-11-17T163324Z-838f/run.lisp) |
| u00aaee <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T163348Z-1a8a](../xterm-102/pairs/2026-11-17T163348Z-1a8a/run.lisp) |
| u00abe9 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T163413Z-53f7](../xterm-102/pairs/2026-11-17T163413Z-53f7/run.lisp) |
| u011002 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T163439Z-a777](../xterm-102/pairs/2026-11-17T163439Z-a777/run.lisp) |
| u011082 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T163506Z-ae7b](../xterm-102/pairs/2026-11-17T163506Z-ae7b/run.lisp) |
| u0110b7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T163532Z-1a7b](../xterm-102/pairs/2026-11-17T163532Z-1a7b/run.lisp) |
| u0116b6 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T163656Z-634a](../xterm-102/pairs/2026-11-17T163656Z-634a/run.lisp) |
| u0119d1 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T163722Z-a45c](../xterm-102/pairs/2026-11-17T163722Z-a45c/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-102/pairs/2026-11-17T163747Z-3c93/run.lisp.evidence/2026-11-17T163747Z-3c93/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png"><img src="../xterm-102/pairs/2026-11-17T163747Z-3c93/run.lisp.evidence/2026-11-17T163747Z-3c93/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T163747Z-3c93](../xterm-102/pairs/2026-11-17T163747Z-3c93/run.lisp) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-102/pairs/2026-11-16T201015Z-1833/run.lisp.evidence/2026-11-16T201015Z-1833/1/1/captures/wcwidth-spec-width-vs15--demo.png"><img src="../xterm-102/pairs/2026-11-16T201015Z-1833/run.lisp.evidence/2026-11-16T201015Z-1833/1/1/captures/wcwidth-spec-width-vs15--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T201015Z-1833](../xterm-102/pairs/2026-11-16T201015Z-1833/run.lisp) |
| u000041-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T163814Z-b7f5](../xterm-102/pairs/2026-11-17T163814Z-b7f5/run.lisp) |
| u00231a-00fe0e <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T163837Z-8ee3](../xterm-102/pairs/2026-11-17T163837Z-8ee3/run.lisp) |
| u00263a-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T163901Z-a3aa](../xterm-102/pairs/2026-11-17T163901Z-a3aa/run.lisp) |
| u002764-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T163925Z-1da1](../xterm-102/pairs/2026-11-17T163925Z-1da1/run.lisp) |
| u01f600-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T163949Z-e3c2](../xterm-102/pairs/2026-11-17T163949Z-e3c2/run.lisp) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · u000041-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T164013Z-d6aa](../xterm-102/pairs/2026-11-17T164013Z-d6aa/run.lisp) |
| u00231a-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T164036Z-a954](../xterm-102/pairs/2026-11-17T164036Z-a954/run.lisp) |
| u00263a-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T164100Z-2dff](../xterm-102/pairs/2026-11-17T164100Z-2dff/run.lisp) |
| u002764-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T164124Z-2f8b](../xterm-102/pairs/2026-11-17T164124Z-2f8b/run.lisp) |
| u01f600-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T164148Z-ad5c](../xterm-102/pairs/2026-11-17T164148Z-ad5c/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../xterm-102/pairs/2026-11-17T164212Z-c6fc/run.lisp.evidence/2026-11-17T164212Z-c6fc/1/1/captures/wcwidth-spec-width-vs16--demo.png"><img src="../xterm-102/pairs/2026-11-17T164212Z-c6fc/run.lisp.evidence/2026-11-17T164212Z-c6fc/1/1/captures/wcwidth-spec-width-vs16--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T164212Z-c6fc](../xterm-102/pairs/2026-11-17T164212Z-c6fc/run.lisp) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · u00274e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T164238Z-2ec9](../xterm-102/pairs/2026-11-17T164238Z-2ec9/run.lisp) |
| u003015 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T164302Z-4610](../xterm-102/pairs/2026-11-17T164302Z-4610/run.lisp) |
| u0031ef <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T164325Z-47bc](../xterm-102/pairs/2026-11-17T164325Z-47bc/run.lisp) |
| u00a016 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T164349Z-ca31](../xterm-102/pairs/2026-11-17T164349Z-ca31/run.lisp) |
| u00ff05 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T164413Z-06b3](../xterm-102/pairs/2026-11-17T164413Z-06b3/run.lisp) |
| u00ff0d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T164437Z-c535](../xterm-102/pairs/2026-11-17T164437Z-c535/run.lisp) |
| u00ff1f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T164502Z-cf59](../xterm-102/pairs/2026-11-17T164502Z-cf59/run.lisp) |
| u00ff21 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T164526Z-2461](../xterm-102/pairs/2026-11-17T164526Z-2461/run.lisp) |
| u00ff3d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T164549Z-1b27](../xterm-102/pairs/2026-11-17T164549Z-1b27/run.lisp) |
| u00ff41 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T164613Z-2291](../xterm-102/pairs/2026-11-17T164613Z-2291/run.lisp) |
| u00ff5a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T164636Z-c088](../xterm-102/pairs/2026-11-17T164636Z-c088/run.lisp) |
| u00ff5c <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T164700Z-5e25](../xterm-102/pairs/2026-11-17T164700Z-5e25/run.lisp) |
| u00ff5d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T164724Z-7021](../xterm-102/pairs/2026-11-17T164724Z-7021/run.lisp) |
| u00ffe2 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T164748Z-bc0f](../xterm-102/pairs/2026-11-17T164748Z-bc0f/run.lisp) |
| u00ffe3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T164812Z-4a10](../xterm-102/pairs/2026-11-17T164812Z-4a10/run.lisp) |
| u00ffe6 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T164836Z-85a5](../xterm-102/pairs/2026-11-17T164836Z-85a5/run.lisp) |
| u018d80 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T164900Z-18b8](../xterm-102/pairs/2026-11-17T164900Z-18b8/run.lisp) |
| u01aff0 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T164924Z-643f](../xterm-102/pairs/2026-11-17T164924Z-643f/run.lisp) |
| u01aff5 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T164947Z-4fe9](../xterm-102/pairs/2026-11-17T164947Z-4fe9/run.lisp) |
| u01d300 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T165011Z-f042](../xterm-102/pairs/2026-11-17T165011Z-f042/run.lisp) |
| u01f248 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T165035Z-66d6](../xterm-102/pairs/2026-11-17T165035Z-66d6/run.lisp) |
| u01f3c4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T165059Z-1253](../xterm-102/pairs/2026-11-17T165059Z-1253/run.lisp) |
| u01f3c7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T165123Z-0f53](../xterm-102/pairs/2026-11-17T165123Z-0f53/run.lisp) |
| u01f48f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T165147Z-270e](../xterm-102/pairs/2026-11-17T165147Z-270e/run.lisp) |
| u01f54b <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T165211Z-af28](../xterm-102/pairs/2026-11-17T165211Z-af28/run.lisp) |
| u01f595 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T165235Z-f031](../xterm-102/pairs/2026-11-17T165235Z-f031/run.lisp) |
| u01f645 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T165259Z-c980](../xterm-102/pairs/2026-11-17T165259Z-c980/run.lisp) |
| u01f6a3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T165323Z-613c](../xterm-102/pairs/2026-11-17T165323Z-613c/run.lisp) |
| u01f6b4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T165347Z-f214](../xterm-102/pairs/2026-11-17T165347Z-f214/run.lisp) |
| u01f6d8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T165411Z-3d18](../xterm-102/pairs/2026-11-17T165411Z-3d18/run.lisp) |
| u01f6d9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T165435Z-3958](../xterm-102/pairs/2026-11-17T165435Z-3958/run.lisp) |
| u01f919 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T165459Z-eb6c](../xterm-102/pairs/2026-11-17T165459Z-eb6c/run.lisp) |
| u01f939 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T165524Z-643b](../xterm-102/pairs/2026-11-17T165524Z-643b/run.lisp) |
| u01f945 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T165548Z-88da](../xterm-102/pairs/2026-11-17T165548Z-88da/run.lisp) |
| u01f9b9 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T165612Z-6fbb](../xterm-102/pairs/2026-11-17T165612Z-6fbb/run.lisp) |
| u01fa8b <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T165636Z-d664](../xterm-102/pairs/2026-11-17T165636Z-d664/run.lisp) |
| u01fa8c <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T165700Z-d475](../xterm-102/pairs/2026-11-17T165700Z-d475/run.lisp) |
| u01fa8d <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T165724Z-47b1](../xterm-102/pairs/2026-11-17T165724Z-47b1/run.lisp) |
| u01facc <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T165748Z-3548](../xterm-102/pairs/2026-11-17T165748Z-3548/run.lisp) |
| u01fadd <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T165811Z-cf29](../xterm-102/pairs/2026-11-17T165811Z-cf29/run.lisp) |
| u01fae8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T165835Z-5fca](../xterm-102/pairs/2026-11-17T165835Z-5fca/run.lisp) |
| u01faeb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T165859Z-2097](../xterm-102/pairs/2026-11-17T165859Z-2097/run.lisp) |
| u01faf9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T165923Z-4c45](../xterm-102/pairs/2026-11-17T165923Z-4c45/run.lisp) |
| u01fafa <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T165947Z-880f](../xterm-102/pairs/2026-11-17T165947Z-880f/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../xterm-102/pairs/2026-11-17T170011Z-9ea1/run.lisp.evidence/2026-11-17T170011Z-9ea1/1/1/captures/wcwidth-spec-width-wide--demo.png"><img src="../xterm-102/pairs/2026-11-17T170011Z-9ea1/run.lisp.evidence/2026-11-17T170011Z-9ea1/1/1/captures/wcwidth-spec-width-wide--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T170011Z-9ea1](../xterm-102/pairs/2026-11-17T170011Z-9ea1/run.lisp) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · u01f469-00200d-01f4bb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T170036Z-21fb](../xterm-102/pairs/2026-11-17T170036Z-21fb/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../xterm-102/pairs/2026-11-17T170100Z-345b/run.lisp.evidence/2026-11-17T170100Z-345b/1/1/captures/wcwidth-spec-width-zwj--demo.png"><img src="../xterm-102/pairs/2026-11-17T170100Z-345b/run.lisp.evidence/2026-11-17T170100Z-345b/1/1/captures/wcwidth-spec-width-zwj--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T170100Z-345b](../xterm-102/pairs/2026-11-17T170100Z-345b/run.lisp) |
