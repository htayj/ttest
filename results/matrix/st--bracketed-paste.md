# st--bracketed-paste

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. Its measured outcome still counts; the label describes the verification of the rule, not the outcome on this terminal.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Cross-check; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Leaving pasted text unmarked](../../library/bracketed-paste/events/paste-unwrapped-when-disabled/README.md) · demo <sub>verified</sub> | pass ×2 | input bytes `0x20 0x20 p a s t e 0x20 m e 0x20 0x20 [hex: 20 20 70 61 73 74 65 20 6D 65 20 20] (gui)` | <img src="../st/pairs/2026-11-16T220129Z-c5e6/run.lisp.evidence/2026-11-16T220129Z-c5e6/1/1/captures/bracketed-paste-events-paste-unwrapped-when-disabled--demo.png" alt="Captured terminal output" width="240"> | [2026-11-16T220129Z-c5e6](../st/pairs/2026-11-16T220129Z-c5e6/run.lisp) |
| scored <sub>verified</sub> | pass ×2 | input bytes `0x20 0x20 p a s t e 0x20 m e 0x20 0x20 [hex: 20 20 70 61 73 74 65 20 6D 65 20 20] (gui)` |  | [2026-11-16T220105Z-94d8](../st/pairs/2026-11-16T220105Z-94d8/run.lisp) |
| [Marking pasted text](../../library/bracketed-paste/events/paste-wraps-when-enabled/README.md) · demo <sub>verified</sub> | pass ×2 | input bytes `ESC [ 2 0 0 ~ 0x20 0x20 p a s t e 0x20 m e 0x20 0x20 + ESC [ 2 0 1 ~ [hex: 1B 5B 32 30 30 7E 20 20 70 61 73 74 65 20 6D 65 20 20 1B 5B 32 30 31 7E] (gui)` | <img src="../st/pairs/2026-11-16T220027Z-7894/run.lisp.evidence/2026-11-16T220027Z-7894/1/1/captures/bracketed-paste-events-paste-wraps-when-enabled--demo.png" alt="Captured terminal output" width="240"> | [2026-11-16T220027Z-7894](../st/pairs/2026-11-16T220027Z-7894/run.lisp) |
| scored <sub>verified</sub> | pass ×2 | input bytes `ESC [ 2 0 0 ~ 0x20 0x20 p a s t e 0x20 m e 0x20 0x20 + ESC [ 2 0 1 ~ [hex: 1B 5B 32 30 30 7E 20 20 70 61 73 74 65 20 6D 65 20 20 1B 5B 32 30 31 7E] (gui)` |  | [2026-11-16T215834Z-3880](../st/pairs/2026-11-16T215834Z-3880/run.lisp) |
| [Asking to have pasted text marked as pasted](../../library/bracketed-paste/modes/bracketed-paste-mode-is-stored/README.md) · demo <sub>Awaiting re-verification (recorded: verified)</sub> | unobservable ×2 | no route: needs one of :decrqm | <img src="../st/pairs/2026-11-16T220056Z-9113/run.lisp.evidence/2026-11-16T220056Z-9113/1/1/captures/bracketed-paste-modes-bracketed-paste-mode-is-stored--demo.png" alt="Captured terminal output" width="240"> | [2026-11-16T220056Z-9113](../st/pairs/2026-11-16T220056Z-9113/run.lisp) |
| stored <sub>Awaiting re-verification (recorded: verified)</sub> | unobservable ×2 | no route: needs one of :decrqm |  | [2026-11-16T215901Z-b401](../st/pairs/2026-11-16T215901Z-b401/run.lisp) |
