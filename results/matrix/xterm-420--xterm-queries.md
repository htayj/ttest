# xterm-420--xterm-queries

Awaiting re-verification means the available test runs do not back up the recorded rating for the rule as written today. An earlier run may have tested a different version, may not identify the version it tested, or may lack a required measurement. You can still see the results, but a rule with this label counts toward neither score set.

Outcomes show both cold runs (×2 if equal). A protocol pass does not establish visual equivalence. Generation links open the raw results of that run.

## Declared diagnostic; draft-inclusive

| Case | Outcomes | Observation | Evidence | Source generation |
|---|---|---|---|---|
| [Switching how the screen checksum is worked out](../../library/xterm-queries/checksum/xtchecksum-bit-one-stops-negation/README.md) · plain-total <sub>verified</sub> | pass ×2 |  |  | [2026-11-21T135653Z-63eb](../xterm-420/pairs/2026-11-21T135653Z-63eb/run.lisp) |
| demo <sub>verified</sub> | pass · visual-unconfirmed ×2 |  | <img src="../xterm-420/pairs/2026-11-21T135653Z-63eb/run.lisp.evidence/2026-11-21T135653Z-63eb/1/2/captures/xterm-queries-checksum-xtchecksum-bit-one-stops-negation--demo.png" alt="Captured terminal output" width="240"> | [2026-11-21T135653Z-63eb](../xterm-420/pairs/2026-11-21T135653Z-63eb/run.lisp) |
| [Asking the terminal for one of its capabilities by name](../../library/xterm-queries/queries/xtgettcap-answers-known-capability/README.md) · colours <sub>verified</sub> | pass ×2 |  |  | [2026-11-21T135653Z-63eb](../xterm-420/pairs/2026-11-21T135653Z-63eb/run.lisp) |
| terminal-name <sub>verified</sub> | pass ×2 |  |  | [2026-11-21T135653Z-63eb](../xterm-420/pairs/2026-11-21T135653Z-63eb/run.lisp) |
| demo <sub>verified</sub> | pass · visual-unconfirmed ×2 |  | <img src="../xterm-420/pairs/2026-11-21T135653Z-63eb/run.lisp.evidence/2026-11-21T135653Z-63eb/1/8/captures/xterm-queries-queries-xtgettcap-answers-known-capability--demo.png" alt="Captured terminal output" width="240"> | [2026-11-21T135653Z-63eb](../xterm-420/pairs/2026-11-21T135653Z-63eb/run.lisp) |
| [Being told plainly that a capability is unknown](../../library/xterm-queries/queries/xtgettcap-rejects-unknown-capability/README.md) · unknown-name <sub>verified</sub> | pass ×2 |  |  | [2026-11-21T135653Z-63eb](../xterm-420/pairs/2026-11-21T135653Z-63eb/run.lisp) |
| demo <sub>verified</sub> | pass · visual-unconfirmed ×2 |  | <img src="../xterm-420/pairs/2026-11-21T135653Z-63eb/run.lisp.evidence/2026-11-21T135653Z-63eb/1/10/captures/xterm-queries-queries-xtgettcap-rejects-unknown-capability--demo.png" alt="Captured terminal output" width="240"> | [2026-11-21T135653Z-63eb](../xterm-420/pairs/2026-11-21T135653Z-63eb/run.lisp) |
| [Asking which text styles a stretch of the screen has](../../library/xterm-queries/queries/xtreportsgr-reports-common-attributes/README.md) · shared-attributes <sub>verified</sub> | pass ×2 |  |  | [2026-11-21T135653Z-63eb](../xterm-420/pairs/2026-11-21T135653Z-63eb/run.lisp) |
| nothing-in-common <sub>verified</sub> | pass ×2 |  |  | [2026-11-21T135653Z-63eb](../xterm-420/pairs/2026-11-21T135653Z-63eb/run.lisp) |
| demo <sub>verified</sub> | pass · visual-unconfirmed ×2 |  | <img src="../xterm-420/pairs/2026-11-21T135653Z-63eb/run.lisp.evidence/2026-11-21T135653Z-63eb/1/13/captures/xterm-queries-queries-xtreportsgr-reports-common-attributes--demo.png" alt="Captured terminal output" width="240"> | [2026-11-21T135653Z-63eb](../xterm-420/pairs/2026-11-21T135653Z-63eb/run.lisp) |
| [Asking the terminal for its name and version](../../library/xterm-queries/queries/xtversion-reports-name-and-version/README.md) · no-parameter <sub>verified</sub> | pass ×2 |  |  | [2026-11-21T135653Z-63eb](../xterm-420/pairs/2026-11-21T135653Z-63eb/run.lisp) |
| zero-parameter <sub>verified</sub> | pass ×2 |  |  | [2026-11-21T135653Z-63eb](../xterm-420/pairs/2026-11-21T135653Z-63eb/run.lisp) |
| demo <sub>verified</sub> | pass · visual-unconfirmed ×2 |  | <img src="../xterm-420/pairs/2026-11-21T135653Z-63eb/run.lisp.evidence/2026-11-21T135653Z-63eb/1/5/captures/xterm-queries-queries-xtversion-reports-name-and-version--demo.png" alt="Captured terminal output" width="240"> | [2026-11-21T135653Z-63eb](../xterm-420/pairs/2026-11-21T135653Z-63eb/run.lisp) |
