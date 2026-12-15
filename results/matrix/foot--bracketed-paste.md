# foot--bracketed-paste

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Leaving pasted text unmarked](../../library/bracketed-paste/events/paste-unwrapped-when-disabled/README.md) · scored <sub>verified</sub> | pass ×2 | input bytes `0x20 0x20 p a s t e 0x20 m e 0x20 0x20 [hex: 20 20 70 61 73 74 65 20 6D 65 20 20] (gui)` |  | [2026-11-20T185753Z-5c52](../foot/pairs/2026-11-20T185753Z-5c52.tar.zst) |
| demo <sub>verified</sub> | pass ×2 | input bytes `0x20 0x20 p a s t e 0x20 m e 0x20 0x20 [hex: 20 20 70 61 73 74 65 20 6D 65 20 20] (gui)` | <img src="../media/b8/b8255087eb361a599190bfd010b3d826ed332139a780b7714c685694efbbfc6e.png" alt="Captured terminal output" width="240"> | [2026-11-20T185753Z-5c52](../foot/pairs/2026-11-20T185753Z-5c52.tar.zst) |
| [Marking pasted text](../../library/bracketed-paste/events/paste-wraps-when-enabled/README.md) · scored <sub>verified</sub> | pass ×2 | input bytes `ESC [ 2 0 0 ~ 0x20 0x20 p a s t e 0x20 m e 0x20 0x20 + ESC [ 2 0 1 ~ [hex: 1B 5B 32 30 30 7E 20 20 70 61 73 74 65 20 6D 65 20 20 1B 5B 32 30 31 7E] (gui)` |  | [2026-11-20T185753Z-5c52](../foot/pairs/2026-11-20T185753Z-5c52.tar.zst) |
| demo <sub>verified</sub> | pass ×2 | input bytes `ESC [ 2 0 0 ~ 0x20 0x20 p a s t e 0x20 m e 0x20 0x20 + ESC [ 2 0 1 ~ [hex: 1B 5B 32 30 30 7E 20 20 70 61 73 74 65 20 6D 65 20 20 1B 5B 32 30 31 7E] (gui)` | <img src="../media/6a/6ab7cd6fda4955dc665e23a11eb87ff4ceed367b7aa5abe0996838125ba5bad9.png" alt="Captured terminal output" width="240"> | [2026-11-20T185753Z-5c52](../foot/pairs/2026-11-20T185753Z-5c52.tar.zst) |
| [Asking to have pasted text marked as pasted](../../library/bracketed-paste/modes/bracketed-paste-mode-is-stored/README.md) · stored <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-11-20T185753Z-5c52](../foot/pairs/2026-11-20T185753Z-5c52.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../media/e4/e438fb576069e97ec6021452e70ff4a4e16a6b7690c0f06550a5b94acf5ea656.png" alt="Captured terminal output" width="240"> | [2026-11-20T185753Z-5c52](../foot/pairs/2026-11-20T185753Z-5c52.tar.zst) |
