# alacritty--wcwidth-spec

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
| wcwidth-spec | EAW:H | 10 / 11 | 11 / 11 |
| wcwidth-spec | EAW:N | 12 / 12 | 12 / 12 |
| wcwidth-spec | EAW:Na | 12 / 12 | 12 / 12 |
| wcwidth-spec | EAW:W | 11 / 11 | 11 / 11 |
| wcwidth-spec | Emoji-18.0 | 0 / 9 | 9 / 9 |
| wcwidth-spec | Emoji\_Modifier | 2 / 2 | 2 / 2 |
| wcwidth-spec | Emoji\_Modifier\_Base | 12 / 12 | 12 / 12 |
| wcwidth-spec | GC:Cf | 0 / 1 | 1 / 1 |
| wcwidth-spec | GC:Mc | 0 / 12 | 12 / 12 |
| wcwidth-spec | GC:Me | 9 / 9 | 9 / 9 |
| wcwidth-spec | GC:Mn | 12 / 12 | 12 / 12 |
| wcwidth-spec | ISC:Consonant | 12 / 12 | 12 / 12 |
| wcwidth-spec | ISC:Virama | 12 / 12 | 12 / 12 |
| wcwidth-spec | base-mark | 1 / 1 | 1 / 1 |
| wcwidth-spec | boundary | 9 / 11 | 11 / 11 |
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
| [Soft hyphen keeps a printable cell](../../library/wcwidth-spec/width/exceptions/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 0 cells; mode 2027: 0 | <img src="../media/1b/1b58c5f68535b11b56512bc9e8b0bcd8b2cf72b0325de25435ac26e62596d426.png" alt="Captured terminal output" width="240"> | [2026-11-17T101732Z-131f](../alacritty/pairs/2026-11-17T101732Z-131f.tar.zst) |
| u0000ad <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T101555Z-ac62](../alacritty/pairs/2026-11-17T101555Z-ac62.tar.zst) |
| [Hangul joining pieces share their base cells](../../library/wcwidth-spec/width/hangul/README.md) · u00115f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T101844Z-18e5](../alacritty/pairs/2026-11-17T101844Z-18e5.tar.zst) |
| u001100-001161-0011a8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-17T101821Z-b9e7](../alacritty/pairs/2026-11-17T101821Z-b9e7.tar.zst) |
| u001160 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201112Z-5a38](../alacritty/pairs/2026-11-16T201112Z-5a38.tar.zst) |
| u0011ff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201112Z-433c](../alacritty/pairs/2026-11-16T201112Z-433c.tar.zst) |
| u00d7b0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201112Z-2b27](../alacritty/pairs/2026-11-16T201112Z-2b27.tar.zst) |
| demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/2d/2d03937c593d5420395653ab659914282bce3f0a6744e897de85e5151b500659.png" alt="Captured terminal output" width="240"> | [2026-11-16T201112Z-16ab](../alacritty/pairs/2026-11-16T201112Z-16ab.tar.zst) |
| [Indic conjuncts have a two-cell measurement cap](../../library/wcwidth-spec/width/indic/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/83/837b57d8be9fbcc7032bb2b8e7fdbf537990d5b1095d539d3d6fee77b158d1fc.png" alt="Captured terminal output" width="240"> | [2026-11-17T101619Z-4152](../alacritty/pairs/2026-11-17T101619Z-4152.tar.zst) |
| u000d9a-000dca-000d9a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201228Z-cfcc](../alacritty/pairs/2026-11-16T201228Z-cfcc.tar.zst) |
| u000915-00094d-00200c-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201226Z-cd31](../alacritty/pairs/2026-11-16T201226Z-cd31.tar.zst) |
| u000b95-000bcd-000b95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201226Z-a5de](../alacritty/pairs/2026-11-16T201226Z-a5de.tar.zst) |
| u000c95-000ccd-000c95 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201226Z-820a](../alacritty/pairs/2026-11-16T201226Z-820a.tar.zst) |
| u000915-00094d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201202Z-9e7c](../alacritty/pairs/2026-11-16T201202Z-9e7c.tar.zst) |
| u000915-00093c-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201201Z-6b87](../alacritty/pairs/2026-11-16T201201Z-6b87.tar.zst) |
| u000915-00093c-00094d-00200d-000937 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201200Z-b723](../alacritty/pairs/2026-11-16T201200Z-b723.tar.zst) |
| u000915-00093e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201200Z-7aaa](../alacritty/pairs/2026-11-16T201200Z-7aaa.tar.zst) |
| [Combining marks add no cells](../../library/wcwidth-spec/width/marks/README.md) · u01e08f <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T101908Z-df34](../alacritty/pairs/2026-11-17T101908Z-df34.tar.zst) |
| u000301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-17T101757Z-33df](../alacritty/pairs/2026-11-17T101757Z-33df.tar.zst) |
| u000061-000301-000308 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T101708Z-98ea](../alacritty/pairs/2026-11-17T101708Z-98ea.tar.zst) |
| latin-combining-acute <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-17T101644Z-b2ab](../alacritty/pairs/2026-11-17T101644Z-b2ab.tar.zst) |
| demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 | <img src="../media/53/533dcdd229474de06164c7ad0c76b21a5d903e0f334fe5e785798d51bd4174d3.png" alt="Captured terminal output" width="240"> | [2026-11-16T201753Z-c6e0](../alacritty/pairs/2026-11-16T201753Z-c6e0.tar.zst) |
| u011cb2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201720Z-dadc](../alacritty/pairs/2026-11-16T201720Z-dadc.tar.zst) |
| u01da3b <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201720Z-9795](../alacritty/pairs/2026-11-16T201720Z-9795.tar.zst) |
| u011df0 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201720Z-6b31](../alacritty/pairs/2026-11-16T201720Z-6b31.tar.zst) |
| u0114c2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201652Z-de42](../alacritty/pairs/2026-11-16T201652Z-de42.tar.zst) |
| u011301 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201652Z-b5c6](../alacritty/pairs/2026-11-16T201652Z-b5c6.tar.zst) |
| u011442 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201652Z-9030](../alacritty/pairs/2026-11-16T201652Z-9030.tar.zst) |
| u011839 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201652Z-1fc0](../alacritty/pairs/2026-11-16T201652Z-1fc0.tar.zst) |
| u00a8c4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201624Z-d484](../alacritty/pairs/2026-11-16T201624Z-d484.tar.zst) |
| u0110b9 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201624Z-673b](../alacritty/pairs/2026-11-16T201624Z-673b.tar.zst) |
| u011046 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201624Z-428e](../alacritty/pairs/2026-11-16T201624Z-428e.tar.zst) |
| u010a06 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201624Z-3d8d](../alacritty/pairs/2026-11-16T201624Z-3d8d.tar.zst) |
| u00a672 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201556Z-cac0](../alacritty/pairs/2026-11-16T201556Z-cac0.tar.zst) |
| u0020e2 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201556Z-67da](../alacritty/pairs/2026-11-16T201556Z-67da.tar.zst) |
| u0020e4 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201555Z-aa62](../alacritty/pairs/2026-11-16T201555Z-aa62.tar.zst) |
| u00a670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201555Z-059d](../alacritty/pairs/2026-11-16T201555Z-059d.tar.zst) |
| u001b73 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201527Z-8d9f](../alacritty/pairs/2026-11-16T201527Z-8d9f.tar.zst) |
| u0020e0 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201527Z-7c42](../alacritty/pairs/2026-11-16T201527Z-7c42.tar.zst) |
| u0020dd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201526Z-ae39](../alacritty/pairs/2026-11-16T201526Z-ae39.tar.zst) |
| u001dff <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201526Z-278a](../alacritty/pairs/2026-11-16T201526Z-278a.tar.zst) |
| u001abe <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201457Z-b0ab](../alacritty/pairs/2026-11-16T201457Z-b0ab.tar.zst) |
| u001aec <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201457Z-56f7](../alacritty/pairs/2026-11-16T201457Z-56f7.tar.zst) |
| u001ade <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201457Z-30d5](../alacritty/pairs/2026-11-16T201457Z-30d5.tar.zst) |
| u001752 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201457Z-2e4f](../alacritty/pairs/2026-11-16T201457Z-2e4f.tar.zst) |
| u001074 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201428Z-acbb](../alacritty/pairs/2026-11-16T201428Z-acbb.tar.zst) |
| u000d41 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201428Z-8bea](../alacritty/pairs/2026-11-16T201428Z-8bea.tar.zst) |
| u001086 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201428Z-6d86](../alacritty/pairs/2026-11-16T201428Z-6d86.tar.zst) |
| u000d4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201428Z-15a3](../alacritty/pairs/2026-11-16T201428Z-15a3.tar.zst) |
| u000b63 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201357Z-e220](../alacritty/pairs/2026-11-16T201357Z-e220.tar.zst) |
| u000c4d <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201357Z-b482](../alacritty/pairs/2026-11-16T201357Z-b482.tar.zst) |
| u000acd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201357Z-89fc](../alacritty/pairs/2026-11-16T201357Z-89fc.tar.zst) |
| u000bcd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201356Z-25c8](../alacritty/pairs/2026-11-16T201356Z-25c8.tar.zst) |
| u000488 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201327Z-e129](../alacritty/pairs/2026-11-16T201327Z-e129.tar.zst) |
| u0009cd <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201327Z-50ef](../alacritty/pairs/2026-11-16T201327Z-50ef.tar.zst) |
| u000489 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201326Z-624c](../alacritty/pairs/2026-11-16T201326Z-624c.tar.zst) |
| u000670 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T201325Z-2aef](../alacritty/pairs/2026-11-16T201325Z-2aef.tar.zst) |
| [Skin-tone modifiers attach only to eligible bases](../../library/wcwidth-spec/width/modifiers/README.md) · u01f44d-01f3fb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-16T201823Z-76c4](../alacritty/pairs/2026-11-16T201823Z-76c4.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <img src="../media/12/127f694df502f90edbfd4a12fe28ef71eaef1ee78d6aafac457cd2f9f14c95ac.png" alt="Captured terminal output" width="240"> | [2026-11-16T201821Z-bc90](../alacritty/pairs/2026-11-16T201821Z-bc90.tar.zst) |
| u01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201752Z-aac0](../alacritty/pairs/2026-11-16T201752Z-aac0.tar.zst) |
| u000041-01f3fb <sub>draft</sub> | pass ×2 | Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-16T201752Z-76cd](../alacritty/pairs/2026-11-16T201752Z-76cd.tar.zst) |
| u01f3ff <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T201739Z-132d](../alacritty/pairs/2026-11-16T201739Z-132d.tar.zst) |
| [Narrow printable samples take one cell](../../library/wcwidth-spec/width/narrow/README.md) · u01f7f1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203525Z-95ca](../alacritty/pairs/2026-11-16T203525Z-95ca.tar.zst) |
| demo <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 | <img src="../media/c9/c9aed09693df8935207e1795e4fb401bf310723d47669a734127f43c5611d3f0.png" alt="Captured terminal output" width="240"> | [2026-11-16T203525Z-9121](../alacritty/pairs/2026-11-16T203525Z-9121.tar.zst) |
| u01f7ff <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203525Z-5c52](../alacritty/pairs/2026-11-16T203525Z-5c52.tar.zst) |
| u01f18d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203458Z-a498](../alacritty/pairs/2026-11-16T203458Z-a498.tar.zst) |
| u01f3cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203458Z-8eda](../alacritty/pairs/2026-11-16T203458Z-8eda.tar.zst) |
| u01f093 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203458Z-373b](../alacritty/pairs/2026-11-16T203458Z-373b.tar.zst) |
| u01f67f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203437Z-c43a](../alacritty/pairs/2026-11-16T203437Z-c43a.tar.zst) |
| u016800 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203432Z-e830](../alacritty/pairs/2026-11-16T203432Z-e830.tar.zst) |
| u01d74e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203432Z-a2cb](../alacritty/pairs/2026-11-16T203432Z-a2cb.tar.zst) |
| u01cec0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203432Z-389c](../alacritty/pairs/2026-11-16T203432Z-389c.tar.zst) |
| u01e12c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203412Z-17de](../alacritty/pairs/2026-11-16T203412Z-17de.tar.zst) |
| u011a83 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203406Z-d524](../alacritty/pairs/2026-11-16T203406Z-d524.tar.zst) |
| u01247f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203406Z-68b1](../alacritty/pairs/2026-11-16T203406Z-68b1.tar.zst) |
| u012550 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203406Z-3d00](../alacritty/pairs/2026-11-16T203406Z-3d00.tar.zst) |
| u016100 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203346Z-b8f1](../alacritty/pairs/2026-11-16T203346Z-b8f1.tar.zst) |
| u00ffee <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203340Z-e6d8](../alacritty/pairs/2026-11-16T203340Z-e6d8.tar.zst) |
| u010ec9 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203340Z-8f35](../alacritty/pairs/2026-11-16T203340Z-8f35.tar.zst) |
| u00ffed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203340Z-6560](../alacritty/pairs/2026-11-16T203340Z-6560.tar.zst) |
| u011172 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203321Z-8605](../alacritty/pairs/2026-11-16T203321Z-8605.tar.zst) |
| u00ffd7 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203314Z-a582](../alacritty/pairs/2026-11-16T203314Z-a582.tar.zst) |
| u00ffd2 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203314Z-3f7c](../alacritty/pairs/2026-11-16T203314Z-3f7c.tar.zst) |
| u00ffda <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203314Z-30ad](../alacritty/pairs/2026-11-16T203314Z-30ad.tar.zst) |
| u00ffe8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203256Z-d049](../alacritty/pairs/2026-11-16T203256Z-d049.tar.zst) |
| u00ff71 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203249Z-f6cf](../alacritty/pairs/2026-11-16T203249Z-f6cf.tar.zst) |
| u00ff6f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203249Z-49d8](../alacritty/pairs/2026-11-16T203249Z-49d8.tar.zst) |
| u00ff66 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203249Z-1eba](../alacritty/pairs/2026-11-16T203249Z-1eba.tar.zst) |
| u00ff9f <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T203231Z-e3a0](../alacritty/pairs/2026-11-16T203231Z-e3a0.tar.zst) |
| u00a7dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203224Z-fd26](../alacritty/pairs/2026-11-16T203224Z-fd26.tar.zst) |
| u00abd0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203224Z-bc32](../alacritty/pairs/2026-11-16T203224Z-bc32.tar.zst) |
| u00ab6c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203224Z-6983](../alacritty/pairs/2026-11-16T203224Z-6983.tar.zst) |
| u00ff64 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203206Z-7933](../alacritty/pairs/2026-11-16T203206Z-7933.tar.zst) |
| u0027ed <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203158Z-3daa](../alacritty/pairs/2026-11-16T203158Z-3daa.tar.zst) |
| u00270d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203158Z-3904](../alacritty/pairs/2026-11-16T203158Z-3904.tar.zst) |
| u0027e8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203158Z-185b](../alacritty/pairs/2026-11-16T203158Z-185b.tar.zst) |
| u002986 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203141Z-81bd](../alacritty/pairs/2026-11-16T203141Z-81bd.tar.zst) |
| u002596 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203133Z-7a57](../alacritty/pairs/2026-11-16T203133Z-7a57.tar.zst) |
| u0025c1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203133Z-7a3e](../alacritty/pairs/2026-11-16T203133Z-7a3e.tar.zst) |
| u0025cb <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203133Z-1e64](../alacritty/pairs/2026-11-16T203133Z-1e64.tar.zst) |
| u002642 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203115Z-63b2](../alacritty/pairs/2026-11-16T203115Z-63b2.tar.zst) |
| u002135 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203107Z-4bb0](../alacritty/pairs/2026-11-16T203107Z-4bb0.tar.zst) |
| u0020c4 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203106Z-e2b4](../alacritty/pairs/2026-11-16T203106Z-e2b4.tar.zst) |
| u002206 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203106Z-4351](../alacritty/pairs/2026-11-16T203106Z-4351.tar.zst) |
| u00249c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203048Z-8b18](../alacritty/pairs/2026-11-16T203048Z-8b18.tar.zst) |
| u001a4c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203040Z-8e46](../alacritty/pairs/2026-11-16T203040Z-8e46.tar.zst) |
| u00201d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203040Z-7a84](../alacritty/pairs/2026-11-16T203040Z-7a84.tar.zst) |
| u001b33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203040Z-56b7](../alacritty/pairs/2026-11-16T203040Z-56b7.tar.zst) |
| u002033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203021Z-3f27](../alacritty/pairs/2026-11-16T203021Z-3f27.tar.zst) |
| u000a36 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203014Z-28c4](../alacritty/pairs/2026-11-16T203014Z-28c4.tar.zst) |
| u000e45 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203013Z-c6ab](../alacritty/pairs/2026-11-16T203013Z-c6ab.tar.zst) |
| u000db3 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203013Z-1e2f](../alacritty/pairs/2026-11-16T203013Z-1e2f.tar.zst) |
| u00108e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202955Z-48a4](../alacritty/pairs/2026-11-16T202955Z-48a4.tar.zst) |
| u0009dd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202947Z-9ef2](../alacritty/pairs/2026-11-16T202947Z-9ef2.tar.zst) |
| u00058c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202947Z-6e0f](../alacritty/pairs/2026-11-16T202947Z-6e0f.tar.zst) |
| u000a2a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202946Z-1bc2](../alacritty/pairs/2026-11-16T202946Z-1bc2.tar.zst) |
| u000a33 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202928Z-0f20](../alacritty/pairs/2026-11-16T202928Z-0f20.tar.zst) |
| u000142 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202920Z-e31b](../alacritty/pairs/2026-11-16T202920Z-e31b.tar.zst) |
| u0000b8 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202920Z-2394](../alacritty/pairs/2026-11-16T202920Z-2394.tar.zst) |
| u0001cd <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202919Z-b5a3](../alacritty/pairs/2026-11-16T202919Z-b5a3.tar.zst) |
| u0003b1 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202902Z-6a36](../alacritty/pairs/2026-11-16T202902Z-6a36.tar.zst) |
| u00007e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202853Z-ffdc](../alacritty/pairs/2026-11-16T202853Z-ffdc.tar.zst) |
| u0000aa <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202853Z-b7dd](../alacritty/pairs/2026-11-16T202853Z-b7dd.tar.zst) |
| u0000a0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202853Z-4f8d](../alacritty/pairs/2026-11-16T202853Z-4f8d.tar.zst) |
| u0000b0 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202835Z-bfb2](../alacritty/pairs/2026-11-16T202835Z-bfb2.tar.zst) |
| u00007a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202827Z-8d84](../alacritty/pairs/2026-11-16T202827Z-8d84.tar.zst) |
| u00007c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202826Z-1afb](../alacritty/pairs/2026-11-16T202826Z-1afb.tar.zst) |
| u00007b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202826Z-0da4](../alacritty/pairs/2026-11-16T202826Z-0da4.tar.zst) |
| u00007d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202809Z-aee4](../alacritty/pairs/2026-11-16T202809Z-aee4.tar.zst) |
| u000077 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202759Z-f0e1](../alacritty/pairs/2026-11-16T202759Z-f0e1.tar.zst) |
| u000076 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202759Z-79a5](../alacritty/pairs/2026-11-16T202759Z-79a5.tar.zst) |
| u000078 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202759Z-1350](../alacritty/pairs/2026-11-16T202759Z-1350.tar.zst) |
| u000079 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202742Z-3ebd](../alacritty/pairs/2026-11-16T202742Z-3ebd.tar.zst) |
| u000073 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202733Z-e7e6](../alacritty/pairs/2026-11-16T202733Z-e7e6.tar.zst) |
| u000072 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202733Z-941a](../alacritty/pairs/2026-11-16T202733Z-941a.tar.zst) |
| u000074 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202732Z-f0b9](../alacritty/pairs/2026-11-16T202732Z-f0b9.tar.zst) |
| u000075 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202715Z-bd0b](../alacritty/pairs/2026-11-16T202715Z-bd0b.tar.zst) |
| u000070 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202706Z-e9df](../alacritty/pairs/2026-11-16T202706Z-e9df.tar.zst) |
| u00006f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202706Z-cd0b](../alacritty/pairs/2026-11-16T202706Z-cd0b.tar.zst) |
| u00006e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202706Z-677a](../alacritty/pairs/2026-11-16T202706Z-677a.tar.zst) |
| u000071 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202649Z-dc71](../alacritty/pairs/2026-11-16T202649Z-dc71.tar.zst) |
| u00006a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202641Z-ab5e](../alacritty/pairs/2026-11-16T202641Z-ab5e.tar.zst) |
| u00006b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202641Z-943c](../alacritty/pairs/2026-11-16T202641Z-943c.tar.zst) |
| u00006c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202640Z-dc8a](../alacritty/pairs/2026-11-16T202640Z-dc8a.tar.zst) |
| u00006d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202624Z-1025](../alacritty/pairs/2026-11-16T202624Z-1025.tar.zst) |
| u000066 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202615Z-d3a0](../alacritty/pairs/2026-11-16T202615Z-d3a0.tar.zst) |
| u000067 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202615Z-c13c](../alacritty/pairs/2026-11-16T202615Z-c13c.tar.zst) |
| u000068 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202615Z-bbce](../alacritty/pairs/2026-11-16T202615Z-bbce.tar.zst) |
| u000069 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202558Z-0029](../alacritty/pairs/2026-11-16T202558Z-0029.tar.zst) |
| u000064 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202549Z-5a8d](../alacritty/pairs/2026-11-16T202549Z-5a8d.tar.zst) |
| u000062 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202549Z-3f73](../alacritty/pairs/2026-11-16T202549Z-3f73.tar.zst) |
| u000063 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202549Z-1cd1](../alacritty/pairs/2026-11-16T202549Z-1cd1.tar.zst) |
| u000065 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202532Z-6598](../alacritty/pairs/2026-11-16T202532Z-6598.tar.zst) |
| u000060 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202523Z-e3e0](../alacritty/pairs/2026-11-16T202523Z-e3e0.tar.zst) |
| u00005e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202523Z-8c50](../alacritty/pairs/2026-11-16T202523Z-8c50.tar.zst) |
| u00005f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202523Z-7260](../alacritty/pairs/2026-11-16T202523Z-7260.tar.zst) |
| u000061 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202507Z-29d9](../alacritty/pairs/2026-11-16T202507Z-29d9.tar.zst) |
| u00005b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202457Z-dab9](../alacritty/pairs/2026-11-16T202457Z-dab9.tar.zst) |
| u00005a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202457Z-bf39](../alacritty/pairs/2026-11-16T202457Z-bf39.tar.zst) |
| u00005c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202457Z-8d12](../alacritty/pairs/2026-11-16T202457Z-8d12.tar.zst) |
| u00005d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202441Z-e960](../alacritty/pairs/2026-11-16T202441Z-e960.tar.zst) |
| u000058 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202431Z-de7c](../alacritty/pairs/2026-11-16T202431Z-de7c.tar.zst) |
| u000057 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202431Z-ab43](../alacritty/pairs/2026-11-16T202431Z-ab43.tar.zst) |
| u000056 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202431Z-8b3b](../alacritty/pairs/2026-11-16T202431Z-8b3b.tar.zst) |
| u000059 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202415Z-605f](../alacritty/pairs/2026-11-16T202415Z-605f.tar.zst) |
| u000054 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202405Z-da5a](../alacritty/pairs/2026-11-16T202405Z-da5a.tar.zst) |
| u000052 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202405Z-ca13](../alacritty/pairs/2026-11-16T202405Z-ca13.tar.zst) |
| u000053 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202405Z-bfb8](../alacritty/pairs/2026-11-16T202405Z-bfb8.tar.zst) |
| u000055 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202349Z-f4f8](../alacritty/pairs/2026-11-16T202349Z-f4f8.tar.zst) |
| u00004f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202339Z-ea0a](../alacritty/pairs/2026-11-16T202339Z-ea0a.tar.zst) |
| u000050 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202339Z-d9ab](../alacritty/pairs/2026-11-16T202339Z-d9ab.tar.zst) |
| u00004e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202339Z-1fb7](../alacritty/pairs/2026-11-16T202339Z-1fb7.tar.zst) |
| u000051 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202324Z-f56c](../alacritty/pairs/2026-11-16T202324Z-f56c.tar.zst) |
| u00004a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202314Z-b921](../alacritty/pairs/2026-11-16T202314Z-b921.tar.zst) |
| u00004b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202314Z-99fb](../alacritty/pairs/2026-11-16T202314Z-99fb.tar.zst) |
| u00004c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202314Z-6407](../alacritty/pairs/2026-11-16T202314Z-6407.tar.zst) |
| u00004d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202258Z-6e20](../alacritty/pairs/2026-11-16T202258Z-6e20.tar.zst) |
| u000046 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202248Z-ddbf](../alacritty/pairs/2026-11-16T202248Z-ddbf.tar.zst) |
| u000047 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202248Z-ab19](../alacritty/pairs/2026-11-16T202248Z-ab19.tar.zst) |
| u000048 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202248Z-9286](../alacritty/pairs/2026-11-16T202248Z-9286.tar.zst) |
| u000049 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202233Z-8800](../alacritty/pairs/2026-11-16T202233Z-8800.tar.zst) |
| u000044 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202222Z-e5aa](../alacritty/pairs/2026-11-16T202222Z-e5aa.tar.zst) |
| u000043 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202222Z-84c6](../alacritty/pairs/2026-11-16T202222Z-84c6.tar.zst) |
| u000042 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202222Z-088a](../alacritty/pairs/2026-11-16T202222Z-088a.tar.zst) |
| u000045 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202207Z-60a2](../alacritty/pairs/2026-11-16T202207Z-60a2.tar.zst) |
| u00003e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202156Z-e6f1](../alacritty/pairs/2026-11-16T202156Z-e6f1.tar.zst) |
| u00003f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202156Z-dc71](../alacritty/pairs/2026-11-16T202156Z-dc71.tar.zst) |
| u000040 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202156Z-a78b](../alacritty/pairs/2026-11-16T202156Z-a78b.tar.zst) |
| u000041 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202141Z-91c7](../alacritty/pairs/2026-11-16T202141Z-91c7.tar.zst) |
| u00003b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202130Z-bec9](../alacritty/pairs/2026-11-16T202130Z-bec9.tar.zst) |
| u00003c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202130Z-9d66](../alacritty/pairs/2026-11-16T202130Z-9d66.tar.zst) |
| u00003a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202130Z-525f](../alacritty/pairs/2026-11-16T202130Z-525f.tar.zst) |
| u00003d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202115Z-1336](../alacritty/pairs/2026-11-16T202115Z-1336.tar.zst) |
| u000038 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202104Z-ed0d](../alacritty/pairs/2026-11-16T202104Z-ed0d.tar.zst) |
| u000037 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202104Z-4395](../alacritty/pairs/2026-11-16T202104Z-4395.tar.zst) |
| u000036 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202104Z-0e4f](../alacritty/pairs/2026-11-16T202104Z-0e4f.tar.zst) |
| u000039 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202049Z-b62d](../alacritty/pairs/2026-11-16T202049Z-b62d.tar.zst) |
| u000034 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202038Z-d6a9](../alacritty/pairs/2026-11-16T202038Z-d6a9.tar.zst) |
| u000032 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202038Z-cb66](../alacritty/pairs/2026-11-16T202038Z-cb66.tar.zst) |
| u000033 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202038Z-5bb1](../alacritty/pairs/2026-11-16T202038Z-5bb1.tar.zst) |
| u000035 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202023Z-2344](../alacritty/pairs/2026-11-16T202023Z-2344.tar.zst) |
| u00002e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202012Z-f46b](../alacritty/pairs/2026-11-16T202012Z-f46b.tar.zst) |
| u00002f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202012Z-c6b2](../alacritty/pairs/2026-11-16T202012Z-c6b2.tar.zst) |
| u000030 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T202012Z-1b65](../alacritty/pairs/2026-11-16T202012Z-1b65.tar.zst) |
| u000031 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201957Z-d71b](../alacritty/pairs/2026-11-16T201957Z-d71b.tar.zst) |
| u00002b <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201947Z-bcb1](../alacritty/pairs/2026-11-16T201947Z-bcb1.tar.zst) |
| u00002c <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201946Z-a630](../alacritty/pairs/2026-11-16T201946Z-a630.tar.zst) |
| u00002a <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201946Z-94c6](../alacritty/pairs/2026-11-16T201946Z-94c6.tar.zst) |
| u00002d <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201931Z-e914](../alacritty/pairs/2026-11-16T201931Z-e914.tar.zst) |
| u000026 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201920Z-d8f9](../alacritty/pairs/2026-11-16T201920Z-d8f9.tar.zst) |
| u000027 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201920Z-8c2f](../alacritty/pairs/2026-11-16T201920Z-8c2f.tar.zst) |
| u000028 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201919Z-fa2d](../alacritty/pairs/2026-11-16T201919Z-fa2d.tar.zst) |
| u000029 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201905Z-eb8c](../alacritty/pairs/2026-11-16T201905Z-eb8c.tar.zst) |
| u000023 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201852Z-e2ae](../alacritty/pairs/2026-11-16T201852Z-e2ae.tar.zst) |
| u000022 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201852Z-8801](../alacritty/pairs/2026-11-16T201852Z-8801.tar.zst) |
| u000024 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201850Z-fb90](../alacritty/pairs/2026-11-16T201850Z-fb90.tar.zst) |
| u000025 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201836Z-24d2](../alacritty/pairs/2026-11-16T201836Z-24d2.tar.zst) |
| u000020 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201821Z-e43e](../alacritty/pairs/2026-11-16T201821Z-e43e.tar.zst) |
| u000021 <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T201807Z-07b7](../alacritty/pairs/2026-11-16T201807Z-07b7.tar.zst) |
| [Regional indicators pair into two-cell flags](../../library/wcwidth-spec/width/regional/README.md) · demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/e4/e43fa29f788c44c65ff3cc1ec82175e7ab264cbd8185fdf56b050080ef221598.png" alt="Captured terminal output" width="240"> | [2026-11-16T203618Z-3320](../alacritty/pairs/2026-11-16T203618Z-3320.tar.zst) |
| u01f1e6-01f1e7-01f1e8-01f1e9 <sub>draft</sub> | pass ×2 | Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-16T203553Z-8590](../alacritty/pairs/2026-11-16T203553Z-8590.tar.zst) |
| u01f1e6-01f1e7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203552Z-bf4e](../alacritty/pairs/2026-11-16T203552Z-bf4e.tar.zst) |
| u01f1e6-01f1e7-01f1e8 <sub>draft</sub> | fail ×2 | expected Expected advance: 4 cells; Observed advance: 3 cells; mode 2027: 0 |  | [2026-11-16T203551Z-25dc](../alacritty/pairs/2026-11-16T203551Z-25dc.tar.zst) |
| u01f1ff <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203529Z-ec08](../alacritty/pairs/2026-11-16T203529Z-ec08.tar.zst) |
| u01f1e6 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203502Z-512d](../alacritty/pairs/2026-11-16T203502Z-512d.tar.zst) |
| [Isolated spacing marks have zero measured advance](../../library/wcwidth-spec/width/spacing-marks/README.md) · u0116b6 <sub>draft</sub> | pass ×2 | Observed advance: 0 cells; mode 2027: 0 |  | [2026-11-16T203741Z-470a](../alacritty/pairs/2026-11-16T203741Z-470a.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 | <img src="../media/c5/c555bbef236958d936efaf7516d7874370e50d939e7e804a8ee074eb999581ba.png" alt="Captured terminal output" width="240"> | [2026-11-16T203740Z-5f90](../alacritty/pairs/2026-11-16T203740Z-5f90.tar.zst) |
| u0119d1 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203739Z-2409](../alacritty/pairs/2026-11-16T203739Z-2409.tar.zst) |
| u011082 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203714Z-5f70](../alacritty/pairs/2026-11-16T203714Z-5f70.tar.zst) |
| u00abe9 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203714Z-4178](../alacritty/pairs/2026-11-16T203714Z-4178.tar.zst) |
| u011002 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203712Z-600b](../alacritty/pairs/2026-11-16T203712Z-600b.tar.zst) |
| u0110b7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203648Z-d4d0](../alacritty/pairs/2026-11-16T203648Z-d4d0.tar.zst) |
| u00102c <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203647Z-9ea8](../alacritty/pairs/2026-11-16T203647Z-9ea8.tar.zst) |
| u00a952 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203647Z-866a](../alacritty/pairs/2026-11-16T203647Z-866a.tar.zst) |
| u001ba7 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203645Z-b29f](../alacritty/pairs/2026-11-16T203645Z-b29f.tar.zst) |
| u00aaee <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203622Z-48e3](../alacritty/pairs/2026-11-16T203622Z-48e3.tar.zst) |
| u000c44 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203620Z-bcbb](../alacritty/pairs/2026-11-16T203620Z-bcbb.tar.zst) |
| u00093b <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203618Z-e063](../alacritty/pairs/2026-11-16T203618Z-e063.tar.zst) |
| u000d02 <sub>draft</sub> | fail ×2 | expected Expected advance: 0 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203555Z-b2e5](../alacritty/pairs/2026-11-16T203555Z-b2e5.tar.zst) |
| [Text-style selectors can narrow eligible symbols](../../library/wcwidth-spec/width/vs15/README.md) · demo <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 | <img src="../media/9b/9bac11ba6169ae69730ea9cdcc07bd5f42dc8442271366c0a5fce904a597debc.png" alt="Captured terminal output" width="240"> | [2026-11-17T102043Z-db82](../alacritty/pairs/2026-11-17T102043Z-db82.tar.zst) |
| u002764-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203809Z-5ce9](../alacritty/pairs/2026-11-16T203809Z-5ce9.tar.zst) |
| u00231a-00fe0e <sub>draft</sub> | fail ×2 | expected Expected advance: 1 cells; Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203808Z-5dce](../alacritty/pairs/2026-11-16T203808Z-5dce.tar.zst) |
| u00263a-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203806Z-fb39](../alacritty/pairs/2026-11-16T203806Z-fb39.tar.zst) |
| u01f600-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203741Z-850c](../alacritty/pairs/2026-11-16T203741Z-850c.tar.zst) |
| u000041-00fe0e <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203714Z-9670](../alacritty/pairs/2026-11-16T203714Z-9670.tar.zst) |
| [Emoji-style selectors widen eligible narrow symbols](../../library/wcwidth-spec/width/vs16/README.md) · u002764-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203904Z-2571](../alacritty/pairs/2026-11-16T203904Z-2571.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 | <img src="../media/04/043a25b3b0b3b483f502f84c8caa444459cbb094966f3ca06b649fe5c88e2cd8.png" alt="Captured terminal output" width="240"> | [2026-11-16T203903Z-9999](../alacritty/pairs/2026-11-16T203903Z-9999.tar.zst) |
| u01f600-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203859Z-3dec](../alacritty/pairs/2026-11-16T203859Z-3dec.tar.zst) |
| u00231a-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203836Z-77df](../alacritty/pairs/2026-11-16T203836Z-77df.tar.zst) |
| u000041-00fe0f <sub>draft</sub> | pass ×2 | Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203832Z-d26c](../alacritty/pairs/2026-11-16T203832Z-d26c.tar.zst) |
| u00263a-00fe0f <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T203808Z-697f](../alacritty/pairs/2026-11-16T203808Z-697f.tar.zst) |
| [Wide printable samples take two cells](../../library/wcwidth-spec/width/wide/README.md) · u01faeb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T204343Z-7d5c](../alacritty/pairs/2026-11-16T204343Z-7d5c.tar.zst) |
| u01fafa <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T204343Z-26bb](../alacritty/pairs/2026-11-16T204343Z-26bb.tar.zst) |
| u01faf9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T204341Z-7560](../alacritty/pairs/2026-11-16T204341Z-7560.tar.zst) |
| demo <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 | <img src="../media/a7/a7d6bb830534396a182630bdbd13bc72ab0052eb5d658746eecbb6c516cb2fad.png" alt="Captured terminal output" width="240"> | [2026-11-16T204319Z-e60b](../alacritty/pairs/2026-11-16T204319Z-e60b.tar.zst) |
| u01fadd <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T204318Z-cc24](../alacritty/pairs/2026-11-16T204318Z-cc24.tar.zst) |
| u01fa8d <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T204318Z-5b28](../alacritty/pairs/2026-11-16T204318Z-5b28.tar.zst) |
| u01facc <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T204317Z-d73e](../alacritty/pairs/2026-11-16T204317Z-d73e.tar.zst) |
| u01fae8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204254Z-6161](../alacritty/pairs/2026-11-16T204254Z-6161.tar.zst) |
| u01f945 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204253Z-adeb](../alacritty/pairs/2026-11-16T204253Z-adeb.tar.zst) |
| u01fa8b <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T204253Z-837e](../alacritty/pairs/2026-11-16T204253Z-837e.tar.zst) |
| u01f9b9 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204251Z-4bb0](../alacritty/pairs/2026-11-16T204251Z-4bb0.tar.zst) |
| u01f6d8 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204228Z-a533](../alacritty/pairs/2026-11-16T204228Z-a533.tar.zst) |
| u01fa8c <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T204228Z-82ae](../alacritty/pairs/2026-11-16T204228Z-82ae.tar.zst) |
| u01f919 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204227Z-e3b6](../alacritty/pairs/2026-11-16T204227Z-e3b6.tar.zst) |
| u01f6d9 <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 1 cells; mode 2027: 0 |  | [2026-11-16T204226Z-383e](../alacritty/pairs/2026-11-16T204226Z-383e.tar.zst) |
| u01f939 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204203Z-c015](../alacritty/pairs/2026-11-16T204203Z-c015.tar.zst) |
| u01f6a3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204202Z-6c42](../alacritty/pairs/2026-11-16T204202Z-6c42.tar.zst) |
| u01f595 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204202Z-07b6](../alacritty/pairs/2026-11-16T204202Z-07b6.tar.zst) |
| u01f645 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204200Z-13c9](../alacritty/pairs/2026-11-16T204200Z-13c9.tar.zst) |
| u01f48f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204137Z-fb3a](../alacritty/pairs/2026-11-16T204137Z-fb3a.tar.zst) |
| u01f3c4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204137Z-f80d](../alacritty/pairs/2026-11-16T204137Z-f80d.tar.zst) |
| u01f6b4 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204137Z-a6b3](../alacritty/pairs/2026-11-16T204137Z-a6b3.tar.zst) |
| u01f3c7 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204134Z-b7a7](../alacritty/pairs/2026-11-16T204134Z-b7a7.tar.zst) |
| u01d300 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204111Z-cedb](../alacritty/pairs/2026-11-16T204111Z-cedb.tar.zst) |
| u01aff0 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204111Z-9d1f](../alacritty/pairs/2026-11-16T204111Z-9d1f.tar.zst) |
| u01f54b <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204111Z-0380](../alacritty/pairs/2026-11-16T204111Z-0380.tar.zst) |
| u01aff5 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204108Z-d366](../alacritty/pairs/2026-11-16T204108Z-d366.tar.zst) |
| u00ffe2 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204045Z-e453](../alacritty/pairs/2026-11-16T204045Z-e453.tar.zst) |
| u00ffe6 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204045Z-4e2b](../alacritty/pairs/2026-11-16T204045Z-4e2b.tar.zst) |
| u01f248 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204045Z-0fc6](../alacritty/pairs/2026-11-16T204045Z-0fc6.tar.zst) |
| u00ffe3 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204042Z-0aab](../alacritty/pairs/2026-11-16T204042Z-0aab.tar.zst) |
| u00ff5c <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204020Z-2899](../alacritty/pairs/2026-11-16T204020Z-2899.tar.zst) |
| u00ff41 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204019Z-84e1](../alacritty/pairs/2026-11-16T204019Z-84e1.tar.zst) |
| u018d80 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204019Z-7721](../alacritty/pairs/2026-11-16T204019Z-7721.tar.zst) |
| u00ff5a <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T204016Z-064e](../alacritty/pairs/2026-11-16T204016Z-064e.tar.zst) |
| u00ff21 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203955Z-bb6a](../alacritty/pairs/2026-11-16T203955Z-bb6a.tar.zst) |
| u00ff5d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203954Z-30b7](../alacritty/pairs/2026-11-16T203954Z-30b7.tar.zst) |
| u00ff0d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203954Z-0a11](../alacritty/pairs/2026-11-16T203954Z-0a11.tar.zst) |
| u00ff1f <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203950Z-630b](../alacritty/pairs/2026-11-16T203950Z-630b.tar.zst) |
| u00a016 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203930Z-05b7](../alacritty/pairs/2026-11-16T203930Z-05b7.tar.zst) |
| u003015 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203929Z-0a1a](../alacritty/pairs/2026-11-16T203929Z-0a1a.tar.zst) |
| u00ff3d <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203928Z-849d](../alacritty/pairs/2026-11-16T203928Z-849d.tar.zst) |
| u0031ef <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203925Z-c358](../alacritty/pairs/2026-11-16T203925Z-c358.tar.zst) |
| u00ff05 <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203902Z-183c](../alacritty/pairs/2026-11-16T203902Z-183c.tar.zst) |
| u00274e <sub>draft</sub> | pass ×2 | Observed advance: 2 cells; mode 2027: 0 |  | [2026-11-16T203835Z-e20c](../alacritty/pairs/2026-11-16T203835Z-e20c.tar.zst) |
| [Joined emoji occupy one two-cell cluster](../../library/wcwidth-spec/width/zwj/README.md) · u01f469-00200d-01f4bb <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 |  | [2026-11-16T204408Z-c11a](../alacritty/pairs/2026-11-16T204408Z-c11a.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected Expected advance: 2 cells; Observed advance: 4 cells; mode 2027: 0 | <img src="../media/27/27f5396393e53be251f8bd8bd190e4995320f3357128d7066f01c2cfb388036b.png" alt="Captured terminal output" width="240"> | [2026-11-16T204407Z-6553](../alacritty/pairs/2026-11-16T204407Z-6553.tar.zst) |
