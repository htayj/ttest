# kitty--bracketed-paste

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Leaving pasted text unmarked](../../library/bracketed-paste/events/paste-unwrapped-when-disabled/README.md) · scored <sub>verified</sub> | pass ×2 | input bytes `0x20 0x20 p a s t e 0x20 m e 0x20 0x20 [hex: 20 20 70 61 73 74 65 20 6D 65 20 20] (gui)` |  | [2026-11-16T202809Z-eaff](../kitty/pairs/2026-11-16T202809Z-eaff.tar.zst) |
| demo <sub>verified</sub> | pass ×2 | input bytes `0x20 0x20 p a s t e 0x20 m e 0x20 0x20 [hex: 20 20 70 61 73 74 65 20 6D 65 20 20] (gui)` | <img src="../media/5b/5b75892cacd1319c9337dd5967f1b4d77c36fcfee03b93472b24a0de3ac9de65.png" alt="Captured terminal output" width="240"> | [2026-11-16T202809Z-eaff](../kitty/pairs/2026-11-16T202809Z-eaff.tar.zst) |
| [Marking pasted text](../../library/bracketed-paste/events/paste-wraps-when-enabled/README.md) · scored <sub>verified</sub> | pass ×2 | input bytes `ESC [ 2 0 0 ~ 0x20 0x20 p a s t e 0x20 m e 0x20 0x20 + ESC [ 2 0 1 ~ [hex: 1B 5B 32 30 30 7E 20 20 70 61 73 74 65 20 6D 65 20 20 1B 5B 32 30 31 7E] (gui)` |  | [2026-11-16T202809Z-eaff](../kitty/pairs/2026-11-16T202809Z-eaff.tar.zst) |
| demo <sub>verified</sub> | pass ×2 | input bytes `ESC [ 2 0 0 ~ 0x20 0x20 p a s t e 0x20 m e 0x20 0x20 + ESC [ 2 0 1 ~ [hex: 1B 5B 32 30 30 7E 20 20 70 61 73 74 65 20 6D 65 20 20 1B 5B 32 30 31 7E] (gui)` | <img src="../media/ab/aba90d1c533309eeca3982b8f7d5b5ba0d77adafa17a7e2fce64e08f3d91e8c6.png" alt="Captured terminal output" width="240"> | [2026-11-16T202809Z-eaff](../kitty/pairs/2026-11-16T202809Z-eaff.tar.zst) |
| [Asking to have pasted text marked as pasted](../../library/bracketed-paste/modes/bracketed-paste-mode-is-stored/README.md) · stored <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-11-16T202809Z-eaff](../kitty/pairs/2026-11-16T202809Z-eaff.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../media/ac/ac06c97fa3acc30d5a207f5924a6780fed7fa5055115b372f6611b33f11856fc.png" alt="Captured terminal output" width="240"> | [2026-11-16T202809Z-eaff](../kitty/pairs/2026-11-16T202809Z-eaff.tar.zst) |
