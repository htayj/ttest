# xterm-420--bracketed-paste

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Declared diagnostic; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Leaving pasted text unmarked](../../library/bracketed-paste/events/paste-unwrapped-when-disabled/README.md) · scored <sub>verified</sub> | pass ×2 | input bytes `0x20 0x20 p a s t e 0x20 m e 0x20 0x20 [hex: 20 20 70 61 73 74 65 20 6D 65 20 20] (gui)` |  | [2026-11-21T014246Z-0049](../xterm-420/pairs/2026-11-21T014246Z-0049.tar.zst) |
| demo <sub>verified</sub> | pass ×2 | input bytes `0x20 0x20 p a s t e 0x20 m e 0x20 0x20 [hex: 20 20 70 61 73 74 65 20 6D 65 20 20] (gui)` | <img src="../media/50/508be5ed32336357e4b4f695271854364d1e3a4f048c5954c7fd4ef2e16f2ce1.png" alt="Captured terminal output" width="240"> | [2026-11-21T014246Z-0049](../xterm-420/pairs/2026-11-21T014246Z-0049.tar.zst) |
| [Marking pasted text](../../library/bracketed-paste/events/paste-wraps-when-enabled/README.md) · scored <sub>verified</sub> | pass ×2 | input bytes `ESC [ 2 0 0 ~ 0x20 0x20 p a s t e 0x20 m e 0x20 0x20 + ESC [ 2 0 1 ~ [hex: 1B 5B 32 30 30 7E 20 20 70 61 73 74 65 20 6D 65 20 20 1B 5B 32 30 31 7E] (gui)` |  | [2026-11-21T014246Z-0049](../xterm-420/pairs/2026-11-21T014246Z-0049.tar.zst) |
| demo <sub>verified</sub> | pass ×2 | input bytes `ESC [ 2 0 0 ~ 0x20 0x20 p a s t e 0x20 m e 0x20 0x20 + ESC [ 2 0 1 ~ [hex: 1B 5B 32 30 30 7E 20 20 70 61 73 74 65 20 6D 65 20 20 1B 5B 32 30 31 7E] (gui)` | <img src="../media/5e/5eae51192b6661d52a5313621dc97cf18c344c4e6709a0d781bf94daefcd3afc.png" alt="Captured terminal output" width="240"> | [2026-11-21T014246Z-0049](../xterm-420/pairs/2026-11-21T014246Z-0049.tar.zst) |
| [Asking to have pasted text marked as pasted](../../library/bracketed-paste/modes/bracketed-paste-mode-is-stored/README.md) · stored <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-11-21T014246Z-0049](../xterm-420/pairs/2026-11-21T014246Z-0049.tar.zst) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../media/90/903c1fad64047163b0bc5d8d3845187101ec11aa2a7811676c083f1c4ae74825.png" alt="Captured terminal output" width="240"> | [2026-11-21T014246Z-0049](../xterm-420/pairs/2026-11-21T014246Z-0049.tar.zst) |
