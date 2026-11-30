# xterm-320--bracketed-paste

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Leaving pasted text unmarked](../../library/bracketed-paste/events/paste-unwrapped-when-disabled/README.md) · demo <sub>verified</sub> | pass ×2 | input bytes `0x20 0x20 p a s t e 0x20 m e 0x20 0x20 [hex: 20 20 70 61 73 74 65 20 6D 65 20 20] (gui)` | <img src="../xterm-320/pairs/2026-11-18T140423Z-d82d/run.lisp.evidence/2026-11-18T140423Z-d82d/1/1/captures/bracketed-paste-events-paste-unwrapped-when-disabled--demo.png" alt="Captured terminal output" width="240"> | [2026-11-18T140423Z-d82d](../xterm-320/pairs/2026-11-18T140423Z-d82d/run.lisp) |
| scored <sub>verified</sub> | pass ×2 | input bytes `0x20 0x20 p a s t e 0x20 m e 0x20 0x20 [hex: 20 20 70 61 73 74 65 20 6D 65 20 20] (gui)` |  | [2026-11-18T140357Z-9bb0](../xterm-320/pairs/2026-11-18T140357Z-9bb0/run.lisp) |
| [Marking pasted text](../../library/bracketed-paste/events/paste-wraps-when-enabled/README.md) · demo <sub>verified</sub> | pass ×2 | input bytes `ESC [ 2 0 0 ~ 0x20 0x20 p a s t e 0x20 m e 0x20 0x20 + ESC [ 2 0 1 ~ [hex: 1B 5B 32 30 30 7E 20 20 70 61 73 74 65 20 6D 65 20 20 1B 5B 32 30 31 7E] (gui)` | <img src="../xterm-320/pairs/2026-11-18T140330Z-0e3a/run.lisp.evidence/2026-11-18T140330Z-0e3a/1/1/captures/bracketed-paste-events-paste-wraps-when-enabled--demo.png" alt="Captured terminal output" width="240"> | [2026-11-18T140330Z-0e3a](../xterm-320/pairs/2026-11-18T140330Z-0e3a/run.lisp) |
| scored <sub>verified</sub> | pass ×2 | input bytes `ESC [ 2 0 0 ~ 0x20 0x20 p a s t e 0x20 m e 0x20 0x20 + ESC [ 2 0 1 ~ [hex: 1B 5B 32 30 30 7E 20 20 70 61 73 74 65 20 6D 65 20 20 1B 5B 32 30 31 7E] (gui)` |  | [2026-11-18T140302Z-be97](../xterm-320/pairs/2026-11-18T140302Z-be97/run.lisp) |
| [Asking to have pasted text marked as pasted](../../library/bracketed-paste/modes/bracketed-paste-mode-is-stored/README.md) · demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  | <img src="../xterm-320/pairs/2026-11-18T140514Z-ee55/run.lisp.evidence/2026-11-18T140514Z-ee55/1/1/captures/bracketed-paste-modes-bracketed-paste-mode-is-stored--demo.png" alt="Captured terminal output" width="240"> | [2026-11-18T140514Z-ee55](../xterm-320/pairs/2026-11-18T140514Z-ee55/run.lisp) |
| stored <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-11-18T140451Z-8edb](../xterm-320/pairs/2026-11-18T140451Z-8edb/run.lisp) |
