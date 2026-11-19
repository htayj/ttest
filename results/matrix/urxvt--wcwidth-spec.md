# urxvt--wcwidth-spec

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
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · u0000ad <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/2/captures/wcwidth-spec-width-exceptions--demo.png"><img src="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/2/captures/wcwidth-spec-width-exceptions--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · u001100-001161-0011a8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00115f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u001160 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u0011ff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00d7b0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/8/captures/wcwidth-spec-width-hangul--demo.png"><img src="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/8/captures/wcwidth-spec-width-hangul--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · u000915-00093c-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000915-00093c-00094d-00200d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000915-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000915-00094d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000915-00094d-00200c-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000b95-000bcd-000b95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000c95-000ccd-000c95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000d9a-000dca-000d9a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/17/captures/wcwidth-spec-width-indic--demo.png"><img src="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/17/captures/wcwidth-spec-width-indic--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · latin-combining-acute <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000061-000301-000308 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000488 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000489 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u0009cd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000acd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000b63 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000bcd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000c4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000d41 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000d4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u001074 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u001086 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u001752 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u001abe <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u001ade <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u001aec <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u001b73 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u001dff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u0020dd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u0020e0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u0020e2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u0020e4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00a670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00a672 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00a8c4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u010a06 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u011046 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u0110b9 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u011301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u011442 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u0114c2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u011839 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u011cb2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u011df0 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01da3b <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01e08f <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/57/captures/wcwidth-spec-width-marks--demo.png"><img src="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/57/captures/wcwidth-spec-width-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · u000041-01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f3ff <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f44d-01f3fb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/62/captures/wcwidth-spec-width-modifiers--demo.png"><img src="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/62/captures/wcwidth-spec-width-modifiers--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · u000020 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000021 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000022 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000023 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000024 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000025 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000026 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000027 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000028 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000029 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00002a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00002b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00002c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00002d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00002e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00002f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000030 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000031 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000032 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000034 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000035 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000036 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000037 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000038 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000039 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00003a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00003b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00003c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00003d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00003e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00003f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000040 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000041 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000042 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000043 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000044 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000045 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000046 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000047 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000048 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000049 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00004a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00004b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00004c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00004d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00004e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00004f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000050 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000051 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000052 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000053 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000054 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000055 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000056 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000057 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000058 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000059 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00005a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00005b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00005c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00005d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00005e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00005f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000060 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000061 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000062 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000063 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000064 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000065 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000066 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000067 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000068 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000069 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00006a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00006b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00006c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00006d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00006e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00006f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000070 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000071 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000072 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000073 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000074 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000075 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000076 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000077 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000078 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000079 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00007a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00007b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00007c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00007d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00007e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u0000a0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u0000aa <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u0000b0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u0000b8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000142 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u0001cd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u0003b1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00058c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u0009dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000a2a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000a33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000a36 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000db3 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000e45 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00108e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u001a4c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u001b33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00201d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u002033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u0020c4 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u002135 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u002206 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00249c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u002596 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u0025c1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u0025cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u002642 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00270d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u0027e8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u0027ed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u002986 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00a7dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00ab6c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00abd0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00ff64 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00ff66 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00ff6f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00ff71 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00ff9f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00ffd2 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00ffd7 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00ffda <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00ffe8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00ffed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00ffee <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u010ec9 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u011172 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u011a83 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01247f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u012550 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u016100 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u016800 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01cec0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01d74e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01e12c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f093 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f18d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f3cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f67f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f7f1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f7ff <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/219/captures/wcwidth-spec-width-narrow--demo.png"><img src="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/219/captures/wcwidth-spec-width-narrow--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · u01f1e6 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f1e6-01f1e7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f1e6-01f1e7-01f1e8 <sub>draft</sub> | fail ×2 | expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f1e6-01f1e7-01f1e8-01f1e9 <sub>draft</sub> | pass ×2 | Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f1ff <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/225/captures/wcwidth-spec-width-regional--demo.png"><img src="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/225/captures/wcwidth-spec-width-regional--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · u00093b <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000c44 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u000d02 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00102c <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u001ba7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00a952 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00aaee <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00abe9 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u011002 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u011082 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u0110b7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u0116b6 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u0119d1 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/239/captures/wcwidth-spec-width-spacing-marks--demo.png"><img src="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/239/captures/wcwidth-spec-width-spacing-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 | <a href="../urxvt/pairs/2026-11-16T200850Z-1ab2/urxvt-retry-vs15.lisp.evidence/2026-11-16T200850Z-1ab2/1/1/captures/wcwidth-spec-width-vs15--demo.png"><img src="../urxvt/pairs/2026-11-16T200850Z-1ab2/urxvt-retry-vs15.lisp.evidence/2026-11-16T200850Z-1ab2/1/1/captures/wcwidth-spec-width-vs15--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T200850Z-1ab2](../urxvt/pairs/2026-11-16T200850Z-1ab2/urxvt-retry-vs15.lisp) |
| u000041-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00231a-00fe0e <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00263a-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u002764-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f600-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 | <a href="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/245/captures/wcwidth-spec-width-vs15--demo.png"><img src="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/245/captures/wcwidth-spec-width-vs15--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · u000041-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00231a-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00263a-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u002764-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f600-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/251/captures/wcwidth-spec-width-vs16--demo.png"><img src="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/251/captures/wcwidth-spec-width-vs16--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · u00274e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u003015 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u0031ef <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00a016 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00ff05 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00ff0d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00ff1f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00ff21 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00ff3d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00ff41 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00ff5a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00ff5c <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00ff5d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00ffe2 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00ffe3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u00ffe6 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u018d80 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01aff0 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01aff5 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01d300 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f248 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f3c4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f3c7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f48f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f54b <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f595 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f645 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f6a3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f6b4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f6d8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f6d9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f919 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f939 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f945 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01f9b9 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01fa8b <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01fa8c <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01fa8d <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01facc <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01fadd <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01fae8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01faeb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01faf9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| u01fafa <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| demo <sub>draft</sub> | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/296/captures/wcwidth-spec-width-wide--demo.png"><img src="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/296/captures/wcwidth-spec-width-wide--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · u01f469-00200d-01f4bb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
| demo <sub>draft</sub> | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/298/captures/wcwidth-spec-width-zwj--demo.png"><img src="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/298/captures/wcwidth-spec-width-zwj--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp) |
