# wezterm--terminal-unicode-core

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cell width: bounded sample agreement

Unicode 18.0.0; terminal Unicode version unknown. Of 330 candidates (budget 512), 286 are eligible for cell measurement and 44 are oracle-only. This selection contains 4 distinct samples. Categories overlap; these are numerical cursor advances, not a score for all Unicode.

| Standard | Category | Agree / observed | Observed / selected |
|---|---|---|---|
| terminal-unicode-core | emoji-zwj | 0 / 0 | 0 / 1 |
| terminal-unicode-core | multiple-marks | 0 / 0 | 0 / 1 |
| terminal-unicode-core | variation | 0 / 0 | 0 / 2 |

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Adding accents does not advance the cursor](../../library/terminal-unicode-core/width/clusters/README.md) · scored <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said the mode is permanently set |  | [2026-11-17T110247Z-79bf](../wezterm/pairs/2026-11-17T110247Z-79bf.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said the mode is permanently set | <img src="../media/01/0125103e0354675fdc4f412bb2e9ab2e40e6022975d43b4a4afb94c11e54354f.png" alt="Captured terminal output" width="240"> | [2026-11-17T110247Z-79bf](../wezterm/pairs/2026-11-17T110247Z-79bf.tar.zst) |
| [The cluster switch reports off after disabling](../../library/terminal-unicode-core/width/disable/README.md) · scored <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said the mode is permanently set |  | [2026-11-17T110247Z-79bf](../wezterm/pairs/2026-11-17T110247Z-79bf.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said the mode is permanently set | <img src="../media/35/35ccbc10d49d25e9cd0d5d758251584aef21c131976cc3f34a4f271db8ebd0a0.png" alt="Captured terminal output" width="240"> | [2026-11-17T110247Z-79bf](../wezterm/pairs/2026-11-17T110247Z-79bf.tar.zst) |
| [The cluster switch reports on after enabling](../../library/terminal-unicode-core/width/enable/README.md) · scored <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said the mode is permanently set |  | [2026-11-17T110247Z-79bf](../wezterm/pairs/2026-11-17T110247Z-79bf.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said the mode is permanently set | <img src="../media/04/0498d382db50de66bcef26ee89e28823b5391d03ec1b4d4c9f97f4f5b825101f.png" alt="Captured terminal output" width="240"> | [2026-11-17T110247Z-79bf](../wezterm/pairs/2026-11-17T110247Z-79bf.tar.zst) |
| [Moving back replaces a cluster instead of extending it](../../library/terminal-unicode-core/width/overwrite/README.md) · scored <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said the mode is permanently set |  | [2026-11-17T110247Z-79bf](../wezterm/pairs/2026-11-17T110247Z-79bf.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said the mode is permanently set | <img src="../media/38/385d36a23b18e8d81544eac96c64cc46d757203121171eef7b92b3273a654012.png" alt="Captured terminal output" width="240"> | [2026-11-17T110247Z-79bf](../wezterm/pairs/2026-11-17T110247Z-79bf.tar.zst) |
| [Text presentation does not narrow a wide watch](../../library/terminal-unicode-core/width/vs15/README.md) · scored <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said the mode is permanently set |  | [2026-11-17T110247Z-79bf](../wezterm/pairs/2026-11-17T110247Z-79bf.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said the mode is permanently set | <img src="../media/ee/ee0bf290bb81f169c1120e101f5e3967a47c3a6e29940e7012018ee22fa070df.png" alt="Captured terminal output" width="240"> | [2026-11-17T110247Z-79bf](../wezterm/pairs/2026-11-17T110247Z-79bf.tar.zst) |
| [Emoji presentation expands a heart to two cells](../../library/terminal-unicode-core/width/vs16/README.md) · scored <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said the mode is permanently set |  | [2026-11-17T110247Z-79bf](../wezterm/pairs/2026-11-17T110247Z-79bf.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said the mode is permanently set | <img src="../media/74/741146d12c2d5c4384d1f10b741e0f845ebdc7b95321bf90c1656218881ab0f3.png" alt="Captured terminal output" width="240"> | [2026-11-17T110247Z-79bf](../wezterm/pairs/2026-11-17T110247Z-79bf.tar.zst) |
| [A joined emoji stays two cells wide](../../library/terminal-unicode-core/width/zwj/README.md) · scored <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said the mode is permanently set |  | [2026-11-17T110247Z-79bf](../wezterm/pairs/2026-11-17T110247Z-79bf.tar.zst) |
| demo <sub>draft</sub> | fail ×2 | expected the terminal to report mode `?2027` as set; it said the mode is permanently set | <img src="../media/00/0048e91808adb62c611dea82c54816fccb84ebafa7e6827dded42b7a7fd28fdd.png" alt="Captured terminal output" width="240"> | [2026-11-17T110247Z-79bf](../wezterm/pairs/2026-11-17T110247Z-79bf.tar.zst) |
