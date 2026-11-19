# urxvt--wcwidth-spec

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
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · u0000ad | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/2/captures/wcwidth-spec-width-exceptions--demo.png"><img src="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/2/captures/wcwidth-spec-width-exceptions--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · u001100-001161-0011a8 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00115f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u001160 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u0011ff | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00d7b0 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/8/captures/wcwidth-spec-width-hangul--demo.png"><img src="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/8/captures/wcwidth-spec-width-hangul--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · u000915-00093c-00093e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000915-00093c-00094d-00200d-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000915-00093e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000915-00094d-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000915-00094d-00200c-000937 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000b95-000bcd-000b95 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000c95-000ccd-000c95 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000d9a-000dca-000d9a | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/17/captures/wcwidth-spec-width-indic--demo.png"><img src="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/17/captures/wcwidth-spec-width-indic--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · latin-combining-acute | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000061-000301-000308 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000301 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000488 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000489 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000670 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u0009cd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000acd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000b63 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000bcd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000c4d | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000d41 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000d4d | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u001074 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u001086 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u001752 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u001abe | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u001ade | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u001aec | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u001b73 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u001dff | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u0020dd | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u0020e0 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u0020e2 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u0020e4 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00a670 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00a672 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00a8c4 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u010a06 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u011046 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u0110b9 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u011301 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u011442 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u0114c2 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u011839 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u011cb2 | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u011df0 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01da3b | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01e08f | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/57/captures/wcwidth-spec-width-marks--demo.png"><img src="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/57/captures/wcwidth-spec-width-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · u000041-01f3fb | pass ×2 | Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f3fb | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f3ff | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f44d-01f3fb | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/62/captures/wcwidth-spec-width-modifiers--demo.png"><img src="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/62/captures/wcwidth-spec-width-modifiers--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · u000020 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000021 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000022 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000023 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000024 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000025 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000026 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000027 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000028 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000029 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00002a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00002b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00002c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00002d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00002e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00002f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000030 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000031 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000032 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000033 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000034 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000035 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000036 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000037 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000038 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000039 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00003a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00003b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00003c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00003d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00003e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00003f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000040 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000041 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000042 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000043 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000044 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000045 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000046 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000047 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000048 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000049 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00004a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00004b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00004c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00004d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00004e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00004f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000050 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000051 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000052 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000053 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000054 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000055 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000056 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000057 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000058 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000059 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00005a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00005b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00005c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00005d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00005e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00005f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000060 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000061 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000062 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000063 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000064 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000065 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000066 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000067 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000068 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000069 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00006a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00006b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00006c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00006d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00006e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00006f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000070 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000071 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000072 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000073 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000074 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000075 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000076 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000077 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000078 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000079 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00007a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00007b | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00007c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00007d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00007e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u0000a0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u0000aa | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u0000b0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u0000b8 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000142 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u0001cd | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u0003b1 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00058c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u0009dd | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000a2a | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000a33 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000a36 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000db3 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000e45 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00108e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u001a4c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u001b33 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00201d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u002033 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u0020c4 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u002135 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u002206 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00249c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u002596 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u0025c1 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u0025cb | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u002642 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00270d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u0027e8 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u0027ed | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u002986 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00a7dd | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00ab6c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00abd0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00ff64 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00ff66 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00ff6f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00ff71 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00ff9f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00ffd2 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00ffd7 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00ffda | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00ffe8 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00ffed | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00ffee | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u010ec9 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u011172 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u011a83 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01247f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u012550 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u016100 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u016800 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01cec0 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01d74e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01e12c | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f093 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f18d | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f3cb | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f67f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f7f1 | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f7ff | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 1 cells; mode 2027: 0 | <a href="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/219/captures/wcwidth-spec-width-narrow--demo.png"><img src="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/219/captures/wcwidth-spec-width-narrow--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · u01f1e6 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f1e6-01f1e7 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f1e6-01f1e7-01f1e8 | fail ×2 | expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f1e6-01f1e7-01f1e8-01f1e9 | pass ×2 | Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f1ff | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/225/captures/wcwidth-spec-width-regional--demo.png"><img src="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/225/captures/wcwidth-spec-width-regional--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · u00093b | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000c44 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u000d02 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00102c | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u001ba7 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00a952 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00aaee | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00abe9 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u011002 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u011082 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u0110b7 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u0116b6 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u0119d1 | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/239/captures/wcwidth-spec-width-spacing-marks--demo.png"><img src="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/239/captures/wcwidth-spec-width-spacing-marks--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · demo | fail · visual-unconfirmed ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 | <a href="../urxvt/pairs/2026-11-16T200850Z-1ab2/urxvt-retry-vs15.lisp.evidence/2026-11-16T200850Z-1ab2/1/1/captures/wcwidth-spec-width-vs15--demo.png"><img src="../urxvt/pairs/2026-11-16T200850Z-1ab2/urxvt-retry-vs15.lisp.evidence/2026-11-16T200850Z-1ab2/1/1/captures/wcwidth-spec-width-vs15--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-16T200850Z-1ab2](../urxvt/pairs/2026-11-16T200850Z-1ab2/urxvt-retry-vs15.lisp.card.txt) |
| u000041-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00231a-00fe0e | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00263a-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u002764-00fe0e | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f600-00fe0e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 | <a href="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/245/captures/wcwidth-spec-width-vs15--demo.png"><img src="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/245/captures/wcwidth-spec-width-vs15--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · u000041-00fe0f | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00231a-00fe0f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00263a-00fe0f | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u002764-00fe0f | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f600-00fe0f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 | <a href="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/251/captures/wcwidth-spec-width-vs16--demo.png"><img src="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/251/captures/wcwidth-spec-width-vs16--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · u00274e | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u003015 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u0031ef | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00a016 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00ff05 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00ff0d | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00ff1f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00ff21 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00ff3d | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00ff41 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00ff5a | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00ff5c | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00ff5d | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00ffe2 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00ffe3 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u00ffe6 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u018d80 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01aff0 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01aff5 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01d300 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f248 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f3c4 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f3c7 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f48f | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f54b | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f595 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f645 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f6a3 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f6b4 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f6d8 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f6d9 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f919 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f939 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f945 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01f9b9 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01fa8b | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01fa8c | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01fa8d | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01facc | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01fadd | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01fae8 | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01faeb | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01faf9 | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| u01fafa | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| demo | pass · visual-unconfirmed ×2 | Observed advance: 2 cells; mode 2027: 0 | <a href="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/296/captures/wcwidth-spec-width-wide--demo.png"><img src="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/296/captures/wcwidth-spec-width-wide--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · u01f469-00200d-01f4bb | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
| demo | fail · visual-unconfirmed ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <a href="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/298/captures/wcwidth-spec-width-zwj--demo.png"><img src="../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.evidence/2026-11-17T062627Z-84e7/1/298/captures/wcwidth-spec-width-zwj--demo.png" alt="Captured terminal output" width="240"></a> | [2026-11-17T062627Z-84e7](../urxvt/pairs/2026-11-17T062627Z-84e7/urxvt-lowmem-wcwidth-spec.lisp.card.txt) |
