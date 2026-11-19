# wezterm--wcwidth-spec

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
| wcwidth-spec | EAW:W | 10 / 11 | 11 / 11 |
| wcwidth-spec | Emoji-18.0 | 0 / 9 | 9 / 9 |
| wcwidth-spec | Emoji\_Modifier | 2 / 2 | 2 / 2 |
| wcwidth-spec | Emoji\_Modifier\_Base | 12 / 12 | 12 / 12 |
| wcwidth-spec | GC:Cf | 0 / 1 | 1 / 1 |
| wcwidth-spec | GC:Mc | 12 / 12 | 12 / 12 |
| wcwidth-spec | GC:Me | 9 / 9 | 9 / 9 |
| wcwidth-spec | GC:Mn | 12 / 12 | 12 / 12 |
| wcwidth-spec | ISC:Consonant | 12 / 12 | 12 / 12 |
| wcwidth-spec | ISC:Virama | 12 / 12 | 12 / 12 |
| wcwidth-spec | base-mark | 1 / 1 | 1 / 1 |
| wcwidth-spec | boundary | 8 / 11 | 11 / 11 |
| wcwidth-spec | emoji-zwj | 1 / 1 | 1 / 1 |
| wcwidth-spec | hangul | 1 / 1 | 1 / 1 |
| wcwidth-spec | indic | 6 / 8 | 8 / 8 |
| wcwidth-spec | isolated-mark | 1 / 1 | 1 / 1 |
| wcwidth-spec | modifier | 1 / 1 | 1 / 1 |
| wcwidth-spec | modifier-without-base | 0 / 1 | 1 / 1 |
| wcwidth-spec | multiple-marks | 1 / 1 | 1 / 1 |
| wcwidth-spec | regional-indicator | 2 / 4 | 4 / 4 |
| wcwidth-spec | variation | 7 / 10 | 10 / 10 |

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · u0000ad <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T112537Z-216a](../wezterm/pairs/2026-11-17T112537Z-216a/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 1 cells; Observed advance: 0 cells; mode 2027: 3 | <a href="../wezterm/pairs/2026-11-17T112601Z-4cb7/run.lisp.evidence/2026-11-17T112601Z-4cb7/1/1/captures/wcwidth-spec-width-exceptions--demo.png"><img src="../wezterm/pairs/2026-11-17T112601Z-4cb7/run.lisp.evidence/2026-11-17T112601Z-4cb7/1/1/captures/wcwidth-spec-width-exceptions--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T112601Z-4cb7](../wezterm/pairs/2026-11-17T112601Z-4cb7/run.lisp) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · u001100-001161-0011a8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T112627Z-82af](../wezterm/pairs/2026-11-17T112627Z-82af/run.lisp) |
| u00115f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T112651Z-e35b](../wezterm/pairs/2026-11-17T112651Z-e35b/run.lisp) |
| u001160 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T112715Z-14e6](../wezterm/pairs/2026-11-17T112715Z-14e6/run.lisp) |
| u0011ff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T112741Z-8b87](../wezterm/pairs/2026-11-17T112741Z-8b87/run.lisp) |
| u00d7b0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T112807Z-42af](../wezterm/pairs/2026-11-17T112807Z-42af/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 3 | <a href="../wezterm/pairs/2026-11-17T112832Z-d53b/run.lisp.evidence/2026-11-17T112832Z-d53b/1/1/captures/wcwidth-spec-width-hangul--demo.png"><img src="../wezterm/pairs/2026-11-17T112832Z-d53b/run.lisp.evidence/2026-11-17T112832Z-d53b/1/1/captures/wcwidth-spec-width-hangul--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T112832Z-d53b](../wezterm/pairs/2026-11-17T112832Z-d53b/run.lisp) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · u000915-00093c-00093e <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T112859Z-402a](../wezterm/pairs/2026-11-17T112859Z-402a/run.lisp) |
| u000915-00093c-00094d-00200d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T112925Z-0147](../wezterm/pairs/2026-11-17T112925Z-0147/run.lisp) |
| u000915-00093e <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T112951Z-5970](../wezterm/pairs/2026-11-17T112951Z-5970/run.lisp) |
| u000915-00094d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T113016Z-521e](../wezterm/pairs/2026-11-17T113016Z-521e/run.lisp) |
| u000915-00094d-00200c-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T113042Z-aaf5](../wezterm/pairs/2026-11-17T113042Z-aaf5/run.lisp) |
| u000b95-000bcd-000b95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T113108Z-6802](../wezterm/pairs/2026-11-17T113108Z-6802/run.lisp) |
| u000c95-000ccd-000c95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T113132Z-add5](../wezterm/pairs/2026-11-17T113132Z-add5/run.lisp) |
| u000d9a-000dca-000d9a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T113157Z-d838](../wezterm/pairs/2026-11-17T113157Z-d838/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 3 | <a href="../wezterm/pairs/2026-11-17T113221Z-b23b/run.lisp.evidence/2026-11-17T113221Z-b23b/1/1/captures/wcwidth-spec-width-indic--demo.png"><img src="../wezterm/pairs/2026-11-17T113221Z-b23b/run.lisp.evidence/2026-11-17T113221Z-b23b/1/1/captures/wcwidth-spec-width-indic--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T113221Z-b23b](../wezterm/pairs/2026-11-17T113221Z-b23b/run.lisp) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · latin-combining-acute <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T113247Z-c56d](../wezterm/pairs/2026-11-17T113247Z-c56d/run.lisp) |
| u000061-000301-000308 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T113312Z-a276](../wezterm/pairs/2026-11-17T113312Z-a276/run.lisp) |
| u000301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113336Z-cc88](../wezterm/pairs/2026-11-17T113336Z-cc88/run.lisp) |
| u000488 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113401Z-0b4e](../wezterm/pairs/2026-11-17T113401Z-0b4e/run.lisp) |
| u000489 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113425Z-d3e0](../wezterm/pairs/2026-11-17T113425Z-d3e0/run.lisp) |
| u000670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113450Z-20e8](../wezterm/pairs/2026-11-17T113450Z-20e8/run.lisp) |
| u0009cd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113515Z-e8fd](../wezterm/pairs/2026-11-17T113515Z-e8fd/run.lisp) |
| u000acd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113541Z-6409](../wezterm/pairs/2026-11-17T113541Z-6409/run.lisp) |
| u000b63 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113607Z-b4cf](../wezterm/pairs/2026-11-17T113607Z-b4cf/run.lisp) |
| u000bcd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113633Z-96e0](../wezterm/pairs/2026-11-17T113633Z-96e0/run.lisp) |
| u000c4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113658Z-3431](../wezterm/pairs/2026-11-17T113658Z-3431/run.lisp) |
| u000d41 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113726Z-6b6c](../wezterm/pairs/2026-11-17T113726Z-6b6c/run.lisp) |
| u000d4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113753Z-9a7e](../wezterm/pairs/2026-11-17T113753Z-9a7e/run.lisp) |
| u001074 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113820Z-d441](../wezterm/pairs/2026-11-17T113820Z-d441/run.lisp) |
| u001086 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113848Z-393a](../wezterm/pairs/2026-11-17T113848Z-393a/run.lisp) |
| u001752 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113944Z-2d74](../wezterm/pairs/2026-11-17T113944Z-2d74/run.lisp) |
| u001abe <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114008Z-c49b](../wezterm/pairs/2026-11-17T114008Z-c49b/run.lisp) |
| u001ade <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T114033Z-4296](../wezterm/pairs/2026-11-17T114033Z-4296/run.lisp) |
| u001aec <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T114057Z-ccf9](../wezterm/pairs/2026-11-17T114057Z-ccf9/run.lisp) |
| u001b73 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114122Z-401d](../wezterm/pairs/2026-11-17T114122Z-401d/run.lisp) |
| u001dff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114146Z-927d](../wezterm/pairs/2026-11-17T114146Z-927d/run.lisp) |
| u0020dd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114210Z-200f](../wezterm/pairs/2026-11-17T114210Z-200f/run.lisp) |
| u0020e0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114235Z-2f5c](../wezterm/pairs/2026-11-17T114235Z-2f5c/run.lisp) |
| u0020e2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114259Z-fdf3](../wezterm/pairs/2026-11-17T114259Z-fdf3/run.lisp) |
| u0020e4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114323Z-056f](../wezterm/pairs/2026-11-17T114323Z-056f/run.lisp) |
| u00a670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114348Z-e113](../wezterm/pairs/2026-11-17T114348Z-e113/run.lisp) |
| u00a672 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114412Z-70ea](../wezterm/pairs/2026-11-17T114412Z-70ea/run.lisp) |
| u00a8c4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114437Z-c27a](../wezterm/pairs/2026-11-17T114437Z-c27a/run.lisp) |
| u010a06 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114501Z-a33b](../wezterm/pairs/2026-11-17T114501Z-a33b/run.lisp) |
| u011046 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114526Z-1c1e](../wezterm/pairs/2026-11-17T114526Z-1c1e/run.lisp) |
| u0110b9 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114550Z-a395](../wezterm/pairs/2026-11-17T114550Z-a395/run.lisp) |
| u011301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114615Z-2d3c](../wezterm/pairs/2026-11-17T114615Z-2d3c/run.lisp) |
| u011442 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114639Z-4b1f](../wezterm/pairs/2026-11-17T114639Z-4b1f/run.lisp) |
| u0114c2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114703Z-77ad](../wezterm/pairs/2026-11-17T114703Z-77ad/run.lisp) |
| u011839 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114728Z-932d](../wezterm/pairs/2026-11-17T114728Z-932d/run.lisp) |
| u011cb2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114752Z-5703](../wezterm/pairs/2026-11-17T114752Z-5703/run.lisp) |
| u011df0 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T114816Z-8c79](../wezterm/pairs/2026-11-17T114816Z-8c79/run.lisp) |
| u01da3b <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114841Z-7fd4](../wezterm/pairs/2026-11-17T114841Z-7fd4/run.lisp) |
| u01e08f <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114906Z-ad81](../wezterm/pairs/2026-11-17T114906Z-ad81/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 3 | <a href="../wezterm/pairs/2026-11-17T114930Z-d4c1/run.lisp.evidence/2026-11-17T114930Z-d4c1/1/1/captures/wcwidth-spec-width-marks--demo.png"><img src="../wezterm/pairs/2026-11-17T114930Z-d4c1/run.lisp.evidence/2026-11-17T114930Z-d4c1/1/1/captures/wcwidth-spec-width-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T114930Z-d4c1](../wezterm/pairs/2026-11-17T114930Z-d4c1/run.lisp) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · u000041-01f3fb <sub>draft</sub> | fail ×2 | expected Expected advance: 3 cells; Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T114956Z-e828](../wezterm/pairs/2026-11-17T114956Z-e828/run.lisp) |
| u01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T115021Z-6255](../wezterm/pairs/2026-11-17T115021Z-6255/run.lisp) |
| u01f3ff <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T115045Z-88ae](../wezterm/pairs/2026-11-17T115045Z-88ae/run.lisp) |
| u01f44d-01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T115109Z-f23e](../wezterm/pairs/2026-11-17T115109Z-f23e/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 3 | <a href="../wezterm/pairs/2026-11-17T115134Z-80e8/run.lisp.evidence/2026-11-17T115134Z-80e8/1/1/captures/wcwidth-spec-width-modifiers--demo.png"><img src="../wezterm/pairs/2026-11-17T115134Z-80e8/run.lisp.evidence/2026-11-17T115134Z-80e8/1/1/captures/wcwidth-spec-width-modifiers--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T115134Z-80e8](../wezterm/pairs/2026-11-17T115134Z-80e8/run.lisp) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · u000020 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115200Z-5eeb](../wezterm/pairs/2026-11-17T115200Z-5eeb/run.lisp) |
| u000021 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115224Z-a725](../wezterm/pairs/2026-11-17T115224Z-a725/run.lisp) |
| u000022 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115248Z-8081](../wezterm/pairs/2026-11-17T115248Z-8081/run.lisp) |
| u000023 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115313Z-dd4b](../wezterm/pairs/2026-11-17T115313Z-dd4b/run.lisp) |
| u000024 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115338Z-e8c0](../wezterm/pairs/2026-11-17T115338Z-e8c0/run.lisp) |
| u000025 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115402Z-ade2](../wezterm/pairs/2026-11-17T115402Z-ade2/run.lisp) |
| u000026 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115427Z-04fa](../wezterm/pairs/2026-11-17T115427Z-04fa/run.lisp) |
| u000027 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115451Z-abda](../wezterm/pairs/2026-11-17T115451Z-abda/run.lisp) |
| u000028 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115515Z-96ac](../wezterm/pairs/2026-11-17T115515Z-96ac/run.lisp) |
| u000029 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115540Z-d42d](../wezterm/pairs/2026-11-17T115540Z-d42d/run.lisp) |
| u00002a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115604Z-ad67](../wezterm/pairs/2026-11-17T115604Z-ad67/run.lisp) |
| u00002b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115628Z-af9c](../wezterm/pairs/2026-11-17T115628Z-af9c/run.lisp) |
| u00002c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115653Z-9593](../wezterm/pairs/2026-11-17T115653Z-9593/run.lisp) |
| u00002d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115717Z-9aec](../wezterm/pairs/2026-11-17T115717Z-9aec/run.lisp) |
| u00002e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115741Z-440e](../wezterm/pairs/2026-11-17T115741Z-440e/run.lisp) |
| u00002f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115805Z-b192](../wezterm/pairs/2026-11-17T115805Z-b192/run.lisp) |
| u000030 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115830Z-0632](../wezterm/pairs/2026-11-17T115830Z-0632/run.lisp) |
| u000031 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115854Z-7c4b](../wezterm/pairs/2026-11-17T115854Z-7c4b/run.lisp) |
| u000032 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115919Z-fa02](../wezterm/pairs/2026-11-17T115919Z-fa02/run.lisp) |
| u000033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115943Z-b7a3](../wezterm/pairs/2026-11-17T115943Z-b7a3/run.lisp) |
| u000034 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120007Z-c1c2](../wezterm/pairs/2026-11-17T120007Z-c1c2/run.lisp) |
| u000035 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120031Z-9b95](../wezterm/pairs/2026-11-17T120031Z-9b95/run.lisp) |
| u000036 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120056Z-30cc](../wezterm/pairs/2026-11-17T120056Z-30cc/run.lisp) |
| u000037 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120120Z-fd99](../wezterm/pairs/2026-11-17T120120Z-fd99/run.lisp) |
| u000038 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120145Z-ce3b](../wezterm/pairs/2026-11-17T120145Z-ce3b/run.lisp) |
| u000039 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120209Z-c1de](../wezterm/pairs/2026-11-17T120209Z-c1de/run.lisp) |
| u00003a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120234Z-dcec](../wezterm/pairs/2026-11-17T120234Z-dcec/run.lisp) |
| u00003b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120258Z-851f](../wezterm/pairs/2026-11-17T120258Z-851f/run.lisp) |
| u00003c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120323Z-5a8a](../wezterm/pairs/2026-11-17T120323Z-5a8a/run.lisp) |
| u00003d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120347Z-e3e2](../wezterm/pairs/2026-11-17T120347Z-e3e2/run.lisp) |
| u00003e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120411Z-ce7b](../wezterm/pairs/2026-11-17T120411Z-ce7b/run.lisp) |
| u00003f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120435Z-15fc](../wezterm/pairs/2026-11-17T120435Z-15fc/run.lisp) |
| u000040 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120500Z-7075](../wezterm/pairs/2026-11-17T120500Z-7075/run.lisp) |
| u000041 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120524Z-3b4c](../wezterm/pairs/2026-11-17T120524Z-3b4c/run.lisp) |
| u000042 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120548Z-7018](../wezterm/pairs/2026-11-17T120548Z-7018/run.lisp) |
| u000043 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120613Z-730d](../wezterm/pairs/2026-11-17T120613Z-730d/run.lisp) |
| u000044 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120637Z-18eb](../wezterm/pairs/2026-11-17T120637Z-18eb/run.lisp) |
| u000045 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120702Z-9c28](../wezterm/pairs/2026-11-17T120702Z-9c28/run.lisp) |
| u000046 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120726Z-dc96](../wezterm/pairs/2026-11-17T120726Z-dc96/run.lisp) |
| u000047 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120751Z-0e44](../wezterm/pairs/2026-11-17T120751Z-0e44/run.lisp) |
| u000048 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120815Z-0323](../wezterm/pairs/2026-11-17T120815Z-0323/run.lisp) |
| u000049 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120840Z-4750](../wezterm/pairs/2026-11-17T120840Z-4750/run.lisp) |
| u00004a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120904Z-398c](../wezterm/pairs/2026-11-17T120904Z-398c/run.lisp) |
| u00004b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121001Z-eeb3](../wezterm/pairs/2026-11-17T121001Z-eeb3/run.lisp) |
| u00004c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121125Z-f9f7](../wezterm/pairs/2026-11-17T121125Z-f9f7/run.lisp) |
| u00004d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121150Z-ad9a](../wezterm/pairs/2026-11-17T121150Z-ad9a/run.lisp) |
| u00004e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121313Z-90fc](../wezterm/pairs/2026-11-17T121313Z-90fc/run.lisp) |
| u00004f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121338Z-5615](../wezterm/pairs/2026-11-17T121338Z-5615/run.lisp) |
| u000050 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121402Z-b2b8](../wezterm/pairs/2026-11-17T121402Z-b2b8/run.lisp) |
| u000051 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121426Z-5847](../wezterm/pairs/2026-11-17T121426Z-5847/run.lisp) |
| u000052 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121451Z-8238](../wezterm/pairs/2026-11-17T121451Z-8238/run.lisp) |
| u000053 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121515Z-0984](../wezterm/pairs/2026-11-17T121515Z-0984/run.lisp) |
| u000054 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121540Z-0e0e](../wezterm/pairs/2026-11-17T121540Z-0e0e/run.lisp) |
| u000055 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121604Z-7a44](../wezterm/pairs/2026-11-17T121604Z-7a44/run.lisp) |
| u000056 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121629Z-febe](../wezterm/pairs/2026-11-17T121629Z-febe/run.lisp) |
| u000057 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121653Z-14ef](../wezterm/pairs/2026-11-17T121653Z-14ef/run.lisp) |
| u000058 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121717Z-98cd](../wezterm/pairs/2026-11-17T121717Z-98cd/run.lisp) |
| u000059 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121742Z-9a67](../wezterm/pairs/2026-11-17T121742Z-9a67/run.lisp) |
| u00005a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121807Z-7f38](../wezterm/pairs/2026-11-17T121807Z-7f38/run.lisp) |
| u00005b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121831Z-7c57](../wezterm/pairs/2026-11-17T121831Z-7c57/run.lisp) |
| u00005c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121856Z-1ff0](../wezterm/pairs/2026-11-17T121856Z-1ff0/run.lisp) |
| u00005d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121920Z-d169](../wezterm/pairs/2026-11-17T121920Z-d169/run.lisp) |
| u00005e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121945Z-5826](../wezterm/pairs/2026-11-17T121945Z-5826/run.lisp) |
| u00005f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122009Z-2420](../wezterm/pairs/2026-11-17T122009Z-2420/run.lisp) |
| u000060 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122034Z-04e0](../wezterm/pairs/2026-11-17T122034Z-04e0/run.lisp) |
| u000061 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122058Z-cd6a](../wezterm/pairs/2026-11-17T122058Z-cd6a/run.lisp) |
| u000062 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122123Z-bb7e](../wezterm/pairs/2026-11-17T122123Z-bb7e/run.lisp) |
| u000063 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122147Z-6187](../wezterm/pairs/2026-11-17T122147Z-6187/run.lisp) |
| u000064 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122211Z-10fc](../wezterm/pairs/2026-11-17T122211Z-10fc/run.lisp) |
| u000065 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122236Z-9c65](../wezterm/pairs/2026-11-17T122236Z-9c65/run.lisp) |
| u000066 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122300Z-6b3a](../wezterm/pairs/2026-11-17T122300Z-6b3a/run.lisp) |
| u000067 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122325Z-7f00](../wezterm/pairs/2026-11-17T122325Z-7f00/run.lisp) |
| u000068 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122349Z-2bc8](../wezterm/pairs/2026-11-17T122349Z-2bc8/run.lisp) |
| u000069 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122414Z-b577](../wezterm/pairs/2026-11-17T122414Z-b577/run.lisp) |
| u00006a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122439Z-80e8](../wezterm/pairs/2026-11-17T122439Z-80e8/run.lisp) |
| u00006b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122504Z-fe68](../wezterm/pairs/2026-11-17T122504Z-fe68/run.lisp) |
| u00006c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122530Z-8523](../wezterm/pairs/2026-11-17T122530Z-8523/run.lisp) |
| u00006d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122655Z-8cfc](../wezterm/pairs/2026-11-17T122655Z-8cfc/run.lisp) |
| u00006e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122719Z-d223](../wezterm/pairs/2026-11-17T122719Z-d223/run.lisp) |
| u00006f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122745Z-63a3](../wezterm/pairs/2026-11-17T122745Z-63a3/run.lisp) |
| u000070 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122811Z-4b55](../wezterm/pairs/2026-11-17T122811Z-4b55/run.lisp) |
| u000071 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122837Z-bff3](../wezterm/pairs/2026-11-17T122837Z-bff3/run.lisp) |
| u000072 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122902Z-2367](../wezterm/pairs/2026-11-17T122902Z-2367/run.lisp) |
| u000073 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122928Z-59c6](../wezterm/pairs/2026-11-17T122928Z-59c6/run.lisp) |
| u000074 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122954Z-b030](../wezterm/pairs/2026-11-17T122954Z-b030/run.lisp) |
| u000075 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123020Z-7921](../wezterm/pairs/2026-11-17T123020Z-7921/run.lisp) |
| u000076 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123045Z-20a3](../wezterm/pairs/2026-11-17T123045Z-20a3/run.lisp) |
| u000077 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123111Z-533d](../wezterm/pairs/2026-11-17T123111Z-533d/run.lisp) |
| u000078 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123136Z-7648](../wezterm/pairs/2026-11-17T123136Z-7648/run.lisp) |
| u000079 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123200Z-b442](../wezterm/pairs/2026-11-17T123200Z-b442/run.lisp) |
| u00007a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123225Z-3078](../wezterm/pairs/2026-11-17T123225Z-3078/run.lisp) |
| u00007b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123250Z-5a0c](../wezterm/pairs/2026-11-17T123250Z-5a0c/run.lisp) |
| u00007c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123314Z-21c8](../wezterm/pairs/2026-11-17T123314Z-21c8/run.lisp) |
| u00007d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123339Z-4a34](../wezterm/pairs/2026-11-17T123339Z-4a34/run.lisp) |
| u00007e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123403Z-2928](../wezterm/pairs/2026-11-17T123403Z-2928/run.lisp) |
| u0000a0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123427Z-3f0b](../wezterm/pairs/2026-11-17T123427Z-3f0b/run.lisp) |
| u0000aa <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123452Z-ba18](../wezterm/pairs/2026-11-17T123452Z-ba18/run.lisp) |
| u0000b0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123516Z-32e7](../wezterm/pairs/2026-11-17T123516Z-32e7/run.lisp) |
| u0000b8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123541Z-5655](../wezterm/pairs/2026-11-17T123541Z-5655/run.lisp) |
| u000142 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123605Z-56f2](../wezterm/pairs/2026-11-17T123605Z-56f2/run.lisp) |
| u0001cd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123630Z-62a3](../wezterm/pairs/2026-11-17T123630Z-62a3/run.lisp) |
| u0003b1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123654Z-1096](../wezterm/pairs/2026-11-17T123654Z-1096/run.lisp) |
| u00058c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123719Z-b629](../wezterm/pairs/2026-11-17T123719Z-b629/run.lisp) |
| u0009dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123743Z-a6f1](../wezterm/pairs/2026-11-17T123743Z-a6f1/run.lisp) |
| u000a2a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123808Z-86df](../wezterm/pairs/2026-11-17T123808Z-86df/run.lisp) |
| u000a33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123833Z-700d](../wezterm/pairs/2026-11-17T123833Z-700d/run.lisp) |
| u000a36 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123858Z-217e](../wezterm/pairs/2026-11-17T123858Z-217e/run.lisp) |
| u000db3 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123922Z-9d6a](../wezterm/pairs/2026-11-17T123922Z-9d6a/run.lisp) |
| u000e45 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123947Z-5ccf](../wezterm/pairs/2026-11-17T123947Z-5ccf/run.lisp) |
| u00108e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124013Z-efeb](../wezterm/pairs/2026-11-17T124013Z-efeb/run.lisp) |
| u001a4c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124039Z-27f2](../wezterm/pairs/2026-11-17T124039Z-27f2/run.lisp) |
| u001b33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124104Z-30e4](../wezterm/pairs/2026-11-17T124104Z-30e4/run.lisp) |
| u00201d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124130Z-6984](../wezterm/pairs/2026-11-17T124130Z-6984/run.lisp) |
| u002033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124156Z-1aaf](../wezterm/pairs/2026-11-17T124156Z-1aaf/run.lisp) |
| u0020c4 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124221Z-3f90](../wezterm/pairs/2026-11-17T124221Z-3f90/run.lisp) |
| u002135 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124247Z-c2a6](../wezterm/pairs/2026-11-17T124247Z-c2a6/run.lisp) |
| u002206 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124312Z-86fa](../wezterm/pairs/2026-11-17T124312Z-86fa/run.lisp) |
| u00249c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124338Z-9ca7](../wezterm/pairs/2026-11-17T124338Z-9ca7/run.lisp) |
| u002596 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124402Z-b3fe](../wezterm/pairs/2026-11-17T124402Z-b3fe/run.lisp) |
| u0025c1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124426Z-59ea](../wezterm/pairs/2026-11-17T124426Z-59ea/run.lisp) |
| u0025cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124451Z-c5db](../wezterm/pairs/2026-11-17T124451Z-c5db/run.lisp) |
| u002642 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124515Z-4845](../wezterm/pairs/2026-11-17T124515Z-4845/run.lisp) |
| u00270d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124540Z-3de2](../wezterm/pairs/2026-11-17T124540Z-3de2/run.lisp) |
| u0027e8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124604Z-c996](../wezterm/pairs/2026-11-17T124604Z-c996/run.lisp) |
| u0027ed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124628Z-3e62](../wezterm/pairs/2026-11-17T124628Z-3e62/run.lisp) |
| u002986 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124653Z-0eb6](../wezterm/pairs/2026-11-17T124653Z-0eb6/run.lisp) |
| u00a7dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124717Z-79ff](../wezterm/pairs/2026-11-17T124717Z-79ff/run.lisp) |
| u00ab6c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124741Z-bdc5](../wezterm/pairs/2026-11-17T124741Z-bdc5/run.lisp) |
| u00abd0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124806Z-6730](../wezterm/pairs/2026-11-17T124806Z-6730/run.lisp) |
| u00ff64 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124830Z-74d9](../wezterm/pairs/2026-11-17T124830Z-74d9/run.lisp) |
| u00ff66 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124854Z-e6f4](../wezterm/pairs/2026-11-17T124854Z-e6f4/run.lisp) |
| u00ff6f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124918Z-30ae](../wezterm/pairs/2026-11-17T124918Z-30ae/run.lisp) |
| u00ff71 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124943Z-be94](../wezterm/pairs/2026-11-17T124943Z-be94/run.lisp) |
| u00ff9f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125007Z-9900](../wezterm/pairs/2026-11-17T125007Z-9900/run.lisp) |
| u00ffd2 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125032Z-d9aa](../wezterm/pairs/2026-11-17T125032Z-d9aa/run.lisp) |
| u00ffd7 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125056Z-cc12](../wezterm/pairs/2026-11-17T125056Z-cc12/run.lisp) |
| u00ffda <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125121Z-d3da](../wezterm/pairs/2026-11-17T125121Z-d3da/run.lisp) |
| u00ffe8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125145Z-0904](../wezterm/pairs/2026-11-17T125145Z-0904/run.lisp) |
| u00ffed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125209Z-3ce8](../wezterm/pairs/2026-11-17T125209Z-3ce8/run.lisp) |
| u00ffee <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125233Z-d8e8](../wezterm/pairs/2026-11-17T125233Z-d8e8/run.lisp) |
| u010ec9 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125257Z-0a6c](../wezterm/pairs/2026-11-17T125257Z-0a6c/run.lisp) |
| u011172 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125321Z-6599](../wezterm/pairs/2026-11-17T125321Z-6599/run.lisp) |
| u011a83 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125345Z-5f65](../wezterm/pairs/2026-11-17T125345Z-5f65/run.lisp) |
| u01247f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125409Z-a6b5](../wezterm/pairs/2026-11-17T125409Z-a6b5/run.lisp) |
| u012550 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125433Z-157e](../wezterm/pairs/2026-11-17T125433Z-157e/run.lisp) |
| u016100 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125459Z-6619](../wezterm/pairs/2026-11-17T125459Z-6619/run.lisp) |
| u016800 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125554Z-ea24](../wezterm/pairs/2026-11-17T125554Z-ea24/run.lisp) |
| u01cec0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125619Z-520d](../wezterm/pairs/2026-11-17T125619Z-520d/run.lisp) |
| u01d74e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125744Z-73c7](../wezterm/pairs/2026-11-17T125744Z-73c7/run.lisp) |
| u01e12c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125809Z-b672](../wezterm/pairs/2026-11-17T125809Z-b672/run.lisp) |
| u01f093 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125834Z-4161](../wezterm/pairs/2026-11-17T125834Z-4161/run.lisp) |
| u01f18d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125900Z-4946](../wezterm/pairs/2026-11-17T125900Z-4946/run.lisp) |
| u01f3cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T130025Z-5542](../wezterm/pairs/2026-11-17T130025Z-5542/run.lisp) |
| u01f67f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T130050Z-30e3](../wezterm/pairs/2026-11-17T130050Z-30e3/run.lisp) |
| u01f7f1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T130115Z-8974](../wezterm/pairs/2026-11-17T130115Z-8974/run.lisp) |
| u01f7ff <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T130139Z-9a35](../wezterm/pairs/2026-11-17T130139Z-9a35/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 3 | <a href="../wezterm/pairs/2026-11-17T130204Z-858a/run.lisp.evidence/2026-11-17T130204Z-858a/1/1/captures/wcwidth-spec-width-narrow--demo.png"><img src="../wezterm/pairs/2026-11-17T130204Z-858a/run.lisp.evidence/2026-11-17T130204Z-858a/1/1/captures/wcwidth-spec-width-narrow--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T130204Z-858a](../wezterm/pairs/2026-11-17T130204Z-858a/run.lisp) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · u01f1e6 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T130230Z-873f](../wezterm/pairs/2026-11-17T130230Z-873f/run.lisp) |
| u01f1e6-01f1e7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T130255Z-f697](../wezterm/pairs/2026-11-17T130255Z-f697/run.lisp) |
| u01f1e6-01f1e7-01f1e8 <sub>draft</sub> | fail ×2 | expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: 3 |  | [2026-11-17T130319Z-8961](../wezterm/pairs/2026-11-17T130319Z-8961/run.lisp) |
| u01f1e6-01f1e7-01f1e8-01f1e9 <sub>draft</sub> | pass ×2 | Observed advance: 4 cells; mode 2027: 3 |  | [2026-11-17T130343Z-53c1](../wezterm/pairs/2026-11-17T130343Z-53c1/run.lisp) |
| u01f1ff <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T130407Z-c39a](../wezterm/pairs/2026-11-17T130407Z-c39a/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 3 | <a href="../wezterm/pairs/2026-11-17T130432Z-143d/run.lisp.evidence/2026-11-17T130432Z-143d/1/1/captures/wcwidth-spec-width-regional--demo.png"><img src="../wezterm/pairs/2026-11-17T130432Z-143d/run.lisp.evidence/2026-11-17T130432Z-143d/1/1/captures/wcwidth-spec-width-regional--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T130432Z-143d](../wezterm/pairs/2026-11-17T130432Z-143d/run.lisp) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · u00093b <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T130458Z-8609](../wezterm/pairs/2026-11-17T130458Z-8609/run.lisp) |
| u000c44 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T130522Z-151f](../wezterm/pairs/2026-11-17T130522Z-151f/run.lisp) |
| u000d02 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T130546Z-2f0d](../wezterm/pairs/2026-11-17T130546Z-2f0d/run.lisp) |
| u00102c <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T130611Z-2261](../wezterm/pairs/2026-11-17T130611Z-2261/run.lisp) |
| u001ba7 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T130635Z-0da5](../wezterm/pairs/2026-11-17T130635Z-0da5/run.lisp) |
| u00a952 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T130700Z-8121](../wezterm/pairs/2026-11-17T130700Z-8121/run.lisp) |
| u00aaee <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T130724Z-c23d](../wezterm/pairs/2026-11-17T130724Z-c23d/run.lisp) |
| u00abe9 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T130748Z-4d31](../wezterm/pairs/2026-11-17T130748Z-4d31/run.lisp) |
| u011002 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T130812Z-3687](../wezterm/pairs/2026-11-17T130812Z-3687/run.lisp) |
| u011082 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T130837Z-b2be](../wezterm/pairs/2026-11-17T130837Z-b2be/run.lisp) |
| u0110b7 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T130901Z-0af9](../wezterm/pairs/2026-11-17T130901Z-0af9/run.lisp) |
| u0116b6 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T130925Z-83d2](../wezterm/pairs/2026-11-17T130925Z-83d2/run.lisp) |
| u0119d1 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T130950Z-5479](../wezterm/pairs/2026-11-17T130950Z-5479/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 0 cells; mode 2027: 3 | <a href="../wezterm/pairs/2026-11-17T131014Z-7dc2/run.lisp.evidence/2026-11-17T131014Z-7dc2/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png"><img src="../wezterm/pairs/2026-11-17T131014Z-7dc2/run.lisp.evidence/2026-11-17T131014Z-7dc2/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T131014Z-7dc2](../wezterm/pairs/2026-11-17T131014Z-7dc2/run.lisp) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 3 | <a href="../wezterm/pairs/2026-11-16T201340Z-3331/run.lisp.evidence/2026-11-16T201340Z-3331/1/1/captures/wcwidth-spec-width-vs15--demo.png"><img src="../wezterm/pairs/2026-11-16T201340Z-3331/run.lisp.evidence/2026-11-16T201340Z-3331/1/1/captures/wcwidth-spec-width-vs15--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T201340Z-3331](../wezterm/pairs/2026-11-16T201340Z-3331/run.lisp) |
| u000041-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T131040Z-a660](../wezterm/pairs/2026-11-17T131040Z-a660/run.lisp) |
| u00231a-00fe0e <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T131104Z-3ac8](../wezterm/pairs/2026-11-17T131104Z-3ac8/run.lisp) |
| u00263a-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T131128Z-9d5c](../wezterm/pairs/2026-11-17T131128Z-9d5c/run.lisp) |
| u002764-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T131152Z-aafc](../wezterm/pairs/2026-11-17T131152Z-aafc/run.lisp) |
| u01f600-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T131217Z-d912](../wezterm/pairs/2026-11-17T131217Z-d912/run.lisp) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · u000041-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T131242Z-cc76](../wezterm/pairs/2026-11-17T131242Z-cc76/run.lisp) |
| u00231a-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T131306Z-772e](../wezterm/pairs/2026-11-17T131306Z-772e/run.lisp) |
| u00263a-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T131330Z-32d3](../wezterm/pairs/2026-11-17T131330Z-32d3/run.lisp) |
| u002764-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T131426Z-9e73](../wezterm/pairs/2026-11-17T131426Z-9e73/run.lisp) |
| u01f600-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T131452Z-e02e](../wezterm/pairs/2026-11-17T131452Z-e02e/run.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 | <a href="../wezterm/pairs/2026-11-17T131648Z-d62b/run.lisp.evidence/2026-11-17T131648Z-d62b/1/1/captures/wcwidth-spec-width-vs16--demo.png"><img src="../wezterm/pairs/2026-11-17T131648Z-d62b/run.lisp.evidence/2026-11-17T131648Z-d62b/1/1/captures/wcwidth-spec-width-vs16--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T131648Z-d62b](../wezterm/pairs/2026-11-17T131648Z-d62b/run.lisp) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · u00274e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T131714Z-a7ad](../wezterm/pairs/2026-11-17T131714Z-a7ad/run.lisp) |
| u003015 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T131909Z-71c3](../wezterm/pairs/2026-11-17T131909Z-71c3/run.lisp) |
| u0031ef <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T131934Z-dc76](../wezterm/pairs/2026-11-17T131934Z-dc76/run.lisp) |
| u00a016 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132029Z-d07a](../wezterm/pairs/2026-11-17T132029Z-d07a/run.lisp) |
| u00ff05 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132054Z-5017](../wezterm/pairs/2026-11-17T132054Z-5017/run.lisp) |
| u00ff0d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132118Z-f88c](../wezterm/pairs/2026-11-17T132118Z-f88c/run.lisp) |
| u00ff1f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132143Z-3c77](../wezterm/pairs/2026-11-17T132143Z-3c77/run.lisp) |
| u00ff21 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132207Z-08bb](../wezterm/pairs/2026-11-17T132207Z-08bb/run.lisp) |
| u00ff3d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132232Z-5bc4](../wezterm/pairs/2026-11-17T132232Z-5bc4/run.lisp) |
| u00ff41 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132257Z-8ecd](../wezterm/pairs/2026-11-17T132257Z-8ecd/run.lisp) |
| u00ff5a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132322Z-15c9](../wezterm/pairs/2026-11-17T132322Z-15c9/run.lisp) |
| u00ff5c <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132347Z-c7a5](../wezterm/pairs/2026-11-17T132347Z-c7a5/run.lisp) |
| u00ff5d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132411Z-f84f](../wezterm/pairs/2026-11-17T132411Z-f84f/run.lisp) |
| u00ffe2 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132435Z-5eaa](../wezterm/pairs/2026-11-17T132435Z-5eaa/run.lisp) |
| u00ffe3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132500Z-b3e0](../wezterm/pairs/2026-11-17T132500Z-b3e0/run.lisp) |
| u00ffe6 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132524Z-9532](../wezterm/pairs/2026-11-17T132524Z-9532/run.lisp) |
| u018d80 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T132549Z-d656](../wezterm/pairs/2026-11-17T132549Z-d656/run.lisp) |
| u01aff0 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132613Z-a7e8](../wezterm/pairs/2026-11-17T132613Z-a7e8/run.lisp) |
| u01aff5 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132638Z-9417](../wezterm/pairs/2026-11-17T132638Z-9417/run.lisp) |
| u01d300 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132703Z-9ba7](../wezterm/pairs/2026-11-17T132703Z-9ba7/run.lisp) |
| u01f248 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132729Z-50c3](../wezterm/pairs/2026-11-17T132729Z-50c3/run.lisp) |
| u01f3c4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132755Z-cb4c](../wezterm/pairs/2026-11-17T132755Z-cb4c/run.lisp) |
| u01f3c7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132822Z-a881](../wezterm/pairs/2026-11-17T132822Z-a881/run.lisp) |
| u01f48f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132847Z-6b3f](../wezterm/pairs/2026-11-17T132847Z-6b3f/run.lisp) |
| u01f54b <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132913Z-2058](../wezterm/pairs/2026-11-17T132913Z-2058/run.lisp) |
| u01f595 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132939Z-b8d3](../wezterm/pairs/2026-11-17T132939Z-b8d3/run.lisp) |
| u01f645 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T133005Z-5227](../wezterm/pairs/2026-11-17T133005Z-5227/run.lisp) |
| u01f6a3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T133031Z-e0a2](../wezterm/pairs/2026-11-17T133031Z-e0a2/run.lisp) |
| u01f6b4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T133056Z-fcb2](../wezterm/pairs/2026-11-17T133056Z-fcb2/run.lisp) |
| u01f6d8 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T133122Z-62eb](../wezterm/pairs/2026-11-17T133122Z-62eb/run.lisp) |
| u01f6d9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T133146Z-8155](../wezterm/pairs/2026-11-17T133146Z-8155/run.lisp) |
| u01f919 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T133211Z-a075](../wezterm/pairs/2026-11-17T133211Z-a075/run.lisp) |
| u01f939 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T133235Z-1c26](../wezterm/pairs/2026-11-17T133235Z-1c26/run.lisp) |
| u01f945 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T133259Z-2002](../wezterm/pairs/2026-11-17T133259Z-2002/run.lisp) |
| u01f9b9 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T133323Z-b593](../wezterm/pairs/2026-11-17T133323Z-b593/run.lisp) |
| u01fa8b <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T133348Z-d5ab](../wezterm/pairs/2026-11-17T133348Z-d5ab/run.lisp) |
| u01fa8c <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T133412Z-a7de](../wezterm/pairs/2026-11-17T133412Z-a7de/run.lisp) |
| u01fa8d <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T133437Z-d1b9](../wezterm/pairs/2026-11-17T133437Z-d1b9/run.lisp) |
| u01facc <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T133503Z-3f1d](../wezterm/pairs/2026-11-17T133503Z-3f1d/run.lisp) |
| u01fadd <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T133529Z-7389](../wezterm/pairs/2026-11-17T133529Z-7389/run.lisp) |
| u01fae8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T133554Z-33af](../wezterm/pairs/2026-11-17T133554Z-33af/run.lisp) |
| u01faeb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T133620Z-62a5](../wezterm/pairs/2026-11-17T133620Z-62a5/run.lisp) |
| u01faf9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T133645Z-ccdc](../wezterm/pairs/2026-11-17T133645Z-ccdc/run.lisp) |
| u01fafa <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T133711Z-6590](../wezterm/pairs/2026-11-17T133711Z-6590/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 3 | <a href="../wezterm/pairs/2026-11-17T133736Z-ef2a/run.lisp.evidence/2026-11-17T133736Z-ef2a/1/1/captures/wcwidth-spec-width-wide--demo.png"><img src="../wezterm/pairs/2026-11-17T133736Z-ef2a/run.lisp.evidence/2026-11-17T133736Z-ef2a/1/1/captures/wcwidth-spec-width-wide--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T133736Z-ef2a](../wezterm/pairs/2026-11-17T133736Z-ef2a/run.lisp) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · u01f469-00200d-01f4bb <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T133804Z-0463](../wezterm/pairs/2026-11-17T133804Z-0463/run.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 3 | <a href="../wezterm/pairs/2026-11-17T133829Z-cb45/run.lisp.evidence/2026-11-17T133829Z-cb45/1/1/captures/wcwidth-spec-width-zwj--demo.png"><img src="../wezterm/pairs/2026-11-17T133829Z-cb45/run.lisp.evidence/2026-11-17T133829Z-cb45/1/1/captures/wcwidth-spec-width-zwj--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T133829Z-cb45](../wezterm/pairs/2026-11-17T133829Z-cb45/run.lisp) |
