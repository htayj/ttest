# wezterm--wcwidth-spec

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
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · u0000ad | fail ×2 | expected Expected advance: 1 cells; Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T112537Z-216a](../wezterm/pairs/2026-11-17T112537Z-216a/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 1 cells; Observed advance: 0 cells; mode 2027: 3 | <a href="../wezterm/pairs/2026-11-17T112601Z-4cb7/run.lisp.evidence/2026-11-17T112601Z-4cb7/1/1/captures/wcwidth-spec-width-exceptions--demo.png"><img src="../wezterm/pairs/2026-11-17T112601Z-4cb7/run.lisp.evidence/2026-11-17T112601Z-4cb7/1/1/captures/wcwidth-spec-width-exceptions--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T112601Z-4cb7](../wezterm/pairs/2026-11-17T112601Z-4cb7/run.lisp.card.txt) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · u001100-001161-0011a8 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T112627Z-82af](../wezterm/pairs/2026-11-17T112627Z-82af/run.lisp.card.txt) |
| u00115f | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T112651Z-e35b](../wezterm/pairs/2026-11-17T112651Z-e35b/run.lisp.card.txt) |
| u001160 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T112715Z-14e6](../wezterm/pairs/2026-11-17T112715Z-14e6/run.lisp.card.txt) |
| u0011ff | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T112741Z-8b87](../wezterm/pairs/2026-11-17T112741Z-8b87/run.lisp.card.txt) |
| u00d7b0 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T112807Z-42af](../wezterm/pairs/2026-11-17T112807Z-42af/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 3 | <a href="../wezterm/pairs/2026-11-17T112832Z-d53b/run.lisp.evidence/2026-11-17T112832Z-d53b/1/1/captures/wcwidth-spec-width-hangul--demo.png"><img src="../wezterm/pairs/2026-11-17T112832Z-d53b/run.lisp.evidence/2026-11-17T112832Z-d53b/1/1/captures/wcwidth-spec-width-hangul--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T112832Z-d53b](../wezterm/pairs/2026-11-17T112832Z-d53b/run.lisp.card.txt) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · u000915-00093c-00093e | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T112859Z-402a](../wezterm/pairs/2026-11-17T112859Z-402a/run.lisp.card.txt) |
| u000915-00093c-00094d-00200d-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T112925Z-0147](../wezterm/pairs/2026-11-17T112925Z-0147/run.lisp.card.txt) |
| u000915-00093e | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T112951Z-5970](../wezterm/pairs/2026-11-17T112951Z-5970/run.lisp.card.txt) |
| u000915-00094d-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T113016Z-521e](../wezterm/pairs/2026-11-17T113016Z-521e/run.lisp.card.txt) |
| u000915-00094d-00200c-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T113042Z-aaf5](../wezterm/pairs/2026-11-17T113042Z-aaf5/run.lisp.card.txt) |
| u000b95-000bcd-000b95 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T113108Z-6802](../wezterm/pairs/2026-11-17T113108Z-6802/run.lisp.card.txt) |
| u000c95-000ccd-000c95 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T113132Z-add5](../wezterm/pairs/2026-11-17T113132Z-add5/run.lisp.card.txt) |
| u000d9a-000dca-000d9a | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T113157Z-d838](../wezterm/pairs/2026-11-17T113157Z-d838/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 3 | <a href="../wezterm/pairs/2026-11-17T113221Z-b23b/run.lisp.evidence/2026-11-17T113221Z-b23b/1/1/captures/wcwidth-spec-width-indic--demo.png"><img src="../wezterm/pairs/2026-11-17T113221Z-b23b/run.lisp.evidence/2026-11-17T113221Z-b23b/1/1/captures/wcwidth-spec-width-indic--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T113221Z-b23b](../wezterm/pairs/2026-11-17T113221Z-b23b/run.lisp.card.txt) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · latin-combining-acute | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T113247Z-c56d](../wezterm/pairs/2026-11-17T113247Z-c56d/run.lisp.card.txt) |
| u000061-000301-000308 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T113312Z-a276](../wezterm/pairs/2026-11-17T113312Z-a276/run.lisp.card.txt) |
| u000301 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113336Z-cc88](../wezterm/pairs/2026-11-17T113336Z-cc88/run.lisp.card.txt) |
| u000488 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113401Z-0b4e](../wezterm/pairs/2026-11-17T113401Z-0b4e/run.lisp.card.txt) |
| u000489 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113425Z-d3e0](../wezterm/pairs/2026-11-17T113425Z-d3e0/run.lisp.card.txt) |
| u000670 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113450Z-20e8](../wezterm/pairs/2026-11-17T113450Z-20e8/run.lisp.card.txt) |
| u0009cd | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113515Z-e8fd](../wezterm/pairs/2026-11-17T113515Z-e8fd/run.lisp.card.txt) |
| u000acd | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113541Z-6409](../wezterm/pairs/2026-11-17T113541Z-6409/run.lisp.card.txt) |
| u000b63 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113607Z-b4cf](../wezterm/pairs/2026-11-17T113607Z-b4cf/run.lisp.card.txt) |
| u000bcd | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113633Z-96e0](../wezterm/pairs/2026-11-17T113633Z-96e0/run.lisp.card.txt) |
| u000c4d | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113658Z-3431](../wezterm/pairs/2026-11-17T113658Z-3431/run.lisp.card.txt) |
| u000d41 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113726Z-6b6c](../wezterm/pairs/2026-11-17T113726Z-6b6c/run.lisp.card.txt) |
| u000d4d | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113753Z-9a7e](../wezterm/pairs/2026-11-17T113753Z-9a7e/run.lisp.card.txt) |
| u001074 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113820Z-d441](../wezterm/pairs/2026-11-17T113820Z-d441/run.lisp.card.txt) |
| u001086 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113848Z-393a](../wezterm/pairs/2026-11-17T113848Z-393a/run.lisp.card.txt) |
| u001752 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T113944Z-2d74](../wezterm/pairs/2026-11-17T113944Z-2d74/run.lisp.card.txt) |
| u001abe | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114008Z-c49b](../wezterm/pairs/2026-11-17T114008Z-c49b/run.lisp.card.txt) |
| u001ade | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T114033Z-4296](../wezterm/pairs/2026-11-17T114033Z-4296/run.lisp.card.txt) |
| u001aec | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T114057Z-ccf9](../wezterm/pairs/2026-11-17T114057Z-ccf9/run.lisp.card.txt) |
| u001b73 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114122Z-401d](../wezterm/pairs/2026-11-17T114122Z-401d/run.lisp.card.txt) |
| u001dff | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114146Z-927d](../wezterm/pairs/2026-11-17T114146Z-927d/run.lisp.card.txt) |
| u0020dd | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114210Z-200f](../wezterm/pairs/2026-11-17T114210Z-200f/run.lisp.card.txt) |
| u0020e0 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114235Z-2f5c](../wezterm/pairs/2026-11-17T114235Z-2f5c/run.lisp.card.txt) |
| u0020e2 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114259Z-fdf3](../wezterm/pairs/2026-11-17T114259Z-fdf3/run.lisp.card.txt) |
| u0020e4 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114323Z-056f](../wezterm/pairs/2026-11-17T114323Z-056f/run.lisp.card.txt) |
| u00a670 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114348Z-e113](../wezterm/pairs/2026-11-17T114348Z-e113/run.lisp.card.txt) |
| u00a672 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114412Z-70ea](../wezterm/pairs/2026-11-17T114412Z-70ea/run.lisp.card.txt) |
| u00a8c4 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114437Z-c27a](../wezterm/pairs/2026-11-17T114437Z-c27a/run.lisp.card.txt) |
| u010a06 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114501Z-a33b](../wezterm/pairs/2026-11-17T114501Z-a33b/run.lisp.card.txt) |
| u011046 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114526Z-1c1e](../wezterm/pairs/2026-11-17T114526Z-1c1e/run.lisp.card.txt) |
| u0110b9 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114550Z-a395](../wezterm/pairs/2026-11-17T114550Z-a395/run.lisp.card.txt) |
| u011301 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114615Z-2d3c](../wezterm/pairs/2026-11-17T114615Z-2d3c/run.lisp.card.txt) |
| u011442 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114639Z-4b1f](../wezterm/pairs/2026-11-17T114639Z-4b1f/run.lisp.card.txt) |
| u0114c2 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114703Z-77ad](../wezterm/pairs/2026-11-17T114703Z-77ad/run.lisp.card.txt) |
| u011839 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114728Z-932d](../wezterm/pairs/2026-11-17T114728Z-932d/run.lisp.card.txt) |
| u011cb2 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114752Z-5703](../wezterm/pairs/2026-11-17T114752Z-5703/run.lisp.card.txt) |
| u011df0 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T114816Z-8c79](../wezterm/pairs/2026-11-17T114816Z-8c79/run.lisp.card.txt) |
| u01da3b | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114841Z-7fd4](../wezterm/pairs/2026-11-17T114841Z-7fd4/run.lisp.card.txt) |
| u01e08f | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T114906Z-ad81](../wezterm/pairs/2026-11-17T114906Z-ad81/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 3 | <a href="../wezterm/pairs/2026-11-17T114930Z-d4c1/run.lisp.evidence/2026-11-17T114930Z-d4c1/1/1/captures/wcwidth-spec-width-marks--demo.png"><img src="../wezterm/pairs/2026-11-17T114930Z-d4c1/run.lisp.evidence/2026-11-17T114930Z-d4c1/1/1/captures/wcwidth-spec-width-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T114930Z-d4c1](../wezterm/pairs/2026-11-17T114930Z-d4c1/run.lisp.card.txt) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · u000041-01f3fb | fail ×2 | expected Expected advance: 3 cells; Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T114956Z-e828](../wezterm/pairs/2026-11-17T114956Z-e828/run.lisp.card.txt) |
| u01f3fb | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T115021Z-6255](../wezterm/pairs/2026-11-17T115021Z-6255/run.lisp.card.txt) |
| u01f3ff | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T115045Z-88ae](../wezterm/pairs/2026-11-17T115045Z-88ae/run.lisp.card.txt) |
| u01f44d-01f3fb | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T115109Z-f23e](../wezterm/pairs/2026-11-17T115109Z-f23e/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 3 | <a href="../wezterm/pairs/2026-11-17T115134Z-80e8/run.lisp.evidence/2026-11-17T115134Z-80e8/1/1/captures/wcwidth-spec-width-modifiers--demo.png"><img src="../wezterm/pairs/2026-11-17T115134Z-80e8/run.lisp.evidence/2026-11-17T115134Z-80e8/1/1/captures/wcwidth-spec-width-modifiers--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T115134Z-80e8](../wezterm/pairs/2026-11-17T115134Z-80e8/run.lisp.card.txt) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · u000020 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115200Z-5eeb](../wezterm/pairs/2026-11-17T115200Z-5eeb/run.lisp.card.txt) |
| u000021 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115224Z-a725](../wezterm/pairs/2026-11-17T115224Z-a725/run.lisp.card.txt) |
| u000022 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115248Z-8081](../wezterm/pairs/2026-11-17T115248Z-8081/run.lisp.card.txt) |
| u000023 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115313Z-dd4b](../wezterm/pairs/2026-11-17T115313Z-dd4b/run.lisp.card.txt) |
| u000024 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115338Z-e8c0](../wezterm/pairs/2026-11-17T115338Z-e8c0/run.lisp.card.txt) |
| u000025 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115402Z-ade2](../wezterm/pairs/2026-11-17T115402Z-ade2/run.lisp.card.txt) |
| u000026 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115427Z-04fa](../wezterm/pairs/2026-11-17T115427Z-04fa/run.lisp.card.txt) |
| u000027 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115451Z-abda](../wezterm/pairs/2026-11-17T115451Z-abda/run.lisp.card.txt) |
| u000028 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115515Z-96ac](../wezterm/pairs/2026-11-17T115515Z-96ac/run.lisp.card.txt) |
| u000029 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115540Z-d42d](../wezterm/pairs/2026-11-17T115540Z-d42d/run.lisp.card.txt) |
| u00002a | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115604Z-ad67](../wezterm/pairs/2026-11-17T115604Z-ad67/run.lisp.card.txt) |
| u00002b | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115628Z-af9c](../wezterm/pairs/2026-11-17T115628Z-af9c/run.lisp.card.txt) |
| u00002c | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115653Z-9593](../wezterm/pairs/2026-11-17T115653Z-9593/run.lisp.card.txt) |
| u00002d | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115717Z-9aec](../wezterm/pairs/2026-11-17T115717Z-9aec/run.lisp.card.txt) |
| u00002e | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115741Z-440e](../wezterm/pairs/2026-11-17T115741Z-440e/run.lisp.card.txt) |
| u00002f | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115805Z-b192](../wezterm/pairs/2026-11-17T115805Z-b192/run.lisp.card.txt) |
| u000030 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115830Z-0632](../wezterm/pairs/2026-11-17T115830Z-0632/run.lisp.card.txt) |
| u000031 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115854Z-7c4b](../wezterm/pairs/2026-11-17T115854Z-7c4b/run.lisp.card.txt) |
| u000032 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115919Z-fa02](../wezterm/pairs/2026-11-17T115919Z-fa02/run.lisp.card.txt) |
| u000033 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T115943Z-b7a3](../wezterm/pairs/2026-11-17T115943Z-b7a3/run.lisp.card.txt) |
| u000034 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120007Z-c1c2](../wezterm/pairs/2026-11-17T120007Z-c1c2/run.lisp.card.txt) |
| u000035 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120031Z-9b95](../wezterm/pairs/2026-11-17T120031Z-9b95/run.lisp.card.txt) |
| u000036 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120056Z-30cc](../wezterm/pairs/2026-11-17T120056Z-30cc/run.lisp.card.txt) |
| u000037 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120120Z-fd99](../wezterm/pairs/2026-11-17T120120Z-fd99/run.lisp.card.txt) |
| u000038 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120145Z-ce3b](../wezterm/pairs/2026-11-17T120145Z-ce3b/run.lisp.card.txt) |
| u000039 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120209Z-c1de](../wezterm/pairs/2026-11-17T120209Z-c1de/run.lisp.card.txt) |
| u00003a | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120234Z-dcec](../wezterm/pairs/2026-11-17T120234Z-dcec/run.lisp.card.txt) |
| u00003b | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120258Z-851f](../wezterm/pairs/2026-11-17T120258Z-851f/run.lisp.card.txt) |
| u00003c | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120323Z-5a8a](../wezterm/pairs/2026-11-17T120323Z-5a8a/run.lisp.card.txt) |
| u00003d | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120347Z-e3e2](../wezterm/pairs/2026-11-17T120347Z-e3e2/run.lisp.card.txt) |
| u00003e | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120411Z-ce7b](../wezterm/pairs/2026-11-17T120411Z-ce7b/run.lisp.card.txt) |
| u00003f | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120435Z-15fc](../wezterm/pairs/2026-11-17T120435Z-15fc/run.lisp.card.txt) |
| u000040 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120500Z-7075](../wezterm/pairs/2026-11-17T120500Z-7075/run.lisp.card.txt) |
| u000041 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120524Z-3b4c](../wezterm/pairs/2026-11-17T120524Z-3b4c/run.lisp.card.txt) |
| u000042 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120548Z-7018](../wezterm/pairs/2026-11-17T120548Z-7018/run.lisp.card.txt) |
| u000043 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120613Z-730d](../wezterm/pairs/2026-11-17T120613Z-730d/run.lisp.card.txt) |
| u000044 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120637Z-18eb](../wezterm/pairs/2026-11-17T120637Z-18eb/run.lisp.card.txt) |
| u000045 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120702Z-9c28](../wezterm/pairs/2026-11-17T120702Z-9c28/run.lisp.card.txt) |
| u000046 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120726Z-dc96](../wezterm/pairs/2026-11-17T120726Z-dc96/run.lisp.card.txt) |
| u000047 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120751Z-0e44](../wezterm/pairs/2026-11-17T120751Z-0e44/run.lisp.card.txt) |
| u000048 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120815Z-0323](../wezterm/pairs/2026-11-17T120815Z-0323/run.lisp.card.txt) |
| u000049 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120840Z-4750](../wezterm/pairs/2026-11-17T120840Z-4750/run.lisp.card.txt) |
| u00004a | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T120904Z-398c](../wezterm/pairs/2026-11-17T120904Z-398c/run.lisp.card.txt) |
| u00004b | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121001Z-eeb3](../wezterm/pairs/2026-11-17T121001Z-eeb3/run.lisp.card.txt) |
| u00004c | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121125Z-f9f7](../wezterm/pairs/2026-11-17T121125Z-f9f7/run.lisp.card.txt) |
| u00004d | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121150Z-ad9a](../wezterm/pairs/2026-11-17T121150Z-ad9a/run.lisp.card.txt) |
| u00004e | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121313Z-90fc](../wezterm/pairs/2026-11-17T121313Z-90fc/run.lisp.card.txt) |
| u00004f | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121338Z-5615](../wezterm/pairs/2026-11-17T121338Z-5615/run.lisp.card.txt) |
| u000050 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121402Z-b2b8](../wezterm/pairs/2026-11-17T121402Z-b2b8/run.lisp.card.txt) |
| u000051 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121426Z-5847](../wezterm/pairs/2026-11-17T121426Z-5847/run.lisp.card.txt) |
| u000052 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121451Z-8238](../wezterm/pairs/2026-11-17T121451Z-8238/run.lisp.card.txt) |
| u000053 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121515Z-0984](../wezterm/pairs/2026-11-17T121515Z-0984/run.lisp.card.txt) |
| u000054 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121540Z-0e0e](../wezterm/pairs/2026-11-17T121540Z-0e0e/run.lisp.card.txt) |
| u000055 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121604Z-7a44](../wezterm/pairs/2026-11-17T121604Z-7a44/run.lisp.card.txt) |
| u000056 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121629Z-febe](../wezterm/pairs/2026-11-17T121629Z-febe/run.lisp.card.txt) |
| u000057 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121653Z-14ef](../wezterm/pairs/2026-11-17T121653Z-14ef/run.lisp.card.txt) |
| u000058 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121717Z-98cd](../wezterm/pairs/2026-11-17T121717Z-98cd/run.lisp.card.txt) |
| u000059 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121742Z-9a67](../wezterm/pairs/2026-11-17T121742Z-9a67/run.lisp.card.txt) |
| u00005a | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121807Z-7f38](../wezterm/pairs/2026-11-17T121807Z-7f38/run.lisp.card.txt) |
| u00005b | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121831Z-7c57](../wezterm/pairs/2026-11-17T121831Z-7c57/run.lisp.card.txt) |
| u00005c | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121856Z-1ff0](../wezterm/pairs/2026-11-17T121856Z-1ff0/run.lisp.card.txt) |
| u00005d | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121920Z-d169](../wezterm/pairs/2026-11-17T121920Z-d169/run.lisp.card.txt) |
| u00005e | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T121945Z-5826](../wezterm/pairs/2026-11-17T121945Z-5826/run.lisp.card.txt) |
| u00005f | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122009Z-2420](../wezterm/pairs/2026-11-17T122009Z-2420/run.lisp.card.txt) |
| u000060 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122034Z-04e0](../wezterm/pairs/2026-11-17T122034Z-04e0/run.lisp.card.txt) |
| u000061 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122058Z-cd6a](../wezterm/pairs/2026-11-17T122058Z-cd6a/run.lisp.card.txt) |
| u000062 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122123Z-bb7e](../wezterm/pairs/2026-11-17T122123Z-bb7e/run.lisp.card.txt) |
| u000063 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122147Z-6187](../wezterm/pairs/2026-11-17T122147Z-6187/run.lisp.card.txt) |
| u000064 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122211Z-10fc](../wezterm/pairs/2026-11-17T122211Z-10fc/run.lisp.card.txt) |
| u000065 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122236Z-9c65](../wezterm/pairs/2026-11-17T122236Z-9c65/run.lisp.card.txt) |
| u000066 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122300Z-6b3a](../wezterm/pairs/2026-11-17T122300Z-6b3a/run.lisp.card.txt) |
| u000067 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122325Z-7f00](../wezterm/pairs/2026-11-17T122325Z-7f00/run.lisp.card.txt) |
| u000068 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122349Z-2bc8](../wezterm/pairs/2026-11-17T122349Z-2bc8/run.lisp.card.txt) |
| u000069 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122414Z-b577](../wezterm/pairs/2026-11-17T122414Z-b577/run.lisp.card.txt) |
| u00006a | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122439Z-80e8](../wezterm/pairs/2026-11-17T122439Z-80e8/run.lisp.card.txt) |
| u00006b | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122504Z-fe68](../wezterm/pairs/2026-11-17T122504Z-fe68/run.lisp.card.txt) |
| u00006c | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122530Z-8523](../wezterm/pairs/2026-11-17T122530Z-8523/run.lisp.card.txt) |
| u00006d | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122655Z-8cfc](../wezterm/pairs/2026-11-17T122655Z-8cfc/run.lisp.card.txt) |
| u00006e | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122719Z-d223](../wezterm/pairs/2026-11-17T122719Z-d223/run.lisp.card.txt) |
| u00006f | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122745Z-63a3](../wezterm/pairs/2026-11-17T122745Z-63a3/run.lisp.card.txt) |
| u000070 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122811Z-4b55](../wezterm/pairs/2026-11-17T122811Z-4b55/run.lisp.card.txt) |
| u000071 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122837Z-bff3](../wezterm/pairs/2026-11-17T122837Z-bff3/run.lisp.card.txt) |
| u000072 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122902Z-2367](../wezterm/pairs/2026-11-17T122902Z-2367/run.lisp.card.txt) |
| u000073 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122928Z-59c6](../wezterm/pairs/2026-11-17T122928Z-59c6/run.lisp.card.txt) |
| u000074 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T122954Z-b030](../wezterm/pairs/2026-11-17T122954Z-b030/run.lisp.card.txt) |
| u000075 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123020Z-7921](../wezterm/pairs/2026-11-17T123020Z-7921/run.lisp.card.txt) |
| u000076 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123045Z-20a3](../wezterm/pairs/2026-11-17T123045Z-20a3/run.lisp.card.txt) |
| u000077 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123111Z-533d](../wezterm/pairs/2026-11-17T123111Z-533d/run.lisp.card.txt) |
| u000078 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123136Z-7648](../wezterm/pairs/2026-11-17T123136Z-7648/run.lisp.card.txt) |
| u000079 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123200Z-b442](../wezterm/pairs/2026-11-17T123200Z-b442/run.lisp.card.txt) |
| u00007a | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123225Z-3078](../wezterm/pairs/2026-11-17T123225Z-3078/run.lisp.card.txt) |
| u00007b | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123250Z-5a0c](../wezterm/pairs/2026-11-17T123250Z-5a0c/run.lisp.card.txt) |
| u00007c | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123314Z-21c8](../wezterm/pairs/2026-11-17T123314Z-21c8/run.lisp.card.txt) |
| u00007d | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123339Z-4a34](../wezterm/pairs/2026-11-17T123339Z-4a34/run.lisp.card.txt) |
| u00007e | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123403Z-2928](../wezterm/pairs/2026-11-17T123403Z-2928/run.lisp.card.txt) |
| u0000a0 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123427Z-3f0b](../wezterm/pairs/2026-11-17T123427Z-3f0b/run.lisp.card.txt) |
| u0000aa | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123452Z-ba18](../wezterm/pairs/2026-11-17T123452Z-ba18/run.lisp.card.txt) |
| u0000b0 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123516Z-32e7](../wezterm/pairs/2026-11-17T123516Z-32e7/run.lisp.card.txt) |
| u0000b8 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123541Z-5655](../wezterm/pairs/2026-11-17T123541Z-5655/run.lisp.card.txt) |
| u000142 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123605Z-56f2](../wezterm/pairs/2026-11-17T123605Z-56f2/run.lisp.card.txt) |
| u0001cd | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123630Z-62a3](../wezterm/pairs/2026-11-17T123630Z-62a3/run.lisp.card.txt) |
| u0003b1 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123654Z-1096](../wezterm/pairs/2026-11-17T123654Z-1096/run.lisp.card.txt) |
| u00058c | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123719Z-b629](../wezterm/pairs/2026-11-17T123719Z-b629/run.lisp.card.txt) |
| u0009dd | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123743Z-a6f1](../wezterm/pairs/2026-11-17T123743Z-a6f1/run.lisp.card.txt) |
| u000a2a | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123808Z-86df](../wezterm/pairs/2026-11-17T123808Z-86df/run.lisp.card.txt) |
| u000a33 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123833Z-700d](../wezterm/pairs/2026-11-17T123833Z-700d/run.lisp.card.txt) |
| u000a36 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123858Z-217e](../wezterm/pairs/2026-11-17T123858Z-217e/run.lisp.card.txt) |
| u000db3 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123922Z-9d6a](../wezterm/pairs/2026-11-17T123922Z-9d6a/run.lisp.card.txt) |
| u000e45 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T123947Z-5ccf](../wezterm/pairs/2026-11-17T123947Z-5ccf/run.lisp.card.txt) |
| u00108e | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124013Z-efeb](../wezterm/pairs/2026-11-17T124013Z-efeb/run.lisp.card.txt) |
| u001a4c | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124039Z-27f2](../wezterm/pairs/2026-11-17T124039Z-27f2/run.lisp.card.txt) |
| u001b33 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124104Z-30e4](../wezterm/pairs/2026-11-17T124104Z-30e4/run.lisp.card.txt) |
| u00201d | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124130Z-6984](../wezterm/pairs/2026-11-17T124130Z-6984/run.lisp.card.txt) |
| u002033 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124156Z-1aaf](../wezterm/pairs/2026-11-17T124156Z-1aaf/run.lisp.card.txt) |
| u0020c4 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124221Z-3f90](../wezterm/pairs/2026-11-17T124221Z-3f90/run.lisp.card.txt) |
| u002135 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124247Z-c2a6](../wezterm/pairs/2026-11-17T124247Z-c2a6/run.lisp.card.txt) |
| u002206 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124312Z-86fa](../wezterm/pairs/2026-11-17T124312Z-86fa/run.lisp.card.txt) |
| u00249c | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124338Z-9ca7](../wezterm/pairs/2026-11-17T124338Z-9ca7/run.lisp.card.txt) |
| u002596 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124402Z-b3fe](../wezterm/pairs/2026-11-17T124402Z-b3fe/run.lisp.card.txt) |
| u0025c1 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124426Z-59ea](../wezterm/pairs/2026-11-17T124426Z-59ea/run.lisp.card.txt) |
| u0025cb | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124451Z-c5db](../wezterm/pairs/2026-11-17T124451Z-c5db/run.lisp.card.txt) |
| u002642 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124515Z-4845](../wezterm/pairs/2026-11-17T124515Z-4845/run.lisp.card.txt) |
| u00270d | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124540Z-3de2](../wezterm/pairs/2026-11-17T124540Z-3de2/run.lisp.card.txt) |
| u0027e8 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124604Z-c996](../wezterm/pairs/2026-11-17T124604Z-c996/run.lisp.card.txt) |
| u0027ed | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124628Z-3e62](../wezterm/pairs/2026-11-17T124628Z-3e62/run.lisp.card.txt) |
| u002986 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124653Z-0eb6](../wezterm/pairs/2026-11-17T124653Z-0eb6/run.lisp.card.txt) |
| u00a7dd | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124717Z-79ff](../wezterm/pairs/2026-11-17T124717Z-79ff/run.lisp.card.txt) |
| u00ab6c | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124741Z-bdc5](../wezterm/pairs/2026-11-17T124741Z-bdc5/run.lisp.card.txt) |
| u00abd0 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124806Z-6730](../wezterm/pairs/2026-11-17T124806Z-6730/run.lisp.card.txt) |
| u00ff64 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124830Z-74d9](../wezterm/pairs/2026-11-17T124830Z-74d9/run.lisp.card.txt) |
| u00ff66 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124854Z-e6f4](../wezterm/pairs/2026-11-17T124854Z-e6f4/run.lisp.card.txt) |
| u00ff6f | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124918Z-30ae](../wezterm/pairs/2026-11-17T124918Z-30ae/run.lisp.card.txt) |
| u00ff71 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T124943Z-be94](../wezterm/pairs/2026-11-17T124943Z-be94/run.lisp.card.txt) |
| u00ff9f | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125007Z-9900](../wezterm/pairs/2026-11-17T125007Z-9900/run.lisp.card.txt) |
| u00ffd2 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125032Z-d9aa](../wezterm/pairs/2026-11-17T125032Z-d9aa/run.lisp.card.txt) |
| u00ffd7 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125056Z-cc12](../wezterm/pairs/2026-11-17T125056Z-cc12/run.lisp.card.txt) |
| u00ffda | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125121Z-d3da](../wezterm/pairs/2026-11-17T125121Z-d3da/run.lisp.card.txt) |
| u00ffe8 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125145Z-0904](../wezterm/pairs/2026-11-17T125145Z-0904/run.lisp.card.txt) |
| u00ffed | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125209Z-3ce8](../wezterm/pairs/2026-11-17T125209Z-3ce8/run.lisp.card.txt) |
| u00ffee | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125233Z-d8e8](../wezterm/pairs/2026-11-17T125233Z-d8e8/run.lisp.card.txt) |
| u010ec9 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125257Z-0a6c](../wezterm/pairs/2026-11-17T125257Z-0a6c/run.lisp.card.txt) |
| u011172 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125321Z-6599](../wezterm/pairs/2026-11-17T125321Z-6599/run.lisp.card.txt) |
| u011a83 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125345Z-5f65](../wezterm/pairs/2026-11-17T125345Z-5f65/run.lisp.card.txt) |
| u01247f | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125409Z-a6b5](../wezterm/pairs/2026-11-17T125409Z-a6b5/run.lisp.card.txt) |
| u012550 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125433Z-157e](../wezterm/pairs/2026-11-17T125433Z-157e/run.lisp.card.txt) |
| u016100 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125459Z-6619](../wezterm/pairs/2026-11-17T125459Z-6619/run.lisp.card.txt) |
| u016800 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125554Z-ea24](../wezterm/pairs/2026-11-17T125554Z-ea24/run.lisp.card.txt) |
| u01cec0 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125619Z-520d](../wezterm/pairs/2026-11-17T125619Z-520d/run.lisp.card.txt) |
| u01d74e | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125744Z-73c7](../wezterm/pairs/2026-11-17T125744Z-73c7/run.lisp.card.txt) |
| u01e12c | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125809Z-b672](../wezterm/pairs/2026-11-17T125809Z-b672/run.lisp.card.txt) |
| u01f093 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125834Z-4161](../wezterm/pairs/2026-11-17T125834Z-4161/run.lisp.card.txt) |
| u01f18d | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T125900Z-4946](../wezterm/pairs/2026-11-17T125900Z-4946/run.lisp.card.txt) |
| u01f3cb | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T130025Z-5542](../wezterm/pairs/2026-11-17T130025Z-5542/run.lisp.card.txt) |
| u01f67f | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T130050Z-30e3](../wezterm/pairs/2026-11-17T130050Z-30e3/run.lisp.card.txt) |
| u01f7f1 | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T130115Z-8974](../wezterm/pairs/2026-11-17T130115Z-8974/run.lisp.card.txt) |
| u01f7ff | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T130139Z-9a35](../wezterm/pairs/2026-11-17T130139Z-9a35/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 3 | <a href="../wezterm/pairs/2026-11-17T130204Z-858a/run.lisp.evidence/2026-11-17T130204Z-858a/1/1/captures/wcwidth-spec-width-narrow--demo.png"><img src="../wezterm/pairs/2026-11-17T130204Z-858a/run.lisp.evidence/2026-11-17T130204Z-858a/1/1/captures/wcwidth-spec-width-narrow--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T130204Z-858a](../wezterm/pairs/2026-11-17T130204Z-858a/run.lisp.card.txt) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · u01f1e6 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T130230Z-873f](../wezterm/pairs/2026-11-17T130230Z-873f/run.lisp.card.txt) |
| u01f1e6-01f1e7 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T130255Z-f697](../wezterm/pairs/2026-11-17T130255Z-f697/run.lisp.card.txt) |
| u01f1e6-01f1e7-01f1e8 | fail ×2 | expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: 3 |  | [2026-11-17T130319Z-8961](../wezterm/pairs/2026-11-17T130319Z-8961/run.lisp.card.txt) |
| u01f1e6-01f1e7-01f1e8-01f1e9 | pass ×2 | Observed advance: 4 cells; mode 2027: 3 |  | [2026-11-17T130343Z-53c1](../wezterm/pairs/2026-11-17T130343Z-53c1/run.lisp.card.txt) |
| u01f1ff | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T130407Z-c39a](../wezterm/pairs/2026-11-17T130407Z-c39a/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 3 | <a href="../wezterm/pairs/2026-11-17T130432Z-143d/run.lisp.evidence/2026-11-17T130432Z-143d/1/1/captures/wcwidth-spec-width-regional--demo.png"><img src="../wezterm/pairs/2026-11-17T130432Z-143d/run.lisp.evidence/2026-11-17T130432Z-143d/1/1/captures/wcwidth-spec-width-regional--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T130432Z-143d](../wezterm/pairs/2026-11-17T130432Z-143d/run.lisp.card.txt) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · u00093b | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T130458Z-8609](../wezterm/pairs/2026-11-17T130458Z-8609/run.lisp.card.txt) |
| u000c44 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T130522Z-151f](../wezterm/pairs/2026-11-17T130522Z-151f/run.lisp.card.txt) |
| u000d02 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T130546Z-2f0d](../wezterm/pairs/2026-11-17T130546Z-2f0d/run.lisp.card.txt) |
| u00102c | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T130611Z-2261](../wezterm/pairs/2026-11-17T130611Z-2261/run.lisp.card.txt) |
| u001ba7 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T130635Z-0da5](../wezterm/pairs/2026-11-17T130635Z-0da5/run.lisp.card.txt) |
| u00a952 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T130700Z-8121](../wezterm/pairs/2026-11-17T130700Z-8121/run.lisp.card.txt) |
| u00aaee | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T130724Z-c23d](../wezterm/pairs/2026-11-17T130724Z-c23d/run.lisp.card.txt) |
| u00abe9 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T130748Z-4d31](../wezterm/pairs/2026-11-17T130748Z-4d31/run.lisp.card.txt) |
| u011002 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T130812Z-3687](../wezterm/pairs/2026-11-17T130812Z-3687/run.lisp.card.txt) |
| u011082 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T130837Z-b2be](../wezterm/pairs/2026-11-17T130837Z-b2be/run.lisp.card.txt) |
| u0110b7 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T130901Z-0af9](../wezterm/pairs/2026-11-17T130901Z-0af9/run.lisp.card.txt) |
| u0116b6 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T130925Z-83d2](../wezterm/pairs/2026-11-17T130925Z-83d2/run.lisp.card.txt) |
| u0119d1 | pass ×2 | Observed advance: 0 cells; mode 2027: 3 |  | [2026-11-17T130950Z-5479](../wezterm/pairs/2026-11-17T130950Z-5479/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 0 cells; mode 2027: 3 | <a href="../wezterm/pairs/2026-11-17T131014Z-7dc2/run.lisp.evidence/2026-11-17T131014Z-7dc2/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png"><img src="../wezterm/pairs/2026-11-17T131014Z-7dc2/run.lisp.evidence/2026-11-17T131014Z-7dc2/1/1/captures/wcwidth-spec-width-spacing-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T131014Z-7dc2](../wezterm/pairs/2026-11-17T131014Z-7dc2/run.lisp.card.txt) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · demo | fail · visual-unconfirmed ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 3 | <a href="../wezterm/pairs/2026-11-16T201340Z-3331/run.lisp.evidence/2026-11-16T201340Z-3331/1/1/captures/wcwidth-spec-width-vs15--demo.png"><img src="../wezterm/pairs/2026-11-16T201340Z-3331/run.lisp.evidence/2026-11-16T201340Z-3331/1/1/captures/wcwidth-spec-width-vs15--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T201340Z-3331](../wezterm/pairs/2026-11-16T201340Z-3331/run.lisp.card.txt) |
| u000041-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T131040Z-a660](../wezterm/pairs/2026-11-17T131040Z-a660/run.lisp.card.txt) |
| u00231a-00fe0e | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T131104Z-3ac8](../wezterm/pairs/2026-11-17T131104Z-3ac8/run.lisp.card.txt) |
| u00263a-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T131128Z-9d5c](../wezterm/pairs/2026-11-17T131128Z-9d5c/run.lisp.card.txt) |
| u002764-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T131152Z-aafc](../wezterm/pairs/2026-11-17T131152Z-aafc/run.lisp.card.txt) |
| u01f600-00fe0e | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T131217Z-d912](../wezterm/pairs/2026-11-17T131217Z-d912/run.lisp.card.txt) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · u000041-00fe0f | pass ×2 | Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T131242Z-cc76](../wezterm/pairs/2026-11-17T131242Z-cc76/run.lisp.card.txt) |
| u00231a-00fe0f | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T131306Z-772e](../wezterm/pairs/2026-11-17T131306Z-772e/run.lisp.card.txt) |
| u00263a-00fe0f | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T131330Z-32d3](../wezterm/pairs/2026-11-17T131330Z-32d3/run.lisp.card.txt) |
| u002764-00fe0f | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T131426Z-9e73](../wezterm/pairs/2026-11-17T131426Z-9e73/run.lisp.card.txt) |
| u01f600-00fe0f | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T131452Z-e02e](../wezterm/pairs/2026-11-17T131452Z-e02e/run.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 | <a href="../wezterm/pairs/2026-11-17T131648Z-d62b/run.lisp.evidence/2026-11-17T131648Z-d62b/1/1/captures/wcwidth-spec-width-vs16--demo.png"><img src="../wezterm/pairs/2026-11-17T131648Z-d62b/run.lisp.evidence/2026-11-17T131648Z-d62b/1/1/captures/wcwidth-spec-width-vs16--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T131648Z-d62b](../wezterm/pairs/2026-11-17T131648Z-d62b/run.lisp.card.txt) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · u00274e | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T131714Z-a7ad](../wezterm/pairs/2026-11-17T131714Z-a7ad/run.lisp.card.txt) |
| u003015 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T131909Z-71c3](../wezterm/pairs/2026-11-17T131909Z-71c3/run.lisp.card.txt) |
| u0031ef | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T131934Z-dc76](../wezterm/pairs/2026-11-17T131934Z-dc76/run.lisp.card.txt) |
| u00a016 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132029Z-d07a](../wezterm/pairs/2026-11-17T132029Z-d07a/run.lisp.card.txt) |
| u00ff05 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132054Z-5017](../wezterm/pairs/2026-11-17T132054Z-5017/run.lisp.card.txt) |
| u00ff0d | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132118Z-f88c](../wezterm/pairs/2026-11-17T132118Z-f88c/run.lisp.card.txt) |
| u00ff1f | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132143Z-3c77](../wezterm/pairs/2026-11-17T132143Z-3c77/run.lisp.card.txt) |
| u00ff21 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132207Z-08bb](../wezterm/pairs/2026-11-17T132207Z-08bb/run.lisp.card.txt) |
| u00ff3d | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132232Z-5bc4](../wezterm/pairs/2026-11-17T132232Z-5bc4/run.lisp.card.txt) |
| u00ff41 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132257Z-8ecd](../wezterm/pairs/2026-11-17T132257Z-8ecd/run.lisp.card.txt) |
| u00ff5a | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132322Z-15c9](../wezterm/pairs/2026-11-17T132322Z-15c9/run.lisp.card.txt) |
| u00ff5c | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132347Z-c7a5](../wezterm/pairs/2026-11-17T132347Z-c7a5/run.lisp.card.txt) |
| u00ff5d | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132411Z-f84f](../wezterm/pairs/2026-11-17T132411Z-f84f/run.lisp.card.txt) |
| u00ffe2 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132435Z-5eaa](../wezterm/pairs/2026-11-17T132435Z-5eaa/run.lisp.card.txt) |
| u00ffe3 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132500Z-b3e0](../wezterm/pairs/2026-11-17T132500Z-b3e0/run.lisp.card.txt) |
| u00ffe6 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132524Z-9532](../wezterm/pairs/2026-11-17T132524Z-9532/run.lisp.card.txt) |
| u018d80 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T132549Z-d656](../wezterm/pairs/2026-11-17T132549Z-d656/run.lisp.card.txt) |
| u01aff0 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132613Z-a7e8](../wezterm/pairs/2026-11-17T132613Z-a7e8/run.lisp.card.txt) |
| u01aff5 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132638Z-9417](../wezterm/pairs/2026-11-17T132638Z-9417/run.lisp.card.txt) |
| u01d300 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132703Z-9ba7](../wezterm/pairs/2026-11-17T132703Z-9ba7/run.lisp.card.txt) |
| u01f248 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132729Z-50c3](../wezterm/pairs/2026-11-17T132729Z-50c3/run.lisp.card.txt) |
| u01f3c4 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132755Z-cb4c](../wezterm/pairs/2026-11-17T132755Z-cb4c/run.lisp.card.txt) |
| u01f3c7 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132822Z-a881](../wezterm/pairs/2026-11-17T132822Z-a881/run.lisp.card.txt) |
| u01f48f | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132847Z-6b3f](../wezterm/pairs/2026-11-17T132847Z-6b3f/run.lisp.card.txt) |
| u01f54b | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132913Z-2058](../wezterm/pairs/2026-11-17T132913Z-2058/run.lisp.card.txt) |
| u01f595 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T132939Z-b8d3](../wezterm/pairs/2026-11-17T132939Z-b8d3/run.lisp.card.txt) |
| u01f645 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T133005Z-5227](../wezterm/pairs/2026-11-17T133005Z-5227/run.lisp.card.txt) |
| u01f6a3 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T133031Z-e0a2](../wezterm/pairs/2026-11-17T133031Z-e0a2/run.lisp.card.txt) |
| u01f6b4 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T133056Z-fcb2](../wezterm/pairs/2026-11-17T133056Z-fcb2/run.lisp.card.txt) |
| u01f6d8 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T133122Z-62eb](../wezterm/pairs/2026-11-17T133122Z-62eb/run.lisp.card.txt) |
| u01f6d9 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T133146Z-8155](../wezterm/pairs/2026-11-17T133146Z-8155/run.lisp.card.txt) |
| u01f919 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T133211Z-a075](../wezterm/pairs/2026-11-17T133211Z-a075/run.lisp.card.txt) |
| u01f939 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T133235Z-1c26](../wezterm/pairs/2026-11-17T133235Z-1c26/run.lisp.card.txt) |
| u01f945 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T133259Z-2002](../wezterm/pairs/2026-11-17T133259Z-2002/run.lisp.card.txt) |
| u01f9b9 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T133323Z-b593](../wezterm/pairs/2026-11-17T133323Z-b593/run.lisp.card.txt) |
| u01fa8b | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T133348Z-d5ab](../wezterm/pairs/2026-11-17T133348Z-d5ab/run.lisp.card.txt) |
| u01fa8c | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T133412Z-a7de](../wezterm/pairs/2026-11-17T133412Z-a7de/run.lisp.card.txt) |
| u01fa8d | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T133437Z-d1b9](../wezterm/pairs/2026-11-17T133437Z-d1b9/run.lisp.card.txt) |
| u01facc | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T133503Z-3f1d](../wezterm/pairs/2026-11-17T133503Z-3f1d/run.lisp.card.txt) |
| u01fadd | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T133529Z-7389](../wezterm/pairs/2026-11-17T133529Z-7389/run.lisp.card.txt) |
| u01fae8 | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T133554Z-33af](../wezterm/pairs/2026-11-17T133554Z-33af/run.lisp.card.txt) |
| u01faeb | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T133620Z-62a5](../wezterm/pairs/2026-11-17T133620Z-62a5/run.lisp.card.txt) |
| u01faf9 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T133645Z-ccdc](../wezterm/pairs/2026-11-17T133645Z-ccdc/run.lisp.card.txt) |
| u01fafa | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 3 |  | [2026-11-17T133711Z-6590](../wezterm/pairs/2026-11-17T133711Z-6590/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 3 | <a href="../wezterm/pairs/2026-11-17T133736Z-ef2a/run.lisp.evidence/2026-11-17T133736Z-ef2a/1/1/captures/wcwidth-spec-width-wide--demo.png"><img src="../wezterm/pairs/2026-11-17T133736Z-ef2a/run.lisp.evidence/2026-11-17T133736Z-ef2a/1/1/captures/wcwidth-spec-width-wide--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T133736Z-ef2a](../wezterm/pairs/2026-11-17T133736Z-ef2a/run.lisp.card.txt) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · u01f469-00200d-01f4bb | pass ×2 | Observed advance: 2 cells; mode 2027: 3 |  | [2026-11-17T133804Z-0463](../wezterm/pairs/2026-11-17T133804Z-0463/run.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 3 | <a href="../wezterm/pairs/2026-11-17T133829Z-cb45/run.lisp.evidence/2026-11-17T133829Z-cb45/1/1/captures/wcwidth-spec-width-zwj--demo.png"><img src="../wezterm/pairs/2026-11-17T133829Z-cb45/run.lisp.evidence/2026-11-17T133829Z-cb45/1/1/captures/wcwidth-spec-width-zwj--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T133829Z-cb45](../wezterm/pairs/2026-11-17T133829Z-cb45/run.lisp.card.txt) |
