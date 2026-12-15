# st--bracketed-paste

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Leaving pasted text unmarked](../../library/bracketed-paste/events/paste-unwrapped-when-disabled/README.md) · demo <sub>verified</sub> | pass ×2 | input bytes `0x20 0x20 p a s t e 0x20 m e 0x20 0x20 [hex: 20 20 70 61 73 74 65 20 6D 65 20 20] (gui)` | <img src="../media/cc/cc9d0847cecff4bcdcc3ab75416e12399646a3feda4e923692b17698c55d481e.png" alt="Captured terminal output" width="240"> | [2026-11-16T220129Z-c5e6](../st/pairs/2026-11-16T220129Z-c5e6.tar.zst) |
| scored <sub>verified</sub> | pass ×2 | input bytes `0x20 0x20 p a s t e 0x20 m e 0x20 0x20 [hex: 20 20 70 61 73 74 65 20 6D 65 20 20] (gui)` |  | [2026-11-16T220105Z-94d8](../st/pairs/2026-11-16T220105Z-94d8.tar.zst) |
| [Marking pasted text](../../library/bracketed-paste/events/paste-wraps-when-enabled/README.md) · demo <sub>verified</sub> | pass ×2 | input bytes `ESC [ 2 0 0 ~ 0x20 0x20 p a s t e 0x20 m e 0x20 0x20 + ESC [ 2 0 1 ~ [hex: 1B 5B 32 30 30 7E 20 20 70 61 73 74 65 20 6D 65 20 20 1B 5B 32 30 31 7E] (gui)` | <img src="../media/aa/aa9a46d7618c9c76a90a2d4bbbe0f97d2538b987d087d6fdfb47021eff4156a8.png" alt="Captured terminal output" width="240"> | [2026-11-16T220027Z-7894](../st/pairs/2026-11-16T220027Z-7894.tar.zst) |
| scored <sub>verified</sub> | pass ×2 | input bytes `ESC [ 2 0 0 ~ 0x20 0x20 p a s t e 0x20 m e 0x20 0x20 + ESC [ 2 0 1 ~ [hex: 1B 5B 32 30 30 7E 20 20 70 61 73 74 65 20 6D 65 20 20 1B 5B 32 30 31 7E] (gui)` |  | [2026-11-16T215834Z-3880](../st/pairs/2026-11-16T215834Z-3880.tar.zst) |
| [Asking to have pasted text marked as pasted](../../library/bracketed-paste/modes/bracketed-paste-mode-is-stored/README.md) · demo <sub>Awaiting re-verification (recorded: verified)</sub> | unobservable ×2 | no route: needs one of :decrqm | <img src="../media/5c/5ca44d819599fb1978547e070d332e6d5353854d32a48fd1f41c6d09c11e3e78.png" alt="Captured terminal output" width="240"> | [2026-11-16T220056Z-9113](../st/pairs/2026-11-16T220056Z-9113.tar.zst) |
| stored <sub>Awaiting re-verification (recorded: verified)</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-16T215901Z-b401](../st/pairs/2026-11-16T215901Z-b401.tar.zst) |
