# wezterm--bracketed-paste

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Leaving pasted text unmarked](../../library/bracketed-paste/events/paste-unwrapped-when-disabled/README.md) · scored <sub>verified</sub> | pass ×2 | input bytes `0x20 0x20 p a s t e 0x20 m e 0x20 0x20 [hex: 20 20 70 61 73 74 65 20 6D 65 20 20] (gui)` |  | [2026-11-17T111927Z-9d78](../wezterm/pairs/2026-11-17T111927Z-9d78.tar.zst) |
| demo <sub>verified</sub> | pass ×2 | input bytes `0x20 0x20 p a s t e 0x20 m e 0x20 0x20 [hex: 20 20 70 61 73 74 65 20 6D 65 20 20] (gui)` | <img src="../media/f8/f8e2cf3c15a5c3920842bc66f3b2f04de41f6f904fcb06cf331d5628c7bb9edb.png" alt="Captured terminal output" width="240"> | [2026-11-17T111927Z-9d78](../wezterm/pairs/2026-11-17T111927Z-9d78.tar.zst) |
| [Marking pasted text](../../library/bracketed-paste/events/paste-wraps-when-enabled/README.md) · scored <sub>verified</sub> | pass ×2 | input bytes `ESC [ 2 0 0 ~ 0x20 0x20 p a s t e 0x20 m e 0x20 0x20 + ESC [ 2 0 1 ~ [hex: 1B 5B 32 30 30 7E 20 20 70 61 73 74 65 20 6D 65 20 20 1B 5B 32 30 31 7E] (gui)` |  | [2026-11-17T111927Z-9d78](../wezterm/pairs/2026-11-17T111927Z-9d78.tar.zst) |
| demo <sub>verified</sub> | pass ×2 | input bytes `ESC [ 2 0 0 ~ 0x20 0x20 p a s t e 0x20 m e 0x20 0x20 + ESC [ 2 0 1 ~ [hex: 1B 5B 32 30 30 7E 20 20 70 61 73 74 65 20 6D 65 20 20 1B 5B 32 30 31 7E] (gui)` | <img src="../media/a3/a39ddbc53d01fea87e3360b731247080a04df8a878415f6582f0777614081ae8.png" alt="Captured terminal output" width="240"> | [2026-11-17T111927Z-9d78](../wezterm/pairs/2026-11-17T111927Z-9d78.tar.zst) |
| [Asking to have pasted text marked as pasted](../../library/bracketed-paste/modes/bracketed-paste-mode-is-stored/README.md) · stored <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-11-17T111927Z-9d78](../wezterm/pairs/2026-11-17T111927Z-9d78.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../media/62/626aaa3a57b9bed7091716df168b173f098ecae08829e4635afd5d30a9c9ecff.png" alt="Captured terminal output" width="240"> | [2026-11-17T111927Z-9d78](../wezterm/pairs/2026-11-17T111927Z-9d78.tar.zst) |
