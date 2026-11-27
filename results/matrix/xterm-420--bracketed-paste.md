# xterm-420--bracketed-paste

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Asking to have pasted text marked as pasted](../../library/bracketed-paste/modes/bracketed-paste-mode-is-stored/README.md) · stored <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-11-18T152128Z-82b0](../xterm-420/pairs/2026-11-18T152128Z-82b0/run.lisp) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass · visual-unconfirmed ×2 |  | <img src="../xterm-420/pairs/2026-11-18T152154Z-4ba7/run.lisp.evidence/2026-11-18T152154Z-4ba7/1/1/captures/bracketed-paste-modes-bracketed-paste-mode-is-stored--demo.png" alt="Captured terminal output" width="240"> | [2026-11-18T152154Z-4ba7](../xterm-420/pairs/2026-11-18T152154Z-4ba7/run.lisp) |

## Declared diagnostic; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Leaving pasted text unmarked](../../library/bracketed-paste/events/paste-unwrapped-when-disabled/README.md) · scored <sub>verified</sub> | pass ×2 | input bytes `0x20 0x20 p a s t e 0x20 m e 0x20 0x20 [hex: 20 20 70 61 73 74 65 20 6D 65 20 20] (gui)` · repeat: input bytes `0x20 0x20 p a s t e 0x20 m e 0x20 0x20 [hex: 20 20 70 61 73 74 65 20 6D 65 20 20] (gui)` |  | [2026-11-21T014246Z-0049](../xterm-420/pairs/2026-11-21T014246Z-0049/run.lisp) |
| demo <sub>verified</sub> | pass · visual-unconfirmed ×2 | input bytes `0x20 0x20 p a s t e 0x20 m e 0x20 0x20 [hex: 20 20 70 61 73 74 65 20 6D 65 20 20] (gui)` · repeat: input bytes `0x20 0x20 p a s t e 0x20 m e 0x20 0x20 [hex: 20 20 70 61 73 74 65 20 6D 65 20 20] (gui)` | <img src="../xterm-420/pairs/2026-11-21T014246Z-0049/run.lisp.evidence/2026-11-21T014246Z-0049/1/4/captures/bracketed-paste-events-paste-unwrapped-when-disabled--demo.png" alt="Captured terminal output" width="240"> | [2026-11-21T014246Z-0049](../xterm-420/pairs/2026-11-21T014246Z-0049/run.lisp) |
| [Marking pasted text](../../library/bracketed-paste/events/paste-wraps-when-enabled/README.md) · scored <sub>verified</sub> | pass ×2 | input bytes `ESC [ 2 0 0 ~ 0x20 0x20 p a s t e 0x20 m e 0x20 0x20 + ESC [ 2 0 1 ~ [hex: 1B 5B 32 30 30 7E 20 20 70 61 73 74 65 20 6D 65 20 20 1B 5B 32 30 31 7E] (gui)` · repeat: input bytes `ESC [ 2 0 0 ~ 0x20 0x20 p a s t e 0x20 m e 0x20 0x20 + ESC [ 2 0 1 ~ [hex: 1B 5B 32 30 30 7E 20 20 70 61 73 74 65 20 6D 65 20 20 1B 5B 32 30 31 7E] (gui)` |  | [2026-11-21T014246Z-0049](../xterm-420/pairs/2026-11-21T014246Z-0049/run.lisp) |
| demo <sub>verified</sub> | pass · visual-unconfirmed ×2 | input bytes `ESC [ 2 0 0 ~ 0x20 0x20 p a s t e 0x20 m e 0x20 0x20 + ESC [ 2 0 1 ~ [hex: 1B 5B 32 30 30 7E 20 20 70 61 73 74 65 20 6D 65 20 20 1B 5B 32 30 31 7E] (gui)` · repeat: input bytes `ESC [ 2 0 0 ~ 0x20 0x20 p a s t e 0x20 m e 0x20 0x20 + ESC [ 2 0 1 ~ [hex: 1B 5B 32 30 30 7E 20 20 70 61 73 74 65 20 6D 65 20 20 1B 5B 32 30 31 7E] (gui)` | <img src="../xterm-420/pairs/2026-11-21T014246Z-0049/run.lisp.evidence/2026-11-21T014246Z-0049/1/2/captures/bracketed-paste-events-paste-wraps-when-enabled--demo.png" alt="Captured terminal output" width="240"> | [2026-11-21T014246Z-0049](../xterm-420/pairs/2026-11-21T014246Z-0049/run.lisp) |
| [Asking to have pasted text marked as pasted](../../library/bracketed-paste/modes/bracketed-paste-mode-is-stored/README.md) · stored <sub>Awaiting re-verification (recorded: verified)</sub> | pass ×2 |  |  | [2026-11-21T014246Z-0049](../xterm-420/pairs/2026-11-21T014246Z-0049/run.lisp) |
| demo <sub>Awaiting re-verification (recorded: verified)</sub> | pass · visual-unconfirmed ×2 |  | <img src="../xterm-420/pairs/2026-11-21T014246Z-0049/run.lisp.evidence/2026-11-21T014246Z-0049/1/6/captures/bracketed-paste-modes-bracketed-paste-mode-is-stored--demo.png" alt="Captured terminal output" width="240"> | [2026-11-21T014246Z-0049](../xterm-420/pairs/2026-11-21T014246Z-0049/run.lisp) |
